Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155100;
	b=aEQ6yIZU+7MLP/RoCqREzK1BOxvktvGp4eFEuGaoRUnT+aE2dvHRu78X+XsfxuUpJr25
	 fqOFsH4z+W0M1CPQSaVTfLtYFBrfNYcxpCWRBYfxMmgjbpOiXj/kvwyLab5/QJ51cG6e6
	 mlb05bTpAKp+L6suE+1f96wWrqMcYEQlMIAQl7bBuBHAVQXOMBJXXMW0ZTyYsjAcniefB
	 lx0Qqimd7SRfXUpT1Eg5G6NZh/n+vaMnHQazUrjcq8BTogDCLAm0y2LLRRRtR0rf79G/Y
	 8eL3M6Kkr70xdRuzsDERepZGGKTEtzfzF5fdSpaCPaFGx91I3+IPZtc+CcfzlxtjB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
	b=H5wcBrhm+lIOTiAbz/gV4LxJYgOEpq4POz5Hl+w7NlcC5aI77K+J8rRuU50Xe1LYDAFO
	 xXhww7AcRKBcWiecL6PtAdsFRkKizBWR/x7m5VE8D6kO+IaZqa7OrDxwtpzvG6ti0E+Xb
	 2wFYVPPfVT8aQinXxqq3lxHP6WlN2U/bPGK+xmn7VlFxy33CarRFt/CafMH2nKD3TdCXZ
	 nSlQ1cbXEEzCIVwulHKu0d7YhQOVqjLqWPcpkZOJYL7iK063cOFfeKvqIYbCTxvxJtiAk
	 MTkhpGNe3dL982HEJVgc/BnYFl/bbbrHCkdD5OSPAo+CqoRsd4HkcBkBTp1J7ZY4TYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N737e1kl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE719606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE719606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N737e1kl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkfYn080185
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=; b=PeyUcmFWUtTBme1I
	xB7qNKc3XAX1eBLLrY23vXf+4kkbRA0q4ym2Rxoy6IhrQbDTfUwwDbkbU2+gCK2r
	lmOnwuuGx9+1Pj2u3ZNMJi6oJpfmehLf+0qxdtV9PpNT94J4Es8l8XwZ6OwwTd20
	+QA+NxNjHtqLxRoxdpyDIuKwaEMhhJlbIoi4nGfVz2zDawTln7gINYnqcyBdB2/8
	hNjAZkzU5Rz2Y+jH2XWKxMZCiLDysC79KAlrQqDU4iC/XCkw5/Q6ayzuzKhrQra3
	sg3/zKeQwg7l9SyHh04jcEAW52cs5O56V+VZLNCnPe71HZMgqD7t/K8PmVkyq/8S
	Wh2fEQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw73y6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so417387785a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155098; x=1798759898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=N737e1klfVS/acifX2/Kc/2x67k5Zyt1LGEo22OhAvlUkIg0XG91Uf+6TiFnBfQQmO
         0ymt9EwuEe46OSQugQgPhfoTl/OW8vZou327dJhKX2NBfa3VU8r+9cQhZ1gHX6UZQwQN
         /a2K/1s6CydRTkwagak0rCxkbhUOgi4Lptxjq/U1iVohB+iqGocHoZeOzzjo91H0YrNU
         qboyTL0OzgQELL4Jd1xLwiXOZkG8yAbu7nz3/XLhyOhiZAHNgOXbwUwo40KvZLCR9oJu
         tMCMvsEVWVU3X1+Ox4/tDBh1H9dGaS9+pBIkNNkz6x57vGH1pxO9ez10BDbrcOOqaRy+
         wByg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155098; x=1798759898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=lqC9+KfS1ERIx+yZXtV18snMHT5wl5BQ3zjicf1xxFNmgkAVSL+iEbzojbffoJmuSA
         U5YT9d+KAGcwZro6G+aWL4t4wL9pNsK6jC5P+jsPyyppkbzOEPXat013AbBpa+VbkrwV
         qdGMFBJWYZNjhn1ebeHFFZJTAdxhZjsEpYHm6vn92TFzSSr1tPfvW8TOKWlVUrUnZzjZ
         XNrsEEGQPQATC9H82wvHzn7Xn46PpfbJbk88jEQZrGUuIkTolqUMiOXnxo+JlD1nD3dM
         f+79SX98EsuMDqLsP50ejOHhUMUGUWBlr6Hkb4MzdHaaqtS1yJGxai3gFTZl8PPAjoNp
         J0pg==
