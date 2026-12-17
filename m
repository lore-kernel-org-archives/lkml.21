Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541221;
	b=V1jA6+l2MZ+WULKF5WaQ1OhK1WtzRYCRc/SyIbj1TUav1Bz+Bo4ENHR44cn/K520drWP
	 noM6k8vbfdYx+ldUp0/wmcxdHsiYVyQqFQENx9LA1CLPar9lcM4vBcTRg3YlOXCjeGVI7
	 Y+QYp7qSN7GcJHlFVVIIvNphrW8mK1Aa7RrVgHZ9cauJR3Qf/mu4cWIpAOOphL/OK6Bja
	 XP/ErOD34NHQDv98DOKUC1vafx6ADAIt7WTIFETe6/UcXUkSNYqetKTBxwZvBMHSAmXyo
	 aYcRkJUj2+gk4RvmCi/erXEjWv+skuCpbyA9Q1FdAQyCx3QQIzq1qwr4scbHThDR82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
	b=QiYETViYuizoP9Kc7BxdYeyO7QW7bXro0zoGrhP9TeU8Oq98YT7Rw2QBmFFV5TcKfBdu
	 kB3I7OexLxCuPy8JKYDlllIhb+kZimJIgOhSUc4pRg3J90DMRKa+14oZnv6dDfwkVNoOt
	 Fdb4qB+HSQesxcRiBXx318LuLfVFq5I9rH4GfAqhDiuwnyAoSRqEhaxVDUEcsyh0omf04
	 EG3WD8v2mVnq9KrwL2Bxjc7x2nf+AJ5Tstd/vRG0jfgo3i50Fmi3C03WAAHqgn2h9HkN0
	 sIAeTs5o9R2QDa+LzEao7PWF8eyQPmZLXAqWfR9LP42P4hJ8sFl60ZviH9pfMy5yUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vohH0xEd;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C44A606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C44A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vohH0xEd
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso2967647b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541219; x=1798146019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=vohH0xEdkEYpELRrg3vseOAE5+106boiXFIrADUMWftf7+/v2wbBD3TmM7HkHnFfiK
         BJctyw9d9KVZ9EVcyJ7DraDeDu6tTBd4HxczbgMpoSOmTWNl7kQtoCelv1GXdrxhQvh4
         M5udj/ZoVFZyRxn/UxYOQMQNV3Pvc9mXUTMID86IICiAyL2NMw+UFUyQBQvAPFbaigP3
         I8xQdr5BrXCWVPBNeMIy3tWtmxlbMrUXObpVXXLVW/Dc48v++DZ0+PN4yRX25LhPqu8I
         kEB2BnkED8I+ZqRybdC7KzZMY8gq+BRw2jKr9zjuoy8GdGl4AJKHWXp2lC4R7uqd1ucD
         U6AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541219; x=1798146019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Koyn94CwUd+C8HAdzAt3wuzmArLXH74El5+si+PdapE=;
        b=Z2Cg3wZ5NmMAQqQJbbV1rO75svR8aruPSNcdvPLxq+N0mL5xRTZUhksVy1DqHuqpw0
         yJPQ6m8gOvP6iCuNX9i7s0zqQfJ52LlM9gWo9pH018aszfcJnC9ka+QIY+Tk8GO/3f5j
         c72jGoFNeqiOqcPObqQFM0UZ/u+rUvF+TA84NPRjXVuep+0J5VU6XyqFMeEXFOK16hKv
         eAipV0+AiripK+fobMUNyeBtWO77gSG7ZZqeCpaFJQWMQJYtmBUoWV9eotCwJrf7cW6z
         PiPVG5hwOLlwuW8Np8sam9HU0pQLK2sFf7w3jSFnd1ah5OI0WyLd9jnqxqqrHNWU3lAr
         Yncg==
