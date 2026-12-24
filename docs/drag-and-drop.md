# Drag and drop in the graph

Drag a branch label or commits onto another row of the graph to rebase, fast-forward, reset, merge or cherry-pick. Resting on a target previews the result in the graph; dropping opens a menu of what the drop can do. A rebase, reset, merge or cherry-pick is then planned in the graph, and nothing changes until you press its button in the banner above. A fast-forward, which loses nothing, runs at once.

| Drag | Onto | Does |
|---|---|---|
| A branch label | Another commit or branch | Rebase the branch there, even one that isn't checked out |
| A branch label | A commit or branch ahead of it on its line | Fast-forward the branch there |
| A branch label | A commit or branch that isn't ahead of it | Reset the branch to it, as well as rebase |
| A branch label | The checked-out branch | Rebase, merge or reset |
| A remote-tracking branch | The checked-out branch | Merge |
| Commits, or a selection | The checked-out branch | Cherry-pick |
| The checked-out branch's own commits | The **New branch** lane beside them | Move them to a new branch |
| The checked-out branch's own commits | The **Drop from branch** lane below it | Drop them from the branch |

The commits a drop moves are banded in their lane's color, first where they are, then where the preview puts them. With your system's reduce motion setting on, the graph changes without animating.

## Rebase a branch

Drag a branch label onto another branch. Resting there previews the branch's commits copied on top of it, the menu previews each action as you point at it, and Rebase runs it.

![A branch label dragged onto main, previewing the rebase before it runs](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/rebase-branch.gif)

## Rebase the checked-out branch

Drag the checked-out branch onto another branch to rebase it there. Escape puts everything back.

![The checked-out branch dragged onto another branch, previewed, then put back with Escape](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/rebase-checked-out.gif)

## Fast-forward a branch

Drag a branch that's behind onto a commit or branch ahead of it on its line and choose **Fast-forward**. It has no commits of its own to copy, so only its label moves, at once and without checking it out. The checked-out branch brings the working tree along.

![A branch that's behind dragged onto main, only its label moving](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/fast-forward.gif)

## Reset a branch

Wherever the target isn't ahead of the branch, the drop's menu ends with **Reset**, which moves the branch's label there and leaves its later commits behind. For the checked-out branch, the plan asks what happens to your files: **Soft**, **Mixed** or **Hard**. For any other branch only the label moves and no file changes, and **Undo** puts it back.

## Merge into the checked-out branch

Drop a branch on the checked-out branch and choose Merge. The preview shows the merge commit before it's made.

![A branch dropped on the checked-out branch, previewing the merge commit](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/merge-branch.gif)

## Merge a remote-tracking branch

A remote-tracking branch dropped on the checked-out branch can only be merged.

![A remote-tracking branch dropped on the checked-out branch, previewing the merge](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/merge-remote.gif)

## Cherry-pick a commit

Drag a commit onto the checked-out branch. The preview puts a copy on top, and Cherry Pick makes it.

![A commit dragged onto the checked-out branch, previewing its copy on top](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/cherry-pick.gif)

## Cherry-pick several commits

Select commits with Ctrl/Cmd+Click or Shift+Click, then drag them. They're copied oldest first.

![Two selected commits dragged onto the checked-out branch, copied oldest first](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/cherry-pick-selection.gif)

## Move commits to a new branch

Drag commits of the checked-out branch, or a selection of them, and a dashed **New branch** lane shows in the graph column beside them. Drop them in it to plan their move off the branch to a new one, as **Move to a new branch...** in their menu does: tick more commits or fewer, type the branch's name on its label in the graph, and press Enter or Move. Nothing changes until then, and Escape cancels. Where the commits can't move (HEAD is detached, say), the lane is greyed out and says why with the pointer over it.

## Drop commits from the branch

Below the **New branch** lane, the same drag shows a red **Drop from branch** lane. Drop the commits in it to delete them from the checked-out branch, as **Drop this commit** in their menu does. A banner asks first (**Are you sure you want to drop 2 commits from feature?**), with the commits struck through in the graph and the ones after them replayed without them. Nothing changes until you press Enter or click **Drop 2 commits**, and Escape cancels. Only your local branch changes: where the commits were pushed, the banner says that the next push needs a force push. Afterwards it says what was dropped, with **Undo** to put the commits back.

Commits after the dropped ones may need what those changed. The banner says so before you decide (**Conflict expected in survey.ts**), with **Let AI resolve conflicts** beside it, and if the rebase stops on a conflict you can still choose **Resolve with AI** or resolve it yourself. A merge commit can't be dropped, and the lane then says why.

## Change your mind

Move to another target and the preview follows. Escape puts everything back, and the label returns where it came from.

![A branch label moved between drop targets, then put back with Escape](https://raw.githubusercontent.com/ZacheryGlass/sidereal/main/media/drag/change-target.gif)
