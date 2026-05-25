git switch main
git branch -d test-conflict-remote

Copy-Item test_conflict_base.txt test_conflict.txt -Force
Copy-Item test_conflict_base2.txt test_conflict2.txt -Force
git add test_conflict.txt test_conflict2.txt
git commit -m "start test conflict"
git branch test-conflict-remote

Copy-Item test_conflict_ours.txt test_conflict.txt -Force
Copy-Item test_conflict_ours2.txt test_conflict2.txt -Force
git add test_conflict.txt test_conflict2.txt
git commit -m "commit ours"
git switch test-conflict-remote

Copy-Item test_conflict_theirs.txt test_conflict.txt -Force
Copy-Item test_conflict_theirs2.txt test_conflict2.txt -Force
git add test_conflict.txt test_conflict2.txt
git commit -m "commit theirs"
git switch main
git merge test-conflict-remote