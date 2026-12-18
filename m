Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635150;
	b=oQ00iivjgdT4wfYwmUqSGXtHx0apTWG2aS6HeL7GJBbE8Jxp99gzPN4qJAHHYvSGsQix
	 Ua10Tm93d211hP+ZP5A4BnFVhFVR5lJtwwmGPoPKuEA3Q2+JNzzZg+857mT6JmZNq7Noq
	 j0mV3uN6AjEJHfuv+35n68f4siuma8R/751pXOMRYwciwC+ePdo/ufIKYTNA13/QYE2JH
	 9UI5WMvqM3m8KHdsu4cTFC9vNqvIqMuYOY7FXcxwMqE/gyo3NIG0Ci+pjRfrXVHGZ8T5T
	 uSlLiubZ1FAj1C95bhYVccXATNNQ2iaZEMAIuqz2XVzmj/MresUp0UkUE671BP7oeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
	b=czaaiJdmbhWyn3Y5T2WW5hQN6OXhRUgKFttfa4RrAlOySKpflLjBK9YdkWYNj7Jep8St
	 /r/8Lfudx60wn7Eo82Z0mrXPLs2NwAVWKmsRgpXSIGwj7qoMPN3eKCnO3I0iCgMzQkhFw
	 nO1/DzSV4+7TK3A4sFYZsB7Wzths2Y1yqQU8vOS6qOwvkC6R0YyVGs+Q95nNgB/er3SyV
	 EY/fX9bqnWGQ+5AEtRk72rDt9XuBe8B5s+NiBkZ0PDPeeEaCCkhnt6x2qgH9NCNF0yXA5
	 GCSXiDo+6hNhQhoQcMXL9dwP69G1io6g4XDhNUxAPZP014Tsr3ctDCQVZTkbffdCodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwAUxJX3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD8B606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD8B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwAUxJX3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQVud2588422
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
	Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
	SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
	qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
	AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
	J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
	pHxpxA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3t8k7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18500f038so1808120241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635148; x=1798239948; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=CwAUxJX3SE8A6gR28w0M/uz6KjkEJP7zcMJIAw7kuiA48uogY6BYamYY3OMGtKDf+o
         80mVZKo27Sg3oxmQZqMX+n3UnXFjhJeP4LWhGUP1Z6ifh5cZzfA0DyOhLo9haL5/935x
         J2loUhNrZzOIYkuBbR1DFF+kOqCueR7nUJfhj8fac+sjn+3HXWdvKQQgfy4NBcWUSxcB
         /ZHxfsUlXn5TOAYuW1hZV1uOAFS88iV5v40XhiUU7gbZ+LruMWTYNGwRH1zYw+DtJwyd
         GsJhSKgISD5h1LoecX0yLvP2minObdOoYPmsE389mwiGF98XPv3XqTHhj5abn74MioGA
         AeJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635148; x=1798239948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=lseSOeYI42KPvxqXZ1UTApV9l65CbyOOYvi3jmvN+FsfkzwJYPdZbRDlvU/6dwgfBH
         sXhqN5BWiTmeicpYP8PqLovRQGdNsXXK/tejGGO3aG71/9ttU2/r5sIoRQHs9yci9Tse
         zV+MEsfkDn7WFATdYVfgCVhvxsUryT/4t7K5alyGFwMD2H7fhY4vOB/l57NNSfRg2+f9
         eB5e8bIw0dY79YnpfMK6fcEip+FSxvHCr2+E7o4lQOyZ+nSmU31oz3+bFoiN5MGx+YFC
         sFmHPnJlX0BcUE8iL3CMfDoxcn1x97sXlmJS7E14oIisAtIKdfhjLT2giODDMgRqrxow
         IJNA==
X-Forwarded-Encrypted: i=1; AL+hErGOXXLeLWyfEjf0zSks6+WfxJYhjTDZTXEzFUxGHBrFvzaBVNNQ/0PGrYFIuQJGoQ4DX4BX54/niTon7Og=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5otXew2BzC0RZWpC4ZLgT0GAoBaOimvWautR+UZPqWaRdEYx6
	OCfs+8knplJKi1ryGJ1xdi+5RnDmCS5SSAbrCeV2Jfahtc12f+QVVRrIefyumWtVB48w24T5FRD
	s+5ZAqXMo7hZnKRrjTJl9gfKV2JPbX9MDnonPh4pUedLz0Bw/Q3oa0EJKHuTo7HwbyrY=
X-Gm-Gg: AZFdTZdENYjO1pgzfAInzj0baGcff+k69+KB+YIFyIbsnRmhdKDecXdPVCsQMpGs1Zd
	2M031spBAtdCFsHWDRZ2vJ16rVxHRF1AXS2JRTf6HrSAaZmVfgEvDShWUTvefgn+lRfdqfByVKW
	N/D8kW2pGU9HppSnt94KQu5XKLBeMqDiMYUqpia8og/CKI/h5P5H0EUsMC5R0mliLHytI/3PUHe
	Istke6N2WvDxTEm4k4VNtJnL4ghc1Tf3QPjFS5d7KSh4k8Mz8wBYOTdE+q66d567KODqsJ1RDxX
	Tk++Apoke7CHPpPR+7Z5wFhLcgGbcAuYsLV0ID2Klbaz7xZb/IPNy/2rbVNZk0/t1LJmu8pf7qe
	+t3waovdyMJEpGCAg8qIqGDFcVUPSxhvqUkI/qq9zDG00BGolMa7FLRxQLPQIeWFXjzersVtWPb
	xa6ahga3+tmClOJZqBnhRG/RvyYLGJSitWXPLnxIeTXFU/NN2TmHvw3GwkNKanJYqErHvF62W9
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69879137.20.1797635147529;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: JUYosPstxbJrF_6tUvEIrQaYRTHUh59x
X-Proofpoint-GUID: JUYosPstxbJrF_6tUvEIrQaYRTHUh59x
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/0vB8K71yypd
 gUKPC+aZlCVSBM2XPRzn+SZw5WuHe3ol0VMa673G4BU8vepx+T3AAGxBkYOOHfgoy/X2hTOAOO3
 zczCygS3BXwLQdDTbb3B4JNfvmyJdqOq789fSL/6C/GaPG0feIW/94Wx2FmhXSSbx46zl2/9TTK
 Q8ZE/RA5yH2HsdmbkmX5YkI0Zpno92hZHiWWRrK6n9Hfo5gKWJm8V0oFVCBXTj9b10dzQxwkMim
 DvMxUSGDdZPBIDTvq9q1SL+HnoA0I+Zbh7oRIFwOhbXlAFegTQ8phzws0uq7K9rZUb2Jf6ie25L
 3m4lAF1Nl2E9yUFp8B1za1nrvDYLDSAaGBRbl36YKuKnaQK0f8+kJLWEFVCJ6GocmRDqXeoijK/
 Tpy6Tw7dV9WpNfiMW85CE1f5O9EcqqsRGlsu5nIv68gFICE757y/sbDzVOogsUGmXKta8FoOsCN
 c8g4iWC6rq/DWvh0huQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX22BvK0ugPynE
 mFFG5Onpmk8XWVH9RvseEJKDs4pUES2M0UaGzpumHUzIqzZ8xRsajW0f2EvZ99GUlkWkLlTL8vd
 P4/0uxIk7+PGHHhekm8Fiiww+1BRtM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

