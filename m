Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541219;
	b=uoB08cU4cEh7X1oE1550lPbppJLjG3yMIT52LEbeZH7Rj8IiPzKIciEh5u5/IkysBrmR
	 WNSemRz6ZJIsjHOBbQBZdhF3P0yo1sEPa1+pe9QCbOdvctKqO7S42qWnLNpjjSpG1MDm+
	 hAI71a9OSmXCA1polL8++ITTOEo/8xvlvHVAHzhrwfb9s5Li9wywvwIvGBRE+69ZAMfH4
	 8/4czwfxwqCMVGTTI5H8PObFhxZrNAzZPxu7q28JrUQ7Zl1C655K7uXO81Ic9s51SMQFK
	 VFL/iUJWHA7epDHmk6IX5P2oIFoH5+8jeMJXtYZmbFRd8z8BCRxWDSaF6lHm9W5MRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
	b=Q2BA4+NIWLjt0HSPibAJA8Rsm5W/jy3EcPJbJHbQBZuoLRO0xu/83MmHxnwPn2HPe7pk
	 PJko7otfuOB7xGTMiLVdiPvX7g0FLP0eBm+4xF/mSmqFALJSsVZC9HjUPsKmm64h/bFOx
	 t98j8evOQFIQ9fhn56GYfWi7BUCKDtnh4doxPEcSnyFP44XMG1KYBXgXYQPbqHNeT+gy1
	 qi6J86pOrsms0sl0+UAl3G/KmkWGMEBGfbvd5zqsdFy7tDysLF4mPgi363w4Qw+qEyquJ
	 oAaVNOAgpIEcjsq5iyvvMhh9QFO0xHjg8PbBZOwyuCmVXmUvbQ9hZrNis+57eGu6IcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUHnN1Pi;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7728C606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7728C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUHnN1Pi
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-680a99b55a4so491700d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541217; x=1798146017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=UUHnN1Pi2hkU4qZ6LF/ITQZNcCb24+RyC+/oOPqL/6j4Uf0yx/E3N+7qZ3QgcLoQAz
         i55PJv7mAB48xwPdUzjZpWdQ/tw1U3mEy6J4wk6uddtityRxgtCdi2fvOUxmfgNdJcU2
         /AuT/HVPEaDqC+BhbJH7TspW7kOPIPsH4n/m+jwtxe+GC8fS8wnN6eRbPRxcQqJgqehv
         Y3yGv1qttKa7ljGl04SeUSdOvz6sML143tFbpaZnKrfSQ5o2n+K1lGEPfVI+pyBjKHTk
         7aJaNG5jd92oN/oY8bcFnR9P5mJH+9KhELxkND7Mlt34lMYxNiGIKrqA0uZiO8pDJUAN
         Fi2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541217; x=1798146017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xV8p41f3nCYuAgxWHObZixj0tWLf+a5R8zgIYrEGBw=;
        b=TCml8uwQpMEK+Tvav4q9rqdae4ydh9UviTcjjQr9BbiNfL0nLYwB81BVHtXtEjtBRn
         Vs1eh4mp/y3rjtr0YK2LYuTlLlyx9+BjV4NAJESCQFKpgM7yuBqB9hIT5oz2g6XK/PSz
         eK+ePqxS2OiOlbSdPwUPUq6lYmf9kUhkSApfa191H+FEb+RikEtxzsBeZjIIKb9qQlvo
         u7r/xHRpjkY2lT9Yg87pNeZHQ0D+tef9pWABrNw3KxuyUTYYlhSzxhIHOXvkezHjoTeS
         b09ZVI/sRQC/gVrAYTd2IKZPsYDx229/OmUFjrkdH3+/G76wGWMQtbjlnL+Qq3ZpBwfM
         b5Bw==
