Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155104;
	b=n/o+hfZt8+Ih+ad9sA87FR56Sph4tXqWDzrSl2j5L2DsCFUOZXM54GenwALnKYjOOWND
	 5VAH5Tkpts6EjDTYCyWv/jzGtD7NLGU//2gk6Pa1oOjjMoJYKfqMAbF4Phhbut5SQVM6Y
	 6rgdUQOnG+a7ADxtWysFLkeShGdeFbJsipRadhNqPrgmagl4nnIu8CUx2IkYcQ8E92dOg
	 IWnk4Z47bh9G8eh1I/MgGBLon8gNlBizKGLLMqPgxQQo6on1xj50rnZY9Wt4DvHuOxLpi
	 G3JzGJQndlwaW6S8NNvMwfp20HZ2UxluI1OoEIyAsUmq1SYCwxLfWzEobwI45rGrUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
	b=L19miN81R0auCLvmsk/ddwYRrB1MApfIQ+tUXnC8HnN3ROztQeajG5a6iMloKRN3ne/z
	 bEqyf4tbNEVh1H82HxhVG0t0twCtIBWx7PB7t9POJZUeGFSHIgax5LR8O3h+etWsfl98d
	 eylMN3adALLtzt3z0fzebQrXB8IHrcVpncYtN365EsK1Jnz19FwbCqKzOHCb6BlWHrBhd
	 Yc77NDVlBd/39ACBc0/yq0DSKlpzYsW7lZ19EcXCO/eS7Smvw7bpFNRp8d4juRJk0YdmN
	 2w3Tkol/F2khP0GnLHPznUsdaVesBiTFk969xnhmFf+t2nzT6bqMZeNb1+SiLypQDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxHxpQ9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA7C606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA7C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxHxpQ9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOM3aQC1829453
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=; b=BB1vHj1dk0OZvxHx
	DOg457qaDPpHaryngoxTm7QykLXulJ9RzGH70dhPBL2UWrh1RN2lgpexIH4iEX+p
	1E1oly8XAZEKW/dpoRRCVriTpC9G+S2UtTulVfElWXZtG5LyBrS7QufyRqCN2QKP
	1sgDsXnlwimKmhXEAf1s00vyvp5WSGl11LhnXypR9m8SJdhtp0zplqluI22dms1G
	QhKmgqduXbwDroQiIP36J0qqNt7mbF9W5CQAVTgcNJsppAD8g5irPTRbfUcnXlxp
	7iR70bjDLIIUvJphNouJxeX8AZaiWG2aJq5wTUtnf/l0HdKaDYhL3wt4VdOld5O/
	fTgBsQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug83up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:31:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso651744885a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155102; x=1798759902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=YTxHxpQ9QDNdejPpcoKZW/cHGwu608E5FN1TjE2/lgi652yQ+NUr6+ggUA0gyMDYG+
         BU1Hlli910pr6gwc80Jb1J92HUL4hq7uuyOYvNaf6fUX/Ml4Q+P2L/5FS5uWqP/D/gAx
         CwKLuNPhc+Cwmhi2r3kuHyYEwGyFPftsXJvB3P1oOVoYm37tcxCcq0XobkJ+hXW0R4Bl
         bKb9VsIMztswEavKayYIXRDr7LFOWw8V6Xhe+Rmj0VMRkFY8ujof4jN8o7yw7A6/mg1B
         s2xGpT9vnZz9JWAOtjfmVGtciKlav0nI1gKJClQGri3qx5yhRXINZSh5Vuq4MF9roV9V
         DMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155102; x=1798759902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=IcBiMIQg4j2Dx4o/5rwUpPek24DfgdwwP1eo/5+w1GCHiF/XpKF29adGLsS/bWIZeq
         tZdIkRj6Grfmdvpt4pPqfyGtlMOemENK14Y27gAHa/3KcIathPtT5RtpU/+yUk+Ghw0F
         rO8Mq6KFDvuWCk5pA4borUR732yl0nuGiJjtElTnQ8zSch6Re6D0rhXm6ZcyTi41VR/z
         ghfg71/jqANdOp7cANxdf+E5OoIx4F1GupfMTywP4LbyW3FgrWBxLaOO1fToEfU69Rt2
         v+ufqLSgPond10SN1xZwHw6X+iZyxsKYC+pPKwf1MxPC1tSa+WR4uHIHRwE/segUxtnb
         lAOQ==
X-Forwarded-Encrypted: i=1; AL+hErH1vddYYuxEt8Fu1PUV/1YHJeCeQkY9Jr76p8poHxjZADM1Jm+o1HXcr9uY++bGFgpdUYD5bXfnfzuv6t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bUPf10+oPN1FqV+N1QUDlT9O+i3KVFTVUgO/WYicLF/ahTfJ
	C26AZvkqQnfFKNmDp8KTykIEM8VwyTlksxFwjDTGLILAKSTtpGniKdFdstoNgrp1YXjsL4U7Xrv
	CRfO1OHU+8kMFEyRwvQml9usAnUpXBvynuGhIYdl0u5M1hpCxevO00ff5zC71YQ/f0Zs=
