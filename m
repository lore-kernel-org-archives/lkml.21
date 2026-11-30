Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005850;
	b=v2fwIj7o0izHVEHXMfw07JQocVjQDQCY9d/aUYNwMoXy/IGtFj15x3AyoLZ/3vemV4xR
	 uQqqBhjyrZ15vSIzm41qx50Lu7vewQnH/e3iHvDzujBI6N4rAZgTKCZ2j+5vSSkiKwcQK
	 aBi9Ntq5ph//cu8bX/IYWX3WlNyuy2iCnV0hSVMq2urnomWjJAUpDvYyLnrjovD+f2SRu
	 SUQ35QKTTPzTHABz/3VHzdjZrAXQJUKQhfNU+8mBgvCvHNW1+fNeUFkXPXnEezCCfyuJA
	 4rpSYcq559xjvzeZ3iOkMvjl8BSkEHGQDG5RKvkiGJSJKtZ+5zYJE8YNUxQniz8isqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
	b=sybcuGCAr+SPGotYQB6bHfb1LIkBHM+qX3kVgl4dBHfktfDiuN/Mak9YWomS3RxvYQLP
	 NDIXad5e2iDGF2JJOlY64YoClQKcNpgZS9baD1Pvj9ftIJOHB8CbEK6XDRzxoxfsYxp95
	 BTJXaEJgywuWikbjidivVOqFEGuS45am1ZxG2vETgtOuNKFlp9U5TrWlg8EJb58n2WBkD
	 YfsOovVAr7B8U8VfZcHDyBsLT54b/VvTJ575Au5YUEyDkjY3hB91A0cj1fCv6yfZWNdWi
	 PMlEWj5HOvabJFebL4U5QDtbUhO1bYHfJB/1v2RbQNFh/uIvoA/J5KtzwdOqlfo1u0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34F6606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4372107a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005849; x=1796610649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=AiOoF4yD85qOQ/XuUu0fFMy/rBBF6b/wGXyfdrsvtKHP1XGCK9TISGGmO9ii5ls4w7
         ULuVkQ8vAxiShYWjiXFwQAMXxuuC35HNJbCViwtmE8QnHMynmZqwohrgwfSvDclpJpQG
         dVbWiL3r9ycxELKGoDRGWb0jrFrJkMjhqgM8EP2Vlu74txkC7+3+iblLFaT557qofJKF
         czXpGLepvFG1TDDC1c4Bn82Hx9ON6VrHEgi8JV2/dUOWgcROTF5JDenwxznu8a2sAhHU
         u+5oOZJ5Z3RJWLc8hwSqhys+iviAV9H0DDr7CBVZx6chqVvZe5gCwxzQNUQYtrDSv6Qg
         fBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005849; x=1796610649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=v3VhBGLZJ/0Bk7zXfdYarZfEuLMvh0ASCyw0HBZzRma+q4gOj2qQGa7JzY1S9u6wrL
         Lw3w5so5DMr1XsIUa0iAe8+fPNxUUUmaR9dB+DemQQ0r1RyiVgTPeDi85RAqQNFZP5RJ
         lR1bqTLbyfLGr+SZCsVTSH92aHqGbLmoI3vulYp/ehb5+VjmCFVmCMg5JUOuVk6s9Dgc
         tNMLjifYYm640fo8JAQ2nWpR84uM3WA4+8/m71ipknJmbnFzQvNMoUZQU4Jm2D+wZmIV
         jPHkchNbNNb0nE8qxFog7qoyQoFAg5wMFSiKHb7P9m7ptAYTzEbxsaR5KAg/E3mN9fKk
         GFrA==
X-Forwarded-Encrypted: i=1; AL+hErHYS9OVz75UnIIXAuIoWAT/AzeDKi7cCKPkLsLMX5ui/hX5fZOp5PxbPlfNZKrklrux56iyYBThF5Hhrhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r9K2In9cOhDHBiK6qv6kTEZnItitDxi6QyNBd4/UZenFEJsgc
	5RSGypzG8VifK9/eYTNoDQStApSslu359Pf7hGzyDtxGTUiD9ycj0pzdYRW4agesBFo=