X-Forwarded-Encrypted: i=1; AL+hErFHpb39XpVKwENlUb7euu+9uPusGKioy4AQnXTz/PzuVo2m6WZeSymaYwhr9vwcRh7f3km6JNiYn6aSg3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg0dxw3JjQjzsIO1qAedVMe1CaVdhwlTpo7Z6tdePaWgs/76M8
	fJW84KUvxn4JCN3Z+pQHfOgMC+Hu6FjoYnQ3oWg4NwN6DEt9+xcYAm9dmasAp/7X+qtxE4j2P0N
	jf0XYetzSrlDHJb67WAdNrnq4Y5m+eKWZIiVoFcO3n/UOQyM3iztzBPLucVSnu4PSjJs=
X-Gm-Gg: AZFdTZclo+7KtWZkVko+xvIVEmyF+Nrg3/Dxr1oEaW8r4f4ZuiQ0RjKHPW/lVQJsaKf
	vqqVA8f2ewBdZTBcWG5okfoYThdH3uH7L7ptKyOibPe7EbEP9598diz+z1apwZ4XANqS3Gib7k3
	OzuhGKZO7qaijF1AaGtyEwrGEhVsLE8tWrWTh0GdOl0+HMWHQR23x/tBogtAmWt0WZFImAoUNPx
	2he5V5YeHVYS5FBCHX9vBayX9+idlzJV4BNsFkjFOqHLyyBV8Z3PlXb/IMDabFkV3JUdzHBETv6
	BAvrabd71xWzUnPHiOqZQnTci43wVJX7oz8iBcyzKQwsJmXA7WtN0RQp5P6tAVnPYgDi9VVRiqQ
	llZUmLDguMZbwWoNhj8rU7E78vBpwFktfLBjS31XcwfRkt4HqZ2Dr1daPIHs623oSN9wKBuX0dL
	jvwFCHZ57/GXNhbRJ60/ZV1g/0IBVBuBIXRJgH+lGv5WZUbGNR9QjK5AhvQ863VtAHtUA78362
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886660985a.30.1798155098093;
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886656285a.30.1798155097612;
        Thu, 24 Dec 2026 15:31:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:06 +0200
Subject: [PATCH v3 3/6] iommu/msm: use the IOMMU device for page table
 allocation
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
Message-Id: <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VIS0R0EW2yb+wykcUg7sRv+J/G3XK9Z4kKONfF58Wg8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatDL0i8rD8u7pDtaDRYVqRLQSGDV1INviEBZ
 2+a7MjCLiCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQwAKCRCLPIo+Aiko
 1fpqB/9Q+5eokMJ111qipHmjh3yj5Ja5BbuNV2FNPlVGueB/NhwbWePCpyjqdmOiTLcAbRphD9x
 /qkDlLAletYpKxTvLDj4nusvWXHOQnd4vdmpOUXTFlSmIkx6ys+9HpqQkWiuFXBrJcuKc444HKW
 5yp+0vlbIKEiHpqwyjwJvoHN2jz9i52Unkc+odPcrm5cubc7ssHSkJHo4KZqcle7cZ6SVpCLpEk
 ayUSqR9SR/CyxxTUgLV0BOLa0iWjWZCVzSNZU1v/G/41ByE4IFgPyjfH4I7pcpsd2Oq1jciz55z
 dvCWdVxwKv/AdGTpUZMD4+RybGQCISQJFZ24U/xXq/LATaW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: T2hQTOJz0vUlXBEfBiDKotZHSynUi5a_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXwFdke4aFdSjz
 08iqGHchxO3zyPxrwtgK9cPQgE174FFhZVRNlZFfHmO/yskOzYE+dL5KWfYKMPsBKR1S3Z8X0u/
 eQZ9cT54vdbApbBK8j7OIYfvjpYL5HmtFC0LHhkIFXux7Sa9qznEhux//CT0NjuG72Ya+OHAMOR
 MtW7RphgMMMMbPoYK81dOW+QWZpn+aStOLPnQSz9ZlsTP+fD5V4saaU8mHElYdCyRvUG5Tkvk7o
 f0GPL0vqPeQA8YZU1RNqa7HF1PBIZHhLzpjNqsW4AYTtVBCdftVdQVB2nWtrd8HXAICOcdYeQMo
 cir2D2qkT0KsuSVfDtsg+4jgRoKIv1U+gftkRVg2Q0oCBpCr2Mh9uXl5ZGYlXWG4GJo1ZyKB0+C
 yJThWEy8FCiqFb18Jdo0t64NLy/ygkCJM+eced79U9joa4+vbxTIEJWkNxVQH+qukFdC80el64U
 0ev3GWSFwKeDeU/MnHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX5FVhogZzrlEu
 /zgKX8YWu0R36snpWpZ0sdBAECoAF17H9use9+6cgFV6uwmTGCs/IT6u2SuGmEzI9SOGzONxwBB
 p6Mcq/bzImaDP4690mYjZeboUovIoJU=
