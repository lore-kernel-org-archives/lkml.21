Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334722;
	b=PX8/YUdnb5MJzqnC3kpHnaoXEV3zFR1my82wCT6jzEn7F67drIR6BROtTX0+h9RMv/eN
	 wB6AEeBcfWjssKHEX6Xk5biWooInVV+uk8aj3mEHe9ugGZ8EfCPF75NGxeHrhxgkTpS9J
	 qnnTJ9kQ4FnZj4wkNbFTgf4CIcXbwZhT1DEhLzo/VXRMg76aE2X19RHTMUer+ntRZ/cMr
	 zRgpGxpJyvDCx17zgfykUzoT/XyyFgBsNYk9Up2ggnPCvs07v0viui343xWzqORwMBR9T
	 JH35SqKy/zFoKha17Ex6wCKe28RkOgmg8ToCzN27weUD1EF4M+SMbRE4sLucFBwX1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
	b=qw405HBMXI3RoKsEkR8wlDLlglvMzZp51OJzTEiuJzfzCSWbO5HHYwMIK10H14nzcyJs
	 f9K60KDm8YhBbm6FP/mChwYO06Nty8JB+ODgK23z7nrvLLsB2bWo6jqQ+5p/qJb35pPkG
	 adkqXcgimIWi4MLBaYId2BdHyHSqX3uCOyMVjH1Se9dcR3vaZT3NJkYCbuFRI74W32gdK
	 +a/ivRhKHzHdIDZdbomNhoNYYg3yTO1eZ07/mqOrQt4aouiYPTz1VxL040x9UGi1BOITn
	 NSrJtifzvxolpZm7yflwZtcSr+UjBW4yI+53cWUBQqGfIrZnHbgmY1mvLJxzkZZItiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VavAFFWg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjOziGZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA732606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA732606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VavAFFWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjOziGZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6R3Q890946
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 21:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+vPezinVfRxk7cJfQ5Sron
	20wtqJhUIYHeEyMx0TLzs=; b=VavAFFWgnMBCxJybXuts6WhNd4YvnJdOkw/JvE
	VKhTWRegl3v5t4QBGfPkX5UqAKWGQVSqq3/uD2HQXkgCVgEtgg0Nszkt9rwbHwA0
	EdbE6HCziKtW/K/UNJEFe7pATtEVX5CfsyNTyL9h7tgNMbYyPpFFjmTxFejYbvWT
	cotC48deQLyLLxN7gpWYBVdDs95WkutxTWeMAhC6yvwNWEG8KWajNClanjnlGrJK
	L2GIli97FzSawv4umavKVog+YhIkhAMusEnW+liLoKT9ILDPsnT91p8+rXWNsVgV
	06rZTrocQ5dhPtkoLNhIFse31EntwrBJMKO3Kul1BM8Y4GvA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg22g4j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:52:01 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso4645235ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796334720; x=1796939520; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
        b=LwjOziGZqPNTMg5HB0ngQVv7Hc9zo6wMJVNmdnYFP7eykhjO6t92N0uy5XFeLkxUI6
         38P4ejgTuDAGzyxkvsdx2aetVbfqiz4rGSJ+2FAawb3dQvj5nskKMaSLgpzHyrCsLzqb
         aqjFZJv/dkg1sZ0qTEOLT+GuDFLhb7a11eSWJkjQHfPzmwG1xRzvo57pAcYbu7SoizpE
         k7nBR/cNx9PnBt77zQa++HCYWXm94VwRFY9JiP/nYr+9TkNC2X79DyrYL0B6mbwWF2er
         7zl+P+vkhLf+urD2q/DJ5G/RVHUFxc8Z3V+XNNVFkkf8n+TAFTvZabP7gH8HXkIPbGnI
         anrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334720; x=1796939520;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
        b=fBulVbRx6CDVWT7c3mXPAKDkneXWbLhTpyU8/Cqj2xuQXH8MSROTA43p7AOwYz5Hc9
         h5gkA9HPR8rKLlZHPqjSJJUJwz1kd+pP9TEEgKlRl2i5tEMQ+VzVhC8H8a5e7Q6/+FOi
         Rp1oynzw6JjrxCAKYH76Q/KiqstGyXl5fR0NsqCeSqzReo80/jVpaMHjBXUCTcAyUhbv
         V9btr5Hl5PXkSMQVCN18xVotlngcagKHPoyjtUZWglYmNbQYGjPu84xNKWSrny7rebx3
         WqQ+NQUosPv52d/ORfH9mGX3le+2jZCsC4FRYxmpBiMnh49JSUwW6HvYZtldaopRYLjZ
         zTIg==
X-Forwarded-Encrypted: i=1; AL+hErHGwe7M5MxNcSGVseCKlqOuN4zMhzbaAbHVnQj/9LjzjBJvEF+YdX+hvlQdV+EIVlIidAm5fvm2idP7JOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mf7xKV3bZWr7BVXuPvy6OdSfimeWf84FwB7ye3TCaT8sJeP/d
	cXmgu7kJE6pUUIPPyNAfaVpm/PKJ6EyRKT3nHzamE5nRhg2WP6ovK4Ld8xDqwHyA4Rg7ZqylfOe
	Be73hWoxtDJNoearBjOLoF8ePuNjFpdwE78ZT6z0MXN9+eZYpkuHeGbxIEAYZZrHZzZs=
