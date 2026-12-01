Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134212;
	b=2Bpbzs3K5BEvfc8nAZk15bDz76wbt7fIjEDr1Dit9J0GVvfmOkOEjqhqd/WJAuX422OD
	 qOUbqpgaVyRlr+3lldyAgZCIWNGdq7pES+SBezjR2UiRQQtCpM9sGmxzwcgPpPuD/P56D
	 eiYdEBMhPBFMTKTcB7mjG/KE2DsxK3hZ82S3tUYpT+4pZuW60+hbvra7c3ToFtYS5L1Du
	 EQpSVR11HOv2fIUsdyIDiYTKeRwodsaFUJZjcdnTgRHudM+CWZiyFTOzbegAiDnyJv1jh
	 A9kVtyvRWG7qCM+HTakvsZ4MZg96fdisrKEaEht1oNKg7IcmLnO4cKAXBOho4QQN86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5eqwc/S1GT9gobTfFHBCYAe42WcEyjf6U+7BLvDyIwY=;
	b=bBOTDbBsBw20+fpFMMNWwvq3FbjaJ7YJcuLFGLeyEDedNhU9nsfUpk0NUDiKbfE27YA6
	 nT6paaiE+q75qsYOkkStm0bm9V5t77wNGeWiYZjkIuEpq/z4LqXg4tXrhZtiAX+xcxi9D
	 WCN4jlNp9HZ6AMVljRmd09dxSSHPrNZJ6DNqvJUBooY9VYgaOayulpS46049089lTaBPt
	 w7cYHn6qhhaWyH3wkNSyyvJtbRAo9COBeDE0xLhBG/B0BZqvPoeqAFlQz+JDCel/fuj/c
	 FBCsrt4GQyH4ko4TZJPWCu55Mlm5Nwv7tKMt59dGy7Xlp8Rv+mhZHMPTj1KG9gOJPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJh8+xUL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2VhHnSz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B254A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B254A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJh8+xUL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2VhHnSz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D3c093377610
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5eqwc/S1GT9gobTfFHBCYA
	e42WcEyjf6U+7BLvDyIwY=; b=pJh8+xULSGfHUAdelx/4qR1D+RgvKv6qJXPjO+
	sLdWIVXrH9G/53mwvOJz09zFYnbiar1rXNbtnvQF6MGxiqoTQbo8bD9tZp033A7B
	0MHVi5SSNNWKUNP/meA311RLcGplBv0mcBF737XK+CsJqTxvz+y/PFZw2w/DcEmm
	K6LgoW/bndemOqh4T2GPxs1okzCSbO5LUZaVOx6+NjCBXaxH3Tc1MjcvGvnMduvN
	hJ4713tAQliuBlQm+4odoDXKMK5y761p71fhj5/DgqQVOm+oK9OsxY7LfmcE/cVT
	1P28eBAI9mMOqEWcJh7mAa60sqH35Bsrfhnhei1YKFgduk7A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hg3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:10:08 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd48746a49so6773450a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134208; x=1796739008; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5eqwc/S1GT9gobTfFHBCYAe42WcEyjf6U+7BLvDyIwY=;
        b=G2VhHnSzIZNP6QuEd01dquQrCsPj7oMg3woEvkCTRDjI6oF8PPuRRBQRAXl7sWvPIL
         5YIKjtebp+YFdRl5ba6l75YS2sN9dc3Joyg3kSJ3RF+oEqa2AhQ8T+pF+4sZvc22JGfZ
         g3TBrw9EBX8gv4ne1bJUf5fgl4eaMnAPJQ5Ldo0QObaQ2Zu5/CKthZhiiBq7F8vHQPR8
         XnBZuL5cwf0i7AC+tigbuvVJIa6jJsr5H95tCCvhg8NzRiJBlz1cHGLzgHIEZeQxo52/
         loHsWxLwdm9zS0aIPmmA0T2hFQ6CULvGM+XeS48yVu9WJvLcL1bdnUQEf2MHQdrKhqS8
         /ugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134208; x=1796739008;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5eqwc/S1GT9gobTfFHBCYAe42WcEyjf6U+7BLvDyIwY=;
        b=Hz/80Ro7eFyFZyg/MPmfgLwRx7LP/H5XDgdJcEhZOFlPkc9d3skM6UvPhF/ETuWLhg
         lwQbmCS2IQRYuagTuPA7zFYna7i1j//oPGfaZ6Ixjt97SAnKWAWXNOEndCVY/E+uY//T
         DmFCwDZ6bwXSVoXtwxyq8AOwQs7NmGJ0M83nsG1z/C4l258+TLy6wOp1dnkPJ8gzHU2w
         nqapnm6F2W4O9H620qmSHeTPnIEqPljodgVOS/vxbvfbUYcOb1jcqwUPbdsUUlBbMJ2Q
         fkh/Jxbpc8FEwjmIFdblNIJPujHo5j+gkN3xbuQmN1tT5xel8FlChopgE9Hg2mV2cci/
         uY3A==
