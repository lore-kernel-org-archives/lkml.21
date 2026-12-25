Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196839;
	b=kHnQqnxkI1g8r/j/Tozsqdg6z5+UP1vCgh6M8pqHqU+K1y5Tl2k9G5RJ69t4CagJ4IGp
	 iBg4XCWTuFWVDzDxOgqWSSfgfA6AJ4I5iIUTe3HRhVgYMOO/0aPGUWu+u92fUDjm0Mdas
	 G/bCPI4A/frYm8/4rku3XMW0CP7OqoO3EcDsGxcm/rqHbEDziCebae1nT0bBTnr4jWV1l
	 fupIZ1g1n5pZ2ObquTRObXl9cdNL1fh17JWrNJpqiiRfeD9dMdbm9F1XueAFFicRqhAMn
	 IeEp5RGXjypQ2l9yi05+deyvbo3ikDRaf5s7+YtVUlxq7pA+BU1BSHyBhZw4oMIGgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vACpaFC10u/OiPR7RJXVlJKAzWr5XrJ2SrH02JPd+mI=;
	b=Vjz8idxEuvkUbptENB8u/litQJpWWFVByB+EPFdj7WmiKI7H4pMpVLbDaoWlKCvssrrG
	 xo5XJacj38C3IOtkokO7EQaY+rS2BawHWnuOXjaWs+tJl8aqJwg3aK9raSTzrwEnm9LP8
	 otC2LyWHgfyl39Cc7kaOP4qKaFc+V3wpgvFGSaEHUjlwuB8y/lwc/wPMlb/gctFpjAehj
	 U/D9RTIDt50/KBhpaGCodYp7XQptZu8UWrB8CC9YmkM/WrF1vm25lTtc7Kj/Uex3Ef8CT
	 d+rkBxiOvYk5cjx7HXgJl+8oYVOsyzf8kfe9f2T5sANKy8r6oDtAsVhRiIvLd2h9pjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SQNn9iaV;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B03606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SQNn9iaV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vA
	CpaFC10u/OiPR7RJXVlJKAzWr5XrJ2SrH02JPd+mI=; b=SQNn9iaVNR89hdAcG3
	PXz8MRAWUoy3ulVCm0T24+iJkBe7xjvE2prn5luP0kPY8SytCxguX+iAZPEktEDk
	9O7BUqAgj7SS3yDPzrrXNXBWvKCIFVSduLrBn/sDXvT3G3zCCYDlPQxpFSBjWqcZ
	EPLNOmi721rTlRhOSzsSpyIcQ=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCX3zlETi5r02D9RQ--.24717S2;
	Fri, 25 Dec 2026 19:06:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brett.creeley@amd.com
Cc: dave.jiang@intel.com,
	jgg@ziepe.ca,
	saeedm@nvidia.com,
	zhiw@nvidia.com,
	jic23@kernel.org,
	linux-kernel@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] fwctl/pds: bound query entry counts
Date: Fri, 25 Dec 2026 11:06:44 +0000
Message-Id: <20261225110644.158438-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCX3zlETi5r02D9RQ--.24717S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ww13KF1DAF1UtF13JFW7twb_yoW3JrW7pF
	s3AF1Iqr4UJF17Xw12yrZ7AFy5urW8u347JFy3Kasa9a47Jr1vqF1DXry8trWkCF92qwnF
	vw1qka1qgw4UGr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pijg43UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwULGWsuTkXdPgAA31

The PDS firmware query writes endpoint and operation lists into a PAGE_SIZE
coherent buffer and supplies num_entries in that buffer. The driver uses that
count for indexed reads and writes without checking that all entries fit.
An oversized count can therefore make the driver access past the DMA buffer,
and later loops can trust a changed count from the same DMA memory.

Check the count against the entry size and page capacity before iterating.
Keep the validated endpoint and operation counts in driver-owned fields for
subsequent RPC scans and cleanup, and propagate query errors to the caller.

Fixes: 92c66ee829b9 ("pds_fwctl: add rpc and query support")

---
Tested: ASan/UBSan models reproduce endpoint over-read, operation over-write, and an over-read after a simulated DMA count change. Patched capacity checks and saved-count cases pass.
Reproduction material: https://gist.github.com/shaos26/1fe03b227ca74a7078ea5f412bef73bb

