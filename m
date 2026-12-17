Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512280;
	b=xOpMom8GAa9tirxOCXbyRvTYIfCHpm/WZ33l8O+kkTzhra6BjdIkwsRepwO0gw9K+ZnX
	 cHBMdYT4KCSuPV+q9i4Fif7Z29Z6VevCr2b8AskJ+ozF2E1izpbw1YUDsW/+j/ULdshCP
	 W7+qBL0ruPBR7c/ebFxs8L6z1PJCIXwVcOsf5YmITwEsmLickpvfKBzkYqw3/oR3WwXVf
	 ekfklR51MY1PJ7OyvmHMPyWFp7AjSnZ1BcMqs45LqMnWbHgN7UJwElGt4XCmvHwPR9GUh
	 J84noTi8kaNYRLu52aOlE7a7kdpi8MxY7bbUb5T0ow3QLCXUnc5JJZsk8TFEjenQVCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
	b=I+PsLoIoeG04/2gwWE3CXRkcCCS0ZRiBa+5AXLWWzNpN21UhFm9bO0wWVb8wE+fzs+bj
	 4icXkiwhswzu12b9GzxqdksBf/Gj2gRDYXWC0hrGGqRpvbpPhiVJGjklpavA7v+xqRp+q
	 ano46GF0vYaJNw5tQoHqWboj4yKavMPmSckZJp5bhg8TDcolbhyvkOOY34hZ+RfNquJ7F
	 XHEOhoUSPvbFkcftBnGlCUsdgpjMUWd2YJWIkO7VFuwtuT6MEII6cmCTB4pLb0wOgwQWi
	 8wv2lgBHH9+XQql+DBJt/lEm90dT+ZLLfslK7gKNSnGPpmd4aHVMsNA+32UQsuSV7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VjnHZiH/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5ruJnCk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62DA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62DA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VjnHZiH/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5ruJnCk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQU33392346
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=; b=VjnHZiH/ZNFhA7RA
	0OLj3Auluv1/nYvgpkKsLVNtE0ok9TYmGLA83XRTqZICvu6eRceK45gcmYjmL1ki
	zhMyrez0jg3WX55vnHhOZG+hbbvR21oEYM2me1UcTiSOoDA4maqoyjnIfdhMijEt
	U9FZwbVHJKUQDTIci2Z+HOaQirqohJuNSocFUGVfTMRFL0Yfv907ntRRDyh+obIO
	X4/fniInm8l2cb+K8rN4gOkdeBAL7PfYiFdY8zW9zCCVsQS/AgsdPB8W9Xarj4as
	WI6My9qgrioIrrZfqZCQdNvxLhkli9d10nIPz02aD89odC348+dsAbc82t2POP/3
	AlVRwg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrhd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:57:58 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so1029714a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512278; x=1798117078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=R5ruJnCksCiT9hakyWmSF8oFNU1002k6/kQJmL447Rx4Pwa3/fndKJJWNnrkZ9UhQX
         OEO0hRSKp2NCBKua915GMiSfnhi/O1FrMNml69JFv850KyeU7SB8wiHNusYT3KfaS4O2
         uRbB54lgCBAcPhy9aalQPU93SU3RAjKOXoW8IATWnPV641PzXlwTZjr/1K6MTb+tfp/l
         VisM1Z3zNrqCkM13buIg+0CGVCt5n459/ysN96dk7KN9xZBp5AZj1RckuJhKLqxzD4aL
         dIg59gVBTaiQ9pZD/tVzRg1z1AXOr/yKzfbfPU78+e4XAmjOcl0kF+Nh6GMow477jx+O
         rkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512278; x=1798117078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=jc9TW5BsP7rNzdGyEEuut6zbSTdtueAUgXLm+hU4q/4FZMSciLMtfZjGGniz7uTymO
         57q+Oj98WIjaQaq0XLOEq2zt+hRFAy1PL8OGdMFsWLJ8Y2NMdBw2cKUonk+bMsTJKoin
         0is26nrZ17VCgMPn8N51+SiJd9pKUGC7Y8h/zeQlbBojv5K5TC3q2X9GFfQuGQQyUaKO
         VL3vdM9j3wrOI4U2AelT8/Yj4p/BZZDZJ1rbjcs7HQDI+lSfh10BR1MsndNfvoNkx33p
         tYjxUhDF7FNnTdaALHM+kmRNJGrQ9EtjePDw81eXQpfxejDvAmjr6xF/yPtY1Wzo6KqI
         6QAQ==
