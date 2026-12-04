Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411256;
	b=zoS5g7o3xjBIjL2Ki7TrDI45fcwdivLfCzvO5IDwkudChzqlOTKLoGTzwZE01jU8uFxH
	 WCzjJ/iw0xWD7RkmKgTqd36Rfx28q5hAlz5Av4d+uTxmurC4AzANDS5IEmvlP1vjtgKl+
	 yJrtdaxlOk1l2oAwAWvOfV5Zm36Rb1ZP/Cfsc3Ftimpxl5hhVC8k9FHbMoE72plUi+2ym
	 FTeoXDPor+kjus8+IpIEtDdly6BgzDMq+sJz5x27f4OfCAI3UPpsPfy027HiTwZOXNNk/
	 plGPkxXMRfL2LD1F89kVmsmmAdz1OUpv/UGAPfzoZ3MpUuFkP2K9E69UdnW+WEzLc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
	b=WXarxi+1Zw/8hqUYnRtuHMxUMCljGqN7d8DO8ytDIpI1mzi0iZqPafEI1d0mVNY7wKJn
	 upewF1U155z504cqnRxUN6WpCjirAiN1u0Vwi5Gy2wExVkzzkEJECpSeja5K5UTNEUuri
	 oJyIy8MKaQ+BL3steEL94leWVSlXZMBlwe6k/JIq3SdgYSBLdHK8R7fVl7w/ldO8Dy7B3
	 91vE5wf/DHq7OQdejVM/y//iGqCOEIa3osj5vm1bs0MKLamhftbv15hXi9vqd3tCXtzAc
	 8H90qLCh7hvAe0G457VxOhVMCOML84S5bQy76xh7aCz7y63x+hzAa2Lhub0O3D0dk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dv4uZloE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsPG1ag;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC184606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC184606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dv4uZloE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsPG1ag
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6ve11124107
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 19:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RXKtU/j3nEcAaPp9uLExzO
	YeZ1U0xQjVPm6HwKIEgek=; b=dv4uZloEahAn0VZuPBfeHrn89zYDalS1fzG1QB
	orII9dip9Fkn/9bMM//6Knsdy4ka1ofdA/deCqi+YhhGe80tfAOFK3TBHUbZbMH8
	e/Gg6JFP8TSwuS/9LJQaEcGDlSRgfSnBDiOeMHBPr/5wxgJAXGRG6wIllCTjx5J4
	Z0dIKYdh+SpHK5qyVmDLG7NWOoNf8/A+8GCoDIhghcc56x/ckQvieyBIwWV0wcmB
	CpiU201O9ipqDIKgbMOv+VLp76xrsMOOEkwssfDxUCoNk8AsZITHYav9YLv+9Yy7
	VO1KZ/lUirAHlyUyOMdoYtuyFCyQ2E7dOFQvlW/soOUoVBog==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7wan3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:07:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8dc6a7e891aso1101648b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796411254; x=1797016054; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
        b=dEsPG1ag7B3VGo4m+iUEMRGP2JBavpxVtXgeByeiDKhvmzuHNu6NvxuTKspBdB9StR
         uTjUKlkeb5BskSu3NHh6JsSiweYFyvqu3Koh/6b85Hloh6eQCmyBo7K09cAZzKPnfj7t
         mj+lafDIqo251ZqwFenMCKorVbUbNPjvsaIbGsJlY3QEO++8ANSNqxVpwxb9+gLrL5vn
         NjSG84czDiqoAjiLPehS+QDzXKP+kPkxCqau+MQxgyGu4d9GAGn23T4WvSihs4ogWut3
         4eh8Ao8VrprXAMBVJnqyOM6noV/Nz/iF0OuWQ9O/0NnjwPpMWW2XnERypSdIq6A5V1gF
         0Gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411254; x=1797016054;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
        b=eqIjK8LP6rRxbL2YljMbEj3YSfA0b6OO3KbHh1Zs+/47ZARdWMKSTi/fqfC0Wv+lGO
         e+B//g9jV8Lt2Ljk6t5XNkYLaIa31VnE3Nbb4A6Y1AuwbD2+ZMqxybHbu36zdbcWjv7I
         rqx4i1TIiRqAFGbYTtYRVu0WR29k2WA3mzWkTFnnx7swd3CsXI7r+ivQ3LOtKJAer+Bz
         wnRKsBcGkPxkl5xaofJtzxO/f3bHonr6Nw1qZApPa/eNJm/bdaJynORb0qu39ZPers/a
         Lcx8jGuYBJOHnl4mt2/C2CA4nQGO47oxc4s7ZBneT5+JTknkTM+SsSPW2fnAWOyZUUQq
         Yh4Q==
X-Forwarded-Encrypted: i=1; AL+hErFbEo9Ld9j9PT4uGDmvUeoTIPASJZIxJrTS23KAKFx2S7enx6660vPAhz+6OmaoqzRfbLB7Ilds6qqarps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJkJL8kyG0vjKPQCP1Lr7kTfvpcPZNN7zNJgfiDnCwRwULoBN
	Yha9RWtxoyzC8pQa2Zs4awz9xcjCZ7cV3+DyDVhdodvWg/bP2sDQUTKD+nSFJILkWYKKmssqZ+M
	NjhHVjE6Hw2qTFQHjTHdtDflpwugG1k1Sbd3yT5MNtR2vnBOzMUvkfV+4xvgLCC4VA9c=
