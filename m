Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913370;
	b=bCcyBDN3oS3srbUX0j7/C9FeRhiVh496fbaZzfdP5d7rzOyAyGnjw6fRCk6QLByOrTw/
	 jJh6BCWZLkIRcbD+EO/iHArhIh9RUM28rz609upIsadsZbKfYcCzp77kEdB2ytjeDfVGD
	 Y+dQgTvjQdQTVMVXrYOaPT0SGopD8rQ6IrUa891WWMW6y4/Cp6mosOBog+y9LTYUmA8+p
	 0GSBo2FfzZLIMBJucyKs2NYZiQSNcBRQD25TQ64HjUfEFaLbCrQHRrwxsmyorz1ML2Mpp
	 Lktfnutu4s8/ySKC1AFQ4p0TSoAHI8z8CiO5FXTqBwnhOkSwbueTqSUjBW3Kn69WceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
	b=TFnj8Zr3/eg9K2FoKLgtFS8cJRBmwjAE1E2od1qqxrDh+kQbEUaXAyayGg1nXtsxklZa
	 5wVrCji9KI96Q0NpesqABL6obNn2vXpjhOZB50I5XoyhylpQeDWaS0kKCtdMIWE5jApd2
	 8dslksSYIvqzKkcBQBQo0y0Rgi6ItW1K1mSKE537K97L4uRN5LG0KDM5WbDHbuZxoOaef
	 7YHTP5oxgDxOd/rbb4ccrba1NCQKFwTitfqZEy2LMh17foRVDNwjOyJnzakQPIceYJOc1
	 HRarTHQC9//XQAaSME0jZaWNBJlvlHwzz62lrfi7Ey+17GGTcLvUUNKpP4ZWN/W68IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VdhwE50n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIZbJcyH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72625606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72625606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VdhwE50n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIZbJcyH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwGf1715442
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xcNAUSRp1OaRyGkqbHRelM
	x2pewr+pMlWKstkynO9Uc=; b=VdhwE50nTPNN3BYMtFLY51ow7B2esLQ40xLPz9
	dHQvbOnEPe3a7tXIwatLexfAJF9bVzIL7U/yMB9dKqMjs4H3l/Fu5N3o2sgpgIBS
	ZMNffp0JTcTa/Ay56zrCj68LrR5BM3ydCyVaeTpKc0hBvHjuAAm65VyxuePK/Xib
	6YVLzvVWQS4Hl51kho/F4GmA5LyI/k8bNACipicjjIUdlN2Cb2Xb+krAkDsBHNVs
	ua/jBFKfEtLuhC+H+pEPBJZO+dLcsEH866hJLQDvsz1e4jn1pVW1bouEXD5b4RAR
	6Axn/L4290zeR8bHhQquyt1vbKtlymDGZDlO9G/+5yTRdFEA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd86qq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:36:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so479354241.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913367; x=1797518167; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
        b=VIZbJcyHLHEq4zDY7e9gjimlqoyg2klRn0FcwwUjLhL5tIl5yA9yA5/DJaBENSnj7H
         gFGRY4p5kKSZFPqd7QMnzdWk9KszKl/Uvdu/Cds6xbPnKjZOF/pGJeBLBOfV3zGc6n9D
         EHRlmsGY6xja/IUedEopp3rPWiwzXF5+GNXocLpTMsjvVv/uMLf98YsR8iYt4rrEJjz1
         n8FvQ3GPGwnj77ugM2BkThV0byj3+3sZq+r9e1cTIHBne/guEFCQlZx8hIVda6psP3JD
         PbXdO9Z3lXZHMzg+B1/nOoMeTkXv/ku5uI6sIBHTcFfmUyzxHSz7QbmmwX0AdJK6U2kA
         9/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913367; x=1797518167;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xcNAUSRp1OaRyGkqbHRelMx2pewr+pMlWKstkynO9Uc=;
        b=NJFhq3t47L17+O1nI2HwPStZQ6GnjuWm48TcPumTCrbB01H0m4yM925s0BJZ225Tj7
         cax9NrFO5niEskWYDrkP2uhvLKy57foznDHiHEafnrW0YaedcRjCIaZcV9ldXqHSVHoW
         3G2eBl5PZBdW9/Q0FndwflLa9/rRHf1aXiEPAv9xjlAEHudnBxIoDHuy0+NuDyvLTICH
         oMK/YD1PCuStGctSYe7kcOXMb5LcionpVdOWi8LbEppRk4xNpOmHfMDSpFSqhKB7WN9j
         c+4XmZo+n6uIOZcoxYI5ggf9yo6XHUwhdT0EfpiIdTwWUMNKlSTNGlORv4RP38g1XEDC
         ZMhQ==
