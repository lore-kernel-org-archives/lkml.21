Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795471;
	b=z+VDSBa8qJDQcympQH/X7mvpFUtY2iomE+yfQbsLzXDnQsHWWco0XYuHeF0iN0ON818m
	 NcT7FXnC25KQNyhbhW/I/JoWvuS9qBKMRCBLCE96Zg3cgULIZT41OASbFvys9gFlF8kY9
	 X00MAQNyBNWGCTfVpwy/wZ91tCU22ImtjqGk6swqe2EnTaKOtl/Vbe1ninit6Es/iLyEG
	 SoTcU3GSc0qMbTVnujsLGZQE2VTJ8vriAkH6PDIB/gCWhCeqkqR6XEwDX/CIGfq4f8JzS
	 GlH/0n1h3n8D1CYt6uXhfJA2kxxs/p8tFG1Y4y2TS/5B4FY5JT7MEqVgDao6uT4B/iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
	b=QXTqrfgitsL0sc1bkr78wtpw9tM8f6UPmk0k7Q+jQ24thJ9sXYsdwT3GlOE0jxPT7rVr
	 pF/rnl7AmZGaS/uHLUyLDsIySDlHcuxdw+Rqa8pjqVEwcjvQZCbkfTh8ekiI4fwlZSWst
	 EPC1/hR4ooGhZ1Swm+x+5XED7ZDobiiqirO+d95hHfXAh5lvYEpl9ROf1VV796XrZMRy0
	 XdF4XftfA/oK4Vo44ubBShU4MghdKDEYRobn+QronGQs0j5hKOzcHnIYtQwK992zOSJHx
	 InsDuga1huQk/TEa3EF/bOhlGvn2Fi+fbGGnHkQxF26Korv2EcyhvN3EOqyfPBjjY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pkHcP1/f";
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDBB606A682
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDBB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkHcP1/f
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so547802d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795470; x=1798400270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
        b=pkHcP1/fKUAjOKAQiF1eYkPlxhj4HhPrGygGs3sWdSs/Xqc/+Es1MTeOBLNZDNhqT7
         e30o2eD+If/0gfMjKGPU2LNsOGSICpNspkOvofWXpGDA9DoKnU/H/wl4rVICvP1eW76M
         9LE098Bg70/R3NLilwrE2Igzf7fR3q6gnGpC+wk8soevdCks41JRdl7OQBqsr8GNACIm
         c3BsZAQX21vQweYpqYGVRBt0pJxpTZ+xymBS4OTxQAeV1pPfUcQx3mDC79L2klDzt/sj
         bA4bmeByJNE1uAQfI/FgL7EtogaLHHxce2j2diiPxWnf7OZDmSY6uNOyH05WdXBmnFtX
         vKqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795470; x=1798400270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsbhdAPPsRkpNZfeKbj59iFBdUHbolC4bSc95/5BBe0=;
        b=djd5McvYXh2pyiNGie6ZyG+YYSaiCinljxqqqnYMMIuHqT/yxabFtLJmfhxe2YtYfT
         pReY+uAOzIQ/ACXeK1LL3NaPj2E1WzL9h+5wkLWX5xXP9YSqWRts/TiSTRedwwYywAvK
         I2eFcQ1BXqihSFPn9jZYEKh9x30UCG1yTKJtPKI+/2/TcUN+TumrN4BU3eI13ja9a2RM
         Vzut6XCUzuZg5CuxJq46+wFi7casY6MCVE2cmSpNAHLlhdFJLIzY17uZSqymqnLC14cq
         YMdl/aKFQX28td24YA+5//fLT5uTed8dTA+p83oQZKNBeyP5upoPYz9Ic3Xold5zOJ2L
         SnzA==
X-Forwarded-Encrypted: i=1; AL+hErEZhdIpfvWkjpxTj0uWZYKxR1Q9YtdWzKH3A78bUR+S9gVOIr4F+21XMjB0lDkw1rohirjKwNdKCmLvVBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5EXHGxG4k3Ryqo1UShV9Pdpo9HskjFbOVlb5s+S9W1rBA/4lj
	uMImx/Zrq66FoXUblRW1Kb3poU2Xub4AeVh45uude51FnL6e5ioaNIM=
