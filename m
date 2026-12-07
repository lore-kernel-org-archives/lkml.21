Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644758;
	b=2d+JvrirlFaOZ5TAyoUZg8hsC+0XemY++mWXP9cbY7wbPtEr8/BtD7PcnV90iUDWMVl2
	 lv4Qyd1f0Xfra628K94FFUpm8HBMYtSvdieKwNvUNlhKchmjlptyveb2xU9NtqlYFrIYw
	 NfzQksOs+Zd+nQibIQuDpjzGZAXgml2Isiwmv82eqzTwLdHBoKR2bIO2nuzEyClW68VfN
	 qxDYqhtisHcS84tTwaAaxx6SI0pOe/G8utnxc4O7iGiTGHyQ/JpZUGpBzWhsRi0w3cL2y
	 LLlqgRGk5Hlw2MJSEpfoD0nAipgzGkmNxG5Tct4aqq6+sLZhHhXN1KBOvrU43zo1iKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
	b=DdbFaGvfyn/H0iCoRLyN6H6GLxKxEtj65f5UD9iG8OpZ2uvfMNDJTK1KoBXuCxfC6Igc
	 coNSBPB/mvvX9RGmk72e7QP4zGIRnWDVxNir9ziJOfuNfIs+rN7ROQ9tRzAVT6jlF9lCP
	 kft4etPydsI17IMeW8bX6Arwe/Gg+ea9sTL5XYEWYMTgeOSlCmt2+EA5kbe2bpJyFiBVY
	 UZVjWaCVYrXuM6YwMtsk3Fkj9QzgzfTY2NKwDo3zgZGtYR6L/FneQ803IUDEljP8eLK3T
	 Q//jUAkV2wSpGiwh3naZ1gkAponAZipgIadRzG7EirAOxLkU+PRItWE1O54TlQffvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PEbLUzbh;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F4C606AF3C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F4C606AF3C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PEbLUzbh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso4958071eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644756; x=1797249556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=PEbLUzbhhgzo2R2AXGiFuIX/MsyVF/dbDGGZPMnhUEKpWx4q3xzYQGupolum4Dytbn
         qfgARAPK/0bJRc27Sv6b1HNeZvrPY1gn9XHReXA/8e5PT98o8g5s06itWErnPTlsemZi
         W7VoAG1g3SKNs+cz70LEbjnNZq+nRMXNBSsx8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644756; x=1797249556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfR5/hP85/iZk7gJENFv0GFY0keP8LlGnBeFlfPTyIE=;
        b=SNnKyhM/xxC9iwzhj+rVJgS3tQzlN5nCnQ3JXzQGpWmucuKoot0C/QUogekF0g4zkP
         Z5LC9pslhKqAjmSDbZ1HNVCN6JXSwxvkzd5tyu3LDk0mSN9eX4VUNN7TSSJfxHlMfEGd
         1A394/Y9HAnqlc1jMHTttdQDQ+JKBzFnAFHkknhjqzR5M2vzdSxP156SRrc9lme2NoDQ
         TEBZGOoO1MBygYJisOFlwnzgpbjEYyXHGensD1H/K4WEI9+0Uy1OYnbnvSlcy/8G/McY
         lGG7jxa2lW7nH5k1OH/pBQfMsxw81kymzJog0cUQxdc4Rw4nwDlj2mniWUftuoayitM6
         DavQ==
X-Forwarded-Encrypted: i=1; AL+hErGHGlu7cJGBc9d8pkVyID2cs+XqAbrW4cNFwG6hD8WZXY6ze70ReTf4U6WA4tEhR46nvncmQQq5lyhuXZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx5mYOvL7PaamS+1MIqKscyw1ZHPd/B2X6zHY3jOf1jpvk9buR
	/w5FTt2DBo+eAAxB2NqgLXvfd6V5RVUa35T1HWVRRYd0nBpsxS3icovUqEHo2zjIbw==