X-Forwarded-Encrypted: i=1; AL+hErFC6E5AJCRHnGMSKUTHNt0H0Y7rcC9BAszskTV9zUB0bkJLcFf0Oe3bfSpbEISSwnYZ+poA0attOfDKUog=@vger.kernel.org
X-Gm-Message-State: AB4q+uF29prTQwCc/OqPb/GbvLOppDXFbizthbtrxFwbxHIIHxjXnELt
	7R8B4oEjKor6e7d6Leys2Sa0rkHhJYRp2NDGXO+jD7j8gE92oUuREsaeWA0JJo1EIcNVTVp0dQE
	wfcYi97I7qmxnPBXTuXfH/kUaZzRktGY+FytUboSx1PILOsVt7e1yightV5OwEVVbY8s=
X-Gm-Gg: AZFdTZddOohEul95I7a17anC0ECYmHhJMfM1+R+Ea4Z/Y3Dye3J8O8L0YuZLOSm4YcA
	oEUkNZ21/YXJ9i6l4JjxdeDv14KLjZ6pjX684iR4+r+Xlz3qDzysvox/OcAptlTGUB620EvuNB6
	KH/YNKAoYHyLRpz+AGok1+rfaK3Gb1fzsrZxe0RMZrsHNRdEsRq8bzKuG/2Hg6iHGdE8Wb93nQB
	lqKSRKuHA389AMxZ6E2J3xC1MUYnMpLVcD+rmz9OtU8xmAGst5++e8GLoRgwdrp4t3uIwFq10ja
	3xNP1+zehJCAse+I4oE5FL3UtrvgOkU7HdrFVv6dlY+ICimAvH0MhphqL4cnMGUZemuBNwyjhZD
	6Zzkv9oGsZ/iL2TRCAYl3EP/onI3dF1ZkbKFIRHrPqisKNM0BolmPRK3fXdU5Dm4g4wpfJQquq3
	Y1O1LW6e1B09M=
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002375637.37.1797512278219;
        Thu, 17 Dec 2026 04:57:58 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-429e8d99044mr2002346637.37.1797512277737;
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:09 +0530
Subject: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=2225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TAfLmMqNe5RkPooSB2dMvOxRCUQTaVYXzounaJJCseY=;
 b=onGC9K78azVl87vj1vebrjIFfITyMPJoxfnB8WDIWwB8+lpPkjfLANFVWD4KYx2dKH9XUzETH
 HcKV4nqxb7+BI/2okXndBxVdXyMSDD4ad8nGS+oaQ0RBkqeOa37bigC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXzAnX1a479O0F
 IIX9iwLCd47ZUCoPrIMZ+03VHa4/mRYx7pciBX6DH9VgvmkNOAssWfH/Wi8Y0NYvELWiQLr7dsF
 Sm9ngIB0wqr/fp4b1d/iQXz3g+aqdbo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX0eSv2n31av8w
 C6yer7VwN9HRisz5iidI/Tc7qfcvBhASsEMOiYboQWiJvgwoEtCzK6j6EmPv04DsXoaeQOAv5sE
 SdgACIozcfkN2I/S1NWtI5DqOHwMEQqsg3m7+VeeLk7UO5UfoPT7z89lxza18rrkvkryN56MbXI
 ZbXBD5q4Cfs060ilBKnhuDAt9pCx7fPO9TRgrYa+7gAGwr4od0C+OoZvoVQvjuAcXbaqGit6A5C
 9rmLk+qfK33KFa8lJnZ3hIOFeq4FMNiJ0qwJUdxUXVjKm8K0efrSkANjXUNblxvF8JQiixKETgh
 rKdA7bndLtFqlqbogE6cfXkeE49XCRvzes5vBE8sMpmt8Ea7UVDsnPwxBXdDNaVOcPi5FV1koyu
 T5hiKttYP/AF1Xg/1I0pzITLrsXMmUZiJmZm88FKym3dWC83cYiXi4MImszLR7JV3arOJ2uFoFF
 nL5SvVrXf0R4qFCvJ9w==
X-Proofpoint-GUID: vWYbLwWPjiozt1jJ9tCg_Neq9V2wxAMw
X-Proofpoint-ORIG-GUID: vWYbLwWPjiozt1jJ9tCg_Neq9V2wxAMw
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23dc56 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=8NPMywkJlYXOCH8jTggA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

The Glymur (V8) DP PHY was using qmp_dp_v6_pre_emphasis_hbr_rbr as its
pre_emphasis_hbr_rbr table, which was designed for the V6 PHY and carries
different values for the V8 silicon.

Add a new qmp_dp_v8_pre_emphasis_hbr_rbr table with the correct V8
pre-emphasis coefficients and wire it into glymur_usb3dpphy_cfg, replacing
qmp_dp_v6_pre_emphasis_hbr_rbr.

Without the correct v8 pre-emphasis table the following issues can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
  mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..954272a59808 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,13 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -3460,7 +3467,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 

-- 
2.34.1