X-Forwarded-Encrypted: i=1; AL+hErGG2PyscDcjwM831RC4Q0hqk9FVwCT13DyDeGbsQVdBy0nNuw0VSh+3ux1/UvkV0S6KYxHA5DP+2qU3HiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXAC9amg4x3gfhUGnbY9NWx4XfFRPOEZOgHv87va7WFtO+HrXL
	LbkAFpDhCbwTpuOvgnngx384IPRfnTGW+/siy3liwUdnjn2uPgYljJU=
X-Gm-Gg: AZFdTZfvXpfgv7yZaZ7zTHYy68AcbfmNlW93N4FlfAthaxlJD0G6HHhFzLsCBfmy1Dh
	8Gsv0yfhZB7W99VM45tLDV93aSs/NpHXIAWellti7NKVramMs+/RuYuWIH7TDDnKkopdXkEBp+O
	ZtayQwmCqj2cv5THzkoDGad8PEAyEHg/NGJFU5FbzZSuLKv/STJmZff2la6CMCsVaqWOCYDrWxU
	QPwtbEvTrg8blFKfuX43DyqXf7lnwEaemhTt/Hu9iaSFriyQ2utwtHXcgcwA+qv01yocREjZFRt
	fWdHWBobeI2i6Jbm7vHa9YnBX3UHsK1uFxEGdwPEjkQlX5JnniaS2jPfwDTHDA7I8TSEx9oy7b1
	PYEQFg4b5KrxrtG2mWBEVeQm4Q+2KGsVThYSX75nfuntFAu96tRwSGR85IDXHVDQEpc2HieshQJ
	hNZZodBPvMNXQ350wHApWVE0Goy2KdW+VBn0pF+1CWPQuQq8OfhL/TO47jaPYMWkEujxhtJa15u
	aBWPEIie/ZHg/7RcQTPlou5oG7yONQ/8YRs62mOd1V2AlqHiHTgFUkERiUMBsy8MAF9QT6sMQGU
	tCq19/tLcDRcujTwZNa5TU/O5q5m+dR5KajV+Bv7ehQPxV0WNVs0M0yhtky+JqGapgNEXJXV/Jf
	+fycwKWfra2upEVhYS3S2lJmYlpvVg0Xp4Yz5qZs=
X-Received: by 2002:a05:690e:134b:b0:680:a869:9b0a with SMTP id 956f58d0204a3-680bd5bd6e6mr1282261d50.94.1797541217316;
        Thu, 17 Dec 2026 13:00:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:16 -0800 (PST)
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
Subject: [RFC PATCH v5 5/6] mm/damon/sysfs: expose perf_event config and stats under producers
Date: Thu, 17 Dec 2026 13:00:01 -0800
Message-ID: <20261217210002.42911-6-ravis.opensrc@gmail.com>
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

To configure hardware-sampled perf producers through DAMON's existing
reports/producers/<P>/ hierarchy, userspace needs sysfs files for
staging perf_event_attr fields and inspecting runtime producer stats.

Add a perf_event/ subdirectory under each producer directory with
attributes mirroring struct damon_perf_producer_cfg and a read-only
stats file (serialized under damon_sysfs_lock, rejecting edits with
-EBUSY while the producer is enabled).  Manage subdirectory setup and
teardown with producer creation and removal, and document the
attributes in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  24 ++
 mm/damon/sysfs.c                              | 254 +++++++++++++++++-
 2 files changed, 277 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 5ac010e5d935..41a335537852 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -747,6 +747,30 @@ Description:	A file for requesting actions including enablement and
 		disablement of the producer.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Perf event attributes staged for an 'hw_sample' report
