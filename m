Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546966;
	b=gXXlc6Lr78THxqdWyEnvldkfn9bTTNVHtub72Dq3E8nvMrqEg/NMoRIH7YCIPMhQYgL8
	 X3NcaSF4UhmQCT6nOSfVbUIORnC+HnTS1CxUKavh5jyed03U/fshKFqLRKidEIsG/zmN9
	 erlYGJbR4lytyPaYGcuPDha9UaPVGYJXFVxGuVSqBmsTaisAPLmwc2JRNVKIAqbnfAjw4
	 0x7copTHKvC+IXLvIuR4RStLPjUnNx1gnHQ9TIiMx/meKLnfT643SjW0JqzqnEVsex9Bc
	 tweF/U2fNHffc/YDF04ZGH2BBOR/YqwQgK0Znqzz889bLpHZeBiz4Xhy8vQ2qljTMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
	b=kZGFL4QRVnbQ09ODRi99zgQmvD4Qy1s+mQjBRPfJhzIoPHEiWfU8xggPUXbRUuaCiJjW
	 0TKXKo3cxXMcotmhjfHFoi8UgW97f3+p+UldC+T4Dxb90Q/5vBxznj+tUkpbUoZ9apnQA
	 wZ/UXXmqDXK0vE7MdRApB5BHm82WVNg0K97MthKBTpVNin6uSrPqZZte6cQww3Ag0XnpR
	 vZYLc7haJy8ZSub5JJQp9SHwrVtLfWL31rSWeGX7cwG7uGIGslK6F9eC4kJQjEyJn1p9I
	 gUk2h1W50R1YkRjoOM3KmbSa2AQYVV9+mSdO47RK2P8TqMgpS/RQjbx1Nm0JNthhIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RAjcVCWL;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB79606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB79606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RAjcVCWL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso2928445eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546965; x=1797151765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
        b=RAjcVCWL7FK0YuDepnNTH0N9oPJ8u8SqX1QKcpxh6R4SDK1UXXwh+JQzZoZrwH5CXR
         c26XxBD9js50DvnnaMtXShA+rmulxu2Dcm8/wfCSQN7L1F6Q2yiMy7uwzhCxP0d8UXpq
         fHMpimQ0Vu4PpUXBrSWGRinNhB4Rv2mhm7+tI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546965; x=1797151765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEMopDb7sFrpq+u3oT6eRCBmC+FTfT/i/ErSshrbZIQ=;
        b=Em3mExlkCtwuO+C89nWfu6DLue54cEQ7aQJmdGZBGC7xRREVtBGGoQbuRF4dNNV3Ol
         tVAG76spGaqI3C8o3coMWeh+7JSz02a77tZABWndOEptDWAjTXa9bCivIFhLkEi+Blkr
         Kn+zfiLUeuWGwyxiz7JU3wNwaRUEDr7SwA8uG6kVmwj9fJCp5sxAeznF/XwN0OnqP4n8
         DavNQ5nXsJQnZmha+xg6MRRnPvFojIjVhekXDbfpZ0kZyupsQafMxzwBG8tIF48BYP5s
         VzbM0BgQ7DRNn1X4AiwFAd87avI24Ly5Ylw+fk1LgGnzjRq7VGT5wvwKd8auds1I/CGn
         OxCQ==
X-Forwarded-Encrypted: i=1; AL+hErE1ei8bmBv+68uuRT2QN+2h4f0RfuwNgMUguCIZF4GqUkeRRVS5puMp6ylpuKauLxpEK7007nuwwZwKYz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXUuUqB7ad6jgJDNOWqvBSsDGvO6L/y3luu9u0G0wMlscS66NW
	qP3FAJz6Qn2g5DvrH6t6ISCN1D4eb4XavSjxP7aunIO+wLT5G5mq7TAmQI9sdd3RrQ==
X-Gm-Gg: AZFdTZe7dAY3kUsDOgeyysHFUknHysAlWssduWq9yJ3cnlg/BKfY2ULKxqZQRoNjQ8b
	pzJ81x56V1HzDLnlxf09p3lBjDXyPHNXekQ7KQjrBKHS28uVZrPfEJG7yKzhBxi1Qn8GWX9A7as
	KXdKDGQRHNiBVox4xFlCMYbGtLVwsTaqIi7GbB0mRECCwE1AyN/Iz7gof9oidGWM6Cj5OC5mEFM
	5+vRh6IIx7zzB8BX1wwV+ZpOYtxwSwnOfSyT6ad1ki8ZO7bWFdaUFQiaPHKd+BqnHstNby2eq5r
	5LGNUQ0pYy4rGs+z7RH+gK7YP+YlDOFPUTe/T7fSKbxs10h7RsAjK+b7e22ad09mUfeOrLcgDSQ
	yExp16uRE8sdrGzY/hCh6MFQdzDsLIVn0H+afi1a2lK1df9WAyo7XhdLkvEUAkD/aSw1f2sx8ET
	ABcppDCrz6n5Te2ARKeEx6ejmmSP5y/xnnTqDSkoTbUTFhZ+1sXRllfmhwO7lC0M0iKPsjM/9Tt
	6MpEKi9ZYSIeyrK2vhp0+P7/gaalPo2VvJk5Rn2Wf/Fy80UCG8N8hhP3WORmMo/w5Bu4I/MSw7A
	OjfdD5wTcfxNjL+ecGdhl2mGuCzwL9+YID/Tp7H6C1Zz0aogNFxXzqNIRlt4+1N0MDI8PRcL3XT
	M2UCr6qK1w730SZuMyQ==
X-Received: by 2002:a05:7300:104:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38752154100mr7126802eec.16.1796546965380;
        Sun, 06 Dec 2026 00:49:25 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:24 -0800 (PST)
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
Subject: [RFC PATCH v2 4/5] zram: add compact_threshold sysfs attribute
Date: Sun,  6 Dec 2026 17:48:53 +0900
Message-ID: <20261206084905.2849666-5-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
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
index 0d585f01e7c2..e2a45783e111 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1971,6 +1971,41 @@ static ssize_t compact_store(struct device *dev, struct device_attribute *attr,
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
+	if (kstrtou32(buf, 10, &val) || val >= 100)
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
@@ -2071,6 +2106,12 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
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
@@ -2907,6 +2948,7 @@ static void zram_reset_device(struct zram *zram)
 	guard(rwsem_write)(&zram->dev_lock);
 
 	zram->limit_pages = 0;
+	zram->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
 
 	set_capacity_and_notify(zram->disk, 0);
 	part_stat_set_all(zram->disk->part0, 0);
@@ -3050,6 +3092,7 @@ static DEVICE_ATTR_RO(io_stat);
 static DEVICE_ATTR_RO(mm_stat);
 static DEVICE_ATTR_RO(debug_stat);
 static DEVICE_ATTR_WO(compact);
+static DEVICE_ATTR_RW(compact_threshold);
 static DEVICE_ATTR_RW(disksize);
 static DEVICE_ATTR_RO(initstate);
 static DEVICE_ATTR_WO(reset);
@@ -3077,6 +3120,7 @@ static struct attribute *zram_disk_attrs[] = {
 	&dev_attr_initstate.attr,
 	&dev_attr_reset.attr,
 	&dev_attr_compact.attr,
+	&dev_attr_compact_threshold.attr,
 	&dev_attr_mem_limit.attr,
 	&dev_attr_mem_used_max.attr,
 	&dev_attr_idle.attr,
@@ -3155,6 +3199,7 @@ static int zram_add(void)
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

