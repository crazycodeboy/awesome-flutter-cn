# 三个 Flutter 应用，读懂一次保存

[中文清单](../README.md) · [选型对比](selection.md) · [专题项目](topics.md) · [历史参考](history.md)

读陌生项目时，先问一个问题。点过「保存」以后，能从哪里找回刚写入的数据？沿着一次实际操作，分别看界面、状态、持久化和测试。

| 想学什么 | 先看哪一段 | 工程声明的许可 |
| --- | --- | --- |
| 如何拿到数据库生成的 ID | [Openreads](#openreads) | [GPL-2.0](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/LICENSE) |
| 如何处理日记和附件 | [StoryPad](#storypad) | [GPL-3.0](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/LICENSE) |
| 如何处理打卡、删除和同步 | [Table Habit](#table-habit) | [Apache-2.0](https://github.com/FriesI23/mhabit/blob/effc9cbc268a75a0ae383d68a8ce1f892e03f1a9/LICENSE) |

以下链接固定到 2026-12-13 检查的提交。导读基于目录、源码和测试文本，未构建这三个第三方 App。复用前请看原仓库的许可文件，测试请使用样例数据。

## Openreads

**新增一本书。** 在阅读记录应用 [Openreads](https://github.com/mateusz-bak/openreads/tree/d3c5632db05746e4b843825ebab014ef94185efb/lib) 里，书籍记录和封面文件的写入分两步进行。

1. [保存按钮](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/lib/ui/add_book_screen/add_book_screen.dart#L137) 的 `_saveNewBook` 验证输入、等待封面处理，调用 `addNewBook`。留意异步等待后如何检查页面是否仍然存在。
2. [EditBookCubit](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/lib/logic/cubit/edit_book_cubit.dart#L23) 把正在编辑的状态交给 [BookCubit.addBook](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/lib/logic/cubit/book_cubit.dart#L160)。先拿到 `bookID`，再保存封面并刷新列表。
3. [Repository](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/lib/resources/repository.dart) 的 `insertBook` 转到 [createBook](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/lib/database/database_controler.dart#L10)，这里可以看到记录如何进入 `booksTable`。回到第一步，观察 ID 怎么写回页面。
4. 想看批量输入时如何核对字段，另读 [StoryGraph 导入测试](https://github.com/mateusz-bak/openreads/blob/d3c5632db05746e4b843825ebab014ef94185efb/test/core/helpers/backup/csv_import_storygraph_test.dart)。它覆盖导入路径，不能替代新增页的保存测试。

**动手题**　让封面保存失败。数据库已有记录时，再按一次保存会不会新增第二本？先在日志里只记录临时测试 ID，分别断言书籍条数和封面状态。

## StoryPad

**保存带附件的日记。** [StoryPad](https://github.com/theachoem/storypad) 的 [依赖文件](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/pubspec.yaml) 里有 ObjectBox、Firebase 和 Google 登录。项目还提供本地导出及 Google Drive 备份。读本地模型时无需把私人日记上传到任何服务。

1. 对照 [日记模型](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/lib/core/databases/models/story_db_model.dart) 和 [分页模型](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/lib/core/databases/models/story_page_db_model.dart)，列出正文、页面和附件标识的关系。
2. 从 [附件提取测试](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/test/core/services/stories/story_extract_assets_from_pages_service_test.dart) 倒着读需求。先看空页面，再看一张图、一段音频和跨页引用。
3. 接着读 [备份恢复逻辑](https://github.com/theachoem/storypad/blob/724a447af57785fc1232bd346636320598ae69d2/lib/core/services/backups/sync_steps/utils/restore_backup_service.dart)。把「恢复文字」和「附件可以重新打开」分成两条验收条件。

**动手题**　让两页引用同一张图，删除第一页后导出，再在空白测试环境恢复。第二页仍应能打开图片。检查去重依据用的是文件名、附件 ID 还是路径。

## Table Habit

**离线完成一次打卡。** [Table Habit](https://github.com/FriesI23/mhabit) 的本地记录和 WebDAV 同步可以分开研究。

1. [记录状态变更](https://github.com/FriesI23/mhabit/blob/effc9cbc268a75a0ae383d68a8ce1f892e03f1a9/lib/models/_habit_repo_actions/change_record_status_action.dart) 定义了 `write`、`markDeleted` 和 `restore`。先跟踪一次写入，把旧值、新值和日期列在一张纸上。
2. 对照 [删除确认测试](https://github.com/FriesI23/mhabit/blob/effc9cbc268a75a0ae383d68a8ce1f892e03f1a9/test/feature/habit_detail/habit_record_delete_confirm_test.dart) 和 [计分测试](https://github.com/FriesI23/mhabit/blob/effc9cbc268a75a0ae383d68a8ce1f892e03f1a9/test/unit/models/score_test.dart)，分别看取消、确认后界面和统计该怎么变。
3. 再看 [WebDAV 同步任务](https://github.com/FriesI23/mhabit/blob/effc9cbc268a75a0ae383d68a8ce1f892e03f1a9/lib/models/_app_sync_tasks/webdav_app_sync_task.dart)。查找离线修改和远端修改在哪里汇合，记录可重试的步骤。

**动手题**　两台测试设备离线修改同一天的记录，一台删除，另一台改为完成。先后联网，再重复同步一次。比较两端的记录与分数，确认没有重复计分。

[返回应用示例](../README.md#应用示例) · [关注 CrazyCodeBoy](https://github.com/crazycodeboy)