X-Gm-Gg: AZFdTZfnVjc77GE7cr3Zg3TK2F2gKGMdmo12q3R2KdDJV4PQ7Q7UsdTpaJLrC4/55nj
	7lB9qm/yA9x99T0zFZ7r32QuVW3EUocfphDruyM65CTYIVCHEPqGDf/u6N2KNbRfs05mmbHPk5N
	us9f8f5GEYRlYyZE8rKZJBVmARecGPWwAz2bJNL1B7Z4VdRIhwD4KwFdVVkuZfYMQUjBEbf+NaB
	N6Utlpd+7sR5rsBmjovfUdPcoyARIpi6oRFLvG3wSRrQiQsfAEZEL1d4rF/KaRSSwHsjLVzrjBD
	wDWcy4XzudrRltD/fidGASaPImvuYWJUmgnwxMxt8Amt1SnaFBa5XggBN/vFQs4jwHPNKt15u+o
	c7QtxKeEuuE/4+h3k39RfGK7x5Urb3ujhXJP8hAUGzGqfNANo+KBiLGTPWCShWiPbp0yvYMO2EH
	3AULdMfHFTyTG1t8Cz+tBWgYfMQmH3kUplYKoyoa4ryGe0EFAd473g8aC48b33KPW60GrnYxnOU
	LedSUvTA0C20ptu5wGApTh5BDmXyrtms1s83tIVEqw052d32UE3elJpz8o0BAyQoLQ5drNLTSgY
	lUTrZ1QoSnBXfMbzEyVJnW/kmgtDkTkSA3hF27FhIr7Jli5nr8zfJUu+oCLXQ0RWSK1VrjqRpdG
	zEfnQaYNabkotWy4+Hg==
X-Received: by 2002:a05:690e:138c:b0:679:a4a5:10c2 with SMTP id 956f58d0204a3-681d9f73a4dmr1940006d50.92.1797795470443;
        Sun, 20 Dec 2026 11:37:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:49 -0800 (PST)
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
Subject: [RFC PATCH v6 5/9] mm/damon/sysfs: add monotonic producer_id to report producers
Date: Sun, 20 Dec 2026 11:37:29 -0800
Message-ID: <20261220193733.65292-6-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

Multiple producers share the global report queue, and
reports carry no producer tag that userspace can name.

Assign each producer directory a monotonic, non-zero,
read-only producer_id, never reused when directories
are recreated, and tag submitted user reports with it.

Guard report_type and producer_state stores and
addr_start/end access with mutex_trylock; contended
access returns -EBUSY.  Numeric writes parse into
locals before taking the lock.

Document producer_id and -EBUSY behaviour, and that
empty or inverted user-report ranges are accepted
with undefined matching.

Add a KUnit test that allocated producer IDs are
non-zero and strictly increasing.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         |  36 ++++++-
 mm/damon/sysfs.c                              | 100 +++++++++++++-----
 mm/damon/tests/sysfs-kunit.h                  |  31 ++++++
 3 files changed, 140 insertions(+), 27 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..70c9e0a3b3c2 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -717,17 +717,36 @@ Description:	Writing a number 'N' to this file creates the number of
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
 Description:	Writing to and reading from this file sets and gets the type of
 		the reports the producer will generate and submit.
+		Writes can return -EBUSY on damon_sysfs_lock
+		contention; they do not wait for the lock.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	A file for requesting actions including enablement and
-		disablement of the producer.  Refer to
+		disablement of the producer, plus 'submit' for
+		'user_report'.  Writing 'submit' submits one
+		'user_report' report with the staged
+		addr_start/addr_end range.  It returns -EINVAL when
+		the producer is off or its report_type is not
+		'user_report', and -EBUSY when the report queue lock
+		is contended; the report is not queued in either
+		case and the write is not retried.  Unknown actions
+		return -EINVAL.  Writes can also return -EBUSY on
+		damon_sysfs_lock contention; they do not wait for the
+		lock.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
@@ -736,7 +755,17 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Writing an integer to and reading from this file sets and gets
 		the start address of the report to manually generate and
 		submit, depending on the type of the report producer.  Note
