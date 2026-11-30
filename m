Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005896;
	b=e5F7v9x+JNDx0ZgmevYklIYvnHtY/56FJztHHQdBwrTyclnzmsk3AakZvZ4StP6Xdrsx
	 +bCR06BhcLNefEHOV8mwhcY7rcGkYHTRjWdhjEQtGKuAYIHLYbJtC6HW6oBwfbSOifJxI
	 JdxaptB5hHOybl2KI2FdkVStvtGU/tKoHcec9I6TaHPHXhjCfBRnToMT5v7r7lkj1tdrg
	 1vVQVeMR0JQQY8qNzreHZLkbK9MrlyaUx1V6v9iDEgwgtax1D7hXpFHTYLRwqeCWfg1L0
	 YE7zQx/n3JmvlQOjd6/+tocXOZ3GCTV+tcstCjA6FI5N0bETQCe31T3PX4mbBDRFRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
	b=cMAf10sgs91OYJrnj/Eyj7xkTx7mJM/ytMe9Yb/732b0DrvjhkCLdcObYol/ibTMjT9N
	 mkBq2T4fCRCIfVnpE4XIOVdJnLynMtamF3kqVj6iiYnT9qywyxe9MNkaIsGy7z3PfBqi2
	 RakDPwmLq8bGhETtHcgGtitrD8SF5G/2ejuMggjKmKFo4VnYFHWGFczuPgCHskzCsnfQ3
	 fh7qggJ6VaUy9835SFJS3qNK8fK5vIPogtAEAcPm6RAssUzv3mhyTGZ4e1PukwVHkOh6x
	 EJTDPWHbpIY0eOdbfZhLPYm7Jj/XDAL33JSKaiwTeANi1k3Pf0NmODhVxZ1qOmvieaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdEkLj6k;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C0B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdEkLj6k
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdab938dc83so3851539a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005895; x=1796610695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
        b=kdEkLj6ksDuDRrKoikMHkgIvbwhcrDR0d2lZwTgR5qSs8zYWHlDHJfv+a2uyo80ugA
         XVE5fOdW5yOw8BZhb6JUyTxIOvWCtMSxnsnbRfJo5FfgNqoXXqQ0j2CiN3+Z14Cr+vpL
         w1v3Yr3IT5q1JoiC5e8RwKDIZJuGtPb1UHNx1pcLN5iX+N/5Wt2C6pcm9AccVxTeDJDT
         mG+A+5mItbFSFm2rqqIxG36Y0SxKtw+8uI0MPNzdMEcYDhfPfwn8wYVb9quMmA6BY3XD
         asZpcz95tZ8/QnJlbXe+oNT2LB7qQzRuqBPMEAOuNurTWgVhnX14q6zK2ZXxx+RW0C6X
         l/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005895; x=1796610695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
        b=W3dav/Deoe2WY0aStUefzVDzQIvLiQFakYfVUHzi+186exzKzINGn/toZPKTzECLJo
         wSowP4nwjBFWfXUTrEKqUELcFWYOVpvK/O3nfJeZDqFfiEp9WAaxAaKYOYSFx6+J+Tjl
         FWeLPO6c2fyOJ5gTBux4VNu1NafHtgFVXrNfnAsOcIhQRiD7ja3wSvD2aO2FJZEUHn0U
         uJsfv0LFIH+LOWtxSmfQPkdRQM6N87s6JczRYFbLyhOg/tMPYGOYQJg98Bfk+690uygN
         TLuEisrBCbPDFEHpvhIBgCcUUwNvFGZGiOrddYu4t9pfNgELBM05I//jetexh2vIWvtS
         wkEQ==
X-Forwarded-Encrypted: i=1; AL+hErH+QPxAuGKbes8TAv3OlVAdZCHCbsDqSQiFT5CzQ5+Uh+6Ddp/UrNGnyZx3tD4KWIXX5JCV4uWOyCy5CwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yXTOJ0nsJnMz4jwkrZsTgNiZs1WLsq5qTwtgtLBCLemH+//wg
	W4YTXJINVVw+OxgG3f5pBsFEcCvTsXlSWyqP70Dm1YEbcVejNlbf4TpW9LseR5yOqww=