X-Forwarded-Encrypted: i=1; AL+hErFieijwgdprSP+WubytEYpelyF2oYlD+lavfQOnCVOgE3lR75eUcRJeikpoRyUm0PsGhB0+zsONQUjSA5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fx+9NsQt6p82oCUEdLURdirUUd1P3Jw0I7XIoVOv67oLWRN/1
	y7w/ZeoA7WBHMtwpSRXZ0DOrpMT6uG2QPN/0rZIVF7f5kKVBV6VyGAjEQLEAmwUp9/UU37HpaiF
	i7tlHqu7BIBi/80egQ7rUZowXH/UyfNqAn/J4ikYRiY2CAZU5yGwMoFa6xX1lQnmaW0I=
X-Gm-Gg: AZFdTZcSORmkJC1NIpExpPTvAR9D8PKyaE5UIyzVLoUMamyjLI4BRT6OLBm6UxEwQuf
	nfPzxRyXkVJ1HNVItUo2v2vhUL8TOxOC2TSl3m5qrQ/mSf+NevQA3TYHEwRq/yLkNNAlNOPPEOc
	WN8EjoZEeLP+5pVL7R/2AYcQcaGNx2EsYXFIL1+G7CDfCDlXnjMZJ6T0L2b+aHS6Mi2CfKlgl4l
	9aY9DESa9SCfnaKeFhRc0IwZ1m1qNGmTyd84t4Chapr4Z9cgRR+ltiB7injCsAKOZSGkOyYvrz4
	45ThjxgYnBRs1xi73CAejOLtNEClT2zLmtJ09b0t+sv7j209ezVzprRLC09P+df/l74icOO3zvn
	5MecBZTrMSgAv2XlF3aiybvD5SKq2o4CG8fz+jOyAGOjwGGSxCadQLWDv31g=
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr397917195ad.4.1796134207795;
        Tue, 01 Dec 2026 06:10:07 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr397916645ad.4.1796134207275;
        Tue, 01 Dec 2026 06:10:07 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm127922835ad.0.2026.12.01.06.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:10:06 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 19:40:02 +0530
Subject: [PATCH v4] misc: fastrpc: map ADSP remote heap into remoteproc
 IOMMU domain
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
Message-Id: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADnVDmsC/22NQQ6CMBBFr2Jm7ZDSVlBX3sO4KMMgVUuxBWJCu
 LtFF25MJpO85P//ZogcLEc4bmYIPNlofZdAbzdAremujLZODFLIIpcix8bEIfSE98mh9c6NOGm
 sNCplZG0OBZW5htTuAzf29Vk+X74cx+rGNKxza6IJ3uHQBjY/g5DlP4NaL7kV1TsSSlC5P/kYs
 +doHpQiWXqwLG+DT/sSzgAAAA==
X-Change-ID: 20261201-fastrpc-kvm-iommu-v4-b4-33a2da96c714
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, amahesh@qti.qualcomm.com,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: aLoAw7Pgope3N-8hrjgBELbPrXJ3wQl9
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ed540 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LsPkHLYD-RLW9ZWWSBUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfXzkUZdUvPnzQv
 SnyCAW2kPwJNxkY4KVtx4NJv0JFE0kVfpKgRXsH8OAkfQ+uaDax+afsAYRt79afnNVni5Y9JIIG
 aKHZyQe33+b+g84yNBsWE4EJcr0P4U4=
