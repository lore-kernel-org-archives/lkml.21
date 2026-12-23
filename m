Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997243;
	b=rhIfbkug4zrEUNEiDGo6MJbXigWpWc1ajanjAhDs8Bk7YmlPZMS1l06p4iu97bk6KFL8
	 Ub8BPGvaZr0aIS21bTNjWksMIBmA58pot1aPhLmxI0AApCH96xDGh86xFKBUoQvCBD4e7
	 BXeP0VP3LQ+S4cCZg9JJnOSmT28eQIC60CChzyDDewX5rwBKkm+7GoAlZBZR1DakAM7VH
	 e/IQp8iTiCaoZRUJlR2+gJr2ArihlZjXB9hEyX5LSvayH40MR0wFsLHT4Q4NbMeWrV9a8
	 VCcjyr55PIBTOmIpD5yFTdyQs0SBd5mS94OF7WbZZTcbR+STrAMsSRrITFobBUioJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
	b=kF6E3Azt2mBYc1890BIkNNbcCCczywV0I/qXesBFu2JRzEftilNkmGHznsIi+MBaKFiZ
	 RW8xroTBISnRMlxGU5jq54OuyUelA0cl8TEu36PgEiySbFW52L3IFX9dXNNT96Y7Ed8K+
	 Ukc8pxJc7dWj7cy3eY4HDKCjk44dUC+rkJF8h0FsKj9VErk/5FqD+yn+v7PoOhcVaVwgz
	 wW4mk+l5ItHYlHLTRlKpq0QHiVEzMbm1nMPedKj2WaghGZr69fGag7mmOuPsgl7sPLdXX
	 aAQQJ76P+tzisjDugGHf4hH4n4RmKgZqtxJx6Hm0eyU+vLKg+ftbPTTtCy8nePv9TtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O5NnswJp;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2613C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2613C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O5NnswJp
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso862316a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997242; x=1798602042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=O5NnswJpVtirMeDC61fWWboyKJsjYifkK+GvDDxgkgzn5Ov6/s8LY/jLby8pqBL3Tw
         79h5deCaREVsEhXr12N0O5S7dNoEtq5GtVxUsRcvuj8kpFJ29dFvXBP4F9bSH/tWiYS8
         BDHCh7xPp50MnA2lWjwpzKRUFb7935ont0k7Y1C2j7OopyqY6ycsBcDbb1HT2yz3wtiM
         N3l7GfrW/NUA9NTNRXZgCcepw1yNdju/GxVjLEq4n2FHnUD+rADB0Uj9iDQB/ZdAFsrt
         euu+wBF1n/cZA4q+epabn+HbwGPeRKkWlEMffGsvcexfI0JxkDqvoI8Tr+cstUlsNBIG
         nNIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997242; x=1798602042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=wcDiURI8vsOtlnq4Yd2OJ4jEKuTvunMUGg5dfHF/8S4kedNiWvM6rCLGjNhtqLIq8+
         zVfPEQyDi4Ccmp7UBKTXau42vS3MDgeWZaMmUAnD7KZriFocTkvv1EyPmGkHgL/60Pex
         pSkOUuBaPBwyoU84tZvl4GL6paRW+eHX2mps0yIDWeo5ryuZSJnTxp2IQ5fMIPOTuyzY
         nYpCCUS07utnci3RwWxmCyI88uCPlaWA4EHUKm9+GTV7URfaM3hQR6aAlnDmJUb2thYT
         sBmUXARLGq37QHhdllAaEBtkhfQrDP9BZK6v6WLf2/wdi1u+SE3N32vjD5CLR550ryfW
         BhWw==
X-Forwarded-Encrypted: i=1; AL+hErEnAENcni7gIcbJo+NjkGwMqAKYTFfEpb0O/cNKmYnz3xz94XFx/bRHkMIJAxzqwcEuidS6LxYo7Z+3iOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+CRHsZcva1zK2ykAZqyYdbre7m1Y9LbUI4eLvLZuHm4O0vSPj
	s/mdSezr5LXsGd50xrmJdIoxseBNHiWyPWURBAAn+8Myd62ewNx6kdAwH3NcxxDJdkk=