X-Forwarded-Encrypted: i=1; AL+hErGRbMilGzxIo3ncR9ThnnldLh2WP3NeypV0/jF3WKO/qohacGjxlDAxznsuGP/GuPN77ujXuqPaqAagpe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs+ksseKQfqiz5407YrszebVGQKCYSdJdHaiDEMJitK8s+GGZq
	2wR8hM2TIrGqZwraizGXlzznw8Mwk/cDCTYntoTpQX8JFXS4tOmQdKOfhbLS//z4uX8SpbRh6eb
	7NcJns2prIGAsu3Pq4s/vTjP/sJlWYgGwoGmmk6xNue6Q3mjDwdIWU3Qxv+ZJKtIrdRA=
X-Gm-Gg: AZFdTZfUprYgH1UCnKeMqtjG6ZfwI3jISFyLZka41Eo4DTj09VbDG3HD3w65DLjJ3kP
	oh7Sbi7hNvkj4hOifZjavnGRe1xcU73o5LRLTz3BC/mcLgo8NMMuzr3n+t+Z+SQRhtX+7nUATBF
	kX/3M45sRqWutN3/8/e6vIZf1qi3QSVsb76zXS1NhmJlkkCSkBunSSoXzivnIz+NDXz3zkKC+Cy
	dg6vn/43VjsPPM0o2E7oCrG+GdlFqA/fnU/j+n8SLN44kvlMdIjBuu9KxsatDlkhaKEtzgBB1lk
	B4jziR885UfQanl96BkjHxo5VxI70enK83+wUv/iAvaw9wGdmZprcdtA15Pav44omxQNGVV4T6j
	xvhV6+QhBcVfBfSux4F7W5EZQlyKC/JbQJYVOxH4XuUErQKbGvln7XXsN
X-Received: by 2002:a05:6102:160d:b0:7db:1d13:9705 with SMTP id ada2fe7eead31-7db48f57673mr3632351137.24.1796913367248;
        Thu, 10 Dec 2026 06:36:07 -0800 (PST)
X-Received: by 2002:a05:6102:160d:b0:7db:1d13:9705 with SMTP id ada2fe7eead31-7db48f57673mr3632313137.24.1796913366486;
        Thu, 10 Dec 2026 06:36:06 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm68122435e9.4.2026.12.10.06.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:36:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:36:00 +0200
Subject: [PATCH v2] irqchip/qcom-pdc: Restore the configuration when
 resuming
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
Message-Id: <20261210-b4-irqchip-qcom-pdc-restore-resume-v2-1-62f8126af1ad@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwQ6CMAyGX4XsbMk2dBBPvofhAKVIjTjYgGgI7
 +6G8e6lzZ/8/b6uwpNj8uKcrMLRwp7tMwR9SAR21fNGwE3IQkttlNQZ1EdgN2LHA4xoexgaBEd
 +so7innuCvNXyRIiEphABNDhq+bVLruU3+7m+E06RHBsdR8B7/2JRsfcTmn+EiwIF1BjELC+Uq
 eXFep+Oc/UIB30ahii3bfsAb8G30e0AAAA=
X-Change-ID: 20261023-b4-irqchip-qcom-pdc-restore-resume-7f205eccec68
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5430;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=lY9YydX6k1QhLH/2nUckIVMIebvybZDUHYT+iRp1DaE=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGrjUfJfEC2Vv6SAF7OmAL2RavGanOlCT0IhoA
 HKf8/x1nkSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxq41AAKCRAbX0TJAJUV
 VojkEAC2uFdKRjC2XQ2a8x3Ktyk5HS9A8FR6IgeF/rlWMqCPVkAXYiQcrnfGKj8Ht5Pp9u1NVIg
 KHKodUS9tYZzrhPY4Ctn23wxVST7HMBKQu2QboIKvDknHIWVHDUc0GE+b+mePN/W53qEvdruh/q
 auSX40TV00SpihWJinJyKnm5G9n029iLyKcvjR3+NVA08sulU/vWDnH07ugkvSa9UPyYr3Fqks3
 3iOGUBpW+dnHtjfElHSyfOKfiClkzx5u6fxi+9kMfbVQ4R4oS8B9JAFHhQWTaMLj4thh31eUuar
 kbH+9x2a2T+FSlxQfwNWrJrHMT+rXv6Tb/rtVwgr0g7UxnPg1spudr4oQ4bEgFB1PCODzrYZ3c1
 YuEsTClbmLPok6m2vgKfQqxcbC0dgZjdM3HD5x6Y74rsMCVXiLOGVL3XyvbzQKe8BTmj9Wz+3ak
 12UYzCr7YdYOLi8d7IQEZD89Zcj3d0gFeIKyqAjfEsNJ5BB+v5mLDwFrRmJ0JSCiOcL2zyR5ZcY
 t7US6kQmiSad3p/mDBCC2n/AyV7d6lpI7mrRj/hAChi7ueXqjehfZLSq31QWZ75Sq37UbF81Nmb
 N0p14keDldsJu1zWLBmsuSW2fXPeB3X81Islny7gCvGAP2gUUf54J7noy7DWu2IHAv/yC26j/Nh
 5jUIPbPP34FwaSA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: mwD3Mpi9_seaVYWWfc3f-FMruPkoMMJS
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ab8d8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=Ki0s1ZjzMC-ugNsPGPgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfXzDtlfcp/ay8Z
 ma0E46QGk4Fp9FaQSBS51+e5WE9qLm6JFhKnZXUflN9BtuIsyNxyCM8NmtKd1K6juWcV19FAW48
 fIWyY6vgCcGSfUmibFHO+2GzOuSWNMQ=
