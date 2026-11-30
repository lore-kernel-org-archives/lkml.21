Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005868;
	b=HvWgUsRI3JjD9oXyUoqmrlnEbwyrVJN24CIuA09mLsI4dRjEE6oBmFVpY3HLyFf4JRww
	 OfuNFCjFpfANwYSjb/gTLusSvDuImbmU7opCrRpcNJLPmYPSAbmnQ23J03d0vB641P7q7
	 CMwi0DBveR+bWbCpBKRYtWgy03otpulBg6lufbC9ttYUk7a20cZCg9FQ5vlRm7LEf9aGT
	 HNLGblvKYP8KaOEEBYLn4iNx59NHUV6rnGbatBAf6HyUvFTdrU7qaN83lwQc7WJrVDnS1
	 6GlJGzdIHHFsBmXZG2hM0ikgivaSoP3srcMibh7CEQtNKFq0ec05wjAYmT1Za1F/r8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=;
	b=uCpLca/gUTbLA3vaPb8tT9vpBtUEcqA4aYsPprLvY4NMHCSdDvmFlARAAv5xkHkQ4ysy
	 GBaPISQMElk+xprlUgTBuv/PuSVhge9RV3lZ1FUvHnTVoxhtIAdwbOvDrvK20lZtw0Hoa
	 wJQd5OS6xikR/A/EMZSQ6LIfPaAd4/VF4uyVbc71RgqiKhwbHaapunQVTXOuJeFRQM0b2
	 Pcc+Jh/+EkVPshlSHW2AZivQDdDsvVs9bokh+w1aXx32aLM3J/zFaQeXpPyzbSL30i/8o
	 KJvTHrEswb/tQz83AIZCfvLnkTJDfisq/Dc9cr1fBzPyAyCtJH4U7C169H++3BiwA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kvQVinxA;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA2F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kvQVinxA
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b402824d07so6376884a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005868; x=1796610668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=;
        b=kvQVinxAae3mR7MM2Jciwotnn9Md2oaWhp0kpu4fKq5vbhoei6m7pmD9vXwQZFSxEz
         K8J9Iv59bVNOyG1MDx7eNQCcDOB1kgRMce6ReYKPmHa5V1m9Mr5lZO9PmkX6ESKkRXya
         9Cliu0TPvcd49PKqfopxV7r63LDhxqPaY5v32+LEn/aJ1eAFas7BZL+BQp97g1Yl+0JZ
         qvIQWkUhzG5kDBCvpTNZJltUuq2YWFwKQs3bJ9MWUuEbkfa+sI7EoS6E4P3SkaqwkWdd
         cH3QFVLPU16r+MrEpS4va2htM+ugwlbB6a39GH4hSYDJWw1JLdrE5uIMbjLpMUR0Cb+m
         XDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005868; x=1796610668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GoLB7WP/auK31D9VTaCT+Yqz5geery33b95BEsW/NTI=;
        b=NGTwI8iFpQJPGDVAIW4QDsOs7PGCpWfJBavMqEhNnl96otXKngiGtLwIznPkmbMI8W
         stJTObjrut4fyQqqj9IcK2dGhL71e9V4WwxbZL8v4H3PLJYbi/j2tj5qWlyn/gFYd8qb
         8N0u/UTyuo45t10kWH9mRSWeqG4U41GKwejv1YrSiKt7vyUVWRMe4SAg3YYGI3+Ym12P
         nZQJMER1gf30ld7eO5t+xrnKKW2qjK7NXubK7q/JAcZYipczgcVpYemJQNGjWHITDMvh
         lgYdJQxQW1ze8azrD46JY/MSbK9YwRQK2IHT8RVPvJtvJoMSlxeshETY1GjtC7tCfDIn
         tFgA==
X-Forwarded-Encrypted: i=1; AL+hErHjZj/MCrQITK3bOcIS2ibN0TQkn5XmTJHHnZsKuC2FLaqpwp8DgexrA9agVzxdz6UNZ6brfkVCY7ZGtSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/toUb7Np/yrvheiLoZwOEIfPb0DpSDXltBWRHmHNoflB8FjSCQ
	YVTV0Sly1XfvRrdaAOT0IEZGECu8P4GbjTKOjj4GwtSORGS35qFi6zkdqzHQoL4Afi8=
