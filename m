Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795475;
	b=EIrtv3qK1YtLExrPUi2sk+9epm5afUfQ9wWx8NL/W82xps5h4lCeUhylDDOQoK54hr41
	 p1JkfAz4pH3tgJGKLAbmkWlTsdvFIgUyIgOk8e1ALkGz5XzrdhGypni0diXItzTS2/1US
	 9t8ycWpG3IkJo2gUtMymTCJKHUVuiG9ExeCeco7IENwEUtbmxg8Tovfq15FkGOpR6BrKs
	 cJhCKkCjRqpotw7zMkdiomA4msaF19Sxwn68vE7E8YvTNBKXLg7MvoCQ0Es5lKc+SmenG
	 Rhwk8q/kIkOzitM80IAhrsbPUYULnjEzpnRT66e3y4T4hT2dwO4z3ZnlPeg5c7vBYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
	b=BuwMq7Lz1zVbUVAwjeGvvZDjxXMGhAqxJ4BH+h/hfQCpuT+p1KlYjAi3Eqtoq+4Ra6S4
	 +fkBoyewNrfKiVMznBKn7Wf11/emNGQbDJzo3A6aaput370IHmhhjbMBuKgKdwAgJckqv
	 VR8rftxcMrPCAZLMw/+0Et2r0X1OF7T74al7lCsGWqWuZpjL6p4ybCS2N6e8NdxTWyVJW
	 q6vkpsCpFh1KCq7qie+/+d2bFK9M1HD0yT3dS2pBIRzSR9mJ8HqyGhLH1ipkvW8+EdYg8
	 p8AkpLP2izxAXjKkZXbBkxC7tgS4WhWbhEmp5chNn15cW0g1xgirquDBDX7oIHqQVLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPFSKA53;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E8E606A336
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPFSKA53
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a94ee145so109036d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795474; x=1798400274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=kPFSKA53PfM3yeCjtEhIZDsnbmQqzElV9EARl4Yp6iyE1tf5SFam6Q/jRr9+4QyOz+
         PNOUHoYv+q9w6/2XLuFdTfQf+P/rc3aCHyE9lCF3VhRz/uEgBmRdrxxWi/8GLSXsoMIs
         zSTmyzvfSks0I8M1Ahj3h5Us/675nwXJofMa0mFr7tGic4us0kMGl5UoXT3iTP+Bm2U6
         DHBKlqNydsLwBWoOqDR7KciD4cKA3bxNOP2APxNDPo5BCUxtoJ3rg9D1eG5K9sEaHZoY
         qHq5wrps/COtwRNou26VBcS4uAGbJAjcJs4HiTHwwBwOuwcHh9dCdIPAcv2DODJXyJ8G
         vFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795474; x=1798400274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBLL/Ik2fhvaoLrLtr6v8uRT+oabt9twaaHf68gT2c4=;
        b=eZH0RseCeo0w0lu2DUTM7889BP08EnCa3a436xGcguIxonn+WxP2dUR2304+kOcGi4
         uP4rWCKTw9x7dXX6XkDx5uQIGIas5he9NMqGUz7CLujyK6O7BHX64GdibYKu9R9iznHk
         UchibQH/zFXSsEjpccmMNEf7ehCOuaCdyPn1L6Fh3/QlFRe3W4K2xB7c7ZTKBxWRWV4P
         b4xnN1j1OFPxD4ApRFdu6Cq5q7xwemipeBgUoUtIU0dclY1iUyjmsd0KWIzh/ttwXrv2
         6QbkC04Vwxl8mExsiK4tdrRvTJpNi8F2663g0XCpPeUtn/zj8T1n5ybERJIRRpfKO6II
         plAQ==
X-Forwarded-Encrypted: i=1; AL+hErGw70ThyE49RzSKqgLere21ScH3pSkyY67t93FyOqRPWlz4jfe82VqrE+xpNk67fJZHA7WUkrHSNEhogy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdSTTj3jbprmgUY2g9h6rkKvJN6UoWkmLfWC4oYu279SYq+dFy
	ozrZ9PUnOwQcHlFWq3/wbNGBUq+GTg5nikIrrXqK2z6JbyQ0FL2BBm8=
