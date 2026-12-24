Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109201;
	b=yDEidU+UN8MS45+5pyAZW2PHfKHURP0Wu+YQ5wf8cWmQwzbHdqxppSX5zGBmFC/yhPBf
	 dOu3wFMWaoabU8dWE3h3XOwp6YzwAcLerMa2fbVXSl7b3LNfrnmn/yVFmIsIoe/CT7/JK
	 UdDsRYfAWc1sC2reP5jZ0Or63WRHSn1oSrozn+twrq49PuadaUyPl59qcQJBnkZ0hzyex
	 qpPuUYtcyndMeZsaqt2++237OWi0MqCKP89YUVk/mw6KYCjNbn6grWnwlHdD9P4BBYHLt
	 6Z6oyZjMODWXKsa5hEDokbB++H2lfkdv3hgiI8xQA2Zped+GDppxDa+QgErsTgCkMHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=44r3DDE6NrxsPKux9pLQj+aYq6B2X4qJHruxDNfTwp0=;
	b=xxCy64OvQdg1rkCYUIGaXfABm6HBbC9n9ebotCtqENDQPxt0l81xHpJZro8jKDewt8sH
	 q8QABIQ2VP7Mx7qRFLYRQclwmLArZIX3r3whpbG1TgG+3cB/h0aVUbUNFFu6c7tG2Mg5y
	 ydpH8+5q8p9qVsVb5tDsps1BXMMXE4hUN0dlFM3r8WyVdHa3tWt6EmoYDRLuHIQ9mxl0n
	 RsXyZIF3UXce7ldkPVFIEVF5c2L5XWvM4zqiUphQkLIOn4aOloi0Fks50K+EQX4nA/SId
	 Xc/wHufX6HqrtSe/jYvgyPs+UW5nHq+GnP18JwW0hk8q/FduRqNMbnGPuJcJVJS6RRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPnlB6iN;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPnlB6iN
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso377313eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109200; x=1798714000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44r3DDE6NrxsPKux9pLQj+aYq6B2X4qJHruxDNfTwp0=;
        b=fPnlB6iNfG54wgAmRG0RWrGlQScmPn0Lr9F+0RBsr7CAMUFcLHnWXgEcrhXfEaDrmA
         GbqL30Pd9xcYdhs2J9hTTa1aaXMPGwlNVsajwGebzmmujwwIWolKFmAkqQlIqUTbJ5/W
         rgT1Hjo1QDMiVj7lIAE8NCzqm3JDN59mG+qFKc80/t9lVe0+7NnnIhf0/pZlSIntv8yL
         DadV3EDMiA9Fcx8URTGVCAYjercMpIgZGQMtKslr+S000VQHmLG2uWlq6bNxMSU6T6C9
         RkMDE4KAreHP4rlcAiZKgsaitfrJ/qwU1AFOnIEBpZykW1EKhTwWgrTcMQhWu/sQVypI
         X9sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109200; x=1798714000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44r3DDE6NrxsPKux9pLQj+aYq6B2X4qJHruxDNfTwp0=;
        b=CnarpjLuciN1YTMquBw1h2nT+WwoXzPlC4DYggOT/mz0cHEF366+d2JGeux7ztl07a
         OB0hu2MJZ9oQPrTDuGobhdbcmwEqttYQIc3Yfq0xLX16CsS8vp8AkxQs5EGUwQwd+uRQ
         K3vkjmeWQ/5j7Vt4wXiSaZUpDalGT3k8EVDasmaJl2xE5+V4V8vtFsCoNVTgrmmgng2P
         RIlrRdRtIp6XSqeLf6hz9d5mckL0hfcEt3SSFotpXdax7jHL7ZKTWJFGqSshs2cqMWsY
         9jnHHeqYQ3/JYPW86QdMbAFNYPKznGc0ac4uRZPTKAiFkaFzDK+xtg62jpcUfwZKAbxO
         CJxw==
X-Forwarded-Encrypted: i=1; AL+hErFdicFKe2fT/r/Arg5WyAY8mueZ97qL2h6Xf4ZZOIgwVvZXvGeCoCvsfLMFLpWB1Gp/kmncvftE2ho3DTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHte1B0CmBIrcNH24NfW88KDbbOclalJDCl3nX38HJZBx2kIX3p
	O874U84wi5A1qd7BJRoN/uZl33uRRROH68TC7exe+mgtHZ+3rLIFY0TX
