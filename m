Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400105;
	b=WK9IiLjrQlU4ZtkvUDSsoms0l39HySJvcEoyrERdniF6MKauSpl9fzc/3KUQFG0xX5zK
	 VR32LkTjUOZuC9sQLLOBs12+rZtVtlgPC9WT5IExtBYeUxUZHyWpeG+GdWIAQcPGljqfZ
	 3LZDmvM90Fy8mR8HARN144502sGUNpXyBEeAMA08nogStwJr1c4GcCBdLXhgoZ0fKh6G+
	 oc7aep3l+QxLgsiTBzwn42L0IAxtATxYfkIJd2xPZeRb/y/nOnwf9gjAVisqqX9RVNgFN
	 7p4+UEBoDA+Awbx21BxzNY6tlKAyq+O/tfP/Vn4LtNzHuS/FBtE9I75/OkSwW3J2kuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
	b=azZmzux9dUquMxmO7D8DUFsD4wkoiTzKMaaA77RhCx8WmWlqQNwCrNj+j4jPYZlTpxlJ
	 CjD2yOukI91UT7G1us1qQBTD+Uf3VzB/f2vFAeyD9mA+Zsmwd4tpmZzSLCJ4oYXROZHgJ
	 mjzZFMtClGlm//4IP1Jc6qBxswVuu8ieigejche0I9rqPlGKKgTNTdAPCNW/5y6jeq+RH
	 Fz7hA0tEQ1/5PjaJQFAHazGY1x3PjW4zg4W04jjEd3vy51MozApbHJl90fn63Glp+OZxb
	 y6Xz8idCKwI1AsoSj9mpcl5ZNbHHwhkeZynjqbgWGtOhK2MgGmPlr9Z2UAlZ9OVfXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AlhhbAfY;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3BB606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3BB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AlhhbAfY
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-94a7cf5badbso150687485a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:01:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400104; x=1797004904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
        b=1+Iayrzax6gzfOT0MHGeIed7orcHwH+qwh1J6TjVoJVVIu9K9G//cYLavxgYwSlmMn
         D9oTmIae5jm/RiQuy4BZzoorYXHCKJDVg/GWpf70aGAh0zoNHGJWIEZvqIgDikxy6OWx
         pGczPUSVqT+SKErsK8QuDdPKzu4Vit3jkv46T3Sjdkf0j9xeArO5LnSsLii4LLX71UcM
         slJydoLBTjHOMmZanYmhtZhlnpxfgKR1Z4Y9axDJ0umHFVilb2l+lN0vKpKsJ9/JyP9p
         jdzG9WvOD/AxwvwECCFT3MPl5UaqTFgBNfzZO+TnWP3lwgZkZUJLZEx/TEcYlBUpqyo+
         NnoA==
X-Forwarded-Encrypted: i=1; AL+hErHjqRqJfnyTI6+uxqQMevaIUVcRN5xqptKjlGeYulo980KFaqjF6QmQvoAzQ7HFek/PXnEOWLdMlAIKzGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UTznDh1p6MmB7EqWOfqeknbtsIpHP5IU1CmsDi+BBjfooHo0K
	mBkZniBTJ3QaJdUtxbAAdmbTyrswOh1pNTuO80oZ3VgJH8OsnQhfsl0Ztd4PThBO/aZy7Amkhte
	kPxm5EQQefA19CtLIdvlNKJASn8DT10488nsbf4o2MEOrUeuwnD36DOm710tKHB3+5/PzUhRAv3
	qlDAbLLfFkIllpEEigMA+teZB+rk4xUwpb/+khintVEj6vswkgASu/YWEHroGoxiYzJfh/Cjw80
	HFklZWA+B/tYsbZLT8E
X-Gm-Gg: AZFdTZeCBVA3F8pFq9e3ULZKzq6fFfaARyqJYNrPyH9ESE4fu07wLBHoJOt/uV7pRRK
	liPY3FqoxU5V6L81IAmWsxRklxuE8+FPxrDXsehNB9g5eZ2NkwQOU+4GEpBA0Ngty3FB/ILozBA
	7tNxLouTlri3gDyJ3RLN69gTo0hgBusn65qfs8dw+19DVvIp0qJUYwhugO5EV40+CRN2YmpeaZe
	jn5gD8YyceMkBRijtDsylN9fecANe+sYhn+9xRKdPCIpzyRR7hxKQ4V3WyaPTPimoB78/9iizce
	5Bb0R4Sd3rxO13oqou4m+cWbAl6RHCNeOSAn29Uxys8ac2qGL5JOMfHoxh26SI523pFeHPpMHoD
	lNr0czFw5Lzs5r3tSHXBEChCK6pNA35tS74K4ZvyoordiiAgFAkAFr0v/v6dCTn49iuncUrmujO
	GjOgluamFb7kiSoqiIXj+ZPrYkwvJU56Z1Mj8w
