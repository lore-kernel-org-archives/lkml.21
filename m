Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541216;
	b=gxjozSAlTqRSBodQ0HUinx5FsrMiOsktob0Yggs5TgNMC71sqJN6HG3bVgfsRcAgEj+j
	 lcbcGsAERIstkAYUA8g4QBLCr+piBAKG7Vd6siMUxR95tmjGyX0IWfCIUrpNC7IZDErWx
	 p+zb1jgvoet47YNNAnn1me78srvc0+PdRr3YurO9nIR0VLIgEaIS/kZvFglXa7a6CsgIJ
	 fjTcfgCm8okh3xCSX+FA1f0Ypcri+DEK+r8Uqku5vW6nUHgeHiHcCNIxFipx3lOxfhD9D
	 y6pz0+cT3j8YiSl6EkKPAqIQwif4zLHXh/TaUF4ypCO0+hpE8FVvKvom8EGcDdGWZkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
	b=NvkE1iHVB/S3vJkm2ff84e/v3z48T5cmGsI9uRK7j6w48fX6iT8QGf4DvasanUjP98jr
	 8OjE9xTGa10Yll20WXl/B3NqXx6DOuNfxfR2sQuPr+2jd/66Yk7X9nZdZE7LYLxmJ8zJX
	 e2wJTB5pErY6Y7p3ECcWkd88RH21c9KU7G9sbmrzMZ2xv7hJZb/AdGNahnOnLfzwnq/Ng
	 YOMCJlMwVroZmh1soHaMCBVtMwuo0L/1bIHiyphA2W+vsZrK99T1s3lQJNKn5USvJtN+1
	 GpM4Up75GAt5OcR/0T1wBRhxZTaSYgH2B06eoUIhb3ITGPV957fmulcjSHVxdWH1BVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKKDHv+a;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08679606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08679606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKKDHv+a
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b7d067fa27so2221067b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541215; x=1798146015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=eKKDHv+aKaQHB0HTzJdUMzUllD4XtnwixIsw+tu5xBqALNKhfapg3r4J0Q36x/LexH
         CJncJiXcDCCdTMDTc3IQXxTdkglPIzO+PudFS81kxh+e46fFhlpr9xgpN301cYaR0d0n
         FoCC24rjQNf65e1TWxmR3eKTBMZAl46b7x93TFJS/X6cM5k3qzIwa+kokgeBeXWIL+gP
         XSKU/oeN7tBU0KPfc6Shh2xg2RrjqoGMT3/wwPUGQc+ji4RJPH1pK0ZCeQI0DR7UfsdM
         Te5JqZLACeF5FDUVHmlWq5AXT5jFzIDXxm/XhYu/YfZiL0AuQPAluEk5y3/pvOBWd4qR
         IrXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541215; x=1798146015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxokySaI6oHczEmvIw1yXVvxqTD4H5QgYt8KWIx7hgc=;
        b=1FdI8iKiM3NR+rH+7EmcBV3Ke8QuEOtBr/WMVMGSBTJrk9SLSkEdlH8fZJZDEk+ICj
         rGsH4kQBuC6WOAbHR3u5xTDwONatXTCmD1Y9hNu554gaziakEMd1OVUJysvuIVEwVXga
         pPz7AMAk4hfs9egHVwmDnBmTn6rYKfa6EbRyeafshirCS8cYsvWFvdLs7GOHhl+KPGKa
         X2i9LYEOSqoNeRMLJQ64yWhLzXausz7nWdkOmGobIKBtpHDEBBP+LMbPTJ1L3DKHvsj3
         CVLkb1RevF40Pcl0Dzq+2yQ0pqtTp04G4MtDuZCZPmckvoq/8P2hNx+6JUEI/vGaQB4Q
         6lUw==
X-Forwarded-Encrypted: i=1; AL+hErFUDR/NvergNScYMYbLSiCycwzCigN97VY2Dbk3cBndmaZVJuK2nP9sc9e1Aaq50a6Uuuaxv0h27oT00xY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS2RHM0uo8vUsk4QEZayQsUo4v4fEYLlHmMiW/4UQTn3NQ+uEm
	kp1XEywW/63JDfKCARxbXdKCKM+NI/AU/hNSrnuYlA5j8bIsOtRA8Yw=