+		producer.  Writable only while the producer is off (-EBUSY
+		otherwise).  Fields mirror struct perf_event_attr, plus
+		'single_instance' (1 to open one counter for a system-wide
+		PMU, 0 for per-online-CPU counters).  Leaving wakeup_events
+		at 0 arms with wakeup_events=1 and watermark=0 so Intel
+		PEBS delivers samples through the overflow handler.
+		Per-CPU mode covers CPUs online at arm time; newly onlined
+		CPUs require disarm and re-arm, while offlined CPUs drop out
+		of cpus_armed.  single_instance mode allocates per-possible-CPU
+		rings so PMU migration across CPUs does not drop samples.
+		Arming requires CONFIG_DAMON_PERF_SOURCE.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/stats
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Read-only summary of hardware sample producer submission,
+		missing-address (no_addr), unmapped-CPU (no_ring), ring
+		drop, high-water-mark, and live armed-CPU (cpus_armed)
+		counters.
+
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index a870c5e8fd6c..1c6f5981c086 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3151,7 +3151,15 @@ static const struct kobj_type damon_sysfs_kdamonds_ktype = {
 	.default_groups = damon_sysfs_kdamonds_groups,
 };
 
-/* producer dir */
+/* producer perf_event dir */
+
+struct damon_sysfs_producer;
+
+struct damon_sysfs_perf_event {
+	struct kobject kobj;
+	struct damon_sysfs_producer *producer;
+	struct damon_perf_producer_cfg cfg;
+};
 
 struct damon_sysfs_producer {
 	struct kobject kobj;
@@ -3159,10 +3167,217 @@ struct damon_sysfs_producer {
 	bool enabled;
 	u64 producer_id;
 	struct damon_addr_range addr_range;
+	struct damon_perf_producer *perf;
+	struct damon_sysfs_perf_event *perf_event;
 };
 
 static atomic64_t damon_sysfs_next_producer_id = ATOMIC64_INIT(0);
 
+struct damon_sysfs_perf_event_attr {
+	struct kobj_attribute attr;
+	size_t offset;
+	bool is_u64;
+};
+
+static ssize_t perf_event_attr_show(struct kobject *kobj,
+				    struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pattr->is_u64)
+		len = sysfs_emit(buf, "%llu\n", *(u64 *)field);
+	else
+		len = sysfs_emit(buf, "%u\n", *(u32 *)field);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
+}
+
+static ssize_t perf_event_attr_store(struct kobject *kobj,
+				     struct kobj_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_sysfs_perf_event_attr *pattr = container_of(attr,
+			struct damon_sysfs_perf_event_attr, attr);
+	void *field = (char *)&pe->cfg + pattr->offset;
+	int err;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (pe->producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
+	if (pattr->is_u64)
+		err = kstrtou64(buf, 0, field);
+	else
+		err = kstrtou32(buf, 0, field);
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
+}
+
+static ssize_t stats_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	struct damon_sysfs_perf_event *pe = container_of(kobj,
+			struct damon_sysfs_perf_event, kobj);
+	struct damon_perf_producer_stats stats;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	damon_perf_producer_get_stats(pe->producer->perf, &stats);
+	mutex_unlock(&damon_sysfs_lock);
+
+	return sysfs_emit(buf,
+			  "submit_ok=%ld submit_busy=%ld submit_inval=%ld no_addr=%ld no_ring=%ld\n"
+			  "ring_dropped=%lu ring_hwm_max=%lu cpus_armed=%d\n",
+			  stats.submit_ok, stats.submit_busy,
+			  stats.submit_inval, stats.no_addr, stats.no_ring,
+			  stats.ring_dropped, stats.ring_hwm_max,
+			  stats.cpus_armed);
+}
+
+static struct damon_sysfs_perf_event_attr damon_sysfs_perf_event_attrs[] = {
+	{
+		.attr = __ATTR(type, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, type),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(config, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config1, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config1),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(config2, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, config2),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_period, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_period),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, freq),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(sample_freq, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, sample_freq),
+		.is_u64 = true,
+	},
+	{
+		.attr = __ATTR(sample_phys_addr, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   sample_phys_addr),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(precise_ip, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, precise_ip),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(wakeup_events, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   wakeup_events),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_kernel, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   exclude_kernel),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(exclude_hv, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg, exclude_hv),
+		.is_u64 = false,
+	},
+	{
+		.attr = __ATTR(single_instance, 0600, perf_event_attr_show,
+			       perf_event_attr_store),
+		.offset = offsetof(struct damon_perf_producer_cfg,
+				   single_instance),
+		.is_u64 = false,
+	},
+};
+
+static struct kobj_attribute damon_sysfs_perf_event_stats_attr =
+		__ATTR_RO_MODE(stats, 0400);
+
+static struct attribute *damon_sysfs_perf_event_group_attrs[] = {
+	&damon_sysfs_perf_event_attrs[0].attr.attr,
+	&damon_sysfs_perf_event_attrs[1].attr.attr,
+	&damon_sysfs_perf_event_attrs[2].attr.attr,
+	&damon_sysfs_perf_event_attrs[3].attr.attr,
+	&damon_sysfs_perf_event_attrs[4].attr.attr,
+	&damon_sysfs_perf_event_attrs[5].attr.attr,
+	&damon_sysfs_perf_event_attrs[6].attr.attr,
+	&damon_sysfs_perf_event_attrs[7].attr.attr,
+	&damon_sysfs_perf_event_attrs[8].attr.attr,
+	&damon_sysfs_perf_event_attrs[9].attr.attr,
+	&damon_sysfs_perf_event_attrs[10].attr.attr,
+	&damon_sysfs_perf_event_attrs[11].attr.attr,
+	&damon_sysfs_perf_event_attrs[12].attr.attr,
+	&damon_sysfs_perf_event_stats_attr.attr,
+	NULL,
+};
+ATTRIBUTE_GROUPS(damon_sysfs_perf_event_group);
+
+static void damon_sysfs_perf_event_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_perf_event, kobj));
+}
+
+static const struct kobj_type damon_sysfs_perf_event_ktype = {
+	.release = damon_sysfs_perf_event_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_perf_event_group_groups,
+};
+
+static struct damon_sysfs_perf_event *
+damon_sysfs_perf_event_alloc(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+
+	pe = kzalloc_obj(*pe);
+	if (!pe)
+		return NULL;
+	pe->producer = producer;
+	return pe;
+}
+
+/* producer dir */
+
 static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 {
 	struct damon_sysfs_producer *producer;
@@ -3175,6 +3390,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	return producer;
 }
 
