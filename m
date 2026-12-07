Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639588;
	b=NImQJa4tmtGWVWt4z0jBNM28xc9E+auVlSXd9CjBt8ul+j+e2KhYj6A6WF92I/nMmjCr
	 0rWd0TPXcfjCI8hgXNzqMt9EUDQY0qe95ZW5iQPLznk/mfYxYlzpU5ZQJZQDkAS1BdQ9F
	 1OagM3J6kinNF7VF1YIG6TLHI04X7Os6h32wuhdY+7phAtY5+ZUSa/yLtpS/BfVCtKzvS
	 TZ8fabgrpFofQJtfGRMmS+7tWgNaPVvHcmvFt5wrGDSCTMvXkw4w5NqUYsQINVJs9w1Me
	 RVmbbcO1cfToDi89T8WZlQzTieeANt4BW4Nb1HM6pyjwwm+wjU5q2DRad0A/M0/bDvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
	b=wv0u4ITT4nMjccvrYMeQHJUAcUqQrWPa2+91vQ+4AKHKbnefqutoRZ1wMzgvLu84jzLP
	 eKV32UI/MBxDsXlF0Ww6SWV5BmIKlNoAikuloWdhyb6VQnkghQ6X4R+7ccUW+x9qe3uBf
	 l+gGM3Qb5KA9BewJRZCrCIqp41R/cD4sVqx2iVwn6t2V3IbBf1U67L32dKS72ZXz/TJgy
	 qbMBdwvxIypj+gf4YDi+T8CJa07Hufu1JzwjBNns5KfJYEz7x8EaRNom+9ap0t7zGr2bv
	 v3gSx7qpbBTIgGiOtDnH1q9woaGqO4ZybXUEzzO9gh3qrbtjgPaGl6nfWMp4cKRpuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJjwqZl;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF84D606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF84D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJjwqZl
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2528991f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639586; x=1797244386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=ULJjwqZlrR8GheiTIkLhyY87BnwXpgsLJeJB0X7DLqWW9OJJs0knfpaKwY7NPG2A84
         /4dr2l/LfCVl0+oCId9ubrl6VTpfeXy+TDrUs/Yk1RdiZqahJ6ICjDv4uEWFc58ErqG1
         eNnwFze3QH6bm+TuUGNlY6gaHWjW7H21sxOFFmqUFm3zoGArLM71lir3rt7mjW8Kyq8o
         f2Xx7yMBSutudcTJazwhZORBc9Y2g33I1X9VqWEdrnQ/Y4s+SV9eyakWK4AIs7+IBcW/
         j5rznJ7VMhluGyX/Q8a4e3MIsudx+vWUOaT67Iv9Qu52+l0T9JOtDcdpQ06ZM6C88VhG
         ZIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639586; x=1797244386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=ecJ1kUXGG5c8TrwAp3+jl5dRy3WryUsmSYhO6gmP7YPlkNPrTgr7CgEtANBgRbofU5
         QrdRgFiw7ueCjGqEb11RLXhuA8ZZfveHYWnrxkdGxH8APWwILZIelf5ozR7ufkhZC8fa
         fr2Zn0/EOOJCluyRxUXiwSi/xOI00ZY4cOjFsFI8Pin6XApYzzzzjgGWh2JOfGqQxxFa
         ekBW/EAUK8zJQmbMmAlhIfk2pb1OXdwZuOHk5i3jsfmYiY4LirXPw086ex4f1Id3PXb7
         uUVtoWJ9z405vJ1GLgXIcOVUaZyZZaykFDWdWUvsSm+yXOu1ocOyZOft8kfMKLsR3s3q
         Z2Cw==
X-Forwarded-Encrypted: i=1; AL+hErEmgUL4dCU1JOnN885XHbyqbZxFErryS4BXdEl7kcPX06AvxkL64bEIVZGtJyZlq0Ozz1pkHVSX5zVdx+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kWPzeQOnllyYogvTVvh69AlnnBxe4gVMugx+5sGY9dUUtrben
	bAVLFFO38jsox3P0cB9r/O4+Yho0BXNlp67Vla1mjvICABMXYJPna0tLRz9nGU74