X-Proofpoint-ORIG-GUID: T2hQTOJz0vUlXBEfBiDKotZHSynUi5a_
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dab5a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=qBQ8OOdg5lpXHOzljU0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

io_pgtable_cfg.iommu_dev is "the device representing the DMA
configuration for the page table walker": io-pgtable-arm-v7s hands it to
the DMA API to allocate and sync the tables on behalf of the IOMMU's
table walker. msm_iommu_attach_dev() instead stores the client device in
priv->dev and passes that, so every page table is allocated and synced
through the DMA configuration of the device being attached rather than
through the IOMMU's own.

That is wrong on its own terms, and on ARM32 with
CONFIG_ARM_DMA_USE_IOMMU it is fatal. The client device carries a
dma_iommu_mapping, so the tables are mapped and unmapped through the very
IOMMU they describe. The mapping happens while the device still has the
direct DMA ops installed, because arm_iommu_attach_device() only swaps in
the IOMMU-aware ops after iommu_attach_device() has returned, so
dma_handle ends up being the physical address. By the time the tables are
freed the IOMMU-aware ops are in place and treat that physical address as
an IOVA: iommu_unmap() warns "region not mapped" and __free_iova() clears
bits in an unallocated bitmap extension, dereferencing NULL:

  __bitmap_clear from arm_iommu_unmap_phys
  arm_iommu_unmap_phys from dma_unmap_phys
  dma_unmap_phys from __arm_v7s_free_table
  __arm_v7s_free_table from arm_v7s_free_pgtable
  arm_v7s_free_pgtable from msm_iommu_identity_attach
  msm_iommu_identity_attach from __iommu_attach_device
  __iommu_attach_device from iommu_detach_device
  iommu_detach_device from arm_iommu_detach_device
  arm_iommu_detach_device from arch_teardown_dma_ops
  arch_teardown_dma_ops from device_unbind_cleanup

This is reached on apq8064 (ifc6410) when the adreno GPU probe fails and
its DMA ops are torn down.

Locate the IOMMU instance before configuring the domain and pass its
struct device to io-pgtable. priv->dev has no other user, so drop it.

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 70355384616d..ece7b2d4913e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -43,7 +43,6 @@ struct msm_priv {
 	struct iommu_domain domain;
 	struct io_pgtable_cfg	cfg;
 	struct io_pgtable_ops	*iop;
-	struct device		*dev;
 	spinlock_t		pgtlock; /* pagetable lock */
 };
 
@@ -337,7 +336,8 @@ static void msm_iommu_domain_free(struct iommu_domain *domain)
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
 
-static int msm_iommu_domain_config(struct msm_priv *priv)
+static int msm_iommu_domain_config(struct msm_priv *priv,
+				   struct msm_iommu_dev *iommu)
 {
 	spin_lock_init(&priv->pgtlock);
 
@@ -346,12 +346,12 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 		.ias = 32,
 		.oas = 32,
 		.tlb = &msm_iommu_flush_ops,
-		.iommu_dev = priv->dev,
+		.iommu_dev = iommu->dev,
 	};
 
 	priv->iop = alloc_io_pgtable_ops(ARM_V7S, &priv->cfg, priv);
 	if (!priv->iop) {
-		dev_err(priv->dev, "Failed to allocate pgtable\n");
+		dev_err(iommu->dev, "Failed to allocate pgtable\n");
 		return -EINVAL;
 	}
 
@@ -407,8 +407,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	struct msm_priv *priv = to_msm_priv(domain);
 	struct msm_iommu_ctx_dev *master;
 
-	priv->dev = dev;
-	msm_iommu_domain_config(priv);
+	spin_lock_irqsave(&msm_iommu_lock, flags);
+	iommu = find_iommu_for_dev(dev);
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+	if (!iommu)
+		return -ENODEV;
+
+	ret = msm_iommu_domain_config(priv, iommu);
+	if (ret)
+		return ret;
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

-- 
2.47.3