X-Gm-Gg: AZFdTZf7Okty72rWdBVuL85zZc38a1JIiRluvNR72JdESjHQgd6HZTAbMjyFvb4a3Z+
	29HHOgtHjEHOxdJ3dH4YRrqQluUbXgcfK7LE71raZOQjD1f6YFmD8sE7ed/+/8ESXlo8LHlmnKu
	GhdObYm7MpQqhhz9jsUCIZTYvghRxSmUph40AX0ZJwZItRe8LKiAzdSC1E+P6yuZP1BXk5qG00x
	u5Sg7otZ+TKdF9p9m1ybb9vY/2zuIoKzobC6CcwqWcmWwFw3TiNs/kMfO0faFxd/keHFqy1HkR/
	r6H+XhKTA2f/1wHzZhqhLa68BwiaLA91Y0zBKjyMloJ9UuyMSjcbHKQFbLEWiiSIB+FAO1t5Cxd
	lc15YQlYypStIUqzKmWunXtxzxFYeWnjBArTf5YrVwM6swAIR1KlsnnhFCc5XPY8LuJFDsgk1sL
	UvodnsKTxaylIkUZjGcq5x3FldH84kMzPZZkSPAKk2sGbtUMnUNPUwiO+bmPZnS1IoSdrc3ZIzi
	JAyAGtuxwjLKSscGm3DowGw6AN8Ge1S2LId0r0423AjaIXiu1mvSLWbm3brB3QdRydVWRYiKUF+
	McmGLlBDRvLvwCDBXtwXvjihYqs75Gpj+mhLfQALBc8Z6yjUaXbANYzcVnJNY8B7koj7PsbiYIH
	TaYTefokferR7BPzruNTm8UGFWKV0eiQ2WTyg/q4=
X-Received: by 2002:a05:690c:c0c3:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b7d8a2dd0amr12268057b3.69.1797541214847;
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:14 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 4/6] mm/damon/sysfs: add producer_id and report_made filter_producer_id
Date: Thu, 17 Dec 2026 13:00:00 -0800
Message-ID: <20261217210002.42911-5-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

When multiple report producers share the global report queue, probes
filtering only on report_type cannot distinguish which producer emitted
a report, and recreating producer directories could reuse slot indices.

Assign a monotonic non-zero read-only producer_id to each sysfs
producer directory instance, tag submitted user reports with it, and
expose filter_producer_id on report_made probe filters (serialized
under damon_sysfs_lock, with 0 matching any producer).  Document both
attributes in sysfs-kernel-mm-damon.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 17 ++++++
 mm/damon/sysfs.c                              | 56 +++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..5ac010e5d935 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -240,6 +240,16 @@ Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
 		reports that this filter is working for.
 
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type.  Only physical address ('paddr')
+		operations evaluate this field; virtual address operations
+		ignore it.
+
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
 Contact:	SJ Park <sj@kernel.org>
@@ -717,6 +727,13 @@ Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
 		named '0' to 'N-1' under the 'producers/' directory.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only monotonic non-zero identifier assigned to this
+		producer directory instance.  Never reused when directories
+		are recreated.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 246a01e831fb..a870c5e8fd6c 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1235,6 +1236,38 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				       struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n", filter->report_producer_id);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t filter_producer_id_store(struct kobject *kobj,
+					struct kobj_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	u64 val;
+	int err = kstrtou64(buf, 0, &val);
+
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	filter->report_producer_id = val;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
+}
+
 static void damon_sysfs_filter_release(struct kobject *kobj)
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
@@ -1265,6 +1298,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1273,6 +1309,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2410,6 +2447,8 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}
@@ -3118,9 +3157,12 @@ struct damon_sysfs_producer {
 	struct kobject kobj;
 	enum damon_report_type report_type;
 	bool enabled;
+	u64 producer_id;
 	struct damon_addr_range addr_range;
 };
 
+static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3129,9 +3171,19 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	if (!producer)
 		return NULL;
 	producer->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	producer->producer_id = atomic64_inc_return(&damon_sysfs_next_producer_id);
 	return producer;
 }
 
+static ssize_t producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_producer *producer = container_of(kobj,
+			struct damon_sysfs_producer, kobj);
+
+	return sysfs_emit(buf, "%llu\n", producer->producer_id);
+}
+
 static ssize_t report_type_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -3199,6 +3251,7 @@ static ssize_t producer_state_store(struct kobject *kobj,
 		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
 			return -EINVAL;
 		report.type = DAMON_REPORT_TYPE_USER_REPORT;
+		report.producer_id = producer->producer_id;
 		report.addr_range = producer->addr_range;
 		err = damon_submit_report(&report);
 		if (err)
@@ -3254,6 +3307,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 	kfree(producer);
 }
 
+static struct kobj_attribute damon_sysfs_producer_id_attr =
+		__ATTR_RO_MODE(producer_id, 0400);
 static struct kobj_attribute damon_sysfs_producer_report_type_attr =
 		__ATTR_RW_MODE(report_type, 0600);
 static struct kobj_attribute damon_sysfs_producer_producer_state_type_attr =
@@ -3264,6 +3319,7 @@ static struct kobj_attribute damon_sysfs_producer_addr_end_type_attr =
 		__ATTR_RW_MODE(addr_end, 0600);
 
 static struct attribute *damon_sysfs_producer_attrs[] = {
+	&damon_sysfs_producer_id_attr.attr,
 	&damon_sysfs_producer_report_type_attr.attr,
 	&damon_sysfs_producer_producer_state_type_attr.attr,
 	&damon_sysfs_producer_addr_start_type_attr.attr,
-- 
2.54.0 (Apple Git-157)