X-Gm-Gg: AZFdTZckauVA22B4aXDCJNDAs7V+2EsCegVaCNxEJKx4Ke40B4sQ0zTIClFbnWLQSyn
	D2hDmwA+uK27Ihv/RCXPCHleUvfM6Aq4uOjIUU7au4PUv/yj1yqfp91AL8XzBtkWP/W9xA+EPF3
	HyA/0wS+CVqOtfjNlyv8m7r3qJwlPYbv4VZcWba2O+ciqpu+coBFcVk0WFcpmWjJ1a3u9YQBdzR
	JLtNAItn9d94abMnxVNSyxx2Kzq480i/qapp9l0zFOLy3g0uwg8RVjI1KyhiKXheJDVSSKOIEBK
	abuUr0+kxGu3EfP2SZSW/juaV/tDIQJIS/v9X3C61ZTJq+SIky3+ly6ps6yZ7ipxE737rMJTx5L
	Js+92YNaIdF4k5Y2WtfrWsshimEHxOowf/YFVj2i3Jp1B+3g4jYaiy3UuNs35kEQSIH4MxcATXS
	IL+zZ8L/9yWInh9XxYigMYNazqGp1TKibuNIJTV7eYm7EoFnQPN/kRHq9GoFtGahSveL197g/8A
	KdVWCP3C/BsRW+C2ElvNwYaF8D5UQ+f7XsP50uKq0vC1iVpbIc+6Zx50jMid8M3lM7cQ6H/K7aq
	oxGJPOfKRVhEHsQ4eAph9E6uvYEy/O+ROGon6xym+UN/torj80rrEbIJOYcaG4EsSubb
X-Received: by 2002:a17:90b:4a48:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b41c7ac064mr28814197a91.9.1796005894637;
        Sun, 29 Nov 2026 18:31:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 10/13] arm_mpam: Map CDP data and code defaults separately
Date: Mon, 30 Nov 2026 10:29:26 +0800
Message-Id: <20261130022929.71748-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

PARTID mapping initially sends all unconfigured request PARTIDs to a
single root entry, but CDP requires separate default policies for data
and code. Allocate a code-root entry and map unconfigured even and odd
request PARTIDs to the data and code roots. Before disabling CDP or
rolling back a failed enable, restore all default mappings to the data
root before releasing the code-root entry; retain it if restoration
fails because hardware may still select it.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 179 +++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |   1 +
 drivers/resctrl/mpam_resctrl.c  |  16 +--
 3 files changed, 175 insertions(+), 21 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 4925b61be162c..f67bcda8209c9 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -155,9 +155,15 @@ static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 static DEFINE_MUTEX(partid_map_lock);
 static bool partid_narrowing_enabled;
+static unsigned int default_partid_count = 1;
 static bool partid_mapping_failed;
 static void mpam_fail_partid_mapping(void);
 
+static u16 mpam_default_partid(u16 partid, bool cdp)
+{
+	return cdp ? partid & 1 : 0;
+}
+
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
  * scheduled via this work_struct. If access to an MSC depends on a CPU that
@@ -2280,10 +2286,12 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 
 	if (msc->partid_to_intpartid) {
 		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			bool cdp = READ_ONCE(default_partid_count) == 2;
+			u16 root = mpam_default_partid(partid, cdp);
 			struct mpam_partid_map_arg map_arg = {
 				.msc = msc,
 				.partid = partid,
-				.intpartid = msc->partid_to_intpartid[0],
+				.intpartid = msc->partid_to_intpartid[root],
 			};
 
 			if (test_bit(partid, msc->partid_has_entry))
@@ -2978,18 +2986,6 @@ bool mpam_has_partid_narrowing(void)
 	return partid_narrowing_enabled;
 }
 
-bool mpam_partid_mapping_failed(void)
-{
-	return READ_ONCE(partid_mapping_failed);
-}
-
-static void mpam_fail_partid_mapping(void)
-{
-	WRITE_ONCE(partid_mapping_failed, true);
-	mpam_disable_reason = "Failed to restore MPAM controller state.";
-	schedule_work(&mpam_broken_work);
-}
-
 static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
 						u16 logical_partid)
 {
@@ -3293,6 +3289,159 @@ int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
 	return __mpam_unmap_partid(comp, logical_partid, root_partid, false);
 }
 