-		that the start address is inclusive.
+		that the start address is inclusive. Reads and writes are
+		serialized with report submission and can return -EBUSY on
+		lock contention. Updating the two address files is not an
+		atomic operation; users must coordinate multi-file updates
+		with submitters to avoid reporting an intermediate range.
+		The range is not validated: empty (addr_start ==
+		addr_end) and inverted (addr_start > addr_end) ranges
+		are accepted and submitted as-is.  Matching behaviour
+		for such ranges is undefined; with current probe
+		checks they match nothing, so do not submit them
+		expecting a match.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_end
 Date:		Nov 2026
@@ -744,4 +773,5 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	Writing an integer to and reading from this file sets and gets
 		the end address of the report to manually generate and submit,
 		depending on the type of the report producer.  Note that the
-		end address is exclusive.
+		end address is exclusive. Serialization and multi-file update
+		rules are the same as for addr_start.
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 107e39993276..4715fc75a46f 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3114,9 +3114,12 @@ struct damon_sysfs_producer {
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
@@ -3125,21 +3128,34 @@ static struct damon_sysfs_producer *damon_sysfs_producer_alloc(void)
 	if (!producer)
 		return NULL;
 	producer->report_type = DAMON_REPORT_TYPE_USER_REPORT;
+	producer->producer_id =
+		atomic64_inc_return(&damon_sysfs_next_producer_id);
 	return producer;
 }
 
+static ssize_t producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_producer *producer = container_of(kobj,
+			struct damon_sysfs_producer, kobj);
+
+	return sysfs_emit(buf, "%llu\n",
+			(unsigned long long)producer->producer_id);
+}
+
 static ssize_t report_type_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	enum damon_report_type type = READ_ONCE(producer->report_type);
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
-		if (type_name->type == producer->report_type)
+		if (type_name->type == type)
 			return sysfs_emit(buf, "%s\n", type_name->name);
 	}
 	return -EINVAL;
