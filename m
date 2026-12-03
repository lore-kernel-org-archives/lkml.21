Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292872;
	b=5BCRMJsnKkoKYQBEE7K188O3aQlIHnN/DPyTMaqwdmlzkVWLX7evBNAi1t5v9Sp+X6Wb
	 PJ0mnJKHLk/cacLLkWVzKhCDkxCuzi3/rjhGl4WXjMzQlEC5wmjk9ain2W03lCEpR1QEB
	 uTFLgTvF8QwTA9qV1uKz7ufZz9E15qU5eEL6caBRfkiXK+mYqzaLEWhw3pjQ1tcMjsHXA
	 GpDzV5rJttkjRtPyQIqf3qJXeqjmkOjtWfUNMFCA9lCjy43vsPHWMUO5tHe3oRDmq76zW
	 ArlS1eA/AXapp38bw6RiBhCrEaqBnLL5ttYB+Sm1E6GaKHo2peW6iMbGwra+PbbEogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
	b=UgtBmRlE1Y740jnOMYsrWh+3VRBVWNcPwQjEYdZR6OR6802ga14U7Rq8MU7Tar+AbzdA
	 P+zeDRw3LysOVUSMDMoh8+fIZgMjwaQCrpo7faETH4sbMceIGDJ7tIC76N3NAh0EmeuX5
	 kJfs/WP+tuHivKtZNV8HFWWel+ADHWieThxkLoiRJiBPm64qsBjc373ZWre4mjSA/Yqfr
	 YOznr+OPgnB8//n1KVXM6UAV81yl6UFi+mOI/X5n6t/13IdG7rtcmN4Y8eL1JsJTzTNMr
	 7r4p6/6D5466b93xJd+GZlA++06C6Z89ZCUpj6SLgM7drGb2U2YvjW+TyXVuntvGzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eww2kZ+i;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CF0606A699
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CF0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eww2kZ+i
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11457275eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292871; x=1796897671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
        b=eww2kZ+ijCol8/d+4YoKiJLc3E/2XKSQ9r8wCkE/9IQDWP6R8J2qQ1885XiQKJX2pB
         tAPGeZAD6StpcPfIMTuiUdkKz6J2F6zy8oPXx23ifnwK1RxFgV7ite73okQ6Ul0nnjU0
         cSsD9A7/wRiKvtDlaKf4S6C9/7ukLjFIqdWvY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292871; x=1796897671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AM6mD56b8+clA+AOmq3E1SVFB+KBdL7g3+DeoLkCGQA=;
        b=aTkw/Xs8pI9JLVOvBcxOGWuwd0F+0Kg4+pDpVca6EtEEHEbKz+zW1IwHmzpZ5yzB5M
         znLm2CCw2QSUo2I6LH9l6G6T7wPne3oyC0vkjJC3GhgoQUpK0L3/7wgeBYoQ/caNApun
         Ez40AGL5PCaAAfKexSpzaLP0x33Z+yeBfyMMc4SHrzIcdq5GWcIvJlWFq+fjX+WYUjSe
         yIQqNAjMW1U4FE3QFBivUabw3DvH1TZMZ3lgydytYVyaCUAA5/bbpPWX8y2mkNwkcLs+
         DmXE3ZlXFY0TXxGniX91WEojM8sjHGZaOHBVGV80t02pdFGTBC0RYeIl0C7sMWIIr25M
         ny6A==
X-Forwarded-Encrypted: i=1; AL+hErHFrW0xpobke464yJaG21Cv73YHDVd+mRYhATZeOP79ekiR5GpwESlMiA8CGxsY66keTSFNZxSdAX7Jxps=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pqxn1JLRxbFH0AV5FRBmGvjyZG9T56ae0KyZBjR1+u2DMEvD9
	5Qp7SPCERzsjXDhviqt9pGuBfZ3hkj3OdQZaA/S53vBI+NUSxALe+agQtkCQITgSrw==