X-Received: by 2002:a05:620a:480b:b0:949:73f3:837 with SMTP id af79cd13be357-94a82bdddf9mr387224785a.24.1796400104323;
        Fri, 04 Dec 2026 08:01:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e73faccsm21699885a.6.2026.12.04.08.01.44
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:01:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990c957f129so2067922241.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400103; x=1797004903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFWzFIjDZWEPhPAx/cG3ti3lRJQ8vNDVoac7IHycnDg=;
        b=AlhhbAfYdojJ+a5V5pB0qEgeRbZxwe/wZAZ4EBHDpmCKTnhRz5asB1MG8058xLqbEp
         2gxZWHk9yZLLcPWOsVJqjGGiTHBzvE8P1903kPYkH/xK5JN4HaxD/oOQ0mXU4/8PSV4F
         rUxRmrdjAr8Ompw5T5byUwgD1BX0lxZGofIsc=
X-Forwarded-Encrypted: i=1; AL+hErFIkg4Ge1yhz4qPiB1NlJWmBGDmMnMK4yjhq4hSABpS0Q2LbNXbG9KvQY6IXDEN6hJ+LPecyY5YsW78TDo=@vger.kernel.org
X-Received: by 2002:a05:6102:510b:b0:7d2:ca2b:ad5b with SMTP id ada2fe7eead31-7dad6b46323mr4204876137.42.1796400103392;
        Fri, 04 Dec 2026 08:01:43 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7d2:ca2b:ad5b with SMTP id ada2fe7eead31-7dad6b46323mr4204770137.42.1796400102651;
        Fri, 04 Dec 2026 08:01:42 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:41 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 06/13] RDMA/bng_re: Add PD verbs
Date: Fri,  4 Dec 2026 07:47:58 -0800
Message-ID: <20261204155249.1002019-7-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>

This patch adds below verbs.
- bng_re_alloc_pd
- bng_re_dealloc_pd

Signed-off-by: Suresh Rupanagudi <suresh.rupanagudi@broadcom.com>
Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Signed-off-by: Sachin Holla <sachin.holla@broadcom.com>
---
 drivers/infiniband/hw/bng_re/bng_dev.c   |  3 ++
 drivers/infiniband/hw/bng_re/bng_res.c   |  7 +++-
 drivers/infiniband/hw/bng_re/bng_res.h   |  3 ++
 drivers/infiniband/hw/bng_re/bng_sp.c    | 27 ++++++++++++++-
 drivers/infiniband/hw/bng_re/bng_sp.h    |  8 +++++
 drivers/infiniband/hw/bng_re/bng_verbs.c | 43 ++++++++++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h |  8 +++++
 include/uapi/rdma/bng_re-abi.h           |  5 +++
 8 files changed, 102 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bng_re/bng_dev.c b/drivers/infiniband/hw/bng_re/bng_dev.c
index 34b65b52e7a2..cec881c28640 100644
--- a/drivers/infiniband/hw/bng_re/bng_dev.c
+++ b/drivers/infiniband/hw/bng_re/bng_dev.c
@@ -42,6 +42,9 @@ static const struct ib_device_ops bng_re_dev_ops = {
 	.mmap_free		= bng_re_mmap_free,
 	.add_gid		= bng_re_add_gid,
 	.del_gid		= bng_re_del_gid,
+	.alloc_pd		= bng_re_alloc_pd,
+	.dealloc_pd		= bng_re_dealloc_pd,
+	INIT_RDMA_OBJ_SIZE(ib_pd, bng_re_pd, ib_pd),
 	INIT_RDMA_OBJ_SIZE(ib_ucontext, bng_re_ucontext, ib_uctx),
 };
 
