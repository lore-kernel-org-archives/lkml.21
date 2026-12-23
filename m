Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997291;
	b=zb0vcur0r1W/1z6MdVUp+OIvi2CT2hvQBShvHnDXC7rh7ntuomeyrDPSggh6JuzdswbA
	 Um7P7gjfE3t29hPCb0x12EhFSlbs0uZ731R/8LImVCbfwYAvXeDlkmJ9eg5ycTSlwlnYt
	 31I4qbAPrvoicbwjoM/VllO9QkG14uuPCxy7UInO9qOS/IT7qD8hS3mytwqAV61i9+n6u
	 Cl4pHcNHUJJGwodPvriq39EhD3ycUea/arut+3eFfy8dH/7LeN1jZfy3fmxHS2YVsGU7o
	 1GcDkcM3Ff2oOI0EgImisDvSUtLgSgIv+XZvuAF8fc7QH0eiCQshvPVBUZMYjt3MSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
	b=JhHVaYJYN+pbs4OXp3S/BgwVQp9LVx1P1gmVY5TWn5o8JuVFEjb8oc+Q3872ogrMzpEZ
	 dsN1N61cbcl/2Qw+S11Rq594+toyoVm1C17hAvleQH8WEc8Nxx99LBFfn0VSBinh/sdxG
	 2Jmdg2ZRYpvsP/thjydIla7fx/NDx1WQmSMM/GrGPhbnbnihzTU9nONjNlzlrVWR040os
	 5zHVgI++YZ1aCRagh3WKqKx6ktI7FqNt0KZJX2xXbtA7AezcZ++0ueXxzF558WJ7hI5Zy
	 7ibuIgLGFCzOf11oxRrdQvvQ70zka0geFlYvbVRyh+uNvLs0tIKYTMBYu1u9Hzd7CVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jaiTGLee;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D99606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D99606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jaiTGLee
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f23e273f34so687409b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997290; x=1798602090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=jaiTGLeeRD0teSulSg2Wf7txghft9pO27N7uK9HE/Cs2ar9eCh1f71yDqnbhWzXaBt
         AtnuLJInMO0vIWNH4957DQqylgvcSLv2Va3kSgmbbDxT8C3DPnQDvyjMeL5QXfATjiqe
         tTSaAxI/K4+W6XuWFPjiI077FNucv/x8yH+25PWQqvlmBjp70i4AGB2KPhKg0iqFO6pl
         +1AgZsnf2MTZhORFKXyd7vYOdsfRd1aUqIXp54jvBQT60/DwG7vmu69gdOL+Vx3TCR5s
         pylDDqDbWLeJPfgRv+yEhvZigewkbbkf5/Whk6zwTelOFJzsTi/D8OK337OtiEDJfw3s
         RNIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997290; x=1798602090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=TmH7w2t1wzh1t4BPT21axCx8TjOYfIHJUTX4Gzg67NnGgjt34fzG+1xX9kpgSm5fF0
         2NVwQ/RMX74Ay2zgFk4DGZ4089YgwFNZ5ybv6waoKkokSwjaWyCKY5p7yyasaFM0K5V4
         kxj4TZ/0Q6JSy40R70LmZX5kcLcl7CWNdNFKDm/Z+PORdafBjIjRmqWn5orjo0+PRVMS
         BvCHLw9Z8+N92ON/w4fMzakmkJoXQh3FZZPQ0rt4levnjA76NAikbLsAIB/Rr4CaGKPz
         ms6yazgwOEA5QPaLvrLRRbsdBem1x7TI4WBnrCTQ11AirGG+ZZBX4jKsGHw/ngasZyrU
         /AQw==
X-Forwarded-Encrypted: i=1; AL+hErG6ovoa/yFaQI60ZAp1Pyu6SYbkTjNrM4Il3XWU1NMeLxTho7RjlQNcWlsKmq4yo86PUz5PpvSPpzM2oQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOxR7G++esjYuNJtRncWknbX1JU3pz72Szhn/wVyAFmsZ9do31
	eYWNNv02xH6PLpS8tOuL0RvscvJgPDsZUysrucnDILuIgxn28Nwxk7J4mzPZTS81fkM=
