Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022762;
	b=J/fa+rYhWlDJQR1mNJ+rBGJh1ZsTrTHquWMZ8XHKw5tvH/q4abMjc31S7tiPfYaui64w
	 uql/1iOsntyc9+gX1Ss/uyLcpV1y0W4dVhtKG6NMlQ9AoDKF10LMhNopRWzQtsaAh4zFq
	 x+yD4J+dE8g5P+4fV2jD4Azg0JaY6/DEWJqeYZgkcOXNYVWvCHpbPSocyz214D+hOqyyI
	 aGMhzx9PHw/dPg/e+g2MdOUE2n7l2/tbc5W6I3vI88kDyngzEsr8GmnnC1hqmxulZmpRP
	 1+K2edD1PnwyrGh2IdXr6Yd9piaRrIoATsBSt1QzCQCEpmiI5xA8/t6Bf1F/dcTbWEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
	b=3dilMrWD1XR9Dk1I3kDW9PxzMQvE/wAE504yMsY8FEeq+vAmzGFgDAu94gvJsXfSJfNs
	 CwkPS+e3moZrxZtlomJZRTAnFNy5xTCBbo7tmRy1UINKgZkgsNrDJckpkzD+Zk5WRC26g
	 9yx6HOt3feoMGlLrdqxl1CUKBGInu+KdrMbx8GZLeI8OgwHbnP+4KqGxEXy18XYwNffh3
	 tHUNN24eRGBUNxfEQvzizNqfaCAkbduC1QGg3QVwpEqJJSGX1iOwxvcA/EJpYixzBQBCI
	 ajheboUvNDtz8ucAS40jSP4xAlcJ1jjBKQmmZnGxn7kZ/mPYtGZY3IkkaFNnTgrXRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KLzqJ/Ew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6E0606A698
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6E0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLzqJ/Ew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOsG3992448
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=; b=KLzqJ/EwGU1818YS
	oQravTHIvj8j/WvlMD8ZkEipSnM+etzkpW/sS4uyV/4em8ExaEJ70OFdroLiGO70
	lhP1SywKMdzN44+RsQ1qJzpvbwvpHtm+eVDZpPl5I0mD3XmYm1rBSlL5+QHe8Dyk
	2SBjCOx5dHtjkAnIoYRigJBKcExMmJmM8m10wwnoeXl9Ai0TbS1e+XRI27IbJfRq
	o0gi/sGt6tDkU+15isGn2UGWZ37pUuaJCbEJbXRugrpADTVTz0WCVkYC/81k0sFL
	rH32Z9klZ8bz+6qb3uRFPmK7COiZzlwQdt2v+AOtQWf25ywn9EO32y6B3sBzhoNJ
	5Xalyw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1ru07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b647bbf87aso7679450b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022757; x=1796627557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=YJO4Ga4076E9y5dt212QVyAOxFpdrdgP+DvsuDE0YEgqGmZ4RDcAJGMUrq2LQXq1p5
         N215clbJ30o+l1D9kkC+c2PptV8A3fWHOPIrD3qyOWji7zyvTHVFqrC2su/CnTn15x5N
         i09W6psoh8/sPQNa/bbTDt+j/ZK5bArJ7hAKQT3gNW02sx9Rq/SIfkb8WTbQzwULNdSx
         V0BW7dasAHiMcNIUzkchuUhNqPYoMho7I/mE9liejQt2iHPvMA1EXnsPCMiSj4T1AnjI
         bvH+o6WNlyO0NUUuMC/0tObUsbeE80YZA0RM9V7it7dYvtQ5/SESd1cRvKSO0+XzGumq
         2jJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022757; x=1796627557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=OV/J4pjtwnx3i2jPauqChGdQ54ebb7SPMQaT3QXwUjQiMaa9Un5rwBkqzZ7C+f+/hI
         P9jTB6FxScj6sdxL5/UachFmJJexaBcwmMXLe63dPvkQH0GasuHKOcgxxjZqoYy/Po5U
         dmRJZo0cnmzrvIART0sE6L1IeHqL8Ijh01I1FxlobrZzzSlp6pAHURoQdGVBjxQfXThV
         bZ0bYc2bThtPiOzdNT37pESy0TBn0BddXqVK3vkBMbRTSdkv9dzW2ScgLoAQjpZ91eVd
         fMqmm2xDJbjtbommlueMRuex1GDZkf5YUd9iNVCbg4Vcx+xXKy1+qkF3NPvo5V309JUH
         GRMw==
X-Gm-Message-State: APuU4Z+sYTXidQrvbtoeWZy8qQZZlwVwsxHhJNoNAf23m06EzlSIO4OM
	DzNffPGU542oMztySMnyV7fuucXCoL3Rs4XVTpdF0cChIP0vJot/j4vYgGr4eGjfL3NSTb8S9V3
	N1No9acGGFGnExmU/p98yei2G3gpLUVdoySmFmvDwGrPRvm5LvPLyJIs8QCJ+fXh+YZs=