X-Gm-Gg: AZFdTZe+7jXBRh5HmsIC9ofW2qk5ucJXA0+xQDNW/o25QHIfErRb56DR1sT7zwNm9IJ
	dfhxLoT3CYqoO109gY/eijwOgUWzFeP4NA6WDwiHeqsimi983iycVrNVxmIZmsW8sA/kHOCQFla
	gDpuFr7HT1DHi/864Nz5Ek6WC+K3uqJa/1haDdHM1bA1xb2489vAZYMh3I+x4Xu6ztHrF8ot4IT
	i+C1ikw4qVc3CwjURLVGrUqKvCy7ZQ1CrTAegeoqmUGfMk87+bF+INzuHdJxC8ppKKGOq69KFsQ
	DPMhQ+G8VKJ/DJgYrf+9PrVxdHrOnJgJ2TVv8aICc0o6Ry1rUtax92lht5z6bc7UCuIZCUaqC2H
	VFvmVOGVn86+GFjD1GhzCfqNY4kn7z+bPCtY6VFLLucag6FXmo1xpmS+2/lhBB8BLKeDdfuEu7L
	s3vFlGv5OdS341c3t8S3vbQCeKvtF1RU1kLzuJveta1CwExqQw8OAIykaZ/zmcEseTj478Yri5j
	PMg3JfjUBbSTerGoe+OcUM6oSAimgM/FiLHNcTLPQGmwAEKWjtxGT2HQlVnTlLbeMQ832AnpF2C
	WKyW5DTI2wZ1RTdkrg5WS4KWRxImIUjpiWwqsq/xhfNcxQ==
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr6763070eec.29.1798109199895;
        Thu, 24 Dec 2026 02:46:39 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm50601835eec.14.2026.12.24.02.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:46:39 -0800 (PST)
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
Subject: [PATCH v2] kdb: fix NULL dereference in kdb_summary() before bdev_cache_init()
Date: Thu, 24 Dec 2026 18:46:31 +0800
Message-ID: <20261224104633.3159354-1-li.richking@gmail.com>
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
kdb_sysinfo(), and print "Buffers:" as 0 kB before blockdev_superblock
is initialized and "unavailable" afterwards.

Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
v2:
- Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
- v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
- Note: Initial code fix was assisted by Codex; commit message rewritten by author.

 kernel/debug/kdb/kdb_main.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d..8d81eb4da13d 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -18,12 +18,14 @@
 #include <linux/sched/loadavg.h>
 #include <linux/sched/stat.h>
 #include <linux/sched/debug.h>
+#include <linux/fs.h>
 #include <linux/sysrq.h>
 #include <linux/smp.h>
 #include <linux/utsname.h>
 #include <linux/vmalloc.h>
 #include <linux/moduleparam.h>
 #include <linux/mm.h>
+#include <linux/vmstat.h>
 #include <linux/init.h>
 #include <linux/kallsyms.h>
 #include <linux/kgdb.h>
@@ -2371,9 +2373,16 @@ static void kdb_sysinfo(struct sysinfo *val)
 	val->loads[1] = avenrun[1];
 	val->loads[2] = avenrun[2];
 	val->procs = nr_threads-1;
-	si_meminfo(val);
 
-	return;
+	/*
+	 * si_meminfo() reaches nr_blockdev_pages(), which takes
+	 * blockdev_superblock->s_inode_list_lock. That lock may be held by
+	 * a stopped CPU or by the context we interrupted, and the
+	 * superblock is not created until bdev_cache_init(). Read the
+	 * lockless counters that kdb_summary() needs instead.
+	 */
+	val->totalram = totalram_pages();
+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
 }
 
 /*
@@ -2412,9 +2421,19 @@ static int kdb_summary(int argc, const char **argv)
 
 	/* Display in kilobytes */
 #define K(x) ((x) << (PAGE_SHIFT - 10))
-	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
-		   "Buffers:        %8lu kB\n",
-		   K(val.totalram), K(val.freeram), K(val.bufferram));
+	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
+		   K(val.totalram), K(val.freeram));
+
+	/*
+	 * nr_blockdev_pages() takes s_inode_list_lock, which a stopped CPU
+	 * or the interrupted context may hold. Before bdev_cache_init()
+	 * there are no block device pages; afterwards the count cannot be
+	 * sampled without that lock.
+	 */
+	if (IS_ENABLED(CONFIG_BLOCK) && blockdev_superblock)
+		kdb_printf("Buffers:        unavailable\n");
+	else
+		kdb_printf("Buffers:        %8lu kB\n", 0UL);
 	return 0;
 }
 