drivers/fwctl/pds/main.c | 56 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/drivers/fwctl/pds/main.c b/drivers/fwctl/pds/main.c
index 01abc7e83975..dad57dacee83 100644
--- a/drivers/fwctl/pds/main.c
+++ b/drivers/fwctl/pds/main.c
@@ -24,6 +24,7 @@ struct pdsfc_uctx {
 
 struct pdsfc_rpc_endpoint_info {
 	u32 endpoint;
+	u32 num_operations;
 	dma_addr_t operations_pa;
 	struct pds_fwctl_query_data *operations;
 	struct mutex lock;	/* lock for endpoint info management */
@@ -34,6 +35,7 @@ struct pdsfc_dev {
 	struct pds_auxiliary_dev *padev;
 	u32 caps;
 	struct pds_fwctl_ident ident;
+	u32 num_endpoints;
 	dma_addr_t endpoints_pa;
 	struct pds_fwctl_query_data *endpoints;
 	struct pdsfc_rpc_endpoint_info *endpoint_info;
@@ -104,6 +106,12 @@ static int pdsfc_identify(struct pdsfc_dev *pdsfc)
 	return err;
 }
 
+static bool pdsfc_query_data_fits(size_t entry_size, u32 num_entries)
+{
+	return num_entries <=
+	       (PAGE_SIZE - sizeof(struct pds_fwctl_query_data)) / entry_size;
+}
+
 static void pdsfc_free_endpoints(struct pdsfc_dev *pdsfc)
 {
 	struct device *dev = &pdsfc->fwctl.dev;
@@ -113,7 +121,7 @@ static void pdsfc_free_endpoints(struct pdsfc_dev *pdsfc)
 	if (!pdsfc->endpoints)
 		return;
 
-	num_endpoints = le32_to_cpu(pdsfc->endpoints->num_entries);
+	num_endpoints = pdsfc->num_endpoints;
 	for (i = 0; pdsfc->endpoint_info && i < num_endpoints; i++)
 		mutex_destroy(&pdsfc->endpoint_info[i].lock);
 	vfree(pdsfc->endpoint_info);
@@ -121,6 +129,7 @@ static void pdsfc_free_endpoints(struct pdsfc_dev *pdsfc)
 	dma_free_coherent(dev->parent, PAGE_SIZE,
 			  pdsfc->endpoints, pdsfc->endpoints_pa);
 	pdsfc->endpoints = NULL;
+	pdsfc->num_endpoints = 0;
 	pdsfc->endpoints_pa = DMA_MAPPING_ERROR;
 }
 
@@ -130,7 +139,7 @@ static void pdsfc_free_operations(struct pdsfc_dev *pdsfc)
 	u32 num_endpoints;
 	int i;
 
-	num_endpoints = le32_to_cpu(pdsfc->endpoints->num_entries);
+	num_endpoints = pdsfc->num_endpoints;
 	for (i = 0; i < num_endpoints; i++) {
 		struct pdsfc_rpc_endpoint_info *ei = &pdsfc->endpoint_info[i];
 
@@ -138,19 +147,22 @@ static void pdsfc_free_operations(struct pdsfc_dev *pdsfc)
 			dma_free_coherent(dev->parent, PAGE_SIZE,
 					  ei->operations, ei->operations_pa);
 			ei->operations = NULL;
+			ei->num_operations = 0;
 			ei->operations_pa = DMA_MAPPING_ERROR;
 		}
 	}
 }
 
 static struct pds_fwctl_query_data *pdsfc_get_endpoints(struct pdsfc_dev *pdsfc,
-							dma_addr_t *pa)
+							dma_addr_t *pa,
+							u32 *num_entries_out)
 {
 	struct device *dev = &pdsfc->fwctl.dev;
 	union pds_core_adminq_comp comp = {0};
 	struct pds_fwctl_query_data *data;
 	union pds_core_adminq_cmd cmd;
 	dma_addr_t data_pa;
+	u32 num_entries;
 	int err;
 
 	data = dma_alloc_coherent(dev->parent, PAGE_SIZE, &data_pa, GFP_KERNEL);
@@ -177,7 +189,16 @@ static struct pds_fwctl_query_data *pdsfc_get_endpoints(struct pdsfc_dev *pdsfc,
 		return ERR_PTR(err);
 	}
 
+	num_entries = le32_to_cpu(data->num_entries);
+	if (!pdsfc_query_data_fits(sizeof(struct pds_fwctl_query_data_endpoint),
+				   num_entries)) {
+		dev_err(dev, "Invalid endpoint count %u\n", num_entries);
+		dma_free_coherent(dev->parent, PAGE_SIZE, data, data_pa);
+		return ERR_PTR(-EINVAL);
+	}
+
 	*pa = data_pa;
+	*num_entries_out = num_entries;
 
 	return data;
 }
