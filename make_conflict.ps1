git switch main
git branch -d test-conflict-remote
Copy-Item test_conflict_base.txt test_conflict.txt -Force
git add test_conflict.txt
git commit -m "start test conflict"
git branch test-conflict-remote
Copy-Item test_conflict_ours.txt test_conflict.txt -Force
git add test_conflict.txt
git commit -m "commit ours"
git switch test-conflict-remote
Copy-Item test_conflict_theirs.txt test_conflict.txt -Force
git add test_conflict.txt
git commit -m "commit theirs"
git switch main
git merge test-conflict-remote