X-Gm-Gg: AZFdTZcQljM8YgQjMHqvl0IAQn+OGlc7HfseMlNIUq1tfJgqnBsh2DXb8xromZoXZIF
	V5fezMwLG8jgqNldUz0tELyzUBRRjxvTKQ6YJWYoBGiO9YVA130RHV1LeN0T2T9lKOfkhIgXuc7
	b8/cbbfKk0RBrworbxvjKLnHrSYm4L0MwdMfSsS8xuCF93ZoBuJzPaRusyNHEjeYQLxFTNkcVIS
	lCkSOAekofhMl59Libud5L3HnXrPhMal25xhXa37tkGeA3eWHvuW+fnr9FCUBQNy5NoC/3x+QKw
	HtzIw25CXzYBF8VdBU8QubG/LlWDFWBsvNRhAo1oasLuk16MXq/+fIRXDAAmaTB2hh+GBJ78iG5
	Csj/SitaqEzPCU2pLQvrWsgaTahmV9T66aQd0OfbZ8B7ZmSQqLA3hXyyAGyJYZfcb+zwOCqVn4B
	jl9CJgibFUQLi8mDQyGV7TU3s418GbPG0WiyCYbD3/BZY=
X-Received: by 2002:a17:903:4b2b:b0:2f0:e66c:4c42 with SMTP id d9443c01a7336-2f0e66c521bmr322122385ad.42.1796334720432;
        Thu, 03 Dec 2026 13:52:00 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2f0:e66c:4c42 with SMTP id d9443c01a7336-2f0e66c521bmr322122145ad.42.1796334719920;
        Thu, 03 Dec 2026 13:51:59 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm861755ad.31.2026.12.03.13.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:51:59 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 03:21:54 +0530
Subject: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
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
Message-Id: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHnkEWsC/0WNQQqDMBBFryKz7kAMEqtXKS7MZLTpItqMKQXx7
 k1jocsH/7+3g3D0LNBXO0R+efFLyFBfKqD7GGZG7zKDVtrUWjUYlugwicXZCQk6vk5jQ5ZUqyC
 f1siTfxfhbThZkn0wbV/LbxH5mXJpO2f/UF+VTK1NKazkuWRQkqwcHLZj15GxRjfKwHAcH/qbc
 ZC/AAAA
X-Change-ID: 20261204-nord-usb-gdscs-de8fa4cbc070
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796334716; l=2291;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=xSajCKciDIPNNpm9I9kCu2MBtL0INjCVPdWP67XHwCQ=;
 b=gb0cc+SXgWfAVQJrkK8m1WHuD5uspGZzzNze1oeTpXOOHJQBd1yGfayyejdiXxhdkrElkdLMW
 4E78VbmSeJrAJC1DIY1i28bo1ONCtEJB6S3Jxy6aq929DAY/3Likw2v
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX7SUJTT9COitV
 eKdopmOyV/6Ey6jcN1DkJj1VDaRlcVgxNLtM/iK8MDxvOLVaMcTGJa6YkceL0fz8R0Tz+m1cIrm
 ClxxswhHR1kPD4XskOL+tI0JQ8goluw=
X-Proofpoint-GUID: 9VEJNtJ_4JOHutYxRERM-HAI1Jz5mJjM
X-Authority-Analysis: v=2.4 cv=cqcOAF4i c=1 sm=1 tr=0 ts=6b11e481 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 9VEJNtJ_4JOHutYxRERM-HAI1Jz5mJjM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXw2YeGHzXHLXG
 uQgmQD5mZ1e84NacsnZjEduL872p9JgdC/uVwJ6Bh3NJ+qUiRNHWVDzWhcl32/oikIDfYI07FMf
 9wHwMrj0f8mPKSL+W73TZaW5hkUU05s/fGymLGdlZXtygiHI6IjMIoDYZdudM0CIqDNs2RfSfBM
 6Qvspke3lsR9F0U9AZwfabr81BRUdw8QjU1bmFYK4zT0ne3Vaqu3RHUGaE0FHUHI4ES1Dq+3+fG
 c9el8n82KFuUVn8r+hG+W6/YlHjigDlWIuHKi9/WE2dvoFCaKC7Rf58Bs2E/96wWY+gkemP4Zdp
 Ia3QDWYa2w+ZOGYAVIQg2HWXFPq980aUhr0wt+D5mcINgLA2DI6x7PP6T3V/iLRjsrNAEpx+w48
 B1MWdNKSfAdg16x9RcfcNM/XSZR8e6A4B2fsZHHIgkXrT/qDvNrhRiaqMmaFd72sudE1FvM1Wk5
 8hOJLI1ZwaauE7+IdBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Following up on [1], this patch has only been compile tested.

[1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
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

