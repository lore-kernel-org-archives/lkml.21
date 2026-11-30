Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005815;
	b=Qbq3Q8wq7SSjTZwvxS4G0aseqFORCiytpUcFqfI/F71s/PKixesW05/d5r5q9xXBjB2j
	 SgfEa29gXHh5YJ75av1DcmYGurVAw00H38NE7uDV+/b/Cu5kpAkMSzWJrDNQv3TDJzNLa
	 Rn7bf+mdwIsmB6FoSPdRxflQ/PLpBLizrhCRdGPXe32sfuRSz1B+XxDd53AFw4x/M88zM
	 7e5lUxkxXaZYxBhTX+3SN1OyujRVLLEWXE5eByGwB1Hq/8R0R9R54rNpJ8HJxFDpWxK85
	 59G/6FCRXQ7SdWwF811BIq/d9Mq+sI8lfrjLSB3ti5LLkKyhOiUKzxOyFFVxymLGqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
	b=HF/ounYl0BR4vPdSbSbh/G8uwFlxYLh/ZekD3cfbKKsXOYGiS002zwuMeud2nPypkaA+
	 c8REWeJpwtLvjlE3/xHTCDAFxA1y4soE7fXf6mx6eJHXU91bqtR43gb6MVH4pXGEawBjc
	 bZHlppcS2Ozk5Af97Xts8MJXoLw9/YcdHWQe9I2rQcTZ515B29VK47bQUTqlPBSkCCFdF
	 UpYqQx0qwG4jN4S0bqYwvjRNZbdJKgZHHXphqAt9MKuBiLTONNp3x27uLMQtz1+LX9YIp
	 MAxCO9rIBZRMmY2rpuBiyr+2QBnq1j687EYoADd7ofnRUU96d1C8Um0bKqnNFZ0R8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DoTWekKB;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E86606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E86606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DoTWekKB
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04244c3d0so77344005ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005814; x=1796610614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=DoTWekKB36/DtEiRcMZdVRBfWUGfbH4GbDj97R+EcWTJc8/tYMbdUcw3b/4D2IXFmg
         0Is/bb0jfEBnsSMJ7CCGX1n452BMm213jDt1axNkduErPzv6g6BnkHTbBmuNjBPRgBq7
         8Cf+/krKVQPuBfdYqL+g2bg/haC8b3mlsDAvCo4F+VKxr5sQCoN9CakbARQ5dsH+W1nA
         CAYChXN89aZPYKwbFEQDodbjmI1lrNomCMPkGqQYld5J4GbCDb0w9tfbuf39bOIK3bal
         k6TEf9AuJVkVeOmPJcHMzyMfKh8d7asrDsU6tKQe+hTKnPZXM/T5Dao9b+CY4U69R1yq
         +Ebw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005814; x=1796610614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=UypgoumI9mGGxZ6MLsS0WvJIBBhPDcGd1c4L8jmR/9eo8VrhDWLRARsGM7jXl5w+p6
         zPinwGhjrgQsj2fLcY+LK2Ww55I0lWDqPsrCieCVinByU32b9zQ5q+Pk5E5FinZCIVHf
         hgrfHceHpkv5YlDgl01KFP8VKmlRxc3uNq9H4tUzlciLllVX77u2nvbWK9fUnS+8H275
         mBdSE98JvJsIcsFX/CGP5OD4FhlYD/vu1JEPUU9GAcTKYM1JcDa6tRglVxjm8Morv9qu
         RPhBiQ4DhFy3mDuUBnehjlKOA9PHLeYj2oGwGaAyTueJ98WL+TGrKh5QO4EUQdvBtEQo
         9i5Q==
X-Forwarded-Encrypted: i=1; AL+hErFJtpw4gfgOo14YmV/v5CPrENOXXSXE4tLLt5+l7xLc6PAwZZvp20GH63cl2YeAcT+B87fT2XfSiIrnmOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+msP1Grz7TK99wi1lvT23O6wQmVUZ62LDvHuhFZPmZihgK+O8
	yk8nfauvUov1PW5DORynuvdBXv77cQtOdGopqf5YfDbOACvzgUf4K02XW/D370Zpmcc=