X-Proofpoint-GUID: aLoAw7Pgope3N-8hrjgBELbPrXJ3wQl9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX4kxin9LekUnM
 wDjoziuZtqselfRXZSEnPpqcoaMoHjrXHhb+agFpGumcPvd9K9BlKyoqFKRB+F36+p29ZxorwqI
 E1EGssKLTbD0uwzv2qnGi/O6E7vzWm7e/LITZdTLESv8WUcvZZWtnh0s4Xbk0DFWEwV4G0180kH
 omBl5axRj/rxJqpbXJsM2RTTpyiJ/prrUgWtYLgpxbjLjL53ygoJp+vC7g93RLXKwTA6qqVE4oM
 dcSwRhADfJmhN160Cjb+/3lpOP4H0NYeHNDYmzW7qDShMzNAZCt49rslaOYdG1zNgmF84S2YJU4
 Xy3iAnL1ytoMes/AX+h4aimQGIo+HXG8/a6GjeXrVV9HWZh2thDHrgJMhEpgr8VAPee9q7mUlER
 w3VnrRncrXj/3Me21V3NpJgv9POopg93OffIrBge3A9TyQz8dEjGDk8VpRrJCiplVXjohugoC7e
 CPGC1GNMgsLtr45Rp8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010056

On Qualcomm platforms without Gunyah/QHEE, the kernel runs at EL2
without a separate hypervisor to manage inter-VM memory access
control.  In this configuration the remoteproc is assigned its own
IOMMU domain, and any memory carveout the DSP must access requires
an explicit mapping into that domain before the DSP can reach it.

The existing code calls qcom_scm_assign_mem() to transfer ownership
of the ADSP remote heap carveout from HLOS to the DSP VM.  This SCM
call is only meaningful when a separate hypervisor (e.g. Gunyah) is
present to enforce inter-VM memory access control.  On platforms
without such a hypervisor, the carveout must instead be mapped into
the remoteproc's IOMMU domain via an identity mapping (IOVA == PA)
using iommu_map().  Without this mapping the DSP triggers an SMMU
translation fault when accessing the remote heap during audio PD
static process creation.

Detect whether the remoteproc has an IOMMU by checking for the
"iommus" property on the remoteproc DT node and store the result in
a new use_iommu_map flag in fastrpc_channel_ctx.  When the flag is
set, map the carveout into the remoteproc's IOMMU domain instead of
calling qcom_scm_assign_mem().  Introduce fastrpc_remote_heap_map()
and fastrpc_remote_heap_unmap() helpers to encapsulate the IOMMU
domain lookup and map/unmap operations, and a shared
fastrpc_remote_heap_release() helper that tears the mapping (or SCM
assignment) back down, used both from fastrpc_rpmsg_remove() and
from fastrpc_rpmsg_probe()'s error path.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Changes in v4:
- Rebased.
- Link to v3: https://lore.kernel.org/r/20261027-fastrpc-kvm-iommu-v3-v3-1-f3cd5c030c78@oss.qualcomm.com
- Link to v2: https://lore.kernel.org/r/20261001-fastrpc-kvm-iommu-v2-v2-1-6c32ad6f662f@oss.qualcomm.com
- Link to v1: https://lore.kernel.org/r/20260618-audio_fix_clean_v3-v1-1-ec1ee66fe455@oss.qualcomm.com
---
 drivers/misc/fastrpc.c | 149 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 130 insertions(+), 19 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 56284a7e42ca..2a5f21d0a3a6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
+#include <linux/iommu.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -324,6 +325,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	/* set when remoteproc has an IOMMU; use iommu_map instead of hyp_assign */
+	bool use_iommu_map;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2629,9 +2632,120 @@ static const struct of_device_id fastrpc_poll_supported_machines[] __maybe_unuse
 	{},
 };
 
