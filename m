Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165804;
	b=QM0iYknvyzD8EV2dvNmhFVB1qM8Urz/xrMh7I2/dqfBgNEWRDMweWIVPI8bmUP2ePwX6
	 00acm9Up1r8F8VbJyq8HwcQ7DsQOmUzLZUaQopzc0ruRc7yzPjLrIjZdrX9vKTYfMCV8F
	 BBreVonYiIZYF/Gy9PDDkCOanyRp54gqzpvjPWnaEBPV1O3c2nBsXbnFGLXNYZnbVTVbx
	 TIvRqxB6jnSq6xeELHGrWRQZ2izmjoUTzCxFXwS+OejWwrTXTM0IP6ZLNHnPPVL9lSnWs
	 sZs79ndQGV6161vCz3qIaz3BkNYYLdJVsePd3Sc8EvKWnsb5cNN8JiDWwfRWYPRHV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
	b=qOJ3mTK/CbrD/XwK9Vf7N24Q1f7HM/+h9bVvzNg318bSy8utZQSVGXMlHG7gyZc24wcH
	 50P83zpWZCT+yQnhczBJShslHWWbRv86RAdHfYZvO2FCwQ3z5eihzTnuGTubRnX69nKox
	 ia1jfHfVkWbowJfBRZ2d8CskrsMM3QzhBQ77UjFQeGlE6WUtkg8D5iVwOnWUToj1UTkuk
	 UXtkqyPAmFpTUdWmeCWIJXPZV9lZ2FN5YY6h5MwlBho4cTucXdk5ur2gw75Wfx8TSerUJ
	 7puO2jZcVhXl6BK2sxEwDcc5lHOzWqV/bgDSPwMGzjm6Mgomf5zQOyqbfDi9Ctt8fKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QA/P2nQe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO7AAx6m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34F6606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QA/P2nQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO7AAx6m
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfbtT2351866
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 22:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=; b=QA/P2nQe2e50ZdGi
	4cJg+ORWdMlqmrv8P2NuygLqLOY5fKlbwAcYNjtm8Wit3FtyJKVmUC9Uqyjja8Hl
	gBCEbrSicng0xdS0KOeNszem0hLVbIxiqwNp3u0lAAGYSsApvSGoz1xSpcRxXEy5
	/moUERnqJ5N8EWKw0wgT2fVgczZ7Aks/4JGOEOK521Oa+SourEZIo4LfwXvaRkFA
	DSeiLPT3dhLOnXoaodUwpAqBaKP0/4zzcpPQd7wxGpbPIauts9RvZWLG77252EGQ
	Mdu4LCV0F7M5xAq+xn3BRSfJNSfSkToxe5etOJuhc1I/EAUWDZB0/FkDnyGGxvzR
	SBwQXg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9gjwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:56:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-14373747468so11803860c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796165802; x=1796770602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=GO7AAx6mhVpv5sA9FxNuoaVK+wX3vggMh1FTjNUpLWVoU92Jv4yL8dkhI5b2qLnNQQ
         8svW4/Y+6CFRQ7rhwMUfi2P7eyH5jZSP5I9XNLsIe7FUCGPYQk4tuutw0GUTWPAgUsxF
         or1FbAZt5FPYpEPQMGvXPI9oYGRYCRwHk6XzptNTp0/ROUOzLRlRPTKXDdLauPauelvG
         h1qWosZZIs2mRRjJssGhSKTA8xLj6vkpmogovUJPcfWpGpv/YLjSrtHC7Wnb5SEw+caM
         ZyCNLxxTPYAYM8aBnN2nJLsIhbhj6AenFkc4v9Ou0BMcufNPQXYsH+BbSSvFdlEIaa6B
         ZBZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165802; x=1796770602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSQ2bPKWBoBEtClS1//vRO6VTzmzEE4exdu+ma0kTac=;
        b=fncfmeZaMPkDPpzrra3jH/5BsZRQxJ6US6Xpyfy00WTZ9BJ0iBJGo8cL3kHrpnYLsf
         GJUhDPBg+pL20phfpK2e2/6YMm+4sgQ3WYCNhlvsbi/c0Y8b47efh5kyMPDRvANYzaZu
         oG/ow1EQrKrcgGAFHXKkdm0w+TFXn7D1G9XxX0xXKm+DfAENVIukDfVQR5pR2RdyzTVZ
         fN4NqptFd6ynuqQk6kH/z0UDV3lweoA/KEfWVrrWpAR9fUwbwq9J0KaXGhOLBe+LpOHp
         GX34kHQJTYN2h9TkM+kIk5LyB46nguv34/+YbYu6sdYu+2RebjZhPmj8wVACsJCIRgF2
         q/Pg==