X-Gm-Gg: AZFdTZcU/PbMSGaqQQH/YqmTxrYMforhN2Qmca2CjKdF6uoMURDlF7o75cFfXHtqxir
	7QC6H8O1lZXbV7mymQ89Uskdo66aI8KuZfa8w8DF5RylIUJU2C4RIxH+LWMhIw29yAEKjixyJsv
	GHnIs68VC65muzlNXJsG/1RNXqKCOPGAbP1sWIx0kdiHCsEtTjZoQ7mOL82LvpqiJH6Ubhm3W7R
	j/Y5GdJq9GDgielTT1PZ/BMeAb9scxUCvTWmyhbl+sbvDQ9fX4whheVAwVNeDXZBlKCgMm8cb5q
	llMw5K5pJczvJOBHCHQ8S7KiCctjBWAxBEfrVFUarzGemgvwbX1+vCd9PgJ9I21AiA4rbxnBkmY
	4nUaXh68x+3ifY6DVgLzwuwVA3Kuwm0KfoAVTm//xOlBqAKjd4PZjB4QII2b4J8/KSZZYVT66Xk
	jbvsIa+RPiciMJoGN0i749YF9jjnspcaRAtQRfo05+hTX52oHu3Dm2ZKlBR3HEMHpCfpRUotinR
	CUABpoUIDZSbnX0mSMM31VsC39lkATL3p2t31wTZhhsGdCZLLt1IRJ9/hpdRC0g9Vn9XrvVGjVq
	avSDnZBhsqjb8Oo7R4UOPoD/XFABtnOeATkGSuyXQ/WElyaicE5Rl9qii0uZkf2H11ZxxAmpLqU
	LK9kJRPG/DkAZ
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr3983631a91.58.1797997242400;
        Tue, 22 Dec 2026 19:40:42 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:41 -0800 (PST)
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
Subject: [RFC PATCH v2 07/25] resctrl: Report errors when group allocation reads fail
Date: Wed, 23 Dec 2026 11:39:02 +0800
Message-Id: <20261223033920.69380-8-cuiyunhui@bytedance.com>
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

A failed allocation lookup can otherwise appear as a valid default in
schemata. Return the error so users can distinguish the failure from a
group using its default settings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c | 26 ++++++++++++++++++--------
 fs/resctrl/internal.h    |  2 ++
 fs/resctrl/policy.c      | 12 ++++++++++++
 include/linux/resctrl.h  |  3 +++
 4 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 718cda02a..3d39139c1 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -399,13 +399,14 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 	return ret ?: nbytes;
 }
 
-static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
-		      char *resource_name, int closid)
+static int show_doms(struct seq_file *s, struct resctrl_schema *schema,
+		     char *resource_name, u32 closid, bool group)
 {
 	struct rdt_resource *r = schema->res;
 	struct rdt_ctrl_domain *dom;
 	bool sep = false;
 	u32 ctrl_val;
+	int ret;
 
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
@@ -416,16 +417,22 @@ static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
 		if (sep)
 			seq_puts(s, ";");
 
-		if (is_mba_sc(r))
+		if (is_mba_sc(r)) {
 			ctrl_val = dom->mbps_val[closid];
-		else
+		} else if (group) {
+			ret = resctrl_policy_get_config(schema, dom, closid, &ctrl_val);
+			if (ret)
+				return ret;
+		} else {
 			ctrl_val = resctrl_arch_get_config(r, dom, closid,
 							   schema->conf_type);
+		}
 
 		seq_printf(s, schema->fmt_str, dom->hdr.id, ctrl_val);
 		sep = true;
 	}
 	seq_puts(s, "\n");
+	return 0;
 }
 
 int rdtgroup_schemata_show(struct kernfs_open_file *of,
@@ -455,9 +462,12 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid ||
-				    resctrl_policy_managed(rdtgrp))
-					show_doms(s, schema, schema->name, closid);
+				if (closid >= schema->num_closid &&
+				    !resctrl_policy_managed(rdtgrp))
+					continue;
+				ret = show_doms(s, schema, schema->name, closid, true);
+				if (ret)
+					break;
 			}
 		}
 	} else {
@@ -968,7 +978,7 @@ int resctrl_io_alloc_cbm_show(struct kernfs_open_file *of, struct seq_file *seq,
 	 * either CDP resource are identical and accurately represent the CBMs
 	 * used for I/O.
 	 */
-	show_doms(seq, s, NULL, resctrl_io_alloc_closid(r));
+	ret = show_doms(seq, s, NULL, resctrl_io_alloc_closid(r), false);
 
 out_unlock:
 	info_kn_unlock(of->kn);
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index cf5f5594f..b04b84e9d 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -336,6 +336,8 @@ int resctrl_policy_add_info(struct kernfs_node *info);
 int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
 
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 073444dfe..735da62f8 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -202,6 +202,18 @@ bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_doma
 	       policy_ops->supports_domain(r, d);
 }
 
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (policy_ops && policy_ops == s->res->policy_ops && policy_ops->get_config)
+		return policy_ops->get_config(s->res, d, closid, s->conf_type, value);
+
+	*value = resctrl_arch_get_config(s->res, d, closid, s->conf_type);
+	return 0;
+}
+
 u32 resctrl_policy_request_count(void)
 {
 	lockdep_assert_held(&rdtgroup_mutex);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 6b2a69a08..7bbdb9a0f 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,6 +353,7 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
+ * An optional get_config() can return errors for effective allocations.
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
@@ -369,6 +370,8 @@ struct resctrl_policy_ops {
 	int (*apply)(const struct resctrl_policy_update *updates, unsigned int count);
 	int (*retire)(u32 closid, bool private);
 	void (*disable)(void);
+	int (*get_config)(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			  u32 closid, enum resctrl_conf_type type, u32 *value);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)

