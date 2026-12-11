Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964445;
	b=uh4ZBtuL7bA7RK0EzgvoyGCOMXGgygm5hH4cHzMtjtYnNX03fJ3X7zHsV//Bqbu7GC9k
	 6xy4nMTN5b+SIvVytnrrDAAHTnygW6omw9pV6YyDhQFagmlFzh1v92iBz7Zo3MBk9KW0c
	 Wl2t45iehA/q2gYk9cEO86L0WyKIn15WUCB86YdkFZkx97XuRyHJopUwoY90LZuCUEn2s
	 ZmIv5OaQdgVQsRVz35e5U+U+KC4uFiOtJ/VvmXUw16QD48Q74GZDv8nzUf5DMyGiUGtrb
	 yD6vEcqFD2g7GDBIdRjIFCcL0gw4fMj9NRAeHEOe/4N+nTtUGumMJSul6eUhhEbr0dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
	b=dWwo+L4FfLeIn2jLaVvJGqFkDcseoRMK/kw7w5F1pGeErFf4ZdF55x3/fyXQNIQ86lkr
	 LsREJBHeeHW03Kw7cuBmlVxlcs1J3VcZyMRazGyVHIqoxWI5NZfzKlhHt35QVvgsw3lvj
	 wlyLbaOKMORubllXrqOIC7e6TN81mrqWS0EZD8gWufnw8+ALrCr26edBK24OtyVSpFK/L
	 Q8EBeJSAl7zGJceRkLNrkPqqcJPEMMC5nhlbK3yBwkh0PoToBlWJKvvgDGx2p/RX66oQ+
	 Cmw+ydH/vMTbhiulu/ueKNJ573JVOtWm/8hqO92Ln/9tPWsPtS/QJyy71fY8JeNBZBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks3gnyvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5745606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5745606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks3gnyvj
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55410acdb0so82817766b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964443; cv=none;
        d=google.com; s=arc-20260327;
        b=ShWCGf8EP26++7GwoUxO5N2qfLeF/o1HApYEROtHdN/bD29SwWbr0v1rCMvBwI6fGm
         XHEawuePP8jvldCv3h6s0IPpkYYBHxE7OPWv2TzVDw9CiPiMbXaP/jo2RcS9aSaL2gAV
         1enNafL7jvv8yad9pUxEzc6dEihgYjuNKOOg5/K7qvmDEEe8ZvC/2SIw04dYunGYyOuN
         vDtXL0itSq3CzQWKodesam2bsSfD/54VUlDJU35ZJOiGacR+uuuZ1uX2rw3bhCdmMZcx
         47kgHUnr8sFBaSGuMTe+AuEZX9vZxM5HcY/j2PmzZyZZ0sjhTxHDhKy/l600o4Z90sYT
         aJNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        fh=7/PgO/oYxt9y3009ZB09szpkgTs1O/dYg76GsojwIUk=;
        b=BZorffjHTPYZbjeXicvWUnsjmDcDotSYzhIZHXu5mXYctNltD4Noj9anrFzwZjbLuQ
         ieh+wFe5xDtQCvSQRedCwCrcmyCV5HVkQkOWrZX0HP9ZXxPq7nJiJSUztGCdUIYCgoVG
         3Bq576+DHMEhEpTwbIUWFgiSgPO6ty02vdNmX7ga5SojaCeJHjDcNaEA3ufS0L5ZdRx3
         MHizL8wIL15/VxqVS2Zihh4EOpTMbRGcAAtbyq8gKehm4t5frka0ElOv6CJA+559cgcE
         ZEBJpp070tS0FkeNj+usc6s1QUalrDUT1mA5AqKQn54Iipy/gocg8W7SbwITBW2t2jEZ
         F1hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964443; x=1797569243; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=ks3gnyvjl6Q+710rDCWNDuWUCLTNfiqKBYud/vHlZNINnMMPJUfKVM9Qs6T6qi+1Xp
         jy6s9cXgiIhOekS1wU1fyvGfgIMlc2r5tUzV2YqyXZJr3zR3+6AW4+ZhIAWFMpJ6DB5g
         ryvVfSLZQQNZTdZvjAphwhhf5KoLG73XSFIqbkq1lSF1/itlYz7KPJKqtBjB/NRqP07P
         /6PYlnRpK3JlmRxsyf2NgvZp10AsTWxsQD1iIMaDskzhV4RFKLlFIUPRRh7k+GfURF4N
         +CPQTgAUnxrBaVjgdTte1meLfSReBA3F/8B1ig62y12M7cX/dDZGzktrucdw9zycayO/
         rg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964443; x=1797569243;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=cDetduz3lh3aH3oW/6mcQlNySR4j1Q8DViwTAogpcjuLynAeD0LaAWGRrz86NfdAJz
         kEsVsmjqe7pa6S5KfxLd+0Oh91OVd80jq2etpEM4d5IUXPXnDs2Sl9n0EyoEQ6Q4ZY/C
         EeFUgJDUkFiVidPMSAD0nHE5uivyQZFguE4ueuOPiJsdFH8/Np3yZc92BMo6qXCponh9
         glprldpQBrkBgO1Wk1pEp6aoQvYv2IvyuPhidY146dwlxAvP1JfkvbdYQeGu8iZlY9P4
         e52kmdLJMmstohLYhrwrkieUa0iG+rj+bWeFwH/O+u1xE8QMx8D76Z4oqwz2Vvwa8q4s
         Xkhg==