X-Forwarded-Encrypted: i=1; AL+hErEv42jY+8bAyFXuVKPjNcjxaRTG6z9SKyU6GwSCzRsuCszL+NpBayXlTZ9Px2JoARoKYPf53EVZT4za97w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NaZK9I/iZt0o9zu+yaD8hxTqqYpQW5Q4LxyhfqMCLbs4yU89M
	i4IBdxKYMYXNCn3vBrT2qetpo3aSg8hvFdc+puZ32gQYIfhr1pwq5zrfDZm2X4cfPUh4W1kG0Jq
	GOJD/R/3D5H0OkSi2YAtwzsrRaiPA3NruXeBzwNMs+K2hqkhR0j3yN2ikIsdQDVy1zLk=
X-Gm-Gg: AZFdTZe/5ISrwTcSW2T6AoiGDhAIkOKFKcc09yMGwAfkrJCYdHbwcMmx2tt6DH+rSjq
	/TMDmMGoK0LAdEQtvbY2eCdQuwFo6UHhy76938v5VkfQgAZj8PkD2NSPXeIm/gthGdlGr+DePU7
	dfJ9svxNC8Wzux4b+vesHvdTYmtUMd9lFmdYESF5pSYhS4cuzBY/FvvTqK3SWDTI9S/53BRXo2M
	95N8Cs0lTLMNoA+CfWCQe77mkI6u5xOzfCwp+14KG6K4coPfxg+lRmqW+5/G+13TMtGpRWrDLgb
	o95mpPDkMBBh/bVn5+81r9/a7kVqqNbktu7RezQTsOOAa9+PHFj0ygc5io1dO6U34pDfyFxszJo
	gdvpewX5fxOfzHBeDqoVC0gJdjGoIvPQs9KNnsXlNkQz4tahiBv1WmDYKoS2tA3bF7M4yNDrPXQ
	Uv63QW1jFUdJzbEzV3ZNN8SM5yWw==
X-Received: by 2002:a05:701b:4552:10b0:1b5:31ed:e26c with SMTP id a92af1059eb24-1b55689b23dmr34226071c88.18.1796165801881;
        Tue, 01 Dec 2026 14:56:41 -0800 (PST)
X-Received: by 2002:a05:701b:4552:10b0:1b5:31ed:e26c with SMTP id a92af1059eb24-1b55689b23dmr34226047c88.18.1796165801343;
        Tue, 01 Dec 2026 14:56:41 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm85585069c88.3.2026.12.01.14.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:56:41 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:56:36 -0800
Subject: [PATCH v8 1/4] usb: xhci: sideband: fix ring sg table for sub-page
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
Message-Id: <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: rnbV-l4DmJXO0JWbIhAm6pKgWXlvdH6K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfX2WREW1b4ZdA+
 LZqK8TyQzuac1LLj2j+XboxiAnx2DhboDA07/ux8LrntoXptlUlpC/0tPRrmgqQ2RwTliXaEM1H
 uKhTZDMJnmbza/wQk/JsHVLJ9J4CO9M=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f50aa cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zbI7ttHqI6kfeEXDPioA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: rnbV-l4DmJXO0JWbIhAm6pKgWXlvdH6K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MSBTYWx0ZWRfXz0XdFBq9INS0
 8BaJlQHYr1O1KUTLvG0yl+gku4yz6FG2zoE8TouYnAJXkR9WjOwINrPIJgvnXlcayFhn/BxguDv
 L04m1aG7LzJg8g2R40HYu/SS8PAagS6v0BM+bsG1y0i31pWcVaM5nBjRqj3l+bgwR71wuwXY1SL
 m+t7u91SVJhjq4f25o4GD/HKzVmFYxyapmFnSqZyrZLrn+SuVKBhIvHzmOYBzl0aZyjA1U2aphP
 4lsyinFjOrX9NsbYepv9NBN4riGgyjUwX7F4vxiXBAy2l0XyWujVRn/CDCyp1IRZp0/S3BiuNmk
 iUAE1caYtx4YMjkwHOIMSH73LaPACOrF9mvMUgM/8lYbda0b0UHkVfgOO6wbV8RkIWqxgdFgSQJ
 SWjPt3zKKmn9BKGwcadWd7V2bWNDwgmwfju6dWrbpF46g0hMyy01gzdlsADZAi61PZnE67hlg2u
 M2UY6vBpS++RYKZUVNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010091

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