X-Gm-Gg: AZFdTZfCZQhQgbycZjIlXXhj/+65/4jWHmI5GzuWLjOV7qtP6eYfWmHTHBD3cc5cK4Q
	CjXiqcwnhLFKTJN4kz2f+7o65Zr7wfSArdRF8PoJqOHLoUBxpEPz8f3p1a7MiwQXy03QTz6tg/6
	NgBr5My8F5duY6Pj3T2xk/Ud8l49L8LbkrgsieHUtonLkNQndWc62VWi0bkKYWq27c7nf9+qjB1
	6ed/fgCnshz/YGDR9BQvfHCjnJs6nuLGe8RqtbvqGxn+PG0Y4o4ulG7z/m66wN/ojMQrsMuG6tr
	COi3674NYsxa8VmgWiNxi3U11YvPh2pcMh+za7zSpWJdXM8kcv3n0520ZLMJi0WoYDQncvAgz9b
	+o7acd2ub824Z0HLSbftSvDXD6gTJrVkZhZASw2C4B0t3Z/CY13GtRshS+Z5GQTQMPqpTf6pwXx
	zWXQahc/12j/w+sJKJD3UL6Ywruipa38yR/+YWdrZs9ys9wYiWD2LtSkJitrlh1ok+DmHi97kGh
	96zuDRk5Ob2V4XlMKjOdKQVBroDWlA5WNQgHLqtS9wiDgo+4+SMEPIzGTljvzbDFSzSb9s99tbw
	X9XBUhk/4RM33AHW1eZTyIwP2sQPNMQXZ8zIrio/x4FOzckYWvKu30hlg7pTyUrTFNcU6rNfBgV
	7IPoyfsEShLoa
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3706290b3a.8.1797997290075;
        Tue, 22 Dec 2026 19:41:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:29 -0800 (PST)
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
Subject: [RFC PATCH v2 12/25] arm_mpam: Add a per-scope allocator for policy entries
Date: Wed, 23 Dec 2026 11:39:07 +0800
Message-Id: <20261223033920.69380-13-cuiyunhui@bytedance.com>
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

Several request PARTIDs can share one allocation. Allocate entries
within each policy scope independently of the request IDs so they can be
shared and later reused.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 72 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h | 13 ++++++
 2 files changed, 85 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index ffa4e542f..651a65c34 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -543,6 +543,12 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 	return mpam_class_alloc(level_idx, type);
 }
 
+static void mpam_init_policies(struct mpam_component *comp)
+{
+	mutex_init(&comp->policy_lock);
+	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+}
+
 static struct mpam_component *
 mpam_component_alloc(struct mpam_class *class, int id)
 {
@@ -557,6 +563,7 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 	comp->comp_id = id;
 	INIT_LIST_HEAD_RCU(&comp->vmsc);
+	mpam_init_policies(comp);
 	/* Affinity is updated when RIS are added */
 	INIT_LIST_HEAD_RCU(&comp->class_list);
 	comp->class = class;
@@ -568,6 +575,17 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+static void mpam_destroy_policies(struct mpam_component *comp)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	xa_for_each(&comp->policies, index, policy)
+		kfree(policy);
+	xa_destroy(&comp->policies);
+	mutex_destroy(&comp->policy_lock);
+}
+
 static void mpam_component_destroy(struct mpam_component *comp)
 {
 	struct mpam_class *class = comp->class;
@@ -575,6 +593,7 @@ static void mpam_component_destroy(struct mpam_component *comp)
 	lockdep_assert_held(&mpam_list_lock);
 
 	__destroy_component_cfg(comp);
+	mpam_destroy_policies(comp);
 
 	list_del_rcu(&comp->class_list);
 	add_to_garbage(comp);
@@ -2991,6 +3010,59 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
 	return capable ? max : legacy_max;
 }
 
+/*
+ * Allocate at the same internal index on all MSCs in a scope. Index zero
+ * belongs to its default policy. A request PARTID is allocated separately.
+ */
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_policy *policy;
+	u32 intpartid;
+	int ret;
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return ERR_PTR(-EOPNOTSUPP);
+	if (scope->scope_nr_intpartids == 1)
+		return ERR_PTR(-ENOSPC);
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	policy = kzalloc_obj(*policy);
+	if (!policy)
+		return ERR_PTR(-ENOMEM);
+
+	ret = xa_alloc(&scope->policies, &intpartid, policy,
+		       XA_LIMIT(1, scope->scope_nr_intpartids - 1), GFP_KERNEL);
+	if (ret) {
+		kfree(policy);
+		return ERR_PTR(ret == -EBUSY ? -ENOSPC : ret);
+	}
+
+	policy->scope = scope;
+	policy->intpartid = intpartid;
+
+	return policy;
+}
+
+int mpam_free_policy(struct mpam_policy *policy)
+{
+	struct mpam_component *scope = policy->scope;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (policy->nr_bindings)
+		return -EBUSY;
+
+	xa_erase(&scope->policies, policy->intpartid);
+	kfree(policy);
+
+	return 0;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index e5a06aaeb..f09431cf8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -17,6 +17,7 @@
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 
 #include <asm/mpam.h>
 
@@ -371,6 +372,12 @@ struct mpam_config {
 	struct mpam_garbage	garbage;
 };
 
+struct mpam_policy {
+	struct mpam_component	*scope;
+	u16			intpartid;
+	unsigned int		nr_bindings;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -381,6 +388,10 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
+	/* Serializes entry ownership and binding changes in this scope. */
+	struct mutex		policy_lock;
+	struct xarray		policies;
+	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
 
@@ -523,6 +534,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
+int mpam_free_policy(struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

