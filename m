Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534979;
	b=44+1vXeT247ps+LAbLOvEhZlpkcSemAairDtXSEgrpU2IxKs+ivkIiTY0WOPj1e2g6EG
	 EENsFyHQvIaCT3XfdY2bj3P5rsApxOPCzt1iOiy8JttQYinqCeMWVOjjKl0qrFR1r8Hdd
	 3q+6U/BkYBv0GlW4PXYy7fXM+dVStXGRP0fV8XcIKqzxx+vHyQKoP7iISy6EejjfIqgyQ
	 vkTVXHQngJuGftwzmdaV6izO5Xn8voJCA7wyUYp/Z/r7qS3gtkt811rla+KgcMYGiorh1
	 fMdhAyLHBq/p2iL0YgkiqFBWOHxc828MyVSlIcJZEpdLNndiz1NRfpWgASGLfLYaeug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
	b=lgGNKKgLjhJLsJoaVlIWTY9IyX5gmtrbasxyhwdMXigUwrs/Y62JxhYeVfSLgG2PBJbc
	 tSTFvlgX9HF7uMoFeChQcSktaG0xATPi1Q160WA6MX2s/MMooaYPVcadHl5sfrWbod7Jh
	 NVud5DreKu9PYCSmjmSGGB29rQkhZQSo9ncCwXrJBZf5N4SWOXqdEYQHjZ0hdP6hanFr/
	 XOUNx6S/NrJYh5vpM0ObupQuJKUP18b2zeweACmf13EC35euscxb6R8Mo0rA3DM8BaPcl
	 KECH6FFBHgQFVoI8T8KWK1uvs+l2vJNHv+ITumwdHYbzfMTOBuiVRuh4owRVPdYqpVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiLt7otG;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1BD606A33C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1BD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiLt7otG
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso1082020a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534978; x=1797139778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=qiLt7otG9mY5/OYKrA954SQAiMTsI2cHDKuAACXbhmc4jmk0IKTWKAoMujLWaSd8ql
         b89iIz5JleZWOq1eR3Oqb6idja9Tr+G22jnbI7ieePN8YACEEGeY2Ja5/zmv9VK0wBmc
         bwjEqqnYuS5CBEwuYk/VbTLiZJGSSwmq4TUdXAQLP4Y8oQVdTwSnWyaVw08d5wuSyiGB
         bX2OljC7alE2iXHXZH8JWMfU0ut+E2evm6Vw64kANvVMYtarvsFA9DZbUVws1U/kWO+A
         O4/lqPCIAJrXUakQpZ2PHbQh7AfXUnRMkRUSVJ3x6Dl3Zq1+WjX3xXcdlPXE46jlMqU/
         HGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534978; x=1797139778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=ZeLyGrzBNSatm49ZOOiSa4sg8pm9AELTyXjySJV+tzw7nG+FR5OehBqrzOtBy4AxQ1
         jLGAjSPFCos1zWIuZP8mmOMVqcLhelOXgeB5LYMXyDnSzad9pC7u5/iAJAY7iChi+Qpb
         ZuT9UmGbDU3augGI0XLRU5DJDmUD8Swt4/xLHgyT+Dj0jjUKYPwR77qtyBecY3EEmcuk
         mBy2JRB1zFYRvDHC8Zcgwd7mKvYQTaXox/s6KQVf37aPLCbkC0qf39ybqEwSIpaFq99y
         8NtSmgIRvpK4jWFUTPHuvBAwOmPCAIgteSyUqn8WqdpIrmX6mGnMoagjksmUqUjjPlS5
         rsuA==
X-Forwarded-Encrypted: i=1; AL+hErHISAwjAYxF71mKRno1/jCgr4vQMsmIVIQ+56yj7/heMSShQGQQxpjkqA7t1kzgQVj+xtllF6ABFNdDJFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c17MhwpVzQyZCDXbzvP9kOh6E4qBRLp9duWT7dSQnl7eHjSir
	3V0CrfbB7Q7QfEaCZyQbo0bmGEpKljzS7rUum3TnlZ/DRR1b1pifhFTj