X-Gm-Gg: AZFdTZdLqVGD2QjRVSGc70hn8OCBNnc2FTZH0Q6xjfI/WH8w6xhLEbux75r3176eHRV
	u78yLJ83qJQdc94ox0wa1cxHnetcbzmTiryQHtFjiyXUBothrZFCrAXby0VmgIfu+RJhjzS1DKs
	PCYj5Dgt7Gxyutsq1fJ1r7FwqEx5VlJFrI91uwMI5ym0AmDGGAKOMlZptHbt/tZf9d5FbOHyX/s
	V4VDdReql7ce5VRBx18FxIdb8SgfATX7x32y2H2PlAfDzFKN9Q5civARqT8G9YAnQN4n4v/GRjB
	WgX46xvRaEWrV/nktzI7xj3+euWZ6jjOddVrBuqN0KF1vKsOh+H4DV5QiUzSOWWsRLNaOwv5+FD
	T1BaGZLdhPjvpIagnbqRsuinRP4TM+wP7FbqUkk8NvPwQleUu50IoPOeUgazlI7l7ZZjYj1sEIA
	+dVCg2jpXA/7WsK5U80RryBDMZYLrfWlph1JH4TZTnFiDY+CMoXsrXD9TLTPh6lo5/osejHpHkZ
	1NGoEnarUDUu748oR/UbLuqFgHp3gUDP7NM5gg310x2ycA0PrZf2xl0tZF0qflCmFhRAx+ozErL
	R7LBJkg/Ha/RbjCs2kTWr02AQM+z6LUEYg9HBzrh/aIgsDdSIOetNFoZRj2afC+i8466LQLFOn8
	2+xpmBw4AiOdUyWSA
X-Received: by 2002:a05:690e:14c9:b0:681:e141:b0ec with SMTP id 956f58d0204a3-681e141bad9mr1000666d50.117.1797795473316;
        Sun, 20 Dec 2026 11:37:53 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:52 -0800 (PST)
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
Subject: [RFC PATCH v6 6/9] mm/damon/sysfs: add report_made filter_producer_id
Date: Sun, 20 Dec 2026 11:37:30 -0800
Message-ID: <20261220193733.65292-7-ravis.opensrc@gmail.com>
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

Probes filtering only on report_type cannot tell
which producer emitted a report in the shared queue.

Add filter_producer_id to report_made probes:
- setting it to zero matches reports from all
  producers of the selected report type
- setting it to a specific producer_id matches
  only that producer
- two matching, allow filters in one probe match
  reports from either producer; separate probes
  match their producers independently

Committing or turning on with a report_made
filter with no filter_report_type set fails with
-EINVAL instead of silently never matching.

Guard filter_report_type and filter_producer_id
access with mutex_trylock; contended access returns
-EBUSY.  Parse filter_producer_id writes before
taking the lock.

Document filter_producer_id and -EBUSY behaviour.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 .../ABI/testing/sysfs-kernel-mm-damon         | 28 ++++++++-
 mm/damon/sysfs.c                              | 59 ++++++++++++++++++-
 2 files changed, 83 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 70c9e0a3b3c2..95283009813a 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -238,7 +238,33 @@ Date:		Nov 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	If 'report_made' is written to the 'type' file, writing to and
 		reading from this file sets and gets the 'report_type' of the
