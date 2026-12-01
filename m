Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162945;
	b=iEqLWovl6zio2pVBGX2fDvZ9a6iyaCrN3OYqaHRkISWV8dyyrP4ZqDpC0hKTAPHQQL8R
	 icgeYYSgtvWm5MyFB5HqAlB8yd3Kg1OcAEGPirlSxfx5Q20/gPPj02A9H3sJ5rNKnCMis
	 qCcJnO61t9vD80feS3mSZFZDAINLLrNbhdLB0OayklYempjRslJLKYl7sk3w4dpdgHyly
	 pytXV+vWUZni77rH7hcoiixy0cZm872b1oErUcSZnU7Ld0jykkf/iLUAmD6HgCpASgBcf
	 7KJKe+ShsU0NUhh5PHhr/+KNA9fE4zeStFKZvT3LMw1SvOPuBfi/I2Xf9p0D7YZeg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
	b=MNvOae0QTYOfp2EeqEf8ff/pq51skyKLbbO5CVK6o+vkR3FkyQNDCd+JCgNXzbm6rVuF
	 MnpllnVPAmlDajEWOidSJU4wfzuuGlMQWtGwLvoHL3Azmt0qjs8TvtQSxx5dsGtFSvVJ2
	 ayOg53e+3Lo8tmD2pNjJjLz1ZhrLIIJ8WsPIencXQgI0NAQ9a/afaJvJ9ey/lifdmff71
	 S5u4o079cPZuFhg0spFD8hcK7B8iA4wAkSl/6oUyfA/DH/GcCot/FPhKURr6IEmAiX/xz
	 ELya6165cHWrwDNxDjuuxA+xJ0b5qLZ9lvribg7hBpkKyySbzhJD9PXyJVD0j0S5FHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFA1606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFA1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EhmcgE7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMg9BkG8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0t872884823
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 22:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=; b=EhmcgE7hYn4NzCoM
	O4959upybaZvfvgcFJLDSkWp81eGDuYwlLv1MsmP3kJULScwHLkDp5yIUVJlRwOo
	mYbKpAUmEirpcZzmQc1knfYeFvdOqIkOLHfyiQO8dkAvCwTtB+UZwcqfK0t3WwAH
	yVlqGhdqp7ocQ3BrBgQVIDxRZ/c+ujwhzShUH4QtB0IPHYYlJAtH+MsWXOS0PUzt
	YzSnK02jXGN1UfugerL1U9unE4rx03jVLuK+gj6k19faBBcEyv+yTP5F4+uooulJ
	NS9x9prADFBCseHPDn9IK/dIiYUXWBcVB5I+9xnNMxvgqQPMI0gKWJGxXbmSR0ow
	jY9yHw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax0tna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so13643368eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162944; x=1796767744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=JMg9BkG82GikG9LXJZZE8hlDtNO68GFkgg/TZb2w0jMCaPoX2BmmeNudew4A3wNXui
         vHwssNqERw+xyUikLHhogkCHxDbNHvuLMb/NbiS/xn00J+AGP8NEqulXTsHnc6IOqy6W
         GVxHOZzr1aSqr7fn0M6W3uGlbJmXN4kqfcW1dr++nF5XublHemAs6JnalchzCw7CyKti
         BDl2qx0axfRi6Aa3eQdhAOk2WIFiZqHK6Vh/WtwZhzB6uZxzvCbcYWeD97sV6p+JkxkC
         yxLhuWrXJnOz6vXvn10gN2g2eiKBud0RTsrx7L8wHl4u+fMuxe3YR9cDqM5QKhRg9Lnu
         CWLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162944; x=1796767744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=1/RfVd45IGsxBdAzUY13cnxhshWhrSG4has3GNMlsu+SLK9mR8RODzrtBEwRqzGu2x
         HSpWB2S7UN6DFHGMd3OjvWHSqzJFHx29t94jhwnHZFe8f4MjtsqxSVeLHHhEsM628LNF
         lh2XYS9p3tppoSiKHelV25AniFcHDaL3dvB7dyq1rdCVSB6mpK5aZx7KMITa2fYtQnFE
         kLl9WV1W5iNc/VfWuwiMKDd8jyybONuH7FLWe3y2gFBtXvcdkhyt7pa/uKzwRxF8WbRr
         ZE87WmObDTzPJbbLig2hoHqJHiFa2TglBQGomMLRNYWfgxLT3igBb7NRSqivXoXwuMqI
         NW2g==