X-Gm-Gg: AZFdTZdJk05lYoQFGsgM7nF0vKnWzpUCYpNMkT2ceQLTx5Ed/IzoXNSPjlEZ2SNiQ4T
	gALz6XkiOxTeXalH3aIwcTRrK+FxZAt0ZoxO4PpNZLX109+cjJTYJwmE4NBPlkZ1rH/9dGU0mwu
	kdXyLUw8VNV8OJxLLowvSPV/YlqSly/GkH86i02SS1vw5u9pucbjN8DGRqzTEqeYSb5G1z+kcQh
	NEdtsDcCBooDgcc8YcEg5AHmpyLEEgnfr5Wp4s3vITplmqmgiKNc8+HjbuqETNG9nLMeRBO2Cje
	nydQ0JcvvlmIVwRFrWrjxSFdaznaEXf4qMeL3orbKKdYkO1xkSaTqDtGUFIPaz239Iaajfm+Tdr
	t2JwhNMxP/ldzTSiYWI6lF7/KP3FJT2sqd0bDfNmtFp2DhowkJGVjHY77do5kKMTr22xFCOJmFU
	gFyQQof5TtBYQEazUNqnDhOwVu1Ryz1tgIWvY8fbLT10n1wq/j3BrjPnYlsdGMHx2zVg75z5OM1
	foGzR2gj+ytmHLvdM4n2J4OntitXElDgZNIPK7r/lz/7edD3Dj7tT8VHL0pL8zEuWhcanypnNKA
	I6Tz26kuDFdT3O9WGeimPPgwa4jQ66DA2J2IVaXsqkINU/ounCSQ8u1q0ChJKCvEfZ3iYVqTQjy
	ohyQSBwxwNZe1Gw==
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34024427a91.11.1796005813683;
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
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
Subject: [RFC PATCH 01/13] resctrl: Introduce interfaces for logical control IDs
Date: Mon, 30 Nov 2026 10:29:17 +0800
Message-Id: <20261130022929.71748-2-cuiyunhui@bytedance.com>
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

resctrl currently uses a control group ID both to identify the group and
to select a hardware entry. Request-ID mapping allows these IDs to
differ, while I/O allocation continues to identify a physical entry.
Introduce separate architecture interfaces for control-group
initialization, policy updates and I/O allocation. The x86 and MPAM
backends retain their existing identity behavior.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 19 +++++++++++++++++--
 drivers/resctrl/mpam_resctrl.c            | 19 +++++++++++++++++--
 fs/resctrl/ctrlmondata.c                  |  4 ++--
 fs/resctrl/rdtgroup.c                     |  2 +-
 include/linux/resctrl.h                   |  7 ++++++-
 5 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 46ec3fa368ebf..1c2b20f623a37 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -47,7 +47,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return 0;
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	struct resctrl_staged_config *cfg;
 	struct rdt_hw_ctrl_domain *hw_dom;
@@ -67,7 +67,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			idx = resctrl_get_config_index(closid, t);
+			idx = resctrl_get_config_index(id, t);
 			if (cfg->new_ctrl == hw_dom->ctrl_val[idx])
 				continue;
 			hw_dom->ctrl_val[idx] = cfg->new_ctrl;
@@ -89,6 +89,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e26..2cb098eaf22a1 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1505,7 +1505,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	int err;
 	struct rdt_ctrl_domain *d;
@@ -1523,7 +1523,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			err = resctrl_arch_update_one(r, d, closid, t,
+			err = resctrl_arch_update_one(r, d, id, t,
 						      cfg->new_ctrl);
 			if (err)
 				return err;
@@ -1533,6 +1533,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd02a0..eb3248350254b 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -827,7 +827,7 @@ static int resctrl_io_alloc_init_cbm(struct resctrl_schema *s, u32 closid)
 			       sizeof(d->staged_config[0]));
 	}
 
-	ret = resctrl_arch_update_domains(r, closid);
+	ret = resctrl_arch_update_io_alloc(r, closid);
 out:
 	rdt_staged_configs_clear();
 	return ret;
@@ -1058,7 +1058,7 @@ ssize_t resctrl_io_alloc_cbm_write(struct kernfs_open_file *of, char *buf,
 	if (ret)
 		goto out_clear_configs;
 
-	ret = resctrl_arch_update_domains(r, io_alloc_closid);
+	ret = resctrl_arch_update_io_alloc(r, io_alloc_closid);
 
 out_clear_configs:
 	rdt_staged_configs_clear();
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507c917..caa9fe68308e5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3861,7 +3861,7 @@ static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 				goto out;
 		}
 
-		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
+		ret = resctrl_arch_init_ctrl_domains(r, rdtgrp->closid);
 		if (ret < 0) {
 			rdt_last_cmd_puts("Failed to initialize allocations\n");
 			goto out;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a51908..a5e3e4b3fd836 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -410,7 +410,12 @@ static inline u32 resctrl_get_default_ctrl(struct rdt_resource *r)
 /* The number of closid supported by this resource regardless of CDP */
 u32 resctrl_arch_get_num_closid(struct rdt_resource *r);
 u32 resctrl_arch_system_num_rmid_idx(void);
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid);
+
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
-- 
2.39.2 (Apple Git-143)