X-Gm-Gg: AZFdTZcAAmEJBMkdbjyGb1fRe4Vqemo4ngrNmODhw6XLgy35jNgRNW7WlxLjrXN25J7
	ImWTJOzvWDEhofrLZQ9wR5Vqmg8I4CBCtMuUcb6GkuiZVuDWTQAwoiVaOR+BRt/AUs6FuctaRYo
	lL1qF5dmoktZanIszr2W71ykun6fxrlynaEXsUnkCzgvetUY1gzuGYJOsDoVa1fh0t4+VvzQjsr
	+NL4HsmEtn2lzPuUvuUg6/sFFtvMg8oP9Xx7n3E8zxlnEbiSuTh1kvmtEXAiTganjXmzyOQEhXC
	w+lYIn4UiazFiOjWl/glvadh1Z4npofOapgbMM8cEMmJokRSGT3e1scuaM6gHPeWsu10F2zm76o
	fS/pdp/GbCRk3X7NKmG2S6BsX0jzfMkImfafCqlXJjuIQjv9jXt8ultfXz7NgMD/Zsx/6Ir1O0T
	OnXBQyWkCA3o/RoE//BnBk8qmhzCnAHjlXMWM=
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429158b3a.10.1796022757216;
        Sun, 29 Nov 2026 23:12:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429130b3a.10.1796022756739;
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:32 +0800
Subject: [PATCH v2 4/8] coresight: tmc: move trigger_cntr into its own
 attribute group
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-4-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=2246;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MIBfbsKccMiueF3KZvIt5FSi7AzfOgHA8XFBa5M3i90=;
 b=g0tQU9TnZIr3q3+3shpzinhAgTy8cw52gpIPPo5Kd9bxpJ3ABDAn+WADu6pCjBydbNyNhtvhs
 CNHRkHqITURB/B3I7kad/5UHBRqjH5a9uDRYC5jBXOpX+krlt7NrRtr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d21e6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=DZ_xrzPcl-DwYl4aPPUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: F3tmI-btheql4HmnRUKCP6WpElsGtLae
X-Proofpoint-GUID: F3tmI-btheql4HmnRUKCP6WpElsGtLae
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXzIUYZNT1VF9U
 OdijO+v15E2NM7V+QXXi0X8HLnaTBMLdu3tbsUHD8qK5sNlirgG95ulJScRzgu8C/qpgBNflkQT
 t8Ov8ivTxVubQEXZMqGCZBMvEf0vNvhGmzdZ/1kRGLzG/T0gYqQFcW19pOi+Zyj3q9lcs1Ka/LP
 dz0Z2O+DVLiKMhJGiI6jd7VSe3o0ytizHwcwffqrPVOnF66hwzZjGHuLTO7btyqzFNZfVzy/GSY
 v3QzR0FSceWh0pPEo0a14JOU6CGM4OaRmfeFsMaA6VscY2UunYRAQwuEaRYiW6pW6n5xFZwGlU9
 AlTwN8a4wvS12ByGfFSTck1GaWWzl0vHFlFBaJ3oCpIjXmwLdbni+MA+2X1tEvXRcXP3pUrVJ4H
 qrLfm3cAT/x/cYGoDh8fbwS6A1J/zEcAR9MJJcx4U6Bo6dESZaf4Nu74BgbHWdIjKVjzKFRoD2t
 wF5HgicetcyvNeDYVFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+t0Q6QtVlfcN
 w8Gmfzp7ynRaWZFKz4WsYXKbmObzF0NdS6u9jmCXSvX/TYGDpsL/Msk5p9pBcayRFqEBFAyit8M
 FKE9uWYrCn+9/ly5QA0li2ChG9057ZY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The trigger_cntr attribute sets the value programmed into the TMC_TRG
register when the TMC is enabled, while buffer_size and stop_on_flush
are consumed when the trace buffer and the formatter configuration
are set up.

Move trigger_cntr into a separate unnamed attribute group and add it
to both the ETB/ETF and the ETR group lists, so that a TMC driver which
does not program TMC_TRG can expose the remaining attributes without it.

The sysfs layout of existing TMC devices is unchanged.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index ad2c99eae5ae..2361bb3d652f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -559,7 +559,6 @@ static DEVICE_ATTR_RW(stop_on_flush);
 
 
 static struct attribute *coresight_tmc_attrs[] = {
-	&dev_attr_trigger_cntr.attr,
 	&dev_attr_buffer_size.attr,
 	&dev_attr_stop_on_flush.attr,
 	NULL,
@@ -569,6 +568,16 @@ static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+/* trigger_cntr is programmed directly into the TMC_TRG register */
+static struct attribute *coresight_tmc_trg_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	NULL,
+};
+
+static const struct attribute_group coresight_tmc_trg_group = {
+	.attrs = coresight_tmc_trg_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -576,6 +585,7 @@ static const struct attribute_group coresight_tmc_mgmt_group = {
 
 static const struct attribute_group *coresight_etf_groups[] = {
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };
@@ -583,6 +593,7 @@ static const struct attribute_group *coresight_etf_groups[] = {
 static const struct attribute_group *coresight_etr_groups[] = {
 	&coresight_etr_group,
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };

-- 
2.34.1