X-Forwarded-Encrypted: i=1; AL+hErHItNtBky4iEOjjWpr1LAfDQFUA36yHj+JCduBUv2raGCjqRFh0lNoqEBJuy5/5YDzioofud1EmIBf/sNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RQqYcrePZ7yfLFnyXHezjh/WI2Yi7MkLT+6qIpOdnrHPOYxKf
	lsPikouEojC1XP04arVa+e1UrXSyuRZbZiRMQ9l1FIcE+OGQe3DJm91+tQR1WkYQJtbI1vVhcU2
	62c4cyG9w4zSH10EIuD+tUi+VLNO+IcSzd1JTsQV691X/GRYcb5wksYyfcy+Gpe8p6Hk=
X-Gm-Gg: AZFdTZfaGr9AIdBMf7Ie27HOMQlMMXEvg6j4dd1iyBO1Sv0ZeLMvuUQKSqESV/s9nnp
	SFc7Yhl6Ce6Y1KmUPH+YoYqpa8DmUiRImDBiStKAzvpUm+VgMH5m3cM1R+0O1ZPFPxfY4Vdw0Mf
	1TF3O1gJLe0BiXqu7dNl9bJfXkNX3RrVF96N7Pxn+76cEPdqlkvBwiPPMJCwbDU01azc1D7YoJF
	GuDTVqz3mYdfnfT/MGgNWysmzKURQivIgjfeI7F/x6lxZ+1g4eZVem7t3MWtaTi+IxB1WeFSCm1
	aeq8uCqqgodkvbo7wnTlkHxwx50zGYutz1I+lg176SIrUWPoY7SApP2fKxnwAQslyaUEPriZFWk
	z7ff9d/3CBBflVPI6nwW++Ze+aeQBhncLNBH81sHXW8doCdVu/klkRRW5wJfuWMDVXvHrNc30mS
	F5nw2L7eAu8bC9fbUsFx3HY+Bw
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431831eec.5.1796162943752;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr18431806eec.5.1796162943160;
        Tue, 01 Dec 2026 14:09:03 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:02 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:09:00 -0800
Subject: [PATCH v7 1/4] usb: xhci: sideband: fix ring sg table for sub-page
 TRB segments
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-16k_offload_v1_b4-v7-1-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX5O23dWHSka/R
 MyS5MvIj+8zmqwbVwWoJaTAyQ16UMPr/TNewt0XDoXdachAwYBnmmASOoeqoGo77qWvzK5fEQgb
 5t7JkNUbeyGQ3X6xgSQQxwwFy3ZPbss=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0f4580 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=zbI7ttHqI6kfeEXDPioA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Donwzb59j_KhI0mlYG1ArY9jtuCyEDlZ
X-Proofpoint-ORIG-GUID: Donwzb59j_KhI0mlYG1ArY9jtuCyEDlZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX9Ov33Nj9FKj8
 AYlEM6JeoEYCQYrV4wNXFScMToGydWb0vpwKnn7l1LZgUo0RcgQNnwBL6Q6u6RvJvYDPiDbUqzj
 JFc7gzhTGqECEONR/TUbNus8fy52u3sxnXYjrbLo+GhGn/rKCQ8Etz0JotK7DhrcE2TAZFAYM73
 +iH3UvoTMCJc59QhDBb/oo9Y3WSWbi4bfTXRCGrZzy2wzWJgRkD3B8JqCyTFXMqC4cp4o3rcAg4
 Hbay7MMmutNjIXo9bav+GngzxLjN+Qmui5EykxFo4cVZDmkgBvJoAH1quaP6006Muo2LgPh4GMW
 yRRe82fmWiEddW1FfR8sQmX0pcYY0UlvoTHhxsKQd7rIJ2gpgvuz/Ohf7N27mQLtMeHxsxtLsJm
 WHXf+G0mKKU8f/vuB++vuqBSc2qqU7cS3FwqGfi8bnDqFgn1M7f4sU1wi5WSoZSQH6ThbEZiF5s
 LlTcZSqsENARbtdsdpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
