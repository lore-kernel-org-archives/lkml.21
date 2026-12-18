Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635235;
	b=GJAbA5kx+XU/mbDhXs3+TMgMPfq9PZvsk7OGS4Cy6u4f5T9GQjyPNDhZCdJZn1dVi3eD
	 ZE0SLnRuwdTJj689y0ITOZkR9q95QSpMFf7SjyBj5QPhIxpzUJz7olbtbE5xLfgy3eNQ1
	 nKAqJ/XYp8LE9VPctYzMqbrOQKISUvHLxxRv7vkQUM+vgO9ab+Ft6RvEwuTSGom9DXcnN
	 L2m64h7HTa8vQlV3gucNipiyt2etLgcLxtqVgbRtp/+pOvRqx7cCEW0fzkh4ee4WXBb47
	 bfcv4XRNYFUQaMwxK8O9UD/5XfQNgmDX3C2v4jnhU03FW20Wmx7ip6G3j1bBQEba+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
	b=NWvpGEpAj00R/BX0Q/fthtfWhVxv31IlI3YkVMiYY3Z7Pj+gPfPuYK10FAA2d/vtPM4S
	 fX5Gyu2HutjNuJobdknOlewjaE2/u2pymtmwTzVMh5qC94VDb7hd8f0DmgIsE0lsQfbX7
	 NGI04fRxb3LxUcOmxf65mA+JXL/J/DOhX8jKjm9XDh9HQNr/w/ZwowuHfNRnF/f96sR4w
	 z/b1S9DLk2OUHXCl+bfAe+1tpweVDbf6kMOZbWMduITP8JRjFOXsUtjD+MJrZms/mmHx/
	 fsdtTnb5F7Z2mBLQAPfORXcWLhsWN2A4YfZJFbGdt9/ta7JY9CIY5SDkLTES55DjsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL9piE1b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C09E606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C09E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL9piE1b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQgf3332115
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=; b=F7vwuKH8wnVkG4l1
	0OCrSKaPlPftjDe5z1NemKbfTYf7oAKy4BzrNWKPaCxzlHhn8UW3ugJd31mL4r+C
	Jwn8WKNj53GRsHL5P7qMsYmYaeIByzLq9lqJHd8fwO9/I+zbR4KP+kxnyH6bKj5f
	8b71bsArgIjFFUPqNEM86vZpLYHFROVoAPueiQuO+3ZIcKZowHD92c5pS/Nh3O9S
	ODz0QZCGITKCtqKQCSNJA6eT3VHqwAZhivoTlRQ/1y7kLRurqk8dWvgXyqv+Os8e
	Op7n5o7fViFssQ4gR6QRX69aIgtIVJFA0krJFSwAQP4lVINesWTG7VX5taSRo3Te
	IFwKQQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso350260385a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635233; x=1798240033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=bL9piE1bRkrz5tBq2w56xE3ED7p7rVceANsjdOhXSnp9NUBR6mpt6mtmTnlbHBoN0O
         FdhMwQiFaLm9roQpT3aKygEhcvaWa6Nup7bdnzCB48ZTSBSqOiGhGrDhBfh/VmdnK690
         Jy+Eszp2E4M7EoMR3R+3lIzB7sdUxIwXcdxVZobB6INBBn3cHwY712CijInLnIFH+PU3
         l25Lae5AjKUzlYSDUkAhWlEfl1amKCoTuHUebhWr8EAftlKdmnG2aEfo2CKLzrU4etSL
         ad8EeZGILSNXucQm4zpswWzdBxvo9lXZhEJMCMTDSfYcDCDr4XLJeGQSZtCMGEAHUb1c
         j/Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635233; x=1798240033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=iDQ62xQOV58skYZy9Mm0GLEt6A+ZVA4rEY5rooZ5vWrKFlbaYnltcczEmZmMft/jds
         c7MxxCw1n2Ye5+j9PpE+9DMxSq10ctR8Erm4AIpV178c1Ht9Ous+O8coC3DNTq68rrh4
         XxUGRXgV3TClVcDcA8ZZYCCT4gVnxwR2LHCrRaNuYS3/N0m0qB5qzzdKUCfz7LLel2Y4
         vOrYvb/k+1mKFoUS6nUpkcx5QGgnw/R6f11vxbKfDR+uvPPFXNEwJlJ/sVo8gY7SQtH2
         2MApRb6Kg+3QSAkfZPArXoaGQtS8UTkatfP//hLBrJuc9jo7LMN2imEi9JtQ6ZvCm0Gf
         h5Cg==
X-Forwarded-Encrypted: i=1; AL+hErHa3+dJ0L3Qk2FeSzZMh/74bYE569lhxtu43TkDphYA7Ub5/TN4v/cz//EAh2SD5mR8stiosrsMWZPIZkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHprYI1iW0OZLgjtXYcVkXi5+JuW8z9qmiW7XpOLAh17VGTt97C
	rUspMLidOMgBgvde+Y84UMuZtjekpOKkPKH+NyCOfn2O3uRYxKYyL1ZrP40krHjMOryrUy7n2Ja
	FWh5EthOhb30Im1oKqiaWqVe1vTj1Eb5SbIstuotPBhkceuBwEa3DUlQfmqnZpvqtsQk=