diff --git a/drivers/infiniband/hw/bng_re/bng_res.c b/drivers/infiniband/hw/bng_re/bng_res.c
index 08ac4d62fd57..471f3bfb71f7 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.c
+++ b/drivers/infiniband/hw/bng_re/bng_res.c
@@ -409,6 +409,7 @@ static int bng_res_alloc_dpi_tbl(struct bng_re_res *res,
 
 void bng_res_free_tbls(struct bng_re_res *res)
 {
+	ida_destroy(&res->pd_ida);
 	mutex_lock(&res->dpi_tbl_lock);
 	bng_res_free_dpi_tbl(&res->dpi_tbl);
 	mutex_unlock(&res->dpi_tbl_lock);
@@ -419,10 +420,12 @@ int bng_res_alloc_init_tbls(struct bng_re_res *res)
 {
 	int rc;
 
+	ida_init(&res->pd_ida);
+
 	rc = bng_res_alloc_dpi_tbl(res, res->dattr);
 	if (rc) {
 		dev_err(&res->pdev->dev, "DPI tbl alloc failed\n");
-		return rc;
+		goto free_pd_ida;
 	}
 
 	rc = bng_sp_alloc_sgid_tbl(&res->sgid_tbl,
@@ -436,6 +439,8 @@ int bng_res_alloc_init_tbls(struct bng_re_res *res)
 
 free_dpi_tbl:
 	bng_res_free_dpi_tbl(&res->dpi_tbl);
+free_pd_ida:
+	ida_destroy(&res->pd_ida);
 
 	return rc;
 }
diff --git a/drivers/infiniband/hw/bng_re/bng_res.h b/drivers/infiniband/hw/bng_re/bng_res.h
index 77e7c5569833..0c7b7c286a35 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.h
+++ b/drivers/infiniband/hw/bng_re/bng_res.h
@@ -8,6 +8,7 @@
 #include "xid_allocator.h"
 #include <linux/bnge/hsi.h>
 #include <linux/sizes.h>
+#include <linux/idr.h>
 
 #define BNG_NQE_MAX_CNT		(128 * 1024)
 
@@ -226,6 +227,8 @@ struct bng_re_res {
 	struct xid_manager		*qp_xids;
 	struct xid_manager		*ah_xids;
 	struct bng_re_sgid_tbl		sgid_tbl;
+	/* PD ids, 0 .. dattr->max_pd - 1 */
+	struct ida			pd_ida;
 };
 
 #define to_bng_re_res(ptr, member)	container_of(ptr, struct bng_re_res, member)
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.c b/drivers/infiniband/hw/bng_re/bng_sp.c
index 83921f23a423..786d591a91b3 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.c
+++ b/drivers/infiniband/hw/bng_re/bng_sp.c
@@ -98,7 +98,7 @@ int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw)
 	attr->max_mw = le32_to_cpu(sb->max_mw);
 
 	attr->max_mr_size = le64_to_cpu(sb->max_mr_size);
-	attr->max_pd = 64 * 1024;
+	attr->max_pd = le32_to_cpu(sb->max_pd);
 	attr->max_raw_ethy_qp = le32_to_cpu(sb->max_raw_eth_qp);
 	attr->max_ah = le32_to_cpu(sb->max_ah);
 
@@ -329,3 +329,28 @@ int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update)
 		index, hw_id, sgid_tbl->active);
 	return 0;
 }
+
+/*
+ * PD ids are software only, no firmware command is involved. They are
+ * handed out by an IDA and range over 0 .. max_pd - 1.
+ */
+int bng_sp_alloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd)
+{
+	u32 max_pd = res->dattr->max_pd;
+	int id;
+
+	if (!max_pd)
+		return -ENOSPC;
+
+	id = ida_alloc_max(&res->pd_ida, max_pd - 1, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	pd->id = id;
+	return 0;
+}
+
+void bng_sp_dealloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd)
+{
+	ida_free(&res->pd_ida, pd->id);
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.h b/drivers/infiniband/hw/bng_re/bng_sp.h
index c93fe6ec0bcc..e3fa2bcbeae2 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.h
+++ b/drivers/infiniband/hw/bng_re/bng_sp.h
@@ -52,6 +52,10 @@ static inline bool bng_re_is_internal_queue_memory(u16 dev_cap_flags)
 	return dev_cap_flags & CREQ_QUERY_FUNC_RESP_SB_INTERNAL_QUEUE_MEMORY;
 }
 