X-Gm-Gg: AZFdTZeI1Rj0fCqGJZWBeTagNHW5lteyD9beqsYnbVVAuM5Jz42nDXets4BXB/JhasN
	5RljSR6/gBnQ53FQkD6HhJFgYHMghMEA27zazBSsjAfu2UG+Xz0aRXTP/vzRUtNg5QJHtpKmfQE
	VyDsgd/dIjXR4+tNJSZkQKUX+nCnxxltXHhO9qOHVyNgKItqsR08lw7TjMSdtzXMMMZD1G79Pda
	2OMfNnShCkfNP/LZ+4sLfhasB85NcG2fPFDIPEq2sfa2UQyDfPkD4T4fZhsu9kXpp5d+q383a15
	L2kNANbdtdn0PgfLJHMvfDwXMQnKWtfL3R5qjyn0dYfH+yqxVX39rn2/vDGKR7IS9DUulqU4CJS
	74S0YGfrv3CPeG/RuIeM3ICX7Yml3K5uGYSYuenOKrKlAvwM2GIK7O8iSuGCXBcRHSn8VTTYsIp
	PnZu3Ot5vZhQmhAw+vf7iCDAjdESqynCpqJhcqFjB6mXgrIsNmiULYPF0Kr91K5dz6rh+NTVgBc
	iuu0Ai6FZXa31KCZsasBBgYhZFIjR91//wdG7TsjMmcsrVAT2e3PqeWDsx1S/Pyg0Kg/B9F0shZ
	5aAa4y5ZQUHJsJK+d3hmJjiq6TUmYHbMv2gOYFLCFUis0ruik5lKnIbW1r+J8JCBfBQzb3VuqjG
	cXl3WjoitvjcLnL68/w==
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr10347477eec.10.1796644756406;
        Mon, 07 Dec 2026 03:59:16 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:16 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 4/5] zram: add compact_threshold sysfs attribute
Date: Mon,  7 Dec 2026 20:58:41 +0900
Message-ID: <20261207115852.49249-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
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

Add a per-device sysfs attribute, compact_threshold, to configure
zsmalloc's deferred compaction threshold percentage at runtime.  Also
disable deferred compaction in zram_meta_free() before bulk-freeing
slots so background compaction does not run during device teardown.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 Documentation/ABI/testing/sysfs-block-zram  |  9 +++++
 Documentation/admin-guide/blockdev/zram.rst |  2 ++
 drivers/block/zram/zram_drv.c               | 39 +++++++++++++++++++++
 drivers/block/zram/zram_drv.h               |  1 +
 4 files changed, 51 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..9b3041d71407 100644
--- a/Documentation/ABI/testing/sysfs-block-zram
+++ b/Documentation/ABI/testing/sysfs-block-zram
@@ -57,6 +57,15 @@ Description:
 		allocator zrm uses. The allocator moves some objects so that
 		it could free fragment space.
 
+What:		/sys/block/zram<id>/compact_threshold
+Date:		December 2026
+Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
+Description:
+		The compact_threshold file is read-write and specifies the
+		zsmalloc pool fragmentation percentage threshold for deferred
+		background compaction. Valid values are 0..99, where 0 disables
+		deferred compaction. Default is 5. Can be changed at runtime.
+
 What:		/sys/block/zram<id>/io_stat
 Date:		August 2015
 Contact:	Sergey Senozhatsky <sergey.senozhatsky@gmail.com>
diff --git a/Documentation/admin-guide/blockdev/zram.rst b/Documentation/admin-guide/blockdev/zram.rst
index db256c53b127..0c18b7fd144a 100644
--- a/Documentation/admin-guide/blockdev/zram.rst
+++ b/Documentation/admin-guide/blockdev/zram.rst
@@ -254,6 +254,8 @@ compressed_writeback	RW	show and set compressed writeback feature
 comp_algorithm    	RW	show and change the compression algorithm
 algorithm_params	WO	setup compression algorithm parameters
 compact           	WO	trigger memory compaction
+compact_threshold	RW	show and set fragmentation threshold (%) for
+				deferred background compaction
 debug_stat        	RO	this file is used for zram debugging purposes
 backing_dev	  	RW	set up backend storage for zram to write out
 idle		  	WO	mark allocated slot as idle
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..87398c6bba90 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,37 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
 	return len;
 }
 
+static ssize_t compact_threshold_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	guard(rwsem_read)(&zram->dev_lock);
+	val = zram->compact_threshold;
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t compact_threshold_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t len)
+{
+	struct zram *zram = dev_to_zram(dev);
+	u32 val;
+
+	if (kstrtou32(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram))
+		zs_set_compact_threshold(zram->mem_pool, val);
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2046,6 +2077,9 @@ static void zram_meta_free(struct zram *zram, u64 disksize)
 	if (!zram->table)
 		return;
 
+	/* Stop deferred compaction before bulk-freeing all slots */
+	zs_set_compact_threshold(zram->mem_pool, 0);
+
 	/* Free all pages that are still in this zram device */
 	for (index = 0; index < num_pages; index++)
 		slot_free(zram, index);
@@ -2071,6 +2105,7 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold);
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2907,6 +2942,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3086,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3114,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3193,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index bcf4280940a9..3abb1fb1cad8 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -144,6 +144,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	u32 compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
-- 
2.56.1.987.g2ec0ab4260-goog