X-Gm-Gg: AZFdTZfZS13dJf3d27QE3NjEt32bLwgql2MskO0aUN58ooUkOrBE8tow2MjIDiLKsXL
	WxhPJJNUpfVV174yW95u5r+RdEug0JxzD2+N1PiH/yghE4lBf6PigG3Lz1Tl9k47patS9/R+swy
	Uf30cWnMA0klQhC192a0TqibaMmd5PQLhUMmjTvbHhsi6qzzrmrwyIQp26+gKm6AAIwbtBrB+1/
	u6BMqUZH4vj9IDzsg+z0BwMNJ6YiwpxHrwRxQs2z7fI9ULBxrsTS7spplIzOaDgwaUDp79askeB
	4gO5lS9eseTJ0MWcxoSm/QB9XdEEXiQd0OLHsqLtWZxQcJCOaQs20/wUwTb6zc0nod1sF61nyZQ
	LADbfF8XJ30KC5HOxAg454Ec5/UO6zalWJBQ746ovUiEsfCjLzYqvE1K4S5BGSaPAID/mV31KR8
	EjKtjrI9buC4hMvXEbQOfASCn2hHsNR2c55j1qnuWZ6hzlj5W3eXMSbul9mlVbzMfo7FCiUZuk3
	dMgPw91O2V50bAzacIPTAujqog2KgMs//lsuVSAUTSKATOQkU8Qk/bW41vehsFRQ0ex2AVnvySv
	W/rDPqW5smiLtu9Om3E3c7O0VY9aqGI8GKdEoiYRVFesWhaGpfbXTgtSkN+dBltjaWUtdLDyZVa
	nNqKYamznOUF1TepDOA==
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr38096398eec.14.1796292870730;
        Thu, 03 Dec 2026 02:14:30 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:30 -0800 (PST)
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
Subject: [RFC PATCH 4/4] zram: add compact_threshold sysfs attribute
Date: Thu,  3 Dec 2026 19:13:37 +0900
Message-ID: <20261203101411.3609533-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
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
zsmalloc's deferred compaction threshold percentage at runtime.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 Documentation/ABI/testing/sysfs-block-zram  |  9 +++++
 Documentation/admin-guide/blockdev/zram.rst |  2 +
 drivers/block/zram/zram_drv.c               | 45 +++++++++++++++++++++
 drivers/block/zram/zram_drv.h               |  1 +
 4 files changed, 57 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/ABI/testing/sysfs-block-zram
index 1ea9018a627f..84a924f4e8d2 100644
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
+		background compaction. Default is ZS_DEFAULT_COMPACT_THRESHOLD;
+		"0" disables deferred compaction. Can be changed at runtime.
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
index 36873b655d66..058aa089a18d 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1962,6 +1962,41 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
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
+	int ret;
+
+	if (kstrtouint(buf, 10, &val) || val >= 100)
+		return -EINVAL;
+
+	guard(rwsem_write)(&zram->dev_lock);
+	if (init_done(zram)) {
+		ret = zs_set_compact_threshold(zram->mem_pool, val);
+		if (ret)
+			return ret;
+	}
+	zram->compact_threshold = val;
+
+	return len;
+}
+
 static ssize_t io_stat_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -2062,6 +2097,12 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		zram->table = NULL;
 		return false;
 	}
+	if (zs_set_compact_threshold(zram->mem_pool, zram->compact_threshold)) {
+		zs_destroy_pool(zram->mem_pool);
+		vfree(zram->table);
+		zram->table = NULL;
+		return false;
+	}
 
 	if (!huge_class_size)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
@@ -2898,6 +2939,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3038,6 +3080,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3065,6 +3108,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3140,6 +3184,7 @@ static int zram_add(void)
 	device_id = ret;
 
 	init_rwsem(&zram->dev_lock);
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_batch_size = 32;
 	zram->compressed_wb = false;
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index a3fa6e3d007f..86a959f594ae 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -143,6 +143,7 @@ struct zram {
 	 * the number of pages zram can consume for storing compressed data
 	 */
 	unsigned long limit_pages;
+	unsigned int compact_threshold;
 
 	struct zram_stats stats;
 	struct zram_pcpu_stats __percpu *pcpu_stats;
-- 
2.56.1.987.g2ec0ab4260-goog