X-Gm-Gg: AZFdTZf9mvhZpfmexDMehycKKQIpz2eOLSNf/hSdoR9jskkeG34KpAUyaN2ENPDp//a
	npy1XO9gO58lRVpiP1joU+XfDONgMv4WF/UeCNb5t688gFH3cu3Mk35o53q6FkJ2jtaIUYSCKWw
	SQMWZdKQWuuxXVB63ZOgjJLoOaWTD9W6HnErkJS1FJvt2xISeB5Y+47QB88oi025riXGbuFZUC3
	Av1CVUCfCp1uyD4kbIPduZIv7ldMLhONSk/My9PLFoWrZgq5+KeZppQsX5C6h8m0ScqsSK+G7St
	2cX+KVLTS6zimEPSRgNSsdkdIIZ8rlSRfR4i6SkbWKlKmhj3jHy90Ef9zns1pQSQaZaBo/ifLfy
	8Cr9VLLMgI+0N2ECF4mU6ecFZUcpCTCndg1sqLxpmx5S7D1V2TwqCr3NnRAZEk2JGQucmfdCwNW
	J3wazCMfNn1HVdzT2yR91HfvYbC9AgQ/vx5aCWsBgTiMA=
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr1699938a91.18.1796411253627;
        Fri, 04 Dec 2026 11:07:33 -0800 (PST)
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr1699918a91.18.1796411253125;
        Fri, 04 Dec 2026 11:07:33 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm5295946a91.13.2026.12.04.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:07:32 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 00:37:13 +0530
Subject: [PATCH v2] clk: qcom: negcc-nord: Register set_hwmode_dev callback
 for USB GDSCs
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
Message-Id: <20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGAPE2sC/3WOQQ7CIBBFr2JYOw1gi9aV9zAuKEwVo6UypdE0v
 bsUTVy5meQnf977EyMMDontVxMLODpyvktBrlfMXHR3RnA2ZSa5VELyEjofLERq4GzJEFjctbo
 0jeFbztJTH7B1zww8nj6ZYnNFMyyUbyPgIybT8Kn9RMm7aIRU2dAbh1kDFKnHzsJW17VRjZIlV
 2zBXxwNPrzy/FFk2r+lowABsio131S1qlo8eKLiEfXN+Pu9SIed5nl+A/sRufQSAQAA
X-Change-ID: 20261204-nord-usb-gdscs-de8fa4cbc070
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796411249; l=2466;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=aDC1VP6UOCGCdK53iTqdVtIxgK41xwQ2l5HO9blCeR8=;
 b=83gT/r3lFbaOHRCuTL8z+ki9+2QeR3LFw/XJZBjjEIoNGA0pNoRw1GX5dbhYsMrOYaCUj5xs5
 cyhakW50m32AVmYGiSCXdF9FF7nTe5JbQuH/cIU7aoDC1CgWBSgFAmR
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfXz7/Lpbxv/WmJ
 17FIHrK6Jc4snNoi2d/VFsO5TttDCtLmtzOmJAkHbTa1tg9FqY/oS+jEDVS2qa5TY0jIkwJpl+W
 oaCstE6BmrqLqsfMp+teFB+zIYs/ggBUEim0yWl2ECkMjwEx/q0ptbRsGYvaSPB25gfRnGqG/Kn
 orCFqbXkYG8Sg04a1MJo1+vuBUlOcBKV0hrwSUAdN6444gLIqguoSVG/48OeqWZNRWaoIyoAoWh
 g6CJqDn40hplxSTdjmueO93tWBuHAgEXEz29oRBfXNdXQIoDUUMrajP2330sf7Fgkmx84N5WtGx
 AdDURAulmeywHTbNGs7BCtOLiON7EZHrNU8qGLkpGy9VLlpP7XseAIG362+5XotWvx7er/bmhQf
 EgqX96dsEKU/THvMxoI3w4RZdaIr+382m3T4EW+Ly7SxWo/hcJJ91QIYti6pxdkWnBRv4RJes/c
 hI2TlINn3jot1oQl6rA==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b130f76 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=32r6SAiQXB6oHuvut_cA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX9tm+GwuwbEJk
 370KmyNYPOUZtbqQmQlCOIH+LuLPAuRkCQVmfEhlYqwCNF4YAb37LF2PLfWctU/Smj3b1FLlJqs
 XpYRtzwajlNIJGM5WTObru6x3tawYlk=
X-Proofpoint-GUID: vPBS167WiL9p9XfwfJRx_GU7ORNZRYh5
X-Proofpoint-ORIG-GUID: vPBS167WiL9p9XfwfJRx_GU7ORNZRYh5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040076

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Following up on [1], this patch has been tested on nord ride platform.

[1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
---
Changes in v2:
- Fixed commit header : shikra -> negcc-nord
- Link to v1: https://patch.msgid.link/20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 68ce4d6278ba..8f6a8cc8edc7 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

---
base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