@@ -188,11 +209,12 @@ static int pdsfc_init_endpoints(struct pdsfc_dev *pdsfc)
 	u32 num_endpoints;
 	int i;
 
-	pdsfc->endpoints = pdsfc_get_endpoints(pdsfc, &pdsfc->endpoints_pa);
+	pdsfc->endpoints = pdsfc_get_endpoints(pdsfc, &pdsfc->endpoints_pa,
+					       &pdsfc->num_endpoints);
 	if (IS_ERR(pdsfc->endpoints))
 		return PTR_ERR(pdsfc->endpoints);
 
-	num_endpoints = le32_to_cpu(pdsfc->endpoints->num_entries);
+	num_endpoints = pdsfc->num_endpoints;
 	pdsfc->endpoint_info = vcalloc(num_endpoints,
 				       sizeof(*pdsfc->endpoint_info));
 	if (!pdsfc->endpoint_info) {
@@ -210,7 +232,8 @@ static int pdsfc_init_endpoints(struct pdsfc_dev *pdsfc)
 }
 
 static struct pds_fwctl_query_data *pdsfc_get_operations(struct pdsfc_dev *pdsfc,
-							 dma_addr_t *pa, u32 ep)
+							 dma_addr_t *pa, u32 ep,
+							 u32 *num_entries_out)
 {
 	struct pds_fwctl_query_data_operation *entries;
 	struct device *dev = &pdsfc->fwctl.dev;
@@ -248,10 +271,18 @@ static struct pds_fwctl_query_data *pdsfc_get_operations(struct pdsfc_dev *pdsfc
 		return ERR_PTR(err);
 	}
 
+	num_entries = le32_to_cpu(data->num_entries);
+	if (!pdsfc_query_data_fits(sizeof(*entries), num_entries)) {
+		dev_err(dev, "Invalid operation count %u for endpoint %u\n",
+			num_entries, ep);
+		dma_free_coherent(dev->parent, PAGE_SIZE, data, data_pa);
+		return ERR_PTR(-EINVAL);
+	}
+
 	*pa = data_pa;
 
 	entries = (struct pds_fwctl_query_data_operation *)data->entries;
-	num_entries = le32_to_cpu(data->num_entries);
+	*num_entries_out = num_entries;
 	dev_dbg(dev, "num_entries %d\n", num_entries);
 	for (i = 0; i < num_entries; i++) {
 
@@ -304,7 +335,7 @@ static int pdsfc_validate_rpc(struct pdsfc_dev *pdsfc,
 		return -EINVAL;
 	}
 
-	num_entries = le32_to_cpu(pdsfc->endpoints->num_entries);
+	num_entries = pdsfc->num_endpoints;
 	for (i = 0; i < num_entries; i++) {
 		if (pdsfc->endpoint_info[i].endpoint == rpc->in.ep) {
 			ep_info = &pdsfc->endpoint_info[i];
@@ -323,10 +354,13 @@ static int pdsfc_validate_rpc(struct pdsfc_dev *pdsfc,
 
 		operations = pdsfc_get_operations(pdsfc,
 						  &ep_info->operations_pa,
-						  rpc->in.ep);
+						  rpc->in.ep,
+						  &ep_info->num_operations);
 		if (IS_ERR(operations)) {
+			int err = PTR_ERR(operations);
+
 			mutex_unlock(&ep_info->lock);
-			return -ENOMEM;
+			return err;
 		}
 		ep_info->operations = operations;
 	}
@@ -334,7 +368,7 @@ static int pdsfc_validate_rpc(struct pdsfc_dev *pdsfc,
 
 	/* reject unsupported and/or out of scope commands */
 	op_entry = (struct pds_fwctl_query_data_operation *)ep_info->operations->entries;
-	num_entries = le32_to_cpu(ep_info->operations->num_entries);
+	num_entries = ep_info->num_operations;
 	for (i = 0; i < num_entries; i++) {
 		if (PDS_FWCTL_RPC_OPCODE_CMP(rpc->in.op, le32_to_cpu(op_entry[i].id))) {
 			if (scope < op_entry[i].scope)

