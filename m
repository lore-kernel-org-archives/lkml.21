Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309618;
	b=W43d4WZUV70xAEyZVLYkgkrExyBk6Zv1Oegih6/6fPall5OredCBCZrYjQPhvwa9gNey
	 5kraOel+rgCk13WCn1dbUX8XDBXy8HJEVe6yktx51WFBOWjzF1y7Ja/XL3lcuc5BazSyO
	 y86wKCGQlFoa8Zp9Z+Sgj2BmXXW8OM5cQ7zJyG62nDKD68eLFj+rvrzHWBCXzYPh7pF7O
	 4GYzBeBcTjZct12nXqOMI2mD4Arcw0S8W10BKDCXlYjLNljHyv2sjpWUvJYgrcO1VMcoM
	 rAc7lMv43/nsLXImhKngDlJ0ZlEjiCiplzZy22OmzlH6nZbjYPKsaLW9ljuEdLAxHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
	b=dNKPMnoBXrOntuTu7F/pRiz/CRQaRyBaXHJYx6inu4jByJJeYtaNH2Yk4G0363NTkrYV
	 PKycrf0L55FSRWiT6frjoyD+Lo6fWmG074GcE122lI6SS2yrx0upwIOEEzrgcpzP1KytG
	 /3zhylrJ9bvdZMiMH501kSJvYvwGSTIwoO/ih3RsQO5hEo73MtB7kF3RX+k3WcEPwQPcd
	 4aszNcLGfm+Rg5zwUkb0reLJq2byYYlGnCQBgHP0DIrs8OwTALbAmaURc0nR9MZuXIm8p
	 /BQ78mBeUNoBkIzBZfw2jyIP4GOYCSjOKVsk5Avgqka9wnyShv7Jon0pwh4BqOcvY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE08606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EZ68D2462840
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KnnG26L/+GDmTnXhdXcC/9
	iOiD9cbUWaU49YCeTmuoI=; b=JTb2KmHA0MlRmmbg+dEmu3Qn4Chvgn54LovchA
	VwXY7UF1n82Bw+oPraUYwxiCdoNuoUL8k84nGtuUNw3oHtxzGVcutxHokefg8GKO
	KelbpXGXrq9JAk7OBNQtSqTrhbt/6R6DEnAovvv6LH3l2U/y1mtkQ8fuVmA26Dlp
	xTl4H8d6TQ2ihW8IlE5Kk1Gb291RpLezLmOd8FD/Nyi8uEcXG9fXdH8k/Gxs0sN+
	VcVIvnw8LRG6IPMlr2Cg7HX1wjTgCpS7L9qYL8e5b3MGWOaqsMJ+dokZezSvRlHJ
	jRYyp5vTIKjaPuOF9/87wlWrRHFZuAxTa/FPIFzdyXt+4xbw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2a0hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:53:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so3731105ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309616; x=1796914416; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=D+HZ61lmwl8q5s4BhGTODRiPFZmyFpGmqTTMSF1637yCayBwT2DovGrquiRnwoKnQ2
         zwH7djY29fRhyIhEbg5lRyWY+l7ScomFkLJmelGhUP5j6zo7vIjFiL5Oo51ne4FBGgTo
         7/RzEKo1m7jJ52gyJ9OKAiVDWZwuNR5z1t5P3n36pXs9FIZWEd6nz1Kj0NaaO80+pjSm
         a84e7YD9+dv9BJnnmUoxZBFJeYRQGGY6S9w72lnGQETUh1kXseYA9StqEiGuktkXLaPe
         XzfBd+1zVpgGHta4Rc7KGLb4mvRlDSMGxUTDipgP5giZAG32dR3WwuWiKY/RQcXFyBk6
         rI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309616; x=1796914416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=V9OVVeP64+ijKL+IyW8JpLSRvdOtlgdnBAdMPtBwlpulDeYW31xIWCnGpwrKBgIQQ0
         USgW8SZX9NhLiZ8gmJYwZvM/IRCK7AuDYbs9wbHhNPd9+mXpYhd/6FoR6daINZk7lane
         NWbfEbP0V+TlwmI+JYsoxlqF142vGdnIfARaW6xkifNin2v0C03c0IrnqDYz/40XscvZ
         drq+nJchyplUzMdEdDfV14iqlZtc/HGMon9jPXZ+821Zy58O7HpIel9/TrdOl/EU0Yuq
         hYrPKJQcMC5KrqDscWEoPPEH6mKRL2YyXDLxB1hPO7yelp5KNMKodNQPK19TTei9mMUv
         /A5A==
X-Forwarded-Encrypted: i=1; AL+hErFJeNIT9MdjTZTFzVHutwb2r1yJ+NoVwtPMHK1KZkRwMQggT6ujOEzfuzeWSjr/u0m/ZLqxNQtYhg9FQYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7fd2b70F/iiyjRYsJTiLm0FlQEEoJMo8hNp9vDUPb+gMne/5I
	Ksi7faInFATzFhX39MgHsUQItQLQugtaaq3nSL8JjtDeGYM/CAYyCyrcZQynk622YwVcjCZ8coI
	JpULdzGT5XP0Dye+GFX3gTBuKzhkQznBVNJPDwJmwHFsKL3O8Vchyiqpe1MWVLjljRQQ=