+static int damon_sysfs_producer_add_dirs(struct damon_sysfs_producer *producer)
+{
+	struct damon_sysfs_perf_event *pe;
+	int err;
+
+	pe = damon_sysfs_perf_event_alloc(producer);
+	if (!pe)
+		return -ENOMEM;
+
+	err = kobject_init_and_add(&pe->kobj, &damon_sysfs_perf_event_ktype,
+				   &producer->kobj, "perf_event");
+	if (err) {
+		kobject_put(&pe->kobj);
+		return err;
+	}
+	producer->perf_event = pe;
+	return 0;
+}
+
+static void damon_sysfs_producer_rm_dirs(struct damon_sysfs_producer *producer)
+{
+	if (!producer->perf_event)
+		return;
+	kobject_del(&producer->perf_event->kobj);
+	kobject_put(&producer->perf_event->kobj);
+	producer->perf_event = NULL;
+}
+
 static ssize_t producer_id_show(struct kobject *kobj,
 				struct kobj_attribute *attr, char *buf)
 {
@@ -3354,6 +3597,7 @@ static void damon_sysfs_producers_rm_dirs(
 	int i;
 
 	for (i = 0; i < producers->nr; i++) {
+		damon_sysfs_producer_rm_dirs(producers_arr[i]);
 		kobject_del(&producers_arr[i]->kobj);
 		kobject_put(&producers_arr[i]->kobj);
 	}
@@ -3394,6 +3638,14 @@ static int damon_sysfs_producers_add_dirs(
 			return err;
 		}
 
+		err = damon_sysfs_producer_add_dirs(producer);
+		if (err) {
+			kobject_del(&producer->kobj);
+			kobject_put(&producer->kobj);
+			damon_sysfs_producers_rm_dirs(producers);
+			return err;
+		}
+
 		producers_arr[i] = producer;
 		producers->nr++;
 	}
-- 
2.54.0 (Apple Git-157)