X-Forwarded-Encrypted: i=1; AL+hErEk3C4wKpy0EiN4nTeLkKsASAnrKl03pWkBG5k6/vPW8DMbQtVR9zojN6nTpCQLsvm0H5xx70Pw/2oBPm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHABoWQ1bFBUqNQ9i36pdtPD/d7C+y9c7TAgX2xr6FkPdMKnpuI
	Oz2Q6A98ZbdnS5poXzwdz07cPiKpOeiOU8DGsYcFLrVdK32p8lIVwB0=
X-Gm-Gg: AZFdTZdmVoJeflWo05WfSCZj8cAJST1YVIT2ARXAwBCE5tRf3qXSnMhLKybpHnJAH4o
	Pz+RaodL5hiXxJwO95m9iW4HfB9ReqM7OqP97umamJ22Xn3ouqNP3TPBix2uYxpmCXzN4jiGb91
	81coTT+Wf68p8Mc0Nlc+zY0UGK0K9RPTGA7qHzHPxRphQBFat3DyS5kxmrxzLFB9RUNuVSZfzKJ
	zw3LFnMkh++phzjtdU+y4sChSoy6G6f73qGAj2envNDSDOC9xlIZXkHX27anlFv9VmdJL5hDmYz
	Ok3UR9oFi5nmkfQ8IO9Uyashxa3e4WyJvv9jpa2a48QhPTO+B4mA54CzSB6s/EqqPe3Wr5gAsmV
	DDvSVDJ8O7eRd8cDOxkSSnqS442D4gCgsjVi6Bn30YsHATyc4npAkxJSDz5nIJbNO1airFuJzoO
	Fsmy0fwO/Nhz5qn4+r02EIotCQpf86wieor0uHqdQmM1jf1DyoRwlUnEWNaHILUVwWDNOn0ITfT
	/l5mTZMQ5jB11+Esx51BrSwWyJHHHYj5E1kS3YSeTOUeeBN74gfEuXiF88a3G1muyi6+Fe1mfk1
	4L/FYZdurUY1ZJtuF2qamCMFRqBAfSwk4opk4eVJhs8PFzyeu3sokd0sk7blNYXVkh4VmJLEbYv
	K8B1nBViIQQogTppldw==
X-Received: by 2002:a05:690c:a855:10b0:8b4:ccfc:e38b with SMTP id 00721157ae682-8b7d89b26famr9725087b3.24.1797541219385;
        Thu, 17 Dec 2026 13:00:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:18 -0800 (PST)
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
Subject: [RFC PATCH v5 6/6] mm/damon/sysfs: arm and disarm hw_sample perf producers
Date: Thu, 17 Dec 2026 13:00:02 -0800
Message-ID: <20261217210002.42911-7-ravis.opensrc@gmail.com>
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

With perf_event configuration staged under reports/producers/<P>/,
sysfs needs to select hw_sample on report_type and arm or disarm the
perf producer safely without racing against config edits or directory
resizes.

Allow hw_sample in report_type_store() (serialized under
damon_sysfs_lock and rejecting changes with -EBUSY while enabled), wire
producer_state_store() on/off to damon_perf_producer_arm() and
damon_perf_producer_disarm(), disarm on producer release, and reject
nr_producers resizes with -EBUSY while any hw_sample producer is armed.
Update ABI documentation in sysfs-kernel-mm-damon.

Co-developed-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Akinobu Mita <akinobu.mita@gmail.com>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 14 +++-
 mm/damon/sysfs.c                              | 76 +++++++++++++++----
 2 files changed, 70 insertions(+), 20 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 41a335537852..70b63acbbfec 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -725,7 +725,8 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing a number 'N' to this file creates the number of
 		directories for controlling each DAMON report producers
-		named '0' to 'N-1' under the 'producers/' directory.
+		named '0' to 'N-1' under the 'producers/' directory.  Returns
+		-EBUSY while any hardware sample producer is armed.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_id
 Date:		Dec 2026