@@ -3153,16 +3169,19 @@ static ssize_t report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
-			producer->report_type = type_name->type;
+			WRITE_ONCE(producer->report_type, type_name->type);
 			ret = count;
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
@@ -3172,7 +3191,8 @@ static ssize_t producer_state_show(struct kobject *kobj,
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
 
-	return sysfs_emit(buf, "%s\n", producer->enabled ? "on" : "off");
+	return sysfs_emit(buf, "%s\n",
+			READ_ONCE(producer->enabled) ? "on" : "off");
 }
 
 static ssize_t producer_state_store(struct kobject *kobj,
@@ -3181,27 +3201,32 @@ static ssize_t producer_state_store(struct kobject *kobj,
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
 	struct damon_report report = {};
-	int err;
+	int err = 0;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 
 	if (sysfs_streq(buf, "on")) {
-		producer->enabled = true;
+		WRITE_ONCE(producer->enabled, true);
 	} else if (sysfs_streq(buf, "off")) {
-		producer->enabled = false;
+		WRITE_ONCE(producer->enabled, false);
 	} else if (sysfs_streq(buf, "submit")) {
-		if (!producer->enabled)
-			return -EINVAL;
-		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
-			return -EINVAL;
-		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.addr_range.start = producer->addr_range.start;
-		report.addr_range.end = producer->addr_range.end;
-		err = damon_submit_report(&report);
-		if (err)
-			return err;
+		if (!producer->enabled ||
+		producer->report_type != DAMON_REPORT_TYPE_USER_REPORT) {
+			err = -EINVAL;
+		} else {
+			report.type = DAMON_REPORT_TYPE_USER_REPORT;
+			report.producer_id = producer->producer_id;
+			report.addr_range.start = producer->addr_range.start;
+			report.addr_range.end = producer->addr_range.end;
+			err = damon_submit_report(&report);
+		}
 	} else {
-		return -EINVAL;
+		err = -EINVAL;
 	}
-	return count;
+
+	mutex_unlock(&damon_sysfs_lock);
+	return err ? err : count;
 }
 
 static ssize_t addr_start_show(struct kobject *kobj,
@@ -3209,8 +3234,13 @@ static ssize_t addr_start_show(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	ssize_t len;
 
-	return sysfs_emit(buf, "%lu\n", producer->addr_range.start);
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%lu\n", producer->addr_range.start);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t addr_start_store(struct kobject *kobj,
@@ -3218,9 +3248,16 @@ static ssize_t addr_start_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	int err = kstrtoul(buf, 0, &producer->addr_range.start);
+	unsigned long addr;
+	int err = kstrtoul(buf, 0, &addr);
 
-	return err ? err : count;
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	producer->addr_range.start = addr;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
 }
 
 static ssize_t addr_end_show(struct kobject *kobj,
@@ -3228,8 +3265,13 @@ static ssize_t addr_end_show(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	ssize_t len;
 
-	return sysfs_emit(buf, "%lu\n", producer->addr_range.end);
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%lu\n", producer->addr_range.end);
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t addr_end_store(struct kobject *kobj,
@@ -3237,9 +3279,16 @@ static ssize_t addr_end_store(struct kobject *kobj,
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
-	int err = kstrtoul(buf, 0, &producer->addr_range.end);
+	unsigned long addr;
+	int err = kstrtoul(buf, 0, &addr);
 
-	return err ? err : count;
+	if (err)
+		return err;
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	producer->addr_range.end = addr;
+	mutex_unlock(&damon_sysfs_lock);
+	return count;
 }
 
 static void damon_sysfs_producer_release(struct kobject *kobj)
@@ -3249,6 +3298,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 	kfree(producer);
 }
 
+static struct kobj_attribute damon_sysfs_producer_id_attr =
+		__ATTR_RO_MODE(producer_id, 0400);
 static struct kobj_attribute damon_sysfs_producer_report_type_attr =
 		__ATTR_RW_MODE(report_type, 0600);
 static struct kobj_attribute damon_sysfs_producer_producer_state_type_attr =
@@ -3259,6 +3310,7 @@ static struct kobj_attribute damon_sysfs_producer_addr_end_type_attr =
 		__ATTR_RW_MODE(addr_end, 0600);
 
 static struct attribute *damon_sysfs_producer_attrs[] = {
+	&damon_sysfs_producer_id_attr.attr,
 	&damon_sysfs_producer_report_type_attr.attr,
 	&damon_sysfs_producer_producer_state_type_attr.attr,
 	&damon_sysfs_producer_addr_start_type_attr.attr,
diff --git a/mm/damon/tests/sysfs-kunit.h b/mm/damon/tests/sysfs-kunit.h
index c2bba2e01301..af2ca74ee5dc 100644
--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -103,8 +103,39 @@ static void damon_sysfs_test_add_targets(struct kunit *test)
 	kfree(sysfs_target);
 }
 
+static void damon_sysfs_test_producer_id(struct kunit *test)
+{
+	struct damon_sysfs_producer *p1, *p2;
+	/* sysfs_emit() requires a page-aligned buffer. */
+	char *buf = (char *)__get_free_page(GFP_KERNEL);
+	u64 shown = 0;
+
+	if (!buf)
+		kunit_skip(test, "buf alloc fail");
+	p1 = damon_sysfs_producer_alloc();
+	p2 = damon_sysfs_producer_alloc();
+	if (!p1 || !p2) {
+		kfree(p1);
+		kfree(p2);
+		free_page((unsigned long)buf);
+		kunit_skip(test, "producer alloc fail");
+	}
+
+	/* Sequentially allocated IDs are non-zero and increasing. */
+	KUNIT_EXPECT_GT(test, p1->producer_id, 0ULL);
+	KUNIT_EXPECT_GT(test, p2->producer_id, p1->producer_id);
+	KUNIT_EXPECT_GT(test, producer_id_show(&p2->kobj, NULL, buf), 0);
+	KUNIT_EXPECT_EQ(test, kstrtou64(buf, 0, &shown), 0);
+	KUNIT_EXPECT_EQ(test, shown, p2->producer_id);
+
+	kfree(p1);
+	kfree(p2);
+	free_page((unsigned long)buf);
+}
+
 static struct kunit_case damon_sysfs_test_cases[] = {
 	KUNIT_CASE(damon_sysfs_test_add_targets),
+	KUNIT_CASE(damon_sysfs_test_producer_id),
 	{},
 };
 