X-Gm-Gg: AZFdTZeD5DuDjNvVSphAB0J6zRGPw/A6lCx6/6LCiA77CpGSe/1I3CT5pYNv4bcGLxJ
	to7rZF+cm+ehwPEcjE8xWIQIF2x6wioF7boMsAIKiRJ7gcfvMZc9hbzDrrdrRtKs7FtrL9rMo77
	y0V7Yl3z5X34F5HPJkE5Seb5Iumuns9utdVDyTJOk467jKDKq+uD4oWirl5ccPbXAtZ7MboECpC
	tQlVYwJhBtIyou3pZqXAV94Tg0TQPk6ctMdfE4/B/a39dR685C3SolctzmYypYyBfje0lOP6WJS
	gGkSK1E+xiPn0J/8E53Q8lo/ELrtaus+kg8oRGTQoJqHvcnCfqgonN5ZG8FWMvxP1EKKjtNTZXT
	Ftiia7DxUTqFEvoP3OzK8+JLddNIVXEx51rWCq36kdwTns2ApvKXExlV+ilmEbVe6awY1lXhL/d
	04PAjKCaspcS+bt2bJsMzVQF42zUHgVzJH9SoUvC3aVep3FhU5EukfaaHFdxa0uc32A9NiQZk4
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896403785a.42.1798155102427;
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896399785a.42.1798155101918;
        Thu, 24 Dec 2026 15:31:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:08 +0200
Subject: [PATCH v3 5/6] iommu/msm: unwind the attach path when programming
 a context fails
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
Message-Id: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TClyWOgi04yrZJMghYFuuoZ5mDuecEgnYUszM+k1bWs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFsiMHm4dl0kGFC83/ZDy4w+vhXzNNRAtRx
 P4P13i1FaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1WhWCACN4MMB4TDj1U2pXcuojLEb+wGTnKPEQpbKQP6hU4rUcov3upnZm44if9WW8YqIdxBBjY8
 MyHV8267L9iRXDLPyR3141CzARTbP+6PThZmNjBBTcymHOVYBKWGYJV+6fijijVFB67CQNdyCBT
 DYB0ulBYizlQsmwaTBWc1X1XIou93ZJL9OIj38Gfebg4o29rrc1tSvW1AwBGgAsktd7iQ9jG7YH
 DCohOvjdxVboR1E5Bd5G0uNeaItCq1P6FH7Jf2PMSYgZkn04jo1nbulsAlX26pQrfcsPfW+zpdR
 RPZAwdpacZdiw/P+Xa9JwAJaSGbWgpTsiAoxhGBtCQKYE4P6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: pB5Ci81dEodqeXmjrlFKqyqfW84892cX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX/AQUzzAS/wRK
 +6Lubw0c8fjLKJxSq0MNYSixhV3Q+UIUJTFceLM6hDa+ISjfgPjXCiXIMZBPPbYOpo04F7wMtup
 9bkWm6F8T2zbTyGN9lpzZPUcZEBu7cJiKXLzFj3R1E/Jefe8TfrJx2xBcG/WAOjLOuxQNEgYKlC
 ZLRziHKqvKgl8rw1scG3DUixsiEJGwj+Bq3tX8rz8Ia80GuDwemSYqX9KKeKPOM38WAlvOXLXdH
 XOKGOHop0p2ZvSQN7DK/zWv2sW4UIgWqz0EbORyaZQfOVLYWjeM5c8UAEEAE2ICBSjrFiorInFl
 VHBJSgRydzLhwQduWbOSQ/QltCwSibHgjen+zWp9IiIzomUKAuBJqTkUq4Wq4w+aHbilPqgZ5R/
 FiLEXx+6JD+BupuxVbYbR7/83l0RPybzsuA2CdsYHzxaOWkJ4BckGeauJm7r3GALDx6q1drzyHW
 UVNT5N0sIe7I1yLeqiQ==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2dab5f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX4Gg597HFcw5z
 V2Vs59V3OSckRGC2S7aUxjWsOa/T2nAe9Pon9aXkX7GJw8zFIHVB2zyTnkaFDBAKf/3cCWU89CO
 e+jQLQYgQuuzX1l8DBTG+BFVm1yxP2U=
X-Proofpoint-ORIG-GUID: pB5Ci81dEodqeXmjrlFKqyqfW84892cX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

msm_iommu_attach_dev() enables the IOMMU's clocks before it programs a
context bank and disables them again once the context is running, but
the two failures in between jump straight to the exit label, which only
drops the spinlock. The clocks stay enabled for as long as the driver
lives, and every retried attach enables them once more.

The allocation failure leaves state behind as well: the return value of
msm_iommu_alloc_ctx() is stored in master->num before it is checked, so
a master that failed to get a context bank keeps an error code where a
bank number belongs. The next attach reads it as "domain already
attached" and returns -EEXIST forever after.

Disable the clocks on the way out, and only publish the context bank
number once it is known to be valid. Report the error the allocator
returned while at it, -ENOSPC when the IOMMU has no free context bank
left, rather than turning it into -ENODEV.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 31eae65abdbf..dce9aa5475a6 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
+		int num;
+
 		master = find_master_for_dev(iommu, dev);
 		if (!master)
 			continue;
@@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		if (master->num) {
 			dev_err(dev, "domain already attached");
 			ret = -EEXIST;
-			goto fail;
+			goto fail_disable;
 		}
 
-		master->num = msm_iommu_alloc_ctx(iommu->context_map,
-						  0, iommu->ncb);
-		if (IS_ERR_VALUE(master->num)) {
-			ret = -ENODEV;
-			goto fail;
+		num = msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
+		if (num < 0) {
+			ret = num;
+			goto fail_disable;
 		}
+		master->num = num;
 
 		config_mids(iommu, master);
 		__program_context(iommu->base, master->num, priv);
@@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+
+	return 0;
+
+fail_disable:
+	__disable_clocks(iommu);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 

-- 
2.47.3