+static struct device_node *fastrpc_get_rproc_node(struct device_node *node)
+{
+	struct device_node *parent, *rproc_node;
+
+	parent = of_get_parent(node);
+	if (!parent)
+		return NULL;
+
+	rproc_node = of_get_parent(parent);
+	of_node_put(parent);
+
+	return rproc_node;
+}
+
+static int fastrpc_remote_heap_map(struct device *rdev,
+				   struct device_node *rproc_node,
+				   phys_addr_t addr, u64 size)
+{
+	struct platform_device *rproc_pdev;
+	struct iommu_domain *domain;
+	int ret;
+
+	rproc_pdev = of_find_device_by_node(rproc_node);
+	if (!rproc_pdev) {
+		dev_err(rdev, "failed to find remoteproc platform device\n");
+		return -ENODEV;
+	}
+
+	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
+	if (!domain) {
+		put_device(&rproc_pdev->dev);
+		dev_err(rdev, "no IOMMU domain for remoteproc\n");
+		return -ENODEV;
+	}
+
+	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
+	if (ret)
+		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
+			(u64)addr, size, ret);
+
+	put_device(&rproc_pdev->dev);
+	return ret;
+}
+
+static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
+				      phys_addr_t addr, u64 size)
+{
+	struct device_node *rproc_node;
+	struct platform_device *rproc_pdev;
+	struct iommu_domain *domain;
+	size_t unmapped;
+
+	rproc_node = fastrpc_get_rproc_node(rpdev->dev.of_node);
+	if (!rproc_node) {
+		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n");
+		return;
+	}
+
+	rproc_pdev = of_find_device_by_node(rproc_node);
+	of_node_put(rproc_node);
+	if (!rproc_pdev) {
+		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+		return;
+	}
+
+	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
+	if (!domain) {
+		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap\n");
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
+	unmapped = iommu_unmap(domain, addr, size);
+	if (unmapped != size)
+		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
+			 size, unmapped);
+
+	put_device(&rproc_pdev->dev);
+}
+
+static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
+					 struct rpmsg_device *rpdev)
+{
+	if (!cctx->remote_heap_size)
+		return;
+
+	if (cctx->use_iommu_map) {
+		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
+					  cctx->remote_heap_size);
+	} else if (cctx->vmcount) {
+		u64 src_perms = 0;
+		int err, i;
+		struct qcom_scm_vmperm dst_perms;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+					  cctx->remote_heap_size, &src_perms,
+					  &dst_perms, 1);
+		if (err)
+			dev_err(&rpdev->dev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+	}
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
+	struct device_node *rproc_node;
 	struct resource res;
 	u64 src_perms;
 	int err;
@@ -2658,6 +2772,19 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 	if (domain_id == ADSP_DOMAIN_ID) {
 		cctx->remote_heap_addr = res.start;
 		cctx->remote_heap_size = resource_size(&res);
+
+		rproc_node = fastrpc_get_rproc_node(rdev->of_node);
+		if (rproc_node)
+			cctx->use_iommu_map = of_property_present(rproc_node, "iommus");
+
+		if (cctx->use_iommu_map) {
+			err = fastrpc_remote_heap_map(rdev, rproc_node, res.start,
+						      resource_size(&res));
+			of_node_put(rproc_node);
+			return err;
+		}
+
+		of_node_put(rproc_node);
 	}
 
 	if (!cctx->vmcount)
@@ -2813,10 +2940,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	of_platform_depopulate(rdev);
+	fastrpc_remote_heap_release(data, rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
 err_free_data:
+	fastrpc_remote_heap_release(data, rpdev);
 	kfree(data);
 	return err;
 }
@@ -2840,25 +2969,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	if (cctx->remote_heap_size && cctx->vmcount) {
-		u64 src_perms = 0;
-		int err, i;
-		struct qcom_scm_vmperm dst_perms;
-
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
-
-		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
-		dst_perms.perm = QCOM_SCM_PERM_RWX;
-
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
-		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
-	}
+	fastrpc_remote_heap_release(cctx, rpdev);
 
 	of_platform_depopulate(&rpdev->dev);
 

---
base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
change-id: 20261201-fastrpc-kvm-iommu-v4-b4-33a2da96c714

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