X-Gm-Gg: AZFdTZc9GjG4upCxy2IcoxHA93oJ9eCK0CfTzb52Jq0CFWxDyXpJuGEpv4mmOMirqKM
	zG/8OeXg2vIdnzKnuwLihGBLmYNAq4bGnJwV8BY8Pj520zi1AoGHOwFJfkAo4jxzum7SNEZChuU
	UEJsJCD2gdsl/V8lfP4bjs5g3FTXBhtzpAQ9rJo2r2C55zLhsaDYhMwpm3aAaATRTv8TP26O19x
	mdmgmNOshmW6/28UXva4afowHPrYWTCizCEsTtJ3Aje5ShXkkU0UKqfYVIV8R7P6Hs4OX9KARNE
	I8vA7gx9aUlW2ERhMaGoH18yjuFDF//n1+EHsVIPm6K9Rdx5zdlNkKsU6qNy40xkhc7RXbLjbdE
	8kt3Or4lKOljiBL2mNgBJVGyedudwvN4f1OG/aQHzhcTFSCImQhcySrZMjoyE2b0q1r2gUBAiu4
	+mBVvXgeMDPbWq6F7etFuPU5xCsMyWjZ1gP6TkFhSOidODb7h9OcdpTQblJOBy9koNo6PxhOUz
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12203785a.33.1797635232522;
        Fri, 18 Dec 2026 15:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12197185a.33.1797635231929;
        Fri, 18 Dec 2026 15:07:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:10 +0200
Subject: [PATCH v16 26/70] pmdomain: qcom: cpr-common: keep the fused
 voltage before rounding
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
Message-Id: <20261219-cpr3-gfx-v16-26-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2735;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AI5rgSC1F9rlQRClmh0Fk89lsi1NeOSiPw8ECAaKWRg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrvVUPvV12kD6tAeE+413XvGKswrwTktJdu
 GeiSbpYGzqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1VolB/9vnXn9fn19OqMPBZ5FAsplkcrBWpa5wnG31p4GpVvWPKYJn463n7xoJkpmmsHZ7KXjnaY
 IXmXMr+k+7auTZ8ReGPtOuzYKgwjkDZvnLcL7wLpGsEr5Rd+Mocj1wzZ16OPfo3Fy4Q6pxJOTxR
 leraecFjnSawro5kpWnzfBfot5wfelJWSdkTtlCeGGD7H78pTe3QrzrD5uEaGB0JNZ7tp4Q9ncH
 WSSW5pdwZpZZdnBikTW4bs1+JMsiLcLNLswcL7UbNMHhP1W6JvUeHR82SpRi5mTgctl19NVAh8Z
 O02c/wmN0u6ERMS7Gb+dbRp8gh1B+Ckfzq1opphwatBANUYy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: M2KYsq82G_DZtHO5EM_r1tILM9t8SU4o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0qUy56cRk/r6
 TceQQyeiVqrNrFL02MCcW5UuBUluOLO+ZkzW0Ssq0JEhIdSxdwHLvdUgo1Bs1Kbcba0vODJkuh6
 OYkd/mcCiI9CnYD0GMeIqXHc1J4JRGg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1DXqV+yJ2B98
 z/LLhfowp22mZrXTcQTAuYKRcVhGPCs8uFRKZaNjVG8jqey1X/hUh3vuF405++X09459QSSS/Oj
 S0BysPTCcHcmeWE8c9fRmENHLMKnlGB9L4MF08tTZYcuM7KRO5ox+07vsvtlPljqYrUlvQBVZ8l
 lFUhvh8huKW5m/fFQREmQ0inHQr4Zgdg+PwVIroDH7rQhvyvJTemJvaKTdLIJpgxcXFX/UurZwN
 U5MbtanVhmHlXl5uGCp3MiJc8zCoIf3trwU6zsuV/3Y43VoskjN9fSzBDwRlH/Vpwa2QHhcdXow
 AMD4yZ5iQ8XzWPB+K4JCXiIyzL1bdc3ig7XJpS0dwrk8IEanUWijzaHlb3pIBRpg/w21TLBLa0/
 Dr6p1c3HzE9fSqlVywinFmEC0Z54rh/fhBFAzUyRm+cFkUgeGZK5lpayHkpcQqH/3BvQQoP6Kis
 gYhxmI18Xz6T0Q3yN0w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bca1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=BQIq1DfzP39NVpN6XFsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: M2KYsq82G_DZtHO5EM_r1tILM9t8SU4o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The vendor CPR drivers interpolate the open-loop voltage of each corner
between the fused voltages as read, and only round the result to a
regulator step and clamp it to the corner's limits. cpr-common rounds
and clamps the fused voltages first, so interpolated corners can end up
a step higher than the vendor driver would put them.

Keep the fused value, with its fixed adjustment, in fused_uV next to the
rounded and clamped uV, for the drivers that interpolate.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +++++-----
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 59831c56abaf..ab29aec1b1e1 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int adj, int step_volt, const char *init_v_efuse,
+			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -68,9 +68,7 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	uV = ref_uV + steps * step_size_uV;
 
 	/* Apply open-loop fixed adjustments to fused values */
-	uV += adj;
-
-	return DIV_ROUND_UP(uV, step_volt) * step_volt;
+	return uV + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
@@ -130,7 +128,7 @@ int cpr_populate_fuse_common(struct device *dev,
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
 			      fdata->ref_uV, fdata->volt_oloop_adjust,
-			      step_volt, cpr_fuse->init_voltage, dev);
+			      cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
@@ -144,6 +142,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	fuse_corner->min_uV = fdata->min_uV;
 	fuse_corner->max_uV = fdata->max_uV;
+	fuse_corner->fused_uV = uV;
+	uV = roundup(uV, step_volt);
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index c512ec4aacee..1f4268b8baf6 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -43,6 +43,8 @@ struct fuse_corner {
 	int min_uV;
 	int max_uV;
 	int uV;
+	/* fused open-loop voltage before rounding and clamping */
+	int fused_uV;
 	int quot;
 	int step_quot;
 	const struct reg_sequence *accs;

-- 
2.47.3

