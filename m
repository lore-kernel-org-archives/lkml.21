Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477216;
	b=J81khtAb9/bm/5u0nsimjC6M/Xsl+uZ8XBDhIlEmhxYfJCIyVW7B9a8q04WMprTcoVn2
	 ALnI0oZJrn4a+n2427iZKK4r0MrOdQlGXnxAwsJqDGn2q3RDi3jg7I3Ij0y5/2+QQqxFS
	 cdR0JhFRyX29cdzn7R3hR7HWCzF2jlwCq2JDD7zWK/HyRFBgoAbZEtGHVog/DJUd8Tx7Y
	 9ol6bhKXbcZFXGEQSW9LQjXk/3dTLPDMNpCTnTfFB72D/D9lvqAvNYv8D9XYST5dzcDLO
	 9Bip3wVE1UQPt9N62TAHVS995W8BjtdimsqW7u27foMLFO6klQal3BHWoamJan/X1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
	b=ImbfHNu/Fp2YxIUKu4Dwz+3Y0/bgrgvmtq7cxj5kre3Izkd+IOZogT/qkcjbzpruM/R6
	 hekbJ3EH53qEL1mzJPzD/L7YgETt9CLRwFjpzmM3vNQLioexG+uMljvtwSlSjLeHAHHZK
	 yLhqP1Ks7POSXmpNttjmPIjRGsiZIaT9/fvoUeLn3VlxKhOWr2sXFwXRgseFm7p43OSYQ
	 /lUOKYR5PFuehZk6XBEN8wj0LCw+4tQ0xSYT7PYpn+VkyBkHBT2i7cozghPCmzis2186S
	 UGuq661SHW8teJRroFYzX/DUWJ3qjS39X0tq18oo0Q2YL43JS+C3WfH46oQYJyxs2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="C/Y0Xf9s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iIRWKRDk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC49606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C/Y0Xf9s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iIRWKRDk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtpDW1747189
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4/Z4pm+Zj9ZJ15hYM1DGQK
	nterneF1uT4QrTcQjJuto=; b=C/Y0Xf9sLB5w49yY9ILqNLdOZ3vfIr6/nN7Nij
	HidFlqPwDe38+g1E+9KbKywknK4ITBGyNOux73M8kc5c+fTe3FWXwMcA0ig9GZ3e
	k+WF04r9OCNNxAltYYQgiXSrlZwc7rt0YJWWWKQF0wHh4j8QC+SXWSiTmUd5fVBH
	0bWAF5UnzsZcRMzyzFkD/RlLyIVUGvaNl1C+kliE4svZeujBXcVsOe3zv1/j7JOH
	9AIir1UYO1+4698KjDccwLsY7/Ss1Gb/3L51w1cmpVGgT324ZBKRjBRDOxeDS3p+
	r33wBeyBQVYp4tPOiGtXF//oDGPqAwerBX4O6tvUcfBCR5XA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsuq5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so63365885a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477214; x=1798082014; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
        b=iIRWKRDkwViCkm2rLeVltN3NrPIH6C+chlUQbMd4XJOQ/UDG7VKCXd4S3AGgiYkpZ5
         KlQGBu9CvZEECuZcmcHqk4Sh0+NDrYKXXUjv5fVsYy8dRnqNRNkC5Z1za7GyE8KeIpH6
         6l3YcHbHp6PsWgfwz33tjbR57DoLPAhFRCWrAZMU+lK/jgjNZckgOy44vS5dVGnxT0xr
         hibKmsCXfTYTFGhkDzyKwQwR82QJV/fufD8I74fb6zpe1JMUaX01igOYMjlFNkH8RTgy
         /bi14g0rZHsS+TZkF1lzGnnD7JvI+OQ7s7kLl+wvpn/or6kG5MS8sjGJ2XBZhgJNPFEg
         kWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477214; x=1798082014;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
        b=s6f4+EKRvrUmuxlSHAQPQFSUXrtQBzhTqhY0MJmxjJELOAC7Ocp3Qzak0LCc1OKESQ
         R8ur7JppqwIx4DI3YPB63AZvlag3leYWZa58bJUdj8T7ZipcFOojw9+jyr7NAIw6c6wm
         QykH0mM6pff/lnNAXCPdAJLjKjGN/H1J9YkkyH9J4P4FAzd5T4v/+db3S5LVuoqIEnRH
         7PZ19UyJvUgOjxmxoZnxpfZjpnef/cpiya+X9gk6ochtrmvFoP5kzQBkO1BsVRsiQ6bW
         uP0wzDLFjpd9KWxh9pNixpA6sCNZDNMcI2g043aI1biT5GIeF6CTmULiG6K9biz3+WY2
         rg1w==