X-Gm-Gg: AZFdTZcOuOgQI7IOloMqAijgX6k/GEcPio6t5shHavwLQzoZHWTs/kQ+sMDz7Q2gW5a
	IvSfdACcV4Rk7prv5eSi8Lbf16at5EubOZVHBFfYBWgqkGhZqdptF8rMoMFEiuLngmwAqm7QEjI
	Hp9sVOvLVpSnmu+ZOoOtgA282f5vjwvVgPcTdUgU+MS5jK4p0FunvuMmY57Wl0qr++xhv5FKNKJ
	+olojg3O5iIsTp1I4JioPRbUUtzCDNdVkCExS6Yb0QbitELOwauqGB7ZC0kkCA1jXjKcEINgKw0
	NUtWLVDP1wAvKw+zjPXqyVtJitjigCwfy3G6jJT9+gsyhsbllOJIyhrV6tEAYPDg4yqauuGndpd
	lKt/YiQBNa8k9Z9MRM5K3mpapbdwZm6g2tjniEZEdKgC9KhM8TDJ9XEEot+tgRU5plV1Lbwggkl
	g/w5gWLgspVI4Ehz9K7JvNKaRiJg/52XdezokqTcAdl3ZAgf5vquVb5cyW9G78Kt8SUzObVLKWc
	/a9IZ6oMQzkO1bXF+9Elx0/HdE20qFKxl2f3U6nXHNyfvkR8q3cwKa97DVp6Hz65vWe2VxNtwpP
	YR3QcGnLR7N+56GqftFwVKMMl0uoABeci2CQ+tTlNV2ILCrGqA==
X-Received: by 2002:a05:6a21:7e89:b0:3eb:a7ca:4d78 with SMTP id adf61e73a8af0-4155eaf5380mr5980679637.8.1796534978434;
        Sat, 05 Dec 2026 21:29:38 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm3347478a12.15.2026.12.05.21.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:29:37 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Sun,  6 Dec 2026 13:29:25 +0800
Message-ID: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org> <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com> <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > How about __local64_add() / __local64_sub()?
>
> Makes sense to me, thanks!
>
> > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
>
> I don't think so if there are cross-CPU reads. get_cpu_ptr()
> only disables preemption on the local CPU and doesn't prevent
> other CPUs from concurrently reading the counter. A remote
> CPU could still observe a torn 64-bit value on a 32-bit
> architecture.

Agreed.  How about the below?  It reads the counters under
u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
64-bit u64_stats_sync is empty.

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..820e693f0593 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_add(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,19 +117,26 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
 static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 {
 	struct zram_pcpu_stats *stats;
-	s64 sum = 0;
+	unsigned int start;
+	s64 sum = 0, v;
 	int cpu;
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		do {
+			start = u64_stats_fetch_begin(&stats->syncp);
+			v = local64_read(&stats->stat[item]);
+		} while (u64_stats_fetch_retry(&stats->syncp, start));
+		sum += v;
 	}
 
 	return sum < 0 ? 0 : sum;
@@ -2914,8 +2923,8 @@ static void zram_reset_device(struct zram *zram)
 	zram_destroy_comps(zram);
 	memset(&zram->stats, 0, sizeof(zram->stats));
 	for_each_possible_cpu(cpu)
-		memset(per_cpu_ptr(zram->pcpu_stats, cpu), 0,
-		       sizeof(struct zram_pcpu_stats));
+		memset(per_cpu_ptr(zram->pcpu_stats, cpu)->stat, 0,
+		       sizeof_field(struct zram_pcpu_stats, stat));
 	reset_bdev(zram);
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_limit_enable = false;
@@ -3128,7 +3137,7 @@ static int zram_add(void)
 						  BLK_FEAT_SYNCHRONOUS,
 	};
 	struct zram *zram;
-	int ret, device_id;
+	int ret, device_id, cpu;
 
 	zram = kzalloc_obj(struct zram);
 	if (!zram)
@@ -3139,6 +3148,8 @@ static int zram_add(void)
 		ret = -ENOMEM;
 		goto out_free_dev;
 	}
+	for_each_possible_cpu(cpu)
+		u64_stats_init(&per_cpu_ptr(zram->pcpu_stats, cpu)->syncp);
 
 	ret = idr_alloc(&zram_index_idr, zram, 0, 0, GFP_KERNEL);
 	if (ret < 0)
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..311cea397f6b 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -18,6 +18,7 @@
 #include <asm/byteorder.h>
 #include <asm/local64.h>
 #include <linux/rwsem.h>
+#include <linux/u64_stats_sync.h>
 #include <linux/zsmalloc.h>
 
 #include "zcomp.h"
@@ -111,6 +112,7 @@ enum zram_pcpu_stat {
 
 struct zram_pcpu_stats {
 	local64_t stat[NR_ZRAM_PCPU_STATS];
+	struct u64_stats_sync syncp;
 };
 
 struct zram_stats {