+bool mpam_partid_mapping_failed(void)
+{
+	return READ_ONCE(partid_mapping_failed);
+}
+
+static int mpam_update_default_msc_mappings(struct mpam_msc *msc)
+{
+	u32 partid;
+
+	if (!msc->partid_to_intpartid)
+		return 0;
+
+	for (partid = 0; partid <= mpam_partid_max; partid++) {
+		bool cdp = READ_ONCE(default_partid_count) == 2;
+		u16 root = mpam_default_partid(partid, cdp);
+		u16 intpartid;
+		int ret;
+
+		if (partid >= default_partid_count &&
+		    test_bit(partid, msc->partid_has_entry))
+			continue;
+		intpartid = msc->partid_to_intpartid[root];
+		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int mpam_update_default_partid_mappings(void)
+{
+	struct mpam_msc *msc;
+
+	guard(srcu)(&mpam_srcu);
+	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		int ret = mpam_update_default_msc_mappings(msc);
+
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int mpam_remove_code_root(bool pending_only)
+{
+	struct mpam_class *class;
+	struct mpam_component *comp;
+	int error = 0;
+
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			int ret;
+
+			if (!comp->uses_partid_narrowing)
+				continue;
+			if (pending_only)
+				ret = mpam_abort_partid(comp, 1, 0);
+			else
+				ret = mpam_release_partid(comp, 1, 0);
+			if (ret && !error)
+				error = ret;
+		}
+	}
+	return error;
+}
+
+static void mpam_fail_partid_mapping(void)
+{
+	WRITE_ONCE(partid_mapping_failed, true);
+	mpam_disable_reason = "Failed to restore MPAM controller state.";
+	schedule_work(&mpam_broken_work);
+}
+
+/*
+ * CDP has separate data and code defaults. Reserve the code root before
+ * publishing the odd-PARTID default mappings. Callers have moved all tasks
+ * and CPUs back to the data root before removing the code root.
+ */
+int mpam_set_cdp_mapping(bool enable)
+{
+	struct mpam_class *class;
+	struct mpam_component *comp;
+	unsigned int count = enable ? 2 : 1;
+	u16 code_partid = 1;
+	int ret, rollback_ret;
+
+	lockdep_assert_cpus_held();
+	if (mpam_partid_mapping_failed())
+		return -EIO;
+	if (!partid_narrowing_enabled || count == default_partid_count)
+		return 0;
+
+	if (!enable) {
+		WRITE_ONCE(default_partid_count, 1);
+		ret = mpam_update_default_partid_mappings();
+		if (!ret)
+			ret = mpam_remove_code_root(false);
+		if (ret)
+			mpam_fail_partid_mapping();
+		return ret;
+	}
+
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			if (mpam_component_has_partid_entries(comp, 1))
+				return -EBUSY;
+		}
+	}
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			ret = mpam_prepare_partid_entries(comp, &code_partid, 1);
+			if (ret)
+				goto abort;
+			ret = mpam_configure_pending_partid(comp, 1, 0);
+			if (ret)
+				goto abort;
+		}
+	}
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			ret = mpam_commit_partid(comp, 1);
+			if (ret)
+				goto abort;
+		}
+	}
+
+	WRITE_ONCE(default_partid_count, 2);
+	ret = mpam_update_default_partid_mappings();
+	if (ret)
+		goto abort;
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			mpam_finish_partid(comp, 1);
+	}
+	return 0;
+
+abort:
+	WRITE_ONCE(default_partid_count, 1);
+	rollback_ret = mpam_update_default_partid_mappings();
+	if (!rollback_ret)
+		rollback_ret = mpam_remove_code_root(true);
+	if (rollback_ret)
+		mpam_fail_partid_mapping();
+	return ret;
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3378,7 +3527,9 @@ static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
 		return ret;
 
 	for (partid = 0; partid <= mpam_partid_max; partid++) {
-		u16 intpartid = msc->partid_to_intpartid[0];
+		bool cdp = READ_ONCE(default_partid_count) == 2;
+		u16 root = mpam_default_partid(partid, cdp);
+		u16 intpartid = msc->partid_to_intpartid[root];
 
 		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
 		if (ret)
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index d0c501ab94aae..8c5a5e5f9312b 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -523,6 +523,7 @@ int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 bool mpam_has_partid_narrowing(void);
+int mpam_set_cdp_mapping(bool enable);
 bool mpam_partid_mapping_failed(void);
 bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 528159a48da4b..c470594807953 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -196,7 +196,7 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 	u32 partid_i = RESCTRL_RESERVED_CLOSID, partid_d = RESCTRL_RESERVED_CLOSID;
 	struct mpam_resctrl_res *res = &mpam_resctrl_controls[RDT_RESOURCE_L3];
 	struct rdt_resource *l3 = &res->resctrl_res;
-	int cpu;
+	int cpu, ret;
 
 	if (!IS_ENABLED(CONFIG_EXPERT) && enable) {
 		/*
@@ -206,8 +206,13 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		pr_warn("CDP not supported\n");
 		return -EOPNOTSUPP;
 	}
-	if (enable && mpam_has_partid_narrowing())
-		return -EOPNOTSUPP;
+	if (enable) {
+		if (mpam_partid_max < 1)
+			return -EINVAL;
+		ret = mpam_set_cdp_mapping(true);
+		if (ret)
+			return ret;
+	}
 
 	if (enable)
 		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
@@ -241,9 +246,6 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = true;
 
 	if (enable) {
-		if (mpam_partid_max < 1)
-			return -EINVAL;
-
 		partid_d = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_DATA);
 		partid_i = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_CODE);
 	}
@@ -258,7 +260,7 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		mpam_set_cpu_defaults(cpu, partid_d, partid_i, 0, 0);
 	on_each_cpu(resctrl_arch_sync_cpu_closid_rmid, NULL, 1);
 
-	return 0;
+	return enable ? 0 : mpam_set_cdp_mapping(false);
 }
 
 static bool mpam_resctrl_hide_cdp(enum resctrl_res_level rid)
-- 
2.39.2 (Apple Git-143)