X-Forwarded-Encrypted: i=1; AL+hErGVv5q/mwNZWER0PSCeJBvkEc+uWKjI1wwBFAij89SkOBQ5y4Z23WBdF4Pb/sqsPa4fUs3ta9TO+64kNKs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mXSlOK6nX2EHHE9Ooe5kPDIfW8ZLtZlQxNhOlZKk/8bKbM3AA
	B/ywgxEIHHomdo1NhxAWvDr8V1El9IIHFF+w/faZXTY7o5kYJfljpYGZgH8WKREEV6jb0XkFul2
	Ftkk1vQWKNVxAwqpHRLdnH8eOeDpWwD0=
X-Gm-Gg: AZFdTZdMKAkd9g9DA+7QP0azRauaI8+ex5qqdoRaDDcfWVVb1td0Y6m9zIcpv5eEGOx
	bKSu5iJfPnxh2w7rrTqEWXgiMLQtxUsw2NmKVr+6uRqWXtYg3Ky3sEtGkULt+NS9RmTamt2/9f+
	/P08r5kkdxeXWEOsDNgO7UGJ4WxZ4GN7U7g2TQLTsxUpUHk0RJANzJv3CW0Vo3NUaHyA8xZVkvN
	38Bs64kRM3jmBYWsDa/O2MkVtPv0vCQTXXmglRtATpnUeT0KLDn8GBTehsynyLc7T2t2RPvDQ0K
	9TRWXAmcAlybZcC0579R8aHeD3a2weKgZKNNq9lTJYLZLSuaesHUyzlPjaRiD4X3JL0q9Sl40Xz
	3rq4JDgfoFQuB3Ewyh46b/lCI/o5Ynskhlps=
X-Received: by 2002:a17:907:1c9f:b0:c55:90dd:4ab0 with SMTP id
 a640c23a62f3a-c55d0cc2d9emr77363366b.1.1796964443122; Thu, 10 Dec 2026
 20:47:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 20:47:22 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suchen Zhang <suz62063@gmail.com>
Date: Thu, 10 Dec 2026 20:47:22 -0800
X-Gm-Features: Aa3M54oHwENjX58uQnw4eseSwD0OGT-rnVvWkd2KI-bzDCJKDuYYsUkhwTZXFwk
Message-ID: <CA+DUw0x7e99E6G4qF4gM5dPRGNz0Ufm5Pnn+bdSp5nj9qjn6QA@mail.gmail.com>
Subject: [PATCH v2] selftests/exec: report binfmt_script failures via exit status
To: Kees Cook <kees@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
line, but it always exits with status 0. The kselftest runner decides
pass or fail from the exit status, so a failing case is reported as
"ok" for the whole binfmt_script.py test.

The failure counter is also assigned rather than incremented, so the
"# Totals" line reports at most one failure no matter how many cases
fail.

Increment fail_num on every failing case and exit with status 1 when
any case failed.

Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall
result line according to TAP")

Signed-off-by: Suchen Zhang <suz62063@gmail.com>
---
 tools/testing/selftests/exec/binfmt_script.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/exec/binfmt_script.py
b/tools/testing/selftests/exec/binfmt_script.py
index 2c575a2..93e4e8b 100755
--- a/tools/testing/selftests/exec/binfmt_script.py
+++ b/tools/testing/selftests/exec/binfmt_script.py
@@ -86,12 +86,12 @@ def test(name, size, good=True, leading="",
root="./", target="/perl",
         else:
             print("not ok %d - binfmt_script %s succeeded when it
should have failed"
                   % (test_num, name))
-            fail_num = 1
+            fail_num += 1
     else:
         if good:
             print("not ok %d - binfmt_script %s failed when it should
have succeeded (rc:%d)"
                   % (test_num, name, proc.returncode))
-            fail_num = 1
+            fail_num += 1
         else:
             print("ok %d - binfmt_script %s (correctly failed bad exec)"
                   % (test_num, name))
@@ -177,3 +177,5 @@ print("# Totals: pass:%d fail:%d xfail:0 xpass:0
skip:0 error:0" % (pass_num, fa
 if test_num != tests:
     raise ValueError("fewer binfmt_script tests than expected! (ran
%d, expected %d"
                      % (test_num, tests))
+
+raise SystemExit(1 if fail_num else 0)
-- 
2.56.1.windows.2