X-Gm-Gg: AZFdTZeOECX7tVeMSVOZywSfERTxOd5rEzLm0zysXc+90znQhsGeC9BCBhPJp9NDuyy
	GcOFKlTtIzz6UL7Vxz1nGrrzw1FAyFutAD5hgh4FYjO01L8TwxkCbeDoLk9bmQ22M9uLAykq2XO
	JzRrABoPRD+eI3Q0Dnqysv9FmfPs+kwxqXwUQ/Jig4ZloRUtlLEhXNv+0uhdASzYRn6FF60t1Jw
	fYZEyiCo1+KvcuYKeHs2g7jm7TlDj3umhOKhF0piD9sIztMBRP0WE2yG/sFYsgSRsBxvrL+2AZ3
	eYIb/cNcgrK+PD1Rcz3mrAxSZkhiFN5c0RQBYSnfQ306Z+YNTaC+/bDIpLflgyfEy/vkrMhiB+y
	wRvZj4dtXohn7OJlckNcjEQGaT2riOfrFonGvSwWSta4Qpk2CWIoS5ROywK/2QzPsFA7U8J83Pv
	HKxdKcZjByqhFAMEjCitIqFyT8RPwkAcont5s80zEjQMMqrTNgA0aJdu2GgdSphtNnhG+h9lf3N
	lzIgXDnMa1+3UCssIrtEXpsJFBtVh6ZDhP20ytNoaqfC733MipZ4ofAL93ADmAw9RI1nGPD9yif
	8uJMmu7eC3XXZ7b2AkxhBi1LOVY+FV13vTznU5ka6Kl1v08SFIrjVzLeAHGRLwTSdTNKkcu1pfx
	UypwQFvMuKEyR6m6ApQ8oHGPlHL3QEzF5IbODvF8itrGWdBqbTnA1jPfyKyqtSVL4Exp3vtI0jv
	vETBZgPSYee7nwIX+t+L1cC/Vs+LTs9Kkb4L471C74KTlKEtOS+EQKBxjXqYuq9HDoBGUmIJf9V
	YXptys6+MSZBvLI9g==
X-Received: by 2002:a05:600c:310f:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bbeb6caa00mr209217735e9.2.1796639586052;
        Mon, 07 Dec 2026 02:33:06 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:05 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/bootconfig: Report stdout write failures
Date: Mon,  7 Dec 2026 11:32:48 +0100
Message-ID: <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The display modes can return success even when their standard output
cannot be written. A small valid configuration sent to /dev/full shows
the same false success with compact output, -l and -C. Scripts can then
treat incomplete output as a usable result.

Flush stdout before returning success from the display path and account
for errors reported by the stream earlier. Leave successful output
unchanged. Add regressions for all three display modes.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 10 ++++++++--
 tools/bootconfig/test-bootconfig.sh | 13 +++++++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index c85e58fcb6b0b7..1a0ac55ba3eaca 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -560,7 +560,7 @@ int main(int argc, char **argv)
 	char *apply = NULL;
 	bool render_cmdline = false;
 	bool delete = false, list = false;
-	int opt;
+	int opt, ret;
 
 	while ((opt = getopt(argc, argv, "hda:lC")) != -1) {
 		switch (opt) {
@@ -599,5 +599,11 @@ int main(int argc, char **argv)
 	else if (delete)
 		return delete_xbc(path);
 
-	return show_xbc(path, list, render_cmdline);
+	ret = show_xbc(path, list, render_cmdline);
+	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
+		pr_err("Failed to write bootconfig output.\n");
+		return -EIO;
+	}
+
+	return ret;
 }
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index a93a40d11d278f..05d88b20a251fc 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -280,6 +280,19 @@ for i in samples/good-* ; do
 done
 
 
+bootconfig_to_full() {
+  "$BOOTCONF" "$@" > /dev/full
+}
+
+if [ -c /dev/full ]; then
+  echo "Report errors writing bootconfig output"
+  printf "%s\n" "kernel.bootconfig_output_test = on" > "$TEMPCONF"
+  xfail bootconfig_to_full "$TEMPCONF"
+  xfail bootconfig_to_full -l "$TEMPCONF"
+  xfail bootconfig_to_full -C "$TEMPCONF"
+fi
+
+
 echo
 echo "=== Summary ==="
 echo "# of Passed: $(expr $NO - $NG - 1)"
-- 
2.53.0

