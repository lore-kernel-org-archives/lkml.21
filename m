Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262329;
	b=xSbBX/hxQdFUJxIOTRP3LzP/hrxh2oSgRyK6QSCXbcB7/1uRllf1LuyLA4x5bgfoJmm5
	 SQgPCi77zcKuj84csethI3J0Zp6BPO3sMbmHEIhnzLR0ng2gYiovVFD4Kcebutz0ECKl9
	 f5ZGYdL7BQ7dbcz1lIUrBDv5GPXVbFWXE6kWzR7F+YjAYu6j7X8ApzM/lRB2let/GcpC1
	 pCMlDa29p2XGAsmrjEAJgpgOrkYToz1P9lbuWNdvrT8TumxV1WEZWf1roXQIdt+ltCzUC
	 Eraps+yOe7wllkFSTAxbo325cmQyt5RBiANDovMQG2uReKc1txblAnxNXYVcH2oKVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+1l3x8rprkMijSoGM6O8Orl3TEe6+/KOsyX8xICjVs=;
	b=rqJmQmXKOfFwN67VU+/fl0CmjYKCky9z20EcE1CGdHEJMy6Rvld6/HEoYVz/JfIYAqEc
	 QbrU1aOCXVUM1Rs8M0GIJoXoOP+NhMRenDI89lD/CYiMZzeNGG1iKb9oxWjsZtdWKo9vc
	 DGRgYl/VT8xqo3Brb3R46IHqxCbmdKvCsC5CCCjo9YifM0wt5+VOpGe3rjwfuSgVTJjsZ
	 RuP0t26YttMv3y9NeNvgMpr9EU5aa6XqC9Bvh9al0uthMjWNv89nT9u1dUGgznMZcIcAa
	 srpYENNFlz3es7IbkC4fGkL1nVA0qw1N/A9j3Vj+ZnCSkaiRSu2lzkLSXfePYk5+MUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VeRJuVTR;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE7C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VeRJuVTR
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso3075728eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262328; x=1798867128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+1l3x8rprkMijSoGM6O8Orl3TEe6+/KOsyX8xICjVs=;
        b=VeRJuVTRTt2O8p/t2372AqTwTofrwwE4HSvPKfjI3NrwTzsD4ywv6k3LN7MdF9yO3Z
         26dTUWIbo0KeXJI1vMutttrQdnDRoU2NPEeEuBF33gC2KthLWkt5cbS8QmY4mEP/TyCk
         Y7C6ix5JGWaCCFBfLu78ihi9px5tP05CYj42z2U8cpIEbvHUWLmQRTH/mGMCkGl1OOWQ
         kyaV6oikyVepzUZ0nMRZgTAu1nQYHfNh9eB8bOfsz3sEwr8YHCqZNLrRFwC3z+g3zzeJ
         xI+XmMejQNNcnoGMqCXJFhZ6Igp7F7/G52uNe4Y9yZebVEiut3G1pD6Y/JFzQ9DzNxnq
         LSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262328; x=1798867128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+1l3x8rprkMijSoGM6O8Orl3TEe6+/KOsyX8xICjVs=;
        b=P+RvK+FVkww4Jl2f67dyXvrdIbB73j05Iy7YemZ7f+HqpBhRKbJKOvHcjTjEvV7aEH
         puNy61Iuq4r5xIgWyT6DtVA46Bv4di5/fufw+S1CU1lG3PboeXx7nSU4UHM72M8z6SES
         ZKeva8bKj/88uP+AbqSqHFwVRbV1z2LBOAYGQrggbWxvSfF7ktLYOYXYNIceVzBiI1Gd
         0tjEnyT/FadGoB7hNbsL7ppQOooIpyeMatvzEsp+aRWvrSLXqgMyYbJhqlpn1tj4tbcz
         BE5VJxciFkyv0sQxX47/x4B/N1RicsEJm9C2Ue2navpRXZVEt6O4c9oU91sin23qGdSj
         VsCg==