@@ -738,13 +739,18 @@ What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Writing to and reading from this file sets and gets the type of
-		the reports the producer will generate and submit.
+		the reports the producer will generate and submit ('user_report'
+		or 'hw_sample').  Returns -EBUSY while the producer is on.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
 Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
-Description:	A file for requesting actions including enablement and
-		disablement of the producer.  Refer to
+Description:	A file for requesting actions including enablement ('on') and
+		disablement ('off') of the producer, plus 'submit' for
+		'user_report'.  For 'hw_sample', writing 'on' arms the staged
+		perf_event configuration (returning -EOPNOTSUPP when
+		CONFIG_DAMON_PERF_SOURCE is disabled) and 'off' disarms and
+		drains it.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
 
 What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,precise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 1c6f5981c086..b1293424a5f6 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3452,18 +3452,23 @@ static ssize_t report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	if (producer->enabled) {
+		mutex_unlock(&damon_sysfs_lock);
+		return -EBUSY;
+	}
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
 		if (sysfs_streq(buf, type_name->name)) {
-			if (type_name->type != DAMON_REPORT_TYPE_USER_REPORT)
-				break;
 			producer->report_type = type_name->type;
 			ret = count;
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
@@ -3482,27 +3487,46 @@ static ssize_t producer_state_store(struct kobject *kobj,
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
+		if (producer->report_type == DAMON_REPORT_TYPE_HW_SAMPLE) {
+			struct damon_perf_producer_cfg *cfg =
+				&producer->perf_event->cfg;
+
+			if (producer->enabled || producer->perf)
+				err = -EBUSY;
+			else
+				err = damon_perf_producer_arm(&producer->perf,
+							      cfg,
+							      producer->producer_id);
+			if (!err)
+				producer->enabled = true;
+		} else {
+			producer->enabled = true;
+		}
 	} else if (sysfs_streq(buf, "off")) {
+		damon_perf_producer_disarm(&producer->perf);
 		producer->enabled = false;
 	} else if (sysfs_streq(buf, "submit")) {
-		if (!producer->enabled)
-			return -EINVAL;
-		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
-			return -EINVAL;
-		report.type = DAMON_REPORT_TYPE_USER_REPORT;
-		report.producer_id = producer->producer_id;
-		report.addr_range = producer->addr_range;
-		err = damon_submit_report(&report);
-		if (err)
-			return err;
+		if (!producer->enabled ||
+		    producer->report_type != DAMON_REPORT_TYPE_USER_REPORT) {
+			err = -EINVAL;
+		} else {
+			report.type = DAMON_REPORT_TYPE_USER_REPORT;
+			report.producer_id = producer->producer_id;
+			report.addr_range = producer->addr_range;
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
@@ -3547,6 +3571,8 @@ static void damon_sysfs_producer_release(struct kobject *kobj)
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+
+	damon_perf_producer_disarm(&producer->perf);
 	kfree(producer);
 }
 
@@ -3606,12 +3632,30 @@ static void damon_sysfs_producers_rm_dirs(
 	producers->producers_arr = NULL;
 }
 
+static bool damon_sysfs_producers_busy(struct damon_sysfs_producer **producers,
+				       int nr_producers)
+{
+	int i;
+
+	for (i = 0; i < nr_producers; i++) {
+		if (producers[i]->perf ||
+		    (producers[i]->report_type == DAMON_REPORT_TYPE_HW_SAMPLE &&
+		     producers[i]->enabled))
+			return true;
+	}
+	return false;
+}
+
 static int damon_sysfs_producers_add_dirs(
 		struct damon_sysfs_producers *producers, int nr_producers)
 {
 	struct damon_sysfs_producer **producers_arr, *producer;
 	int err, i;
 
+	if (damon_sysfs_producers_busy(producers->producers_arr,
+				       producers->nr))
+		return -EBUSY;
+
 	damon_sysfs_producers_rm_dirs(producers);
 	if (!nr_producers)
 		return 0;
-- 
2.54.0 (Apple Git-157)

