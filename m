Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199315;
	b=QvrGgXMj77LcSQzQBHwGp0fq3UHuY0t2+qK/FYa0l/CC/vw8v0qwP1PlXQXuWJQLgAA5
	 TTUTJFF489uGgNiZZgc1n3Q3474ms2bO1J4vYLeGudQIfBjPo/XtobspzdOIs0CdFmTkC
	 JhbZdh1xEzTW6gnwV5umSo5OMWUBBKsK5FHBCRUSZaRLJwrcDgfJp9JTY+Dgkco6G+JJz
	 ZLxw14xLWkU9Clk0QVzIhzubbzFknGp78rXRyqLx3BLrQtUaoAVcLFd3tJZDyUZJT1ea6
	 4ZpCqCZqA/BUfqhVrKmmhxoRJ7pY6XElpQl4rUJJiiy0z9k6SHDrdC9PluZF05+na8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
	b=1slM0hHqXvpPU6jRWK6p4KfJsEu9UcysjRFjtrNQwAHHTApkfuG5NnADSMBrr6fxgnXg
	 1zF2D/MvIDU5ZXhZrATPsCNppHAuBrjOqSGZK+8bwmMJTTt9+mZH/SJqP+Q8w7rVSy0Gt
	 j94vzILfdrPw8h+87EXrd7sjPP+qoxirWJV2plV9FiLFCKXk91RDun6V3cIZ+tTs1nxvU
	 8J+16m4qsT8KNDpGxhO3M3LK3197Ub3iAZveZ12+dVuRGtW3aYxENn2CrKADjwYQDaifa
	 k0MNGfA1TKJQqCmvUnU0bMASgVzZY2kkKmZFbe3q5ZOk8IPyO/SZbUfR+q6Bc5X4JsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItDIaLuP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQJumUNS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C62606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItDIaLuP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQJumUNS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pK3Q3193141
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=; b=ItDIaLuPv9It7Yna
	0dFjUdcAPje2HIaRBHx/DVS2JQyH1El2c4sNKYa2BbUgQuhMc0GJ6Br5vTIApl9e
	7g7LH9Ex1UQ1kpjmAlV9cw69yeayseHknKO8pv+BgC3aoZqN/pUgSsrsD9nh86wZ
	CPKnew8GEeWn++1p1wpxceKy0NNqImt87W7o5DVcw+x4A/vEcGakoAlxBIV4dqkQ
	ba1XcOBkb8IA85008JBwQU/NJCmCSrPfmhZdyeeeofXlasBpM8uoGsDC2mjj02KX
	P515Ph7MQOLwmsfb+IJKXFGeEghmEKmaADcyFrUUPobU0HLe0bAExzaMKYXgswfe
	kULHCg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92hkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:15:14 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5bbedcdafso5527536c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199314; x=1796804114; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
        b=FQJumUNSUvVRnNl0Lc1gph73V0yUfxj17esmDnMFS8Q4EIvNrRRavP6KcUeyJEamqH
         iv8ZCLNYjvs3VizJuXilvEoMEs9KlKqMRVzBF9XnlXq0Kc5ZpVWQcQxRWhzKzMoYxIP+
         nLHjOQCWEt3sRCr8QRzMs+UrdzW0BQ0c8/Nl80p7to5y5Bm2x886DZ+69vJrVumLeP+J
         SjhAbEukS2/em6VYmbSQ6GrOy/cnZOrjYMUne4oz8TZn3US/t2MZdc76hoNTpYT1O1Vg
         H2DUCbV01yuzGsKarKd7ij4Qa63bly9dZOc9bvMZ75RKoVbZ9ySjcUxYznfU4d0YIhi0
         sGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199314; x=1796804114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4en6pyfOAzHi67elwvVpn6BVepWMOyHtW5nt6sJXU5w=;
        b=OieTbRTCupQzqYLFBZa7tQ8NdBR2AfvcnYzG+i2lwhp1pqo3YWdvCC341BA3wmJ2pJ
         MH9+skx+k4l2l8ACQK7NhM01YQZK9tqZnNgJH5B7Pu+QnVzvUys5dZRt3zpKCmDFwtvL
         8wAHbroYTvSmxIBN6mY0VKbMQ3FWtpTOobQmw+SmjeJuf45RSIdj7yw08C+8HziJLvV6
         hHwLjCIj+DbN24bQGOaVxGa8hLr/O+Sefuk2XckelVHr3Xcw9V/4/94AsZkX3UIjh4tJ
         ev2GFZAZXGFjoy1xK+awnwwt1AmAcBWrCU1Jb8gzZj52o3ozVueXbHfUy67Nbd8J2Ilk
         brpw==
X-Forwarded-Encrypted: i=1; AL+hErGJ8a7P2PA6KWToBzcke2aZ9hp7zh+XV01H0SJ3qGVxqf9zBqmDsk5QXwqoK11l6PeQgIFNgwDD0mqHMxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d6Sn3BpTBlu0Fj02Bsy6XK/ASzLysZIciZUJp57RmaiCcqrk8
	ZZSqR6BJTWJvN4HyAncfwxxwn3+RmrBz+HgHvCZbbXLnZY+VqnCyJek3eAx4W+QN5vHVUe2GNe7
	7K0vTAbG8XfbAGtzsyax4jeFAEbiDKQ2b0u5dT2ALjcQiDzQGQ6ilo0QJE0O8T2d/Ijs=