X-Forwarded-Encrypted: i=1; AL+hErEI1LjN0ql3T/Nuo5HHhts4tXMDEdER28xRRCL8lpSYORdhPQfyQUOFgn7pmB6jOOvYAR/fd/jCfod0bCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMlvaVCackiDZS2g86XvrHv9Gv/6h2vJbvX9AT+QebDgTBdapS
	WEzZUf+vevfPLwjypHv4W1LyqVX17WL3DM5Y5emEh1636J/oxlUNJSVi7L7SDEJvvrvYjRpmUEk
	bLNnvZZ7q36YCiq1zh/+SypTHTJnDa1j6VkhyhTiixJWdn8j5CkHX20MLKJaND0VWjr8=
X-Gm-Gg: AZFdTZel1fla5iTPs32OIXAdQtyYe3j1Xn4UH085NOwa5Q9oSkZnHLoe2r+jPd1hTK1
	+bJ6h4iBqnO8cbN0j2ZkZGbeRSgzsoxUZ+xSghLhu9UybCOEbZJypgODMYQskRzizEiPryAfpw2
	/tuEuK3ZL4OKLhJJQweOfEfa9Z6dgHNR+0vyiqB8sS2gfabKtUzv9R1D1SjqsNmYeCAa+Yi5SeR
	j5NoCm5aUVsa5onTVH39rg8TycyhS9EAV1+efe/Eo0hobFJN7J8HAoZPWAdObdDBPBPE0gThn0S
	lbHXFfUd9a7wkH6gi6UOiytnlH2fo7ipgOtKlQ214CieVmcE9cj862OSApvti6lbnurYClQxx0o
	uXJAMzrKj7HvRpQ+ehmQ1FhlevilaLhAzu8jkaka62bFmZ7yFJlWntCsYxPQA6k1vKxS3XrwExR
	j5Tq3tQf521zJfUXWkNcjUw87Y6sAw/+2fenpONdaGAN0XPdaSrAGTndKaxaQIfIgOA3pAjCUq
X-Received: by 2002:a05:620a:5408:20b0:949:6027:7580 with SMTP id af79cd13be357-94f1400ee10mr47364585a.83.1797477214460;
        Wed, 16 Dec 2026 19:13:34 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:6027:7580 with SMTP id af79cd13be357-94f1400ee10mr47362185a.83.1797477213893;
        Wed, 16 Dec 2026 19:13:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/6] interconnect: qcom: implement support for MSM8998
Date: Thu, 17 Dec 2026 05:13:25 +0200
Message-Id: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFVTI2sC/22OQW7DIBBFr2KxLhFjDB6y6j2qLAAPDVUdJ4xtJ
 Ypy9+J4281IT/r//XkKppKJxbF5ikJr5jxdKrQfjYhnf/kmmYfKolWtBQVOjjyicyhzjBKVcoM
 3qEEZURvXQinf37av0868hB+K86bYEufM81Qe77kVttz/5hWkkrEdvHa6Czbi58R8uC3+N07je
 KhHnF77QqHbUt+e91kRPJPcQnk+Nr1FRyZ47IFcMmhjUmBT1xvAPmmvIdnOhKHKXn8YNO9ZCwE
 AAA==
