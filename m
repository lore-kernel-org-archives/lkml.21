Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190128;
	b=f3y0MOOl8YBzJEppaMA8owVghZ0LONM7kPpXdy+NkmvuXJUgmfYdFiNOKLLtbojP9Oak
	 luhivULq6da0ThjwE//KCZpopr2GQAmsKldKZ+SOJxO2yM+JWVpHe/CLOtRG0yy6COn8H
	 SxNvJr9y2X3zWHg5+xxf4tHf7zgKLc1u4WF9sLZgBIxkyyed0N62mJrmRKwJ13jkorcz8
	 RQjNJ7W6UpBJkpaYcs8RT7FygQIIt7vBrwDJENNezCpkTvIteZAQyaxW5kONd7cu8B4uM
	 r7deO8F19Mj9slwH9WMVFiys5oE5TfmunkBIy0c7DoIivRpKUcd25U42EC5B9Ys4oMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190128;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/t5/1q4KLfH4WqaA4Y3GUuVGUk6cLyX7czk4q39gDBU=;
	b=I0srwJigzfA3DeAicOPIgomvpK+mW/nwUSO2Zyy9L6CramBfK2vUOUcYYsZYxxCnaiDz
	 zU/V2iXttUKhmIkPvzC7Oy0UJDHl87A6D8HRrBfFmujGoZR0jjTc4J29V1Zu+EBUYTdCG
	 +VHVkVKZqWZOmJCzn64iipjlR+nd1c5t2d59WjXhDhbmFS9S7Gs2CWoQf+pivjxUi8Q+w
	 fuDXQ1/8Auo6SHjZrUs4JFUcZ+god0WfZkY5wrd1KW1gKJNCxE5zeucTBYTklamgF5HpB
	 xvO6mG7ALxrVVGjo2g/DEvv8Hkjv3OuA+oBTTu4nX5RP3nTScGWHnf8rtn4kOyXCu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4kHCZTGj;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D78606A31F;
	Fri, 25 Dec 2026 09:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4kHCZTGj
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/t5/1q4KLfH4WqaA4Y3GUuVGUk6cLyX7czk4q39gDBU=;
	b=4kHCZTGjnNpwTxF1CfFp8aMLORdaYJbg8H+SV/WFzDpl5TVhHGDpYhSGzhWPeeMcd8QyIPJ6c
	GZyBQwJwOT4RXcfgGQJM/HBtHN+aZbgmVXBg6g54/OFF5lEeAJZHesrwFgR3P+EWuRPYtM348j9
	7zYO+RbwE8VKi831jgXOdo4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jwg4s6gnGzcZy0;
	Fri, 25 Dec 2026 17:13:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C729E40591;
	Fri, 25 Dec 2026 17:15:18 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:17 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 4/6] arm,x86,fs/resctrl: Make MBM event transactions architecture specific
Date: Fri, 25 Dec 2026 17:15:32 +0800
Message-ID: <20261225091534.2823633-5-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225091534.2823633-1-ruanjinjie@huawei.com>
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

The event_filter file shows and accepts the memory transactions that an
MBM event can track.

The table of transaction names and bits is defined in fs/resctrl and
describes x86 transactions. On MPAM, event_filter exposes these x86
names even though the filter implemented by MSMON_CFG_MBWU_FLT.RWBW
selects reads, writes, or both, and an architecture with a different
filter cannot expose its own options.

Move the table behind resctrl_arch_mbm_transactions(), keep the existing
transactions on x86, and provide an empty implementation on arm64.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/x86/kernel/cpu/resctrl/monitor.c | 18 +++++++++++++++
 drivers/resctrl/mpam_resctrl.c        |  7 ++++++
 fs/resctrl/monitor.c                  | 33 ++++++++-------------------
 include/linux/resctrl.h               | 21 +++++++++++++++++
 include/linux/resctrl_types.h         |  3 ---
 5 files changed, 55 insertions(+), 27 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index 62f2abf3c1c4..48fe2a25f3dd 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -617,3 +617,21 @@ void resctrl_arch_mbm_cntr_assign_set_one(struct rdt_resource *r)
 
 	resctrl_abmc_set_one_amd(&hw_res->mbm_cntr_assign_enabled);
 }
+
+/* Decoded values for each type of memory transaction. */
+static const struct resctrl_mbm_transaction mbm_transactions[] = {
+	{"local_reads", READS_TO_LOCAL_MEM},
+	{"remote_reads", READS_TO_REMOTE_MEM},
+	{"local_non_temporal_writes", NON_TEMP_WRITE_TO_LOCAL_MEM},
+	{"remote_non_temporal_writes", NON_TEMP_WRITE_TO_REMOTE_MEM},
+	{"local_reads_slow_memory", READS_TO_LOCAL_S_MEM},
+	{"remote_reads_slow_memory", READS_TO_REMOTE_S_MEM},
+	{"dirty_victim_writes_all", DIRTY_VICTIMS_TO_ALL_MEM},
+};
+
+const struct resctrl_mbm_transaction *
+resctrl_arch_mbm_transactions(unsigned int *num)
+{
+	*num = ARRAY_SIZE(mbm_transactions);
+	return mbm_transactions;
+}
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a2ccd25c6727..6c00ebd86abb 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -48,6 +48,13 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
 #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
 static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
 