X-Proofpoint-ORIG-GUID: mwD3Mpi9_seaVYWWfc3f-FMruPkoMMJS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX85vu0zNww+2c
 LwBP6W4R7FiaJ8lPFv4vR9PDG3cZRJHoNFqy78YzB7tHh0sIuhLrzH4wMB/1901NKfj3JjibT0c
 Kollv/70NZVj6yG9rJxsgcBKFQEWJ0u/okDZeQExWFaol8QtesIwgfNRF/gmZp1rFLMDfj4v8EE
 XVd8t/8iYupgTp51olnq52Ncgmz+tDOGy8kWG3f0RVWaJrQLl+pTOLpooVi/SbJkg2IuPplh5ZS
 sDKx4XiFaFnwbnw4Jzs8SVBOQa+s8KxJRT3NJN8e0nSsI9/13T/GWCJxFAWB3/yS62lAaG8zbTo
 P0sen5oSOzx3pBND7qoT4slIrTAD8T7R4VDVOXEy2nFBjCKkLxTvpJIl4zmTKjCkEQCxqXDwoy1
 2wp2aZ58LpvEWZwsiRk5F5CxpF8otHaPT8YZfeDq5i4OPiEWBN/XPqaNbsa4ATCtFEBkdGCBzT4
 qq8s0dCAlIw+iqLe50Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058

A hibernation image is restored after a power cycle, and after the
kernel that loaded the image has set the PDC up for its own
interrupts. The restored kernel then runs with the PDC configured for
another set of interrupts: a GPIO interrupt it uses may be disabled or
have another type. On a Qualcomm Glymur CRD the EC interrupt, which the
PDC detects for the TLMM, then fires forever:

  qcom-hamoa-ec 3-0076: Unknown EC event: 0
  qcom_ec_irq: 20501 callbacks suppressed

Restoring the TLMM configuration does not help, as the trigger type
and the enable for such a pin live in the PDC.

Save the IRQ_CFG and IRQ_ENABLE_BANK registers from the syscore suspend
callback, which also runs right before the hibernation image is
created, and write them back from the syscore resume callback. Keep
the latched GPIO status as it is in secondary mode, so that a wakeup
interrupt is not lost when resuming from suspend.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Declare the loop iterators and the per-pin variables in the scope
  where they are used, as suggested by Konrad.
- Rebase on next-20261209.
- Link to v1: https://patch.msgid.link/20261026-b4-irqchip-qcom-pdc-restore-resume-v1-1-ed6cc37816b0@oss.qualcomm.com
---
 drivers/irqchip/qcom-pdc.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/drivers/irqchip/qcom-pdc.c b/drivers/irqchip/qcom-pdc.c
index 60959c9e3231..8adaeceadd05 100644
--- a/drivers/irqchip/qcom-pdc.c
+++ b/drivers/irqchip/qcom-pdc.c
@@ -18,6 +18,7 @@
 #include <linux/of_irq.h>
 #include <linux/soc/qcom/irq.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 #include <linux/slab.h>
 #include <linux/types.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -27,6 +28,7 @@
 #define IRQ_ENABLE_BANK_MAX		BITS_TO_BYTES(PDC_MAX_IRQS)
 #define IRQ_ENABLE_BANK_INDEX_MASK	GENMASK(31, 5)
 #define IRQ_ENABLE_BANK_BIT_MASK	GENMASK(4, 0)