X-Forwarded-Encrypted: i=1; AL+hErEgawlkDemzjz8yc6PYjkhBUpwE73xlFZMLTGoqJiB7gqm5y5PB7Oica3Zq7u5ODeJI6xAUHmCGLDieYNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSAMl532ontoqamt8IS5ANFY4Qy0p5r8tjW+N5jH8eRd+2tGP
	xeQSkLSC9k8duGgsszd5aCPnJ00ZKYw67JkhRJqukTMJu4I5BYKiLw2I
X-Gm-Gg: AZFdTZePGsF89Bo1xtOyg37SkLV34aHU9sDpNiby1rwkW2TZDD672tgBvQ9Rnub69WR
	eml9GD6qCevXyFrpLT0ejDa+XiygawJSMbYCwIBlKPLYpFYRgm/Lr4lP2NcapgRw8D1HBYohOzw
	TBZS6qoiFEz5AuByCYoPiefITzLkjpTBFdPiopFrknvhMuyzJEIZlygX5xA+COfKl33BlRUIGxT
	ZPx0BkdORB/jgpfGW/OaGXJbA1ek6i42k5q2+8kucHoYjxiIAol91z5jcbneg1dRd2Eo6iEJJAH
	Zd1KFoidn5gOTJoZXxB5SCFvGbc8wbU2wDsAtCfbGZbQvBFRan6dy7wzG6YoBAkvQOqfZsEv1xG
	Jm+SpUcsc6T+VSm9uv6fb1HXjkwfEwRDepwZ7P86j6AmLlZsG7C8DpUpeZFzzExSRvr8y1dUgqz
	76N65INvseqJu93tXPlNraKLopOZk0I/fnFX4HgOkI/FDiDgRZ8uOvXPJjhlRSGCNx/id7Aq6b3
	T0t2misEXSMQm8oy8jjzuqPR1auoBE9pcD3Vp8t8l0DgCIWINDe2hPoArvD44qrivntNeJNYkaB
	1SygML/ZU2lyQ+2FdkkGT20dq/3ZgYkden2GauSp8worWg==
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr20071547eec.8.1798262328005;
        Fri, 25 Dec 2026 21:18:48 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm1793774eec.17.2026.12.25.21.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:18:47 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3] kdb: fix NULL dereference in kdb_summary() before bdev_cache_init()
Date: Sat, 26 Dec 2026 13:18:36 +0800
Message-ID: <20261226051836.194855-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Running the kdb "summary" command at an early kgdbwait prompt crashes
with a NULL pointer dereference in nr_blockdev_pages(), because
kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
blockdev_superblock.

Calling nr_blockdev_pages() from kdb is also unsafe later on since a
stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
kdb_sysinfo(), and report "Buffers:" as "unavailable" unconditionally.

Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
v3:
- Print "Buffers: unavailable" unconditionally and drop <linux/fs.h> and
  the blockdev_superblock check (Bradley Morgan).
- v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com

v2:
- Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
- v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com

 kernel/debug/kdb/kdb_main.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d..4ea0e835cc63 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -24,6 +24,7 @@
 #include <linux/vmalloc.h>
 #include <linux/moduleparam.h>
 #include <linux/mm.h>
+#include <linux/vmstat.h>
 #include <linux/init.h>
 #include <linux/kallsyms.h>
 #include <linux/kgdb.h>
@@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
 	val->loads[1] = avenrun[1];
 	val->loads[2] = avenrun[2];
 	val->procs = nr_threads-1;
-	si_meminfo(val);
-
-	return;
+	/*
+	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
+	 * blockdev_superblock before bdev_cache_init() and takes
+	 * s_inode_list_lock, which a stopped CPU may already hold.
+	 */
+	val->totalram = totalram_pages();
+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
 }
 
 /*
@@ -2413,8 +2418,8 @@ static int kdb_summary(int argc, const char **argv)
 	/* Display in kilobytes */
 #define K(x) ((x) << (PAGE_SHIFT - 10))
 	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
-		   "Buffers:        %8lu kB\n",
-		   K(val.totalram), K(val.freeram), K(val.bufferram));
+		   "Buffers:        unavailable\n",
+		   K(val.totalram), K(val.freeram));
 	return 0;
 }
 
-- 
2.43.0