X-Gm-Gg: AZFdTZdqdt2+IG2ppZtkg8HamSoULu5S7XD5kRjU6wWmhVRz5OoYgwMdROIYlQUH+b0
	wdYj9yeSol2b5Edt/JLS1+qauqZ8D6DiA62bsA/nFvcRNKUwk0FHXgQGeA+GBbK4mvQFhtKGpUT
	JLq6oqScXcakyqHqrGdNVUx9IUJQv12iDZ5BbP7GoFemBs6f7UW1v9EDPmFsv9gvSdy464siC7V
	K8iuZsRQ93yf3r0U6Oylyb0dEGkmJ6cTCDcfSoA8EmljpHtwyzBZJbCidKMWd6wrLpxIQClQXH4
	xQo/8UhdOHLwPiG0qJJXDSABaKiuVkh9rJV+LFF2RqowYo/z+6WdHFHTP1L805rPw/C9SAmHbg4
	PnfQdMLNBUcG9PCHUhXnIP/0PdS2s2an6qs1s8CyfTewTgXMc3umOdyuM7JP3AsP05nD7xGLdul
	JKyOnJEI6bvMp3kae5GYq5u0vGX4AlbaJat4PAUmJBKLktzXV0M2v4dx+T4Jhz41k5+IqUhKY/b
	uK/UD4f/e+McX58WBhY/+UK4ufSnmV0+ttOg9elqAG4iW1giDAtAcMNwLEnFUpysxCh7asjMnf2
	mgHfzvK/gYqKepyfMPMYMK8csFOItJh2nO7b04MKtgq1JA8xWOhC3udEhgumG+33jkwE
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr32975288a91.32.1796005867656;
        Sun, 29 Nov 2026 18:31:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:06 -0800 (PST)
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
Subject: [RFC PATCH 07/13] arm_mpam: Add request-to-internal PARTID mapping
Date: Mon, 30 Nov 2026 10:29:23 +0800
Message-Id: <20261130022929.71748-8-cuiyunhui@bytedance.com>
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

PARTID narrowing separates the request PARTID carried by a request from
the internal PARTID containing its policy. A newly allocated internal
entry must be configured on every RIS in the MSC before requests are
mapped to it, otherwise requests may observe an uninitialized or partial
policy.

Add the mapping lifecycle for allocated internal PARTIDs. Publish the
request-to-internal mapping only after configuration succeeds, map the
request PARTID back to the root entry before releasing an entry, and
keep new allocations pending until all MSC updates complete so a failure
can undo mappings that were already published.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 262 ++++++++++++++++++++++++++++++--
 drivers/resctrl/mpam_internal.h |  10 ++
 2 files changed, 261 insertions(+), 11 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index b4ee5a0354bfa..f2abb69914959 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1838,31 +1838,43 @@ static u16 mpam_wa_t241_calc_min_from_max(struct mpam_props *props,
 }
 
 /* Called via IPI. Call while holding an SRCU reference */
-static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
-				     struct mpam_config *cfg)
+static int __mpam_reprogram_ris_partid(struct mpam_msc_ris *ris,
+				       u16 logical_partid,
+				       struct mpam_config *cfg,
+				       bool use_internal)
 {
 	u16 cmax = MPAMCFG_CMAX_CMAX;
 	struct mpam_msc *msc = ris->vmsc->msc;
 	struct mpam_props *rprops = &ris->props;
+	u16 intpartid = logical_partid;
 	int ret;
 
 	guard(mutex)(&msc->part_sel_lock);
-	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
-	if (ret)
-		return ret;
+	if (use_internal) {
+		if (!test_bit(logical_partid, msc->partid_has_entry))
+			return -EINVAL;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
+		if (ret)
+			return ret;
+	} else {
+		ret = __mpam_part_sel(ris->ris_idx, logical_partid, msc);
+		if (ret)
+			return ret;
+	}
 
-	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
+	if (!use_internal && mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
 		/* Update the intpartid mapping */
 		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
+					     MPAMCFG_INTPARTID_INTERNAL | logical_partid);
 		if (ret)
 			return ret;
 
 		/*
-		 * Then switch to the 'internal' partid to update the
+		 * Then switch to the 'internal' logical_partid to update the
 		 * configuration.
 		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		ret = __mpam_intpart_sel(ris->ris_idx, logical_partid, msc);
 		if (ret)
 			return ret;
 	}
@@ -1972,11 +1984,24 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 			return ret;
 	}
 
-	mpam_quirk_post_config_change(ris, partid, cfg);
+	mpam_quirk_post_config_change(ris, intpartid, cfg);
 
 	return 0;
 }
 
+static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
+				     struct mpam_config *cfg)
+{
+	return __mpam_reprogram_ris_partid(ris, partid, cfg, false);
+}
+
+static int mpam_reprogram_ris_mapped_partid(struct mpam_msc_ris *ris,
+					    u16 logical_partid,
+					    struct mpam_config *cfg)
+{
+	return __mpam_reprogram_ris_partid(ris, logical_partid, cfg, true);
+}
+
 /* Call with msc cfg_lock held */
 static int mpam_restore_mbwu_state(void *_ris)
 {
@@ -2158,6 +2183,14 @@ static int __write_config(void *arg)
 					 &c->comp->cfg[c->partid]);
 }
 