+const struct resctrl_mbm_transaction *
+resctrl_arch_mbm_transactions(unsigned int *num)
+{
+	*num = 0;
+	return NULL;
+}
+
 #define for_each_mpam_resctrl_mon(mon, eventid)					\
 	for (eventid = QOS_FIRST_EVENT, mon = &mpam_resctrl_counters[eventid];	\
 	     eventid <= MPAM_MAX_EVENT;						\
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 2b5615bf488a..4cffcaf8384a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1079,31 +1079,11 @@ u32 resctrl_get_mon_evt_cfg(enum resctrl_event_id evtid)
 	return mon_event_all[evtid].evt_cfg;
 }
 
-/**
- * struct mbm_transaction - Memory transaction an MBM event can be configured with.
- * @name:	Name of memory transaction (read, write ...).
- * @val:	The bit (eg. READS_TO_LOCAL_MEM or READS_TO_REMOTE_MEM) used to
- *		represent the memory transaction within an event's configuration.
- */
-struct mbm_transaction {
-	char	name[32];
-	u32	val;
-};
-
-/* Decoded values for each type of memory transaction. */
-static struct mbm_transaction mbm_transactions[NUM_MBM_TRANSACTIONS] = {
-	{"local_reads", READS_TO_LOCAL_MEM},
-	{"remote_reads", READS_TO_REMOTE_MEM},
-	{"local_non_temporal_writes", NON_TEMP_WRITE_TO_LOCAL_MEM},
-	{"remote_non_temporal_writes", NON_TEMP_WRITE_TO_REMOTE_MEM},
-	{"local_reads_slow_memory", READS_TO_LOCAL_S_MEM},
-	{"remote_reads_slow_memory", READS_TO_REMOTE_S_MEM},
-	{"dirty_victim_writes_all", DIRTY_VICTIMS_TO_ALL_MEM},
-};
-
 int event_filter_show(struct kernfs_open_file *of, struct seq_file *seq, void *v)
 {
+	const struct resctrl_mbm_transaction *mbm_transactions;
 	struct mon_evt *mevt = rdt_kn_parent_priv(of->kn);
+	unsigned int num_mbm_transactions;
 	struct rdt_resource *r;
 	bool sep = false;
 	int ret = 0, i;
@@ -1119,7 +1099,8 @@ int event_filter_show(struct kernfs_open_file *of, struct seq_file *seq, void *v
 		goto out_unlock;
 	}
 
-	for (i = 0; i < NUM_MBM_TRANSACTIONS; i++) {
+	mbm_transactions = resctrl_arch_mbm_transactions(&num_mbm_transactions);
+	for (i = 0; i < num_mbm_transactions; i++) {
 		if (mevt->evt_cfg & mbm_transactions[i].val) {
 			if (sep)
 				seq_putc(seq, ',');
@@ -1388,11 +1369,15 @@ void rdtgroup_unassign_cntrs(struct rdtgroup *rdtgrp)
 
 static int resctrl_parse_mem_transactions(char *tok, u32 *val)
 {
+	const struct resctrl_mbm_transaction *mbm_transactions;
+	unsigned int num_mbm_transactions;
 	u32 temp_val = 0;
 	char *evt_str;
 	bool found;
 	int i;
 
+	mbm_transactions = resctrl_arch_mbm_transactions(&num_mbm_transactions);
+
 next_config:
 	if (!tok || tok[0] == '\0') {
 		if (!temp_val) {
@@ -1406,7 +1391,7 @@ static int resctrl_parse_mem_transactions(char *tok, u32 *val)
 	/* Start processing the strings for each memory transaction type */
 	evt_str = strim(strsep(&tok, ","));
 	found = false;
-	for (i = 0; i < NUM_MBM_TRANSACTIONS; i++) {
+	for (i = 0; i < num_mbm_transactions; i++) {
 		if (!strcmp(mbm_transactions[i].name, evt_str)) {
 			temp_val |= mbm_transactions[i].val;
 			found = true;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5190..eb911b2629c6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -419,6 +419,27 @@ bool resctrl_is_mon_event_enabled(enum resctrl_event_id eventid);
 
 bool resctrl_arch_is_evt_configurable(enum resctrl_event_id evt);
 
+/**
+ * struct resctrl_mbm_transaction - Memory transaction an MBM event can be
+ *				    configured with.
+ * @name:	Name of the memory transaction.
+ * @val:	Bit representing the memory transaction in an event's
+ *		configuration.
+ */
+struct resctrl_mbm_transaction {
+	const char *name;
+	u32 val;
+};
+
+/**
+ * resctrl_arch_mbm_transactions() - Get the supported MBM transactions.
+ * @num:	Set to the number of supported MBM transactions.
+ *
+ * Return: Array of the memory transactions supported by the architecture.
+ */
+const struct resctrl_mbm_transaction *
+resctrl_arch_mbm_transactions(unsigned int *num);
+
 static inline bool resctrl_is_mbm_event(enum resctrl_event_id eventid)
 {
 	return (eventid >= QOS_L3_MBM_TOTAL_EVENT_ID &&
diff --git a/include/linux/resctrl_types.h b/include/linux/resctrl_types.h
index e2e2cf3d9ff6..7af37aa00d0c 100644
--- a/include/linux/resctrl_types.h
+++ b/include/linux/resctrl_types.h
@@ -34,9 +34,6 @@
 /* Max event bits supported */
 #define MAX_EVT_CONFIG_BITS		GENMASK(6, 0)
 
-/* Number of memory transactions that an MBM event can be configured with */
-#define NUM_MBM_TRANSACTIONS		7
-
 /* Event IDs */
 enum resctrl_event_id {
 	/* Must match value of first event below */
-- 
2.34.1