X-Gm-Gg: AZFdTZcyBek/dMy/0ryAhKV+zkp9De6HNa2YXwgOJ+640AqiDm8KmbB+ipcNiZEVPLH
	Wa1ZH4hfS6jh3bHH799VEze2XyTX9hsOmpIDEh+o7aux4S0iNcRy9Pht9e2BXIDsnn4BbNGtiXx
	cJg71PLZFV8jjVWdv/RSgXqUr5h7XRI/4Ol5AHLMdLLf2Bc1mqwLlDA1OqIUqbkt3ehaZDYBM8w
	jSCG/1y8rXSJVzzKd0m1tX9Fp6z6VJfD3/GiRgTiDTSmaDA8bIt6YthLXvp9qhy8LbgExJqcO6Q
	sf4bKtK2udchh7YJVjhWDZmCqZPC+JR8oithMLqLE/gtfb/cylxRGs+hma9GHTF1b1vJ1mEgZsd
	ul0ip6dyp6Xz3oThdi7gn6pifVQkWrCbZ8RQAPU/K++8rd/e695UX53UfxKbtZ3jXEHHq7GKAI9
	PgiXuc7t2M7A==
X-Received: by 2002:a05:701a:cc83:10b0:1b5:6f83:3687 with SMTP id a92af1059eb24-1b56f83380dmr30635711c88.7.1796199313784;
        Wed, 02 Dec 2026 00:15:13 -0800 (PST)
X-Received: by 2002:a05:701a:cc83:10b0:1b5:6f83:3687 with SMTP id a92af1059eb24-1b56f83380dmr30635685c88.7.1796199313353;
        Wed, 02 Dec 2026 00:15:13 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:12 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:44:58 +0530
Subject: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support for
 multi gear scaling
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXzLDDhihzS/7e
 oHODgXed73yqntpqFgi1qkNa+pkpqRwTKlnubDsxArHzd7LzS4wS+xPhkPinFiYYl3VyrJ1AeZP
 wdj1e+6mWCIscKMcjDRKj8XP0JcfHXmh1m5byaj0l0aLBQpjVpGlHa48scPYeOQe72ODrxCcAU2
 WJK7NkeKIOQTVcjfzLnY0aRdoRdip5aa9wevCllA8jlhQ+W/FNsPvVY9R7ZvTqgW19t+AnGovO1
 5BOxdhSLquUzpZkmnPswy+RHnfP3ZAn1lds+6alumh2zSjkmx9rCA34g5Ny+WHxnGBvoOaVVs1J
 IlxI1ZnHKQiH/3pUfaiogz7zXadir7UA4m4o3/qMJwhVdE1ZgJHAZ1ZsyitvNrOH/qtCYaK3hw9
 5eFXnlSTBK1/uoGZFyaWUE2nkjpjQ2N54Af9v3Y6DI6N+8cOG566owDOkd9RsTqQzJJtAc5I65W
 WNZ0Y7W43qsMn5H95HA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fd392 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=TBRyIjXBjLUW-Ng_AUEA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX+nVE4wUJcA+n
 pABZf6+0MqkmdD1y6mw2y8UUzb2uhy1ezhCKPVLB7zCY+M2gC1/JyOAD6O1xIqVjP/V2M5Y8vxP
 iMGYTgixXk/i1q+QnCxn/+jolN+Ids4=
X-Proofpoint-ORIG-GUID: e6qSoExDfbPe_v72-zN48r6ALXOeqlod
X-Proofpoint-GUID: e6qSoExDfbPe_v72-zN48r6ALXOeqlod
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032

The UFS clock frequency and gear speed do not necessarily have a strict
one-to-one correspondence on all platforms. Introduce a device tree
based configuration interface that allows specifying the HS gear
speed for each supported operating frequency via the "opp-level"
property in the OPP table. When this property is not configured, the
driver falls back to the default frequency-to-gear mapping table.

Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..cc6380ebb145 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 	bool found = false;
 
 	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
-	if (IS_ERR(opp)) {
+	if (IS_ERR_OR_NULL(opp)) {
 		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
 		return 0;
 	}
@@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 
 static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
-	u32 gear = UFS_HS_DONT_CHANGE;
 	unsigned long unipro_freq;
+	struct dev_pm_opp *opp;
+	u32 gear = UFS_HS_DONT_CHANGE;
 
 	if (!hba->use_pm_opp)
 		return gear;
 
+	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
+	if (IS_ERR_OR_NULL(opp)) {
+		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
+		return gear;
+	}
+
+	/* Get HS gear speed from 'opp-level' */
+	gear = dev_pm_opp_get_level(opp);
+	dev_pm_opp_put(opp);
+
+	/*
+	 * If opp-level is not configured in DT or the specified gear exceeds
+	 * the max supported gear, fall back to the frequency-to-gear table.
+	 */
+	if (gear != OPP_LEVEL_UNSET && gear <= hba->max_pwr_info.info.gear_rx)
+		return gear;
+
+	gear = UFS_HS_DONT_CHANGE;
+
 	unipro_freq = ufs_qcom_opp_freq_to_clk_freq(hba, freq, "core_clk_unipro");
 	switch (unipro_freq) {
 	case 403000000:

-- 
2.43.0