+static int __write_internal_config(void *arg)
+{
+	struct mpam_write_config_arg *c = arg;
+
+	return mpam_reprogram_ris_mapped_partid(c->ris, c->partid,
+					    &c->comp->cfg[c->partid]);
+}
+
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
 	bool reset;
@@ -2958,6 +2991,7 @@ static void mpam_allocate_partid_entries(struct mpam_component *comp,
 			__set_bit(intpartid, msc->intpartid_allocated);
 			msc->partid_to_intpartid[logical_partid] = intpartid;
 			__set_bit(logical_partid, msc->partid_has_entry);
+			__set_bit(logical_partid, msc->partid_pending);
 		}
 	}
 }
@@ -2980,6 +3014,205 @@ int mpam_prepare_partid_entries(struct mpam_component *comp,
 	return 0;
 }
 
+struct mpam_partid_map_arg {
+	struct mpam_msc		*msc;
+	u16			partid;
+	u16			intpartid;
+};
+
+static int __mpam_set_partid_map(void *_arg)
+{
+	struct mpam_partid_map_arg *arg = _arg;
+	struct mpam_msc *msc = arg->msc;
+	u32 partsel;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+
+	/* MPAMCFG_INTPARTID is selected by PARTID, but not by RIS. */
+	partsel = FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, arg->partid);
+	ret = __mpam_part_sel_raw(partsel, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_partsel_reg(msc, INTPARTID,
+				MPAMCFG_INTPARTID_INTERNAL | arg->intpartid);
+}
+
+static int mpam_set_msc_partid_map(struct mpam_msc *msc, u16 logical_partid,
+				   u16 intpartid)
+{
+	struct mpam_partid_map_arg arg = {
+		.msc = msc,
+		.partid = logical_partid,
+		.intpartid = intpartid,
+	};
+
+	guard(mutex)(&msc->cfg_lock);
+
+	return mpam_touch_msc(msc, __mpam_set_partid_map, &arg);
+}
+
+static void mpam_copy_partid_config(struct mpam_config *dst,
+				    const struct mpam_config *src)
+{
+	bitmap_copy(dst->features, src->features, MPAM_FEATURE_LAST);
+	dst->cpbm = src->cpbm;
+	dst->mbw_pbm = src->mbw_pbm;
+	dst->mbw_max = src->mbw_max;
+}
+
+static int mpam_configure_msc_partid(struct mpam_msc *msc, u16 logical_partid,
+				     u16 root_partid)
+{
+	struct mpam_msc_ris *ris;
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_component *comp = ris->vmsc->comp;
+		struct mpam_write_config_arg arg = {
+			.ris = ris,
+			.comp = comp,
+			.partid = logical_partid,
+		};
+
+		mpam_copy_partid_config(&comp->cfg[logical_partid], &comp->cfg[root_partid]);
+
+		ret = mpam_touch_msc(msc, __write_internal_config, &arg);
+		if (ret)
+			return ret;
+		ris->in_reset_state = false;
+	}
+
+	return 0;
+}
+
+int mpam_configure_pending_partid(struct mpam_component *comp,
+				  u16 logical_partid, u16 root_partid)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+	if (!__mpam_component_has_partid_entries(comp, logical_partid))
+		return -EINVAL;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (!test_bit(logical_partid, msc->partid_pending))
+			continue;
+		ret = mpam_configure_msc_partid(msc, logical_partid, root_partid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+int mpam_commit_partid(struct mpam_component *comp, u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_pending))
+			continue;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		ret = mpam_set_msc_partid_map(msc, logical_partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+void mpam_finish_partid(struct mpam_component *comp, u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+
+	guard(mutex)(&partid_map_lock);
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		__clear_bit(logical_partid, vmsc->msc->partid_pending);
+}
+
+static int __mpam_unmap_partid(struct mpam_component *comp, u16 logical_partid,
+			       u16 root_partid, bool pending_only)
+{
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	if (!comp->uses_partid_narrowing || !logical_partid)
+		return 0;
+
+	guard(mutex)(&partid_map_lock);
+	guard(srcu)(&mpam_srcu);
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_has_entry) ||
+		    (pending_only && !test_bit(logical_partid, msc->partid_pending)))
+			continue;
+		intpartid = msc->partid_to_intpartid[root_partid];
+		ret = mpam_set_msc_partid_map(msc, logical_partid, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+		u16 intpartid;
+
+		if (!test_bit(logical_partid, msc->partid_has_entry) ||
+		    (pending_only && !test_bit(logical_partid, msc->partid_pending)))
+			continue;
+		intpartid = msc->partid_to_intpartid[logical_partid];
+		msc->partid_to_intpartid[logical_partid] =
+			msc->partid_to_intpartid[root_partid];
+		__clear_bit(logical_partid, msc->partid_pending);
+		__clear_bit(logical_partid, msc->partid_has_entry);
+		__clear_bit(intpartid, msc->intpartid_allocated);
+	}
+
+	return 0;
+}
+
+int mpam_abort_partid(struct mpam_component *comp, u16 logical_partid,
+		      u16 root_partid)
+{
+	return __mpam_unmap_partid(comp, logical_partid, root_partid, true);
+}
+
+int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
+			u16 root_partid)
+{
+	return __mpam_unmap_partid(comp, logical_partid, root_partid, false);
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3318,7 +3551,7 @@ static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
 	struct device *dev = &msc->pdev->dev;
 	size_t nr_partids = mpam_partid_max + 1;
 	unsigned long *intpartids, *entries;
-
+	unsigned long *pending;
 	u16 *map;
 
 	if (msc->partid_to_intpartid)
@@ -3334,14 +3567,21 @@ static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
 	if (!entries)
 		goto out_free_intpartids;
 
+	pending = devm_bitmap_zalloc(dev, nr_partids, GFP_KERNEL);
+	if (!pending)
+		goto out_free_entries;
+
 	__set_bit(0, intpartids);
 	__set_bit(0, entries);
 	msc->partid_to_intpartid = map;
 	msc->intpartid_allocated = intpartids;
 	msc->partid_has_entry = entries;
+	msc->partid_pending = pending;
 
 	return 0;
 
+out_free_entries:
+	devm_kfree(dev, entries);
 out_free_intpartids:
 	devm_kfree(dev, intpartids);
 out_free_map:
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f45a129689301..6055cf52972a5 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -98,6 +98,8 @@ struct mpam_msc {
 	u16			*partid_to_intpartid;
 	unsigned long		*intpartid_allocated;
 	unsigned long		*partid_has_entry;
+	/* New reservations stay pending until the entire update finishes. */
+	unsigned long		*partid_pending;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
@@ -524,6 +526,14 @@ bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
 int mpam_prepare_partid_entries(struct mpam_component *comp,
 				const u16 *logical_partids, size_t nr_partids);
+int mpam_configure_pending_partid(struct mpam_component *comp,
+				  u16 logical_partid, u16 root_partid);
+int mpam_commit_partid(struct mpam_component *comp, u16 logical_partid);
+void mpam_finish_partid(struct mpam_component *comp, u16 logical_partid);
+int mpam_abort_partid(struct mpam_component *comp, u16 logical_partid,
+		      u16 root_partid);
+int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
+			u16 root_partid);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