+#define IRQ_ENABLE_BANKS		(PDC_MAX_IRQS / 32)
 
 /* Secure DRV register to configure the PDC mode via qcom_scm_io_writel() */
 #define PDC_GPIO_INT_CTL_ENABLE		0xb2045e8
@@ -121,6 +123,8 @@ struct pdc_irq_cfg {
  * @enable_intr:    pointer to enable function based on PDC version
  * @unmask_gpio:    pointer to GPIO irq unmask function
  * @clear_gpio:     pointer to GPIO irq clear function
+ * @saved_cfg:      IRQ_CFG registers saved across system sleep
+ * @saved_en:       IRQ_ENABLE_BANK registers saved across system sleep
  */
 struct pdc_desc {
 	void __iomem			*base;
@@ -142,6 +146,9 @@ struct pdc_desc {
 	void (*enable_intr)(int pin_out, bool on);
 	void (*unmask_gpio)(int pin_out, bool on);
 	void (*clear_gpio)(int pin_out);
+
+	u32				saved_cfg[PDC_MAX_IRQS];
+	u32				saved_en[IRQ_ENABLE_BANKS];
 };
 
 static const struct pdc_regs pdc_v3_2 = {
@@ -659,6 +666,75 @@ static int pdc_setup_pin_mapping(struct device *dev)
 	return 0;
 }
 
+static u32 pdc_last_bank(void)
+{
+	u32 last = 0;
+
+	for (int n = 0; n < pdc->region_cnt; n++)
+		last = max(last, pdc->region[n].pin_base + pdc->region[n].cnt - 1);
+
+	return FIELD_GET(IRQ_ENABLE_BANK_INDEX_MASK, last);
+}
+
+/*
+ * The boot kernel of a hibernation restore may leave the PDC set up for its
+ * own interrupts. Restore ours, keeping the latched GPIO status for wakeups.
+ */
+static int qcom_pdc_syscore_suspend(void *data)
+{
+	for (int n = 0; n < pdc->region_cnt; n++) {
+		for (int i = 0; i < pdc->region[n].cnt; i++) {
+			int pin = pdc->region[n].pin_base + i;
+
+			pdc->saved_cfg[pin] = pdc_reg_read(pdc->regs->irq_cfg_reg, pin);
+		}
+	}
+
+	if (pdc->regs->irq_en_reg) {
+		for (u32 i = 0; i <= pdc_last_bank(); i++)
+			pdc->saved_en[i] = pdc_reg_read(pdc->regs->irq_en_reg, i);
+	}
+
+	return 0;
+}
+
+static void qcom_pdc_syscore_resume(void *data)
+{
+	for (int n = 0; n < pdc->region_cnt; n++) {
+		for (int i = 0; i < pdc->region[n].cnt; i++) {
+			int pin = pdc->region[n].pin_base + i;
+			u32 cfg = pdc->saved_cfg[pin];
+
+			if (pdc->mode == PDC_SECONDARY_MODE && pdc_pin_is_gpio(pin)) {
+				u32 sts = BIT(pdc->cfg_fields->gpio_irq_sts);
+
+				cfg &= ~sts;
+				cfg |= pdc_reg_read(pdc->regs->irq_cfg_reg, pin) & sts;
+			}
+
+			pdc_reg_write(pdc->regs->irq_cfg_reg, pin, cfg);
+		}
+	}
+
+	if (pdc->regs->irq_en_reg) {
+		for (u32 i = 0; i <= pdc_last_bank(); i++) {
+			if (pdc->x1e_quirk)
+				pdc_x1e_irq_enable_write(i, pdc->saved_en[i]);
+			else
+				pdc_reg_write(pdc->regs->irq_en_reg, i, pdc->saved_en[i]);
+		}
+	}
+}
+
+static const struct syscore_ops qcom_pdc_syscore_ops = {
+	.suspend = qcom_pdc_syscore_suspend,
+	.resume = qcom_pdc_syscore_resume,
+};
+
+static struct syscore qcom_pdc_syscore = {
+	.ops = &qcom_pdc_syscore_ops,
+};
+
 static int qcom_pdc_probe(struct platform_device *pdev, struct device_node *parent)
 {
 	struct irq_domain *parent_domain, *pdc_domain;
@@ -764,6 +840,8 @@ static int qcom_pdc_probe(struct platform_device *pdev, struct device_node *pare
 
 	irq_domain_update_bus_token(pdc_domain, DOMAIN_BUS_WAKEUP);
 
+	register_syscore(&qcom_pdc_syscore);
+
 	return 0;
 }
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-irqchip-qcom-pdc-restore-resume-7f205eccec68

Best regards,
-- 

Abel

