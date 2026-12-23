Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997262;
	b=fEl4HApsrYlcecwyDLhg7UzNyf8p1JEs3TPHVM7Zcike75pjY15GR3M3HD3yySATg4vk
	 C9Spa33B91GLU44C9WRrj9YQFLcwNIjX9VdzqfrsuKlnE/3CYzO9VNY7Wjev09cJDZ777
	 hFZvEpHEqxA6tlzyG+MpCqoL08OH/p17H+GooHeYyQYnRG/NQt1ZXg3LqxBWH2PV8JAK2
	 iAi8dEXXiu4MnZJjhhT+E9JuLax5Rc4ejVtbJIU4EsLfcFegkMcZ1MVnJtYl3y4VA5jWz
	 R8njRGEG55SuhYMqMkklRDxBM2AmZ0w+8xtRhKKw88+NMPR1qPRy4xsMT6Z4tyTdPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
	b=un0w7P9nAFIRJcbl8wcHijFNVMpaLiDGJoPD3jHlNiUwDuFqaHf3FmiDLmgWJCeAkOJ7
	 p58UjDB1iVr8mBcoNT63cOAcTGViG3sUzbbSjrH+j/KWjGl5QuI28yCainMlroEGL3vZ6
	 y9dNWlytSfP2cEXdA9EwYBSfayD6eev9xNr7MbXkw4pHWbvs8wxfAQ7BL7jG0OCzXjjAC
	 YUARwB9KMvjhsrz++Vd2mBOThCBX4zF356oXIj981P7PZbbJX/UPS/JW9p4JRm33hFwkr
	 q4YexFjtILyjJk5SqJ6Mg8T1u18F5G16kGwoGKTBUu/+90cjvfMUsLeKycUFRt2t8Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Os3dq8TQ;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1FB606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Os3dq8TQ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1216095b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997261; x=1798602061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=Os3dq8TQ4zrAJjLdczNtxX/BV0P4qIT5CZ4IsCPLQ1lydeRgkP4LDpm/nuFW6Cv+S2
         O3+RcGl0FHXiuTpkhoYpoICjARxzIcb30QKTlxhtqx6b0mVT4sxjyyQsOhZJ3n1UoNzH
         kHwjPHcYXjk+LQlgGX+Lpwh/hep2HMsGaDGjZPWhQcpnw+E84k+a8o3D04LCQXQpP/UE
         dyc1jNKZRLm3VOFz3EQJYxnOAIdaoYIMVB/za1/PcH/j1TRnzqx/McGiLLxecgnCqkY3
         8BVc6OKQ9zJrW8PBurtsHTIeAtLbTGDDVxpbBakorHm6juRT0zBkrC41B/aePa2pBXXj
         7cmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997261; x=1798602061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=UBM/MMP0ktaevhIyTkcUsaAcW2MYg5fecPRnKlW6e7P4y331kFQAcTyvwkF5cL5x9w
         mL4RtrB9++3gnKEjhMJVf25xB+Rx5GxRtMO62QwIT63lTjHvZTvVRXanFVxAgggVRC57
         0jl2NKCdw/9b+VKdSDhjRdP0VEIVaQalnzELR7SzfTeISXptqDE71uKIpYEEMGwjlsiA
         z21RprRI3bu1DNycu1LFOzxzOap11u6vKmwBSNA8lNVJ4UZVLFuwkioNsMVZGFlneZqM
         ERcks/CiSwmdKrQ0kGhC0bwcwjLGe9q+Y87fJ1VDF8loSlb/4VVJzNZR06u6AkgTpcst
         CT6Q==
X-Forwarded-Encrypted: i=1; AL+hErGdFH1banARqnegdEGulm6HttVWxFiUsSRYYdgVW/LmakzYRLM/Xqc869n1cgigkOTZhKhS8nIEWqvuJpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHljTXo1WElLbfdgedZi1IAJu0VMMz6X9gu5IF5B+rJF3VVUknX
	TZ03LB5GLMM4YcVzm/jf/XTIcJ0q37GoVQ+S/j8kDzLEAhHMkVLhEIUGzlPUwrRczdU=
X-Gm-Gg: AZFdTZe0zRa+ivNqi/x54YGg2IWYf734XtZB6MCG5ULsHveeI76fQktJXYrF5kVzHOW
	m4BKauInbFh8ogsg0iYaeflLWNTmfc7AOFl6vXRRAITCAyKlmpTV4JUsNzZcbTqRpN6/j7uv81I
	AD9OXm0FdeiFZtm8/uzZuD6ZL610YDTEuv4coQpUEEEFTnQ19FBsFgvVJaDa5jY3C1dIpFuM0g7
	owreiGrXmndmQzuDVtwcH1lOcqDx/ZHr6HG6gZrKreMVdf9IAvgP3v0LrQ/qqY/ZO0VaofJv4Pc
	hawBJeLSLCSzPRFQOndu7KCEuuZhYt9rIL+0K+kIUngYPAAZx1zVgyFQXYgjvm8KDqHme9Z4esX
	37Pb36Yv4EyeSMC+2laiYpKArBHLTjPM07LVYWc+DA14CUMC1oJfsYz/i+mqX0CXPhdCldihonu
	uqGoMr9pQQCGn1DmXNy9z+KCkPVC7Dio/dNMZkpBQYioVH/OORfE8uaiC3mYF3JzZmhLsB9lSny
	+e10mCRXQqMsvsydPCJVbmZGe1G3f062f4IEROrjPO3LUZjGXAg0A8Gi7aakgAwjTRNheH7RmNF
	PHHjDABxve/wCmYs4lHdDMt8DbN4w9SgKKprxPfHA9kiPFB6qOZOgtz/aQlAwEkRNl2Twu7SYWQ
	WHKufLkZjsEbI
X-Received: by 2002:a05:6a00:18aa:b0:8f0:77d2:1bca with SMTP id d2e1a72fcca58-8f274dca1e1mr3786573b3a.23.1797997261441;
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 09/25] arm_mpam: Build policy scopes for shared PARTID mapping tables
Date: Wed, 23 Dec 2026 11:39:04 +0800
Message-Id: <20261223033920.69380-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

A request mapping on an MSC applies to all its narrowing RISs.
Components linked by these mappings need a common internal index across
their MSCs, so manage them as one policy scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 48 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  3 +++
 2 files changed, 51 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6daf19914..c94dfcc98 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2873,6 +2873,53 @@ static void mpam_enable_merge_features(struct list_head *all_classes_list)
 	}
 }
 
+static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp)
+{
+	while (comp->partid_scope != comp)
+		comp = comp->partid_scope;
+
+	return comp;
+}
+
+/*
+ * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
+ * component uses more than one MSC, its mapping must agree in all of them.
+ * The resulting scope can therefore span more than one component and MSC.
+ */
+static void mpam_build_partid_scopes(struct list_head *classes,
+				     struct list_head *mscs)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	struct mpam_msc *msc;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = comp;
+
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		struct mpam_component *scope = NULL;
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			comp = mpam_partid_scope_root(ris->vmsc->comp);
+			if (scope)
+				comp->partid_scope = scope;
+			else
+				scope = comp;
+		}
+	}
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = mpam_partid_scope_root(comp);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3217,6 +3264,7 @@ static void mpam_enable_once(struct work_struct *work)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index c0f5f849a..53de5d3ba 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -377,6 +377,9 @@ struct mpam_component {
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
 
+	/* Representative of components coupled by PARTID narrowing. */
+	struct mpam_component	*partid_scope;
+
 	cpumask_t		affinity;
 
 	/*
-- 
2.39.2 (Apple Git-143)