X-Gm-Gg: AZFdTZdzEMefljIUx95WPBDzs60Cc9IUYiSDowPe5k/YWEyF5KyxUZqf2qNh19Y+BNd
	dBwiaG8mKkuO92p3Z1eaSBU79EV/aZ8yD90q+mWbh8YMho//LtwhhT01yGvWjGMWO4MDleMa53N
	PZ2kHFrFGMD9610tOo4DH2GtGKIJsZj5CQ9tikwI0gOcGixQJCZx3KBUqOO8Ey0Nxagruoy7n3i
	6SGFVPc//+1zaWaR+fs74JQmaPdzhyEE22Ie8veQE+YG6ZMX4Gr7VCoZelSsZie1c91iyzf8qf7
	vKC0V+y8xhh/kjvgR+WT+B6D+bLECSgde8pTOqxUvl5YaVQ/pr2a0XYtExBbX2blDE7Z8ukuTrr
	t36tCOzH07bJqWqwN9ZfM4l4XYCg+bW8IiRY5rwMtpWJHqhThUyoBFeGViMQKx/VUPtZ2wKn293
	VVnl7u9obw4g==
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524395ad.43.1796309616432;
        Thu, 03 Dec 2026 06:53:36 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524165ad.43.1796309615929;
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Date: Thu, 03 Dec 2026 20:23:23 +0530
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGOCEWsC/42NTQ6CMBCFr0JmbYkziKgr72FIUzqjNEGKLRIN4
 e5W4gHcvOR7eT8zRAlOIpyyGYJMLjrfJ6BNBrY1/U2U48RAW9ojYqF6H1hHb+2gpSPNo/7lGpI
 DFchimh2k+hDk6l7r9KVO3Lo4+vBenyb8un+MTqhQkamMKUs+VsxnH2P+eJrO+vs9TwL1siwfF
 ++W38cAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX9w/ODUKnZ7zz
 FHyU6qwNoUMYTou/7Xx+AmqbuuhBqxdSHOW6nVh0T76/GjCURbSg3mJOgmA890mdFZntNFUBqY8
 XVRUNSv/1b2s3c3pA2ktIv535n7xzdnwiM9Kls2yPJ+St0WCVfddotPYcDLfmCYRS5CFNN1tzV7
 YZOlHvQeCrIbeGBmOcIL6A93tgpREo0RSv4pusu10CM0qZCbqxuU5rur8SBYzf++KUVRAISEyTD
 ArJpVo1WztD3SWJSXUwHwJKKeNAAzrn0auypRpAJ8j4SGpE33fpKldE4w/jfbdfw9w+C9HSUK42
 tM0CfiQ/gYmZIYFcivzOlyRPj46+zvylGqu5lbsTOWouzJGPLCJ3O2XYBVipt1YFxX1j3oP/5Th
 RSGNs9T/dk1mqXgj9CV5NL1LS79QfGUp3f/rM/BoRE1Kvo/fzGLHXMr25gwrspKHjDh4LTMJ8CI
 FITQaKLuNmBSlzCj9ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXwrHd0uhADRNB
 TGhb5gOWY8wyXIKcR621SI5o8dkl9Wzzdt3xTCB01E+Jzss+RlkfYd85qGRXV5exunEJx1JghNh
 XAi9/HyiaiBPHEAUaxheugQFNP53p0k=
X-Proofpoint-ORIG-GUID: xPVN5qaAhXYdBR1gBuTQan1XOkX_hhhi
X-Proofpoint-GUID: xPVN5qaAhXYdBR1gBuTQan1XOkX_hhhi
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b118271 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dGrySytep3mQsOnFAcYA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso and use it to build nord-ride-embedded-el2.dtb
and nord-rrd-el2.dtb. The overlay describes the firmware streams of
ADSP0/1/2, CDSP0-3 and SoCCP.

Patch 1 adds the overlay and DTB build targets. 
Patch 2 adds ADSP1/ADSP2 mappings. 

Dependencies :

- Nord SoCCP binding and driver support [1], and SoCCP DTS support [2].
- SoCCP EL2 binding and driver changes [3], which allow two IOMMU
  entries and map the firmware carveout privileged-only.
- Shawn Guo's eight-patch ADSP cluster binding and driver series [4],
  providing the ADSP1/ADSP2 compatibles and coupled boot/stop support.
- The FastRPC binding update permitting the adsp1 and adsp2 labels [5].
- All three ADSP1/ADSP2 DTS patches [6], which define remoteproc_adsp1
  and remoteproc_adsp2 and enable them on RRD and Ride-Embedded.

[1] https://lore.kernel.org/all/20261014-soccp_driver_dtbinding-v2-0-09d9c1378e9e@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261112-nord-soccp-dt-v4-0-af6e44e9f397@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20261113-nord_embedded_el2-v1-0-48f717e97066@oss.qualcomm.com/
[4] https://lore.kernel.org/r/20261201070137.360878-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201070137.360878-9-shengchao.guo@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com
[6] https://lore.kernel.org/r/20261201091727.415871-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-3-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-4-shengchao.guo@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com

---
Anurag Pateriya (2):
      arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
      arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings to EL2 overlay

 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 40 +++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
---
base-commit: d79881de56f29eb605b879511981fb0965d40695
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