X-Change-ID: 20261019-msm8998-icc-8009da583105
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2156;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uehZJF5zljnYyxvFt8Yef4NZD3BewMO12S4zGeyh8kk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZycJhmc/WeaQtSH3xyPti9eH7fVanOaMVc01hn6R+1t
 YbJ5yo7GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjARN3f23+wftoqvsvI/b7VL
 9vqK5ZvUTSd6SG6t9uRNX8nxLLT/h+JqE6bdve90s23X8TDfvWbnL5d2J/Igu4HA018v7TLy5cx
 nC/Z8C3CbXb3x2BxLqeOKgQoqscdyP6Qf9r98rVVjhsPkXapvX+zsSZ789aZj9BsPz22aJ7T8K8
 Qn3L/dnX6/Js3nwIqk17P7krZd7EmYMd9HWcYqwvr32Wk/Cm9dN3/G0CizN3gD1/tNawv0Zu7hf
 News+7t4aLTWvfs1+zobVaVNov/v/XtK2v5ry++3jhcdmCbaHx8bVyG+QdmTl4VB9ewMtXmLVZK
 bL8tQ+28BETSM1T101eyXe39OqX4jaLQlkSh2wzVtXIuAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b23535f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=09AD2woTbNLBlzpnuXIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 70T_dNN0oW-NP1A3CUV63OXYSAZP9Wc0
X-Proofpoint-ORIG-GUID: 70T_dNN0oW-NP1A3CUV63OXYSAZP9Wc0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX75qnTuHZ9WmF
 qYkGbbgt+SetpB4H1kkvxQzvXLv05R4HmPawp4iK06OdYTKO16yMgbanRDE05HonnoTIz/1/jQE
 Uj3WxOPbqJIM2JR86wTG3jGmw5gKPHwWYsphnYY7ctn//nGsFIDdASMm52Who35sCFYq2FlbPXa
 dRDvQg2n84fV2Y4DZPGGjtDjIMiNK0ixM15LsgxHjPzVMvmbMPU6ZxhI+bPvsCs1ZQLtVXpGSki
 /cpfyL4/bLUe3B6FYkJ8GJxR3ot8d/WfOU7ah7WJ4myYySVRC6vfJ83iS7rO8EnTmgewimFhJqq
 AtsL4FYSujHPtFx9Qru7TUOUUwtDy/SOoiMpcMLNEK5a+qrJk7t0mnuCc+qx2HiKygVYhGT9sjZ
 Z/T+ohvYwaXc7IxsP5J47LpiyPg8is6+TJjmkalH4sJskZxtU8vV/6+lOMxaBp7jjogXJrjPMQb
 +IcyVRKWkV4+dJMuoUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX5AZAlvpw3jdR
 FWpnNHYd4anq1Otz0ybOjhXfjrr6OiAzESnjTrIf6W0Ms1yjQVb67lQRhhFB/tNpMtCKlJofp+t
 6XNxQJ5uJCWaMM3l5nGTbfGjQqTFKkM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

Add bindings, driver and DT bits necessary to enable bus scaling on
Qualcomm MSM8998.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Described the MMSS AHB NoC child at the top level, named it
  "interconnect", forbade reg on it (Krzysztof, Sashiko)
- Required clocks for the clocked NoCs (Sashiko)
- Used plain of_platform_populate() / of_platform_depopulate() (Sashiko)
- Made qos_offset signed in qcom_icc_desc too (Sashiko)
- Added GPU OPP bandwidth and an SDHC2 OPP table with CX levels,
  dropped the SDHC2 config path (Sashiko)
- Switched the paths to the RPM tags, made CPU config paths active-only
- Added the vendor BIMC/MNoC and MDP bandwidth coefficients
- Rebased on next-20261216, dropped the smd-rpm and duplicate vote
  patches, both superseded upstream
- Added the CPU route to PCIe through BIMC and the PCIe paths (Konrad)
- Link to v1: https://patch.msgid.link/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      dt-bindings: interconnect: add Qualcomm MSM8998 NoC
      arm64: dts: qcom: msm8998: add interconnect provider nodes
      arm64: dts: qcom: msm8998: wire up interconnect paths

Konrad Dybcio (3):
      interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs
      interconnect: qcom: icc-rpm: Allow negative QoS offset
      interconnect: qcom: add MSM8998 interconnect provider

 .../bindings/interconnect/qcom,msm8998.yaml        |  197 ++
 arch/arm64/boot/dts/qcom/msm8998.dtsi              |  179 ++
 drivers/interconnect/qcom/Kconfig                  |   13 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/icc-rpm.c                |    6 +-
 drivers/interconnect/qcom/icc-rpm.h                |    4 +-
 drivers/interconnect/qcom/msm8998.c                | 1984 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    |  133 ++
 8 files changed, 2514 insertions(+), 4 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261019-msm8998-icc-8009da583105

Best regards,
--  
With best wishes
Dmitry