+struct bng_sp_pd {
+	u32	id;
+};
+
 int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw);
 
 int bng_sp_alloc_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl, u16 size);
@@ -66,4 +70,8 @@ int bng_sp_add_sgid(struct bng_re_sgid_tbl *sgid_tbl,
 
 int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update);
 
+int bng_sp_alloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd);
+
+void bng_sp_dealloc_pd(struct bng_re_res *res, struct bng_sp_pd *pd);
+
 #endif
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.c b/drivers/infiniband/hw/bng_re/bng_verbs.c
index 59fa84040476..95317907d612 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.c
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.c
@@ -459,3 +459,46 @@ int bng_re_del_gid(const struct ib_gid_attr *attr, void **context)
 
 	return rc;
 }
+
+int bng_re_alloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata)
+{
+	struct bng_re_pd *pd = container_of(ib_pd, struct bng_re_pd, ib_pd);
+	struct ib_device *ibdev = ib_pd->device;
+	struct bng_re_dev *rdev = container_of(ibdev, struct bng_re_dev, ibdev);
+	int rc;
+
+	pd->rdev = rdev;
+
+	rc = ib_is_udata_in_empty(udata);
+	if (rc)
+		return rc;
+
+	rc = bng_sp_alloc_pd(&rdev->bng_res, &pd->sp_pd);
+	if (rc) {
+		ibdev_err(&rdev->ibdev, "Failed to allocate PD: %d\n", rc);
+		return rc;
+	}
+
+	if (udata) {
+		struct bng_re_pd_resp resp = {};
+
+		resp.pdid = pd->sp_pd.id;
+		rc = ib_respond_udata(udata, resp);
+		if (rc) {
+			ibdev_err(&rdev->ibdev, "Failed to copy PD udata\n");
+			bng_sp_dealloc_pd(&rdev->bng_res, &pd->sp_pd);
+			return rc;
+		}
+	}
+
+	return 0;
+}
+
+int bng_re_dealloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata)
+{
+	struct bng_re_pd *pd = container_of(ib_pd, struct bng_re_pd, ib_pd);
+	struct bng_re_dev *rdev = pd->rdev;
+
+	bng_sp_dealloc_pd(&rdev->bng_res, &pd->sp_pd);
+	return 0;
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.h b/drivers/infiniband/hw/bng_re/bng_verbs.h
index 0357ec9afda4..d73ffb34a56e 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.h
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.h
@@ -28,6 +28,12 @@ struct bng_re_user_mmap_entry {
 	u8 mmap_flag;
 };
 
+struct bng_re_pd {
+	struct ib_pd		ib_pd;
+	struct bng_re_dev	*rdev;
+	struct bng_sp_pd	sp_pd;
+};
+
 int bng_re_query_device(struct ib_device *ibdev, struct ib_device_attr *ib_attr,
 			struct ib_udata *udata);
 int bng_re_modify_device(struct ib_device *ibdev, int device_modify_mask,
@@ -47,4 +53,6 @@ int bng_re_mmap(struct ib_ucontext *context, struct vm_area_struct *vma);
 void bng_re_mmap_free(struct rdma_user_mmap_entry *rdma_entry);
 int bng_re_add_gid(const struct ib_gid_attr *attr, void **context);
 int bng_re_del_gid(const struct ib_gid_attr *attr, void **context);
+int bng_re_alloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata);
+int bng_re_dealloc_pd(struct ib_pd *ib_pd, struct ib_udata *udata);
 #endif /* __BNG_RE_VERBS_H__ */
diff --git a/include/uapi/rdma/bng_re-abi.h b/include/uapi/rdma/bng_re-abi.h
index d5cda958b0f8..3f571fd35a23 100644
--- a/include/uapi/rdma/bng_re-abi.h
+++ b/include/uapi/rdma/bng_re-abi.h
@@ -39,4 +39,9 @@ struct bng_re_uctx_resp {
 	__aligned_u64 uc_db_mmap_key;
 };
 
+struct bng_re_pd_resp {
+	__u32 pdid;
+	__u32 comp_mask;
+};
+
 #endif /* __BNG_RE_UVERBS_ABI_H__*/
-- 
2.43.5

