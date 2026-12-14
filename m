Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244872;
	b=b0jjUsLfKpFTMa9Bm4OwC3VQP2c/y3fNLS6YuevlmvvB/c8AHxCNZYrStbliK5JF+EA+
	 EIAFzBmXIKQw2Jz6ptRJwRYhRgS3xZtZ1xSYDNvximLKESJu2cJRtPBW1npmMBNjojBOY
	 4pnj/k8MmqmXgORZhuAGVEPCV5JSQV4qn5EovMcWT1WnenQjzf+cbap/k4lz/o4xI9rXs
	 jJ/U4jjxzVWX2hmlHG7XWBCfbWoequ9FKQ2/gkjAPSByk2N36VEnxLvQGEIIWd48cyINy
	 ug/WXk7pwm2uKeh9UCQ7meYOc4L0E/Ra8pBDBjdV9Tpr9oztw7+3WeCnhdnDmzk2kpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244872;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HLWbFZls4Pbx1bnKWCI/Eq+a9BnqsosvcsLiO50vz/0=;
	b=Qscq5nGD745autsAaIqyDNAYocINmPFD0Zluwvrr5bUqPYQ0gOSn/0RUBQkAmeczV0vT
	 5SKRN2aw2ZgbUMY4DwW4SUcQGYIhoJ0aPL2wbSiVgeuBi2/1zPylyPyi91q/q53esTQOP
	 Jz3ICjxreXRC2LZ4UoXafK/tAVtj1e5ColJq/r/4YuRqTW/CpD+2RpvKAlIIjsk+xwiOJ
	 MORYcS22XBwzxWMpAjTJOQmGo9IotYQIttrPaM510RnOidUxI5+1rcGSdj44BVrL63fCC
	 A0RIfp5bhEanPoJhAy5qbulKaCLRBjWF6LT1Jm8EwnbkeJVqGpJcfuhba2znQjYAhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qEnpsPnk;
	arc=none smtp.remote-ip=95.215.58.158
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F74606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qEnpsPnk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GATfGV2Vhx8MRDR3DmCBcTVHoFxyKAZ2AZU8jgkbUno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244869; v=1; x=1797849669;
 b=qEnpsPnkUeRmnAZxT/lB/ILR47nXr+4OpvXgsmtT2L514tLUaeyBlpIlZ+ki0KOYFiixkxeO
 GJ/ldW/XXgoNtqbG/eH6abdxPkBmpfkCUefNcCpWe1J+XRjk6+bPS79xLRn+zNatgGAvdHTTSGh
 fk0HpRutkKvbl0vbdCnpxpOg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id f498cef3e8f58936;
	Mon, 14 Dec 2026 10:41:07 +0000
X-Mizu-Trace-ID: f498cef3e8f58936
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 1/6] mm/ksm: factor out ksm_scan_vma_next_page() from scan_get_next_rmap_item()
Date: Mon, 14 Dec 2026 18:40:59 +0800
Message-Id: <20261214104059.403443-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Extract the page table walk logic for finding the next candidate page
within a VMA into a dedicated pure helper ksm_scan_vma_next_page(). By
passing the current address and returning the updated address via an
output parameter, all updates to ksm_scan.address remain centralized in
scan_get_next_rmap_item().

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index cfa700425418..9bc15dd98475 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2746,6 +2746,27 @@ static struct ksm_mm_slot *scan_get_first_mm(void)
 	return mm_slot;
 }
 
+static struct page *ksm_scan_vma_next_page(struct vm_area_struct *vma,
+					   unsigned long addr,
+					   unsigned long *next_addr,
+					   struct folio **out_folio)
+{
+	struct ksm_next_page_arg ksm_next_page_arg;
+	int found;
+
+	found = walk_page_range_vma(vma, addr, vma->vm_end,
+				    &ksm_next_page_ops, &ksm_next_page_arg);
+	if (found > 0) {
+		*out_folio = ksm_next_page_arg.folio;
+		*next_addr = ksm_next_page_arg.addr;
+		return ksm_next_page_arg.page;
+	}
+
+	VM_WARN_ON_ONCE(found < 0);
+	*next_addr = vma->vm_end - PAGE_SIZE;
+	return NULL;
+}
+
 static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 {
 	struct mm_struct *mm;
@@ -2805,29 +2826,15 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 			ksm_scan.address = vma->vm_end;
 
 		while (ksm_scan.address < vma->vm_end) {
-			struct ksm_next_page_arg ksm_next_page_arg;
-			struct page *tmp_page = NULL;
+			struct page *tmp_page;
 			struct folio *folio;
 
 			if (ksm_test_exit(mm))
 				goto no_vmas;
 
-			int found;
-
-			found = walk_page_range_vma(vma, ksm_scan.address,
-						    vma->vm_end,
-						    &ksm_next_page_ops,
-						    &ksm_next_page_arg);
-
-			if (found > 0) {
-				folio = ksm_next_page_arg.folio;
-				tmp_page = ksm_next_page_arg.page;
-				ksm_scan.address = ksm_next_page_arg.addr;
-			} else {
-				VM_WARN_ON_ONCE(found < 0);
-				ksm_scan.address = vma->vm_end - PAGE_SIZE;
-			}
-
+			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
+							  &ksm_scan.address,
+							  &folio);
 			if (tmp_page) {
 				flush_anon_page(vma, tmp_page, ksm_scan.address);
 				flush_dcache_page(tmp_page);
-- 
2.34.1