per segment and sg_alloc_table_from_pages(), both of which only
operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
can be smaller than PAGE_SIZE, these helpers describe a full page for
each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
correctly represent segments that share the same physical page.

Build the sg_table directly instead: allocate one sg entry per ring
segment with sg_alloc_table(), and fill each entry explicitly with
sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
length, and offset_in_page() for the exact intra-page offset. Walk the
table with for_each_sg() so this also works for chained sg tables.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 drivers/usb/host/xhci-sideband.c | 80 ++++++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 35 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f95033..35a7166aa974 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -8,68 +8,78 @@
  * Author: Mathias Nyman
  */
 
+#include <linux/dma-mapping.h>
 #include <linux/usb/xhci-sideband.h>
-#include <linux/dma-direct.h>
 
 #include "xhci.h"
 
 /* sideband internal helpers */
+static struct page *
+xhci_segment_to_page(struct device *dev, struct xhci_segment *seg)
+{
+	struct sg_table sgt;
+	struct page *page;
+
+	/*
+	 * Remapped coherent memory is in the vmalloc area, where
+	 * vmalloc_to_page() finds the page for any offset into the allocation.
+	 * dma_get_sgtable() could describe the buffer from the start of its
+	 * allocation instead.
+	 */
+	if (is_vmalloc_addr(seg->trbs))
+		return vmalloc_to_page(seg->trbs);
+
+	if (dma_get_sgtable(dev, &sgt, seg->trbs, seg->dma, TRB_SEGMENT_SIZE))
+		return NULL;
+
+	page = sg_page(sgt.sgl);
+	sg_free_table(&sgt);
+
+	return page;
+}
+
 static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
+	struct device *dev = xhci_to_hcd(sb->xhci)->self.sysdev;
 	struct xhci_segment *seg;
-	struct sg_table	*sgt;
-	unsigned int n_pages;
-	struct page **pages;
-	struct device *dev;
-	size_t sz;
+	struct sg_table *sgt;
+	struct scatterlist *sg;
+	struct page *page;
 	int i;
 
-	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
-	sz = ring->num_segs * TRB_SEGMENT_SIZE;
-	n_pages = PAGE_ALIGN(sz) >> PAGE_SHIFT;
-	pages = kvmalloc_objs(struct page *, n_pages);
-	if (!pages)
+	seg = ring->first_seg;
+	if (!seg)
 		return NULL;
 
 	sgt = kzalloc_obj(*sgt);
-	if (!sgt) {
-		kvfree(pages);
+	if (!sgt)
 		return NULL;
-	}
 
-	seg = ring->first_seg;
-	if (!seg)
-		goto err;
-	/*
-	 * Rings can potentially have multiple segments, create an array that
-	 * carries page references to allocated segments.  Utilize the
-	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
-	 * that page links are created.
-	 */
-	for (i = 0; i < ring->num_segs; i++) {
-		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
-				TRB_SEGMENT_SIZE);
-		pages[i] = sg_page(sgt->sgl);
-		sg_free_table(sgt);
-		seg = seg->next;
+	if (sg_alloc_table(sgt, ring->num_segs, GFP_KERNEL)) {
+		kfree(sgt);
+		return NULL;
 	}
 
-	if (sg_alloc_table_from_pages(sgt, pages, n_pages, 0, sz, GFP_KERNEL))
-		goto err;
+	for_each_sg(sgt->sgl, sg, sgt->orig_nents, i) {
+		page = xhci_segment_to_page(dev, seg);
+		if (!page)
+			goto err;
 
-	kvfree(pages);
+		sg_set_page(sg, page, TRB_SEGMENT_SIZE, offset_in_page(seg->trbs));
+		seg = seg->next;
+	}
 
 	/*
-	 * Save first segment dma address to sg dma_address field for the sideband
-	 * client to have access to the IOVA of the ring.
+	 * Save the first segment DMA address for the sideband client. The returned
+	 * table is metadata and must not be passed to dma_map_sg().
 	 */
 	sg_dma_address(sgt->sgl) = ring->first_seg->dma;
 
 	return sgt;
 
 err:
-	kvfree(pages);
+	sg_free_table(sgt);
 	kfree(sgt);
 
 	return NULL;

-- 
2.43.0