-		reports that this filter is working for.
+		reports that this filter is working for.  Reads and writes
+		can return -EBUSY on damon_sysfs_lock contention; they do
+		not wait for the lock.  There is no default:
+		reading before writing, or committing a
+		'report_made' filter without setting this file,
+		fails with -EINVAL.  Staged filter values take
+		effect when the context is committed by turning
+		the kdamond on or writing commit to state.
+
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_producer_id
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing a
+		non-zero integer selects only reports tagged with that
+		monotonic producer_id.  0 matches any producer of the
+		selected report type and is the default.  Staged
+		values take effect at context commit.
+		Reads and writes can return -EBUSY on
+		damon_sysfs_lock contention; they do not wait
+		for the lock.  The staged filter_report_type /
+		filter_producer_id pair is not evaluated until
+		commit, so an actor that writes both files and
+		then commits applies the pair together.  A
+		commit or turn-on by another actor between the
+		two writes applies the intermediate pair, so
+		coordinate multi-file updates with anyone who
+		can commit the context.
 
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 4715fc75a46f..fba7c1fbfc2b 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -978,6 +978,7 @@ struct damon_sysfs_filter {
 	unsigned long range_min;
 	unsigned long range_max;
 	enum damon_report_type report_type;
+	u64 report_producer_id;
 };
 
 static struct damon_sysfs_filter *damon_sysfs_filter_alloc(void)
@@ -1198,16 +1199,22 @@ static ssize_t filter_report_type_show(struct kobject *kobj,
 {
 	struct damon_sysfs_filter *filter = container_of(kobj,
 			struct damon_sysfs_filter, kobj);
+	ssize_t len = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
 		type_name = &damon_sysfs_report_type_names[i];
-		if (type_name->type == filter->report_type)
-			return sysfs_emit(buf, "%s\n", type_name->name);
+		if (type_name->type == filter->report_type) {
+			len = sysfs_emit(buf, "%s\n", type_name->name);
+			break;
+		}
 	}
-	return -EINVAL;
+	mutex_unlock(&damon_sysfs_lock);
+	return len;
 }
 
 static ssize_t filter_report_type_store(struct kobject *kobj,
@@ -1218,6 +1225,8 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 	ssize_t ret = -EINVAL;
 	int i;
 
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
 	for (i = 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
 		const struct damon_sysfs_report_type_name *type_name;
 
@@ -1228,9 +1237,43 @@ static ssize_t filter_report_type_store(struct kobject *kobj,
 			break;
 		}
 	}
+	mutex_unlock(&damon_sysfs_lock);
 	return ret;
 }
 
+static ssize_t filter_producer_id_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_filter *filter = container_of(kobj,
+			struct damon_sysfs_filter, kobj);
+	ssize_t len;
+
+	if (!mutex_trylock(&damon_sysfs_lock))
+		return -EBUSY;
+	len = sysfs_emit(buf, "%llu\n",
+			(unsigned long long)filter->report_producer_id);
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
@@ -1261,6 +1304,9 @@ static struct kobj_attribute damon_sysfs_filter_max_attr =
 static struct kobj_attribute damon_sysfs_filter_filter_report_type_attr =
 		__ATTR_RW_MODE(filter_report_type, 0600);
 
+static struct kobj_attribute damon_sysfs_filter_filter_producer_id_attr =
+		__ATTR_RW_MODE(filter_producer_id, 0600);
+
 static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_type_attr.attr,
 	&damon_sysfs_filter_matching_attr.attr,
@@ -1269,6 +1315,7 @@ static struct attribute *damon_sysfs_filter_attrs[] = {
 	&damon_sysfs_filter_min_attr.attr,
 	&damon_sysfs_filter_max_attr.attr,
 	&damon_sysfs_filter_filter_report_type_attr.attr,
+	&damon_sysfs_filter_filter_producer_id_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_filter);
@@ -2405,7 +2452,13 @@ static int damon_sysfs_set_filters(struct damon_probe *probe,
 			filter->range_min = sys_filter->range_min;
 			filter->range_max = sys_filter->range_max;
 		} else if (filter->type == DAMON_FILTER_TYPE_REPORT_MADE) {
+			if (sys_filter->report_type == DAMON_REPORT_TYPE_NONE) {
+				damon_destroy_filter(filter);
+				return -EINVAL;
+			}
 			filter->report_type = sys_filter->report_type;
+			filter->report_producer_id =
+				sys_filter->report_producer_id;
 		}
 		damon_add_filter(probe, filter);
 	}