X-Gm-Gg: AZFdTZfF/fzJ7cNct5gy2UKqAgzg4F8+RfdYbLn7iJBYW4wpTjb2Ii71OAd+gOmiP//
	zIhpuYp/LO/jRHRRMLxQM+9Ph+Otg3yGG3mn8Z+gcUIa15SgdWFtKU5LjVdCKs6/uxAoOZFOtoo
	TB612+3zqQMwCHVTtJ24wnomqX39l1pbKq89DIXq8hmzj1P22yneypYg4b/ZZ0hv2/aoGM5NJ1Z
	JGrnlQn4o75vWZtKPZY5VQAwRI0pI8zDHohPwE2A0SD6aWK+gdG+EKzm3z56SfR6u3+6n6+HMZj
	GoVAdXtYMPQ4+/Sr4fDa0nK5iznc6wlRXzQ1p9p4RQEVFFsj176LOCPxLi7zhxkLrDeDUQS/sso
	FnTnVMBHvzWVIHqPgB1W4KCdtwX7/3TG7w3lnt322vLpAIvZnvAEAl7b3PJeUW8iMRdxyg6gvBb
	HIPEZPBvYGyJvSqa73st3b25f7DO97DuIQ6Hbw8uA4rS6aqfAzdwF8izxU0IjEykTY9h8qOYWSa
	bB6PWRVCNRr6d7mT8Q69v1dO/dQ8kpZpP8X/pQo/BTMQmvym7HlxIudpEw5UABgWgxPi6BCCvsT
	fWyBLrSuKhelHW/RJpRWvQwrJGUg7HidNqwMn4xT0ptflN/hwcO9YbG306gf2EYGa2/y
X-Received: by 2002:a17:90b:39a3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b41cb20e66mr35197124a91.54.1796005849271;
        Sun, 29 Nov 2026 18:30:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:48 -0800 (PST)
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
Subject: [RFC PATCH 05/13] arm_mpam: Select PARTID narrowing per component
Date: Mon, 30 Nov 2026 10:29:21 +0800
Message-Id: <20261130022929.71748-6-cuiyunhui@bytedance.com>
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

A component may contain RIS from more than one MSC. It can use PARTID
narrowing only when every MSC provides internal PARTIDs; otherwise the
same request PARTID would be mapped on some paths and used directly on
others.

All RIS in an MSC share one PARTID mapping table, even when they belong
to different components. Select narrowing only when every component
connected to that MSC can use it; otherwise keep those components on
direct indexing.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 73 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 75 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2791d5368765..7cf4f4eece192 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,6 +2831,78 @@ static void mpam_enable_merge_class_features(struct mpam_component *comp)
 		mpam_clear_feature(mpam_feat_mbw_min, &class->props);
 }
 
+static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+	bool found = false;
+
+	if (comp->class->type == MPAM_CLASS_UNKNOWN)
+		return false;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		if (!vmsc->msc->nr_intpartids)
+			return false;
+		found = true;
+	}
+
+	return found;
+}
+
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
+{
+	return comp->uses_partid_narrowing;
+}
+
+static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &vmsc->msc->ris, msc_list) {
+			struct mpam_component *other = ris->vmsc->comp;
+
+			if (other->class && other->class->type != MPAM_CLASS_UNKNOWN &&
+			    !other->uses_partid_narrowing)
+				return true;
+		}
+	}
+
+	return false;
+}
+
+static void mpam_enable_set_partid_narrowing(struct list_head *classes)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	bool changed;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->uses_partid_narrowing =
+				mpam_component_all_mscs_narrow(comp);
+	}
+
+	/* An MSC has one mapping table, including when components share it. */
+	do {
+		changed = false;
+		list_for_each_entry(class, classes, classes_list) {
+			if (class->type == MPAM_CLASS_UNKNOWN)
+				continue;
+			list_for_each_entry(comp, &class->components, class_list) {
+				if (!comp->uses_partid_narrowing ||
+				    !mpam_component_shares_direct_msc(comp))
+					continue;
+				comp->uses_partid_narrowing = false;
+				changed = true;
+			}
+		}
+	} while (changed);
+}
+
 /*
  * Merge all the common resource features into class.
  * vmsc features are bitwise-or'd together by mpam_enable_merge_vmsc_features()
@@ -3206,6 +3278,7 @@ static void mpam_enable_once(void)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_enable_set_partid_narrowing(&mpam_classes);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 90430bd208ee8..25744cefe43f3 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -371,6 +371,7 @@ struct mpam_config {
 
 struct mpam_component {
 	u32			comp_id;
+	bool			uses_partid_narrowing;
 
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
@@ -515,6 +516,7 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

