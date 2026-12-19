Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655114;
	b=g+UVVZxdhs+pBreW36azcMs0wjYKI4kk4qVnagH7lJcZSr/vaf/J+G9GZ3By14W9LWZx
	 2QKDsRbwzfggtd71g/IVGm0ZXEGP+VyfEhpHDUYYRSihfXZm+TXSS3i0hlYmNlLqDRZGD
	 D8m+rbGtM6XVFUCfZXVNbkwh51jDUE0HVQiSEKfzqKAsdpKz95G/mccqn5wECi8cl8nzp
	 OjK2onsgkLMYWixMpOpPZ9X89UGd6eSGYe8Xrq22a99R2aWdug5+Q9al34X+uT8Cq2zW8
	 ay6Q2W3Aa6Yq0ofgX6Gv93D7YSlQIpqVrAyMaJuT+TeTp3EK2C/ExqVkW9EEcrpRqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
	b=qT9IaLuBhyZbapjcN8AdiB3fs36x1J9aQORCLbTOiSwY0pVBSYIs4avA1fWdDcoRmUip
	 iIJSSHg3mWiOlXFw2Fl3gOkTctqAuTRfmekAQuYJXa81RI8pA02NYAxvrlMcuztXU23Bn
	 +LXAQPIJVVA/KysTw2Dnbv5u3ujZ3TwbiN6YJOOrg5RQaanDy+2y4Mv75LyK61eJy9eOF
	 UlD5zM1r/XtVSD+zS1/S9qo5gy0BxfyDEI9QVeWN6iOvvan0cSmR4kiORxTtunehiYl0z
	 UzfPajL2AbwCUCXhklhWYI25q6kBIS0yFAOcrT9+quY2v0zSSz1tM9tu6DhaVm7KojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz24aWpA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrOukfS+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5700606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5700606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz24aWpA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrOukfS+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l8ev443670
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZFti80iuI2cPhoo2HP2EAW
	JIWdJsuBRFCPTd7KlLTjA=; b=jz24aWpAjDWR/6ZxiAWU4OgKihVJRfwyo0RfYI
	iZ1ZfIhXGNU0UmZe5Te8fC4IerzctkLGxCl8ScocP/HUwQHk6Uspq9rB7Acq00NV
	N6y5DKGXN+26nm1mPuHTbNYbloerAP8WwcZEH3Lgl1hBWgWTJLf5mZIM6WLMLTdi
	rldIK0cvLTWagn/sJP0WX6GiFxB8wlGe8XMkJ1VNWMbzyz3P3Yt6TzXtDKBqr2VE
	ifV+tGPVMkTMitaNB6ECuD1BFeA+EfrB9LfUwda6+Etvj33a+oi/DtiehS2yM1PQ
	XnCOMNtk+NFj6wmBG8A8jmkTsvEb4E0VKbBfj6B3Wjkojc/w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr7xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a486ff73aso8436651eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655112; x=1798259912; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
        b=JrOukfS+0Tg1eHu2M8FuQRvM3TrcIa4FHfo7K7lijuf7y98zjh657CnXcy+yFii7+C
         lqNkM6SH/LHOdI3hhaj2TjDKQrWOedFCROxSy869t5UOtUkHRv0v/pgPzTabdQJRIj8L
         NFfFBQJsOAzeuPGGh0DPcMK9BfgCNCzPiz0k0RzpsKbO4KrRDDWZw7uciM4Q/nUi2Jsw
         i6MRgB/+JtC9+I2/kB/cRUHcR+HdD/gACyIxMd/x0vj8NFpCJtdJw5MURynZB1zPo+aP
         8pM1t+WJJYhrfcIGTHc2BEeuFqgXikF6EFE0+ilsevn/ZWnxgbfWUe/CX4yE5dlslHxj
         h0Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655112; x=1798259912;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
        b=hoj6w1JnoN2x2AxEoyOXN5CSSek+jXruxORG7SR7D+3sy2t/0A50AuR6a3xOjd8+t4
         qW+mnQTVBNyD6N2rgyolDLVFu5Qa6Y9Bp3gOrZd6VScoyRgxpZLXQ+XeRV9z0usP3sLK
         gBAREJAxvq2YpYIFOXrtrc1AV8ZaogXtHMcrfy3EaPHRqFt/rLQpVis4aqpM3wU1Avzi
         KkgI4VdaKR9f/AmW2H62ujAYuUl59dPyaJK9jVi2XB5bF+Dwvvm0oU8G7QLPgn8wQI/V
         0SdvLIcjoPbeLSJ64KPRrVqrlUdaoBJIkJjPRwURByw/bG5CStR2SKnuQuP4FvRbv6Zm
         q71g==
X-Forwarded-Encrypted: i=1; AL+hErHhxyOXOBt1k37jGn5Ny5qcHNFJAXAYQQIM4eVxjFzwnLabij+9NYGEBi4y2jw59Qc9+XUD68bAJgTXO6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAlmrO5FoIomRzf/RkQudrS12BmO61lh8t9F82Q1Bo0HudCRR7
	r2LOfTtB4pq4zTMCj/Bkn8AhpIvlRAN0/rGZIbuEnsotrbvvzAFN4tvWSNk/d1mGvM+s43YIo0k
	xheAIzq9rcWkJ+pbdgzBZUFr4vgGzxIGY+jEoFbrmmCW6CAEObd94vXtNfSqw+o6SYas=
X-Gm-Gg: AZFdTZePPNojpMJtCWrBusiTGGO94fuTSjniuTfUwA59yKTXZvdI8XYO3jGU5htlQ1e
	VECV0ApMj5Z8KWGClpLyY12dKzbEc0KNl18MPRo3OA1XJbOYm+iX8EE4XVE4wmUwN5TYFuxi1tP
	EmBy8pBbVw407WutvFLjwOsDbzm+GlvUa4fW4S3IRcorsCdUrkgRno4j4eJiVzQ2aXyXvPrqh9C
	LLorMqa471Lq84JL/R93hCyILhA8Wa9xj2kKS5w86iEafXQXUL3hGVNclpHdZBhOLbwtdLnS/JJ
	1Wi2/NilSx5tmBSAsTLp4fijLXyUBZjYxtCmatAqYSmp7FebumWVMtbCuaoQWJMoWh8PHOGLx8e
	Tk3aMn7qiAyewPhjRBWQxv3o5p8nY+KNagMP+HKOyfKNDfU0Hm9bYv1T3D+krBrcD8YpJOELi5p
	C2c7iWbwEOU/vqFTC5Cxi9kQC8x5kU1G6liyR84rGGK2n94hqRNdr80VnXbwaVEpLIUULUJh2CZ
	9CCFZ4f9unFT1rT
X-Received: by 2002:a05:693c:a8e2:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38aa045c63cmr80566eec.22.1797655111444;
        Fri, 18 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:a8e2:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38aa045c63cmr80539eec.22.1797655110761;
        Fri, 18 Dec 2026 20:38:30 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:30 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v10 00/12] Enable mutliple peripherals in IPQ5210
Date: Sat, 19 Dec 2026 10:08:10 +0530
Message-Id: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADIKJmsC/42S227bMAyGXyXw9RSQOisYhr3HsAsd6NbD4qyWa
 7Qo8u6j3dYxsBjYhQ+S/X0kf+itqTR0VJvT4a0ZaOpqd+l5gfDl0OTH2D+Q6ApvNBKkBQdWgBd
 lrIK8gpSky06mhn/+M1DbvSymHz/f1wM9PbNwfN9sUqwk8uV87sbToaeXUcxOlGhn/ky1xqXa6
 fD140MQXc5iUgKEpqx9G60xIX2/1Hp8eo6/Z9mRb9/uCsCiAW8k+iNqiUo7gWKKQyx8/Yr9sef
 na+xj/59CBJ596B/EhGxy3hgP0Sfu645gzuCxq+NleF3CnXAJ4SNG9xkjq0C0mbwk1Llg+Ue1m
 Ca5odGstGQ6gYVkPYE0dodWG1qqlZ6DBacpocJWeblD6y2tV5rfhDVkMSJH3cIObW502MzNMwj
 jNZmYDCS9R9uVXtL/pO2cWsh8Kry1uvgd2m1olCvNXQjnUlHF+uLNXm1/o/F28CfuQpSAGjAYA
 yrs0GFDb2oHprPShXTrfJvSHfp6vf4FMH3fGZgDAAA=
X-Change-ID: 20260706-08-dts-e830bb27c72b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: 0hCbx7bG5v5e4PdAxP3W-87hBKmb59kw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7Rg+kElz91RC
 ITLS9t4tJSuCt7SfIxEqbCouo1HdJhmlp9y9lol6kFYu6qaJPrMzQ74TP6TZDd+XMA3n2NHhGp6
 ugJcdw7Fj0Eo0iDd+gM3AauaYfry6IA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX1wAOxybsOkoN
 bLKJEmAeLQEU47TpK0H9t2irkZw+DKJU3RZtOT7pqKHLsFyxksN5+ZNKoWdH1dWrMDOLQ9YNlT0
 ShXSFZDtHTkyxMT1CT9Ap1uk7g1UHNMA+PuoKDfDGR3l2ete2HTmb9E2QABToT7hup/6zjGIhVC
 wE7pdQRShi1QAAwBFUDu/IcJ57WT/mbDI2JKa+7II0KARcAQsRmmvo77xKGG/Q1LXwLqElCJvBX
 K9oSWKhjis4zbB46Wb3V+2mxtf6iIoZOzlLegppCAM1/81zaLrrmp8MjO0wB9xL6YPovQy5R+/Z
 eZl8RDGiOsRPYDRHAG1OAs+cNDSrSi6hMUxE6nAk/MgYhB5uHIydVBmzdndF8Pe9XBgP8q27YO7
 6NV8TaUQSWG6HUi8JUrlYxFl/6JET/MivZf5csjI1APZ0NKj1Cd7fgxszv0rF6NwcRdw/x/71Ll
 Ztll0PyTCSXFUcUUm5A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b260a48 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=U5yiV13DzWx6GhXiy7MA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 0hCbx7bG5v5e4PdAxP3W-87hBKmb59kw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

This set of patches enable mutliple peripherals like USB, PCIe etc.
Additionally, it enables CPUfreq and thermal tripping points.

Please refer to [1] for initial review comments on the PCIe related DT
changes.

1 - https://lore.kernel.org/linux-arm-msm/20260514-pci-ipq5210-v1-0-a09436200b35@oss.qualcomm.com/

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v10:
- Add dt-binding for rdp504 NAND variant
- Assign rate to "rchng" in the pcie nodes
- Fix order of vreg* nodes, and their properties
- Enable sdhc_ice node in SoC dtsi itself
- Move ICE opp table inside sdhc_ice node
- Move PWM enablement to board dtsi
- Move i2c pinctrl defines to SoC dtsi
- Link to v9: https://lore.kernel.org/r/20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com

Changes in v9:
- Rebase to next-20261110 and include merged changes from [1]
- Add qcom,ice = <&sdhc_ice>; to mmc@7804000 node
- Add qcom,ipq5210-inline-crypto-engine change to dependencies to avoid
  dtb validation failure from sashiko
- Link to v8: https://lore.kernel.org/r/20261106-08-dts-v8-0-d91401955039@oss.qualcomm.com
  1 - https://lore.kernel.org/all/20260906-qcom_ipq5210_cmnpll-v4-0-aec5ed642f4f@oss.qualcomm.com/

Changes in v8:
- Fix pcie0 & pcie1 nodes' ranges property
- s/wps/WPS/
- s/cpu-sleep-c3/cpu-sleep-0/
- Moved ICE out from sdhci to a separate node
- Keep pwm@1941010 enabled
- Combine i2c pin defines into one node
- Add opp tables fro spi and i2c
- Pick R-b
- Link to v7: https://lore.kernel.org/r/20261012-08-dts-v7-0-77bd3d68d850@oss.qualcomm.com

Changes in v7:
- In 'Add nodes for multiple peripherals' patch (it has R-B Konrad)
	* Reduce critical temperature by about five degrees per recent
	  calibration updates
	* Fix placement of 'efuse@a4000' node
- Move 'spi-{rx,tx}-bus-width = 4' to rdp504-common.dtsi instead of
  rdp504-nand.dts
- Change 'reg' details in spi@1a80000 from 32 to 64 bit
- Add #address-cells = <1>; and #size-cells = <0>; to spi0 & spi1 nodes
- Fix incorrect placement of rng@4c3000 node
- Link to v6: https://lore.kernel.org/r/20261008-08-dts-v6-0-f9c4ec8664d8@oss.qualcomm.com

Changes in v6:
- Didn't touch the existing patch as it has R-b
- Add DT changes to enable more devices. Not sure if these can be squashed
  into a single patch. Please let me know, will squash if that is
  preferrable. Following were added
	Random number generator
	SPI node definitions
	I2C definitions
	PWM block
	Download mode support
	ICE support for sdhci
	C3 CPU idle state
	Support for WPS button
- New compatibles used are documented in
	https://lore.kernel.org/linux-arm-msm/20261008-rng-v1-1-785580a8b48f@oss.qualcomm.com/
	https://lore.kernel.org/linux-arm-msm/20261008-pwm-v1-1-0b8776398632@oss.qualcomm.com/
- Link to v5: https://lore.kernel.org/r/20260907-08-dts-v5-0-584e5ab50b40@oss.qualcomm.com

Changes in v5:
- Pick one R-b Konrad
- Do not remove ipq5210-rdp504.dtb from arch/arm64/boot/dts/qcom/Makefile
  and add it in a subsequent patch. Instead, move the ipq5210-rdp504.dts
  nodes to ipq5210-rdp504.dtb-common.dtsi and include common dtsi in rdp504
  dts file and introduce rdp504-nand dts in the 3rd patch
- No code changes
- Link to v4: https://lore.kernel.org/r/20260724-08-dts-v4-0-65e61a1061f0@oss.qualcomm.com

Changes in v4:
- Fix following sashiko comments
	- Add #include <dt-bindings/thermal/thermal.h> to dtsi file for
	  THERMAL_NO_LIMIT definition
	- Change tsens interrupt from edge to level
	- Remove ipq5210-rdp504.dtb from Makefile in the second patch to
	  avoid build break and add it back in the 3rd patch
- Dependency related sashiko comments ignored as they are addressed in the
  prerequisite patch information
- Link to v3: https://lore.kernel.org/r/20260723-08-dts-v3-0-074eb131f382@oss.qualcomm.com

Changes in v3:
- Address v2 comments
	- Introduce RDP504 common dtsi and two board specific dts files one
	  for NAND and one for eMMC
	- Move 'dr_mode' to board file instead of SoC file
	- Dropped 'polling-delay-passive = 0' and 'polling-delay = 0'
	- Use THERMAL_NO_LIMIT in 'cooling-device'
	- '\n' before status = okay
- Removed 'num-lanes' from pcie0 & pcie1 nodes
- Link to v2: https://lore.kernel.org/r/20260715-08-dts-v2-0-b060b68e0256@oss.qualcomm.com

Changes in v2:
- Change usb3@8a00000 -> usb@8a00000
- Ignore other comments as they are covered in the following prerequisite
  prerequisite-message-id: <20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com>
- Link to v1: https://lore.kernel.org/r/20260707-08-dts-v1-0-fce82e14cd1d@oss.qualcomm.com

---
Varadarajan Narayanan (12):
      arm64: dts: qcom: ipq5210: Add nodes for multiple peripherals
      arm64: dts: qcom: ipq5210: Introduce RDP504 common DT file
      dt-bindings: arm: qcom: Document IPQ5210 based NAND reference boards
      arm64: dts: qcom: ipq5210: Introduce RDP504 NAND variant DT file
      arm64: dts: qcom: ipq5210: Add support for WPS button
      arm64: dts: qcom: ipq5210: Add C3 CPU idle state
      arm64: dts: qcom: ipq5210: Add ICE support to SDHCI
      arm64: dts: qcom: ipq5210: Enable download mode support
      arm64: dts: qcom: ipq5210: Enable the PWM block
      arm64: dts: qcom: ipq5210: Add I2C nodes
      arm64: dts: qcom: ipq5210: Add SPI node definitions
      arm64: dts: qcom: ipq5210: Add random number generator node

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 275 ++++++++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts   |  17 +
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  86 +--
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 776 ++++++++++++++++++++-
 6 files changed, 1068 insertions(+), 89 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20260706-08-dts-e830bb27c72b
prerequisite-message-id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
prerequisite-patch-id: 5d64106692a62c3308bc464f28e30d103c22b88a
prerequisite-patch-id: 1295ec5fc45e8d50ee0cc40744150fbe5a072a91
prerequisite-patch-id: c2fe1800fe769dccd37f94c19860a07f979e3c4c
prerequisite-message-id: <20260615085218.1421347-1-varadarajan.narayanan@oss.qualcomm.com>
prerequisite-patch-id: 66aa95814074faffb61393faa30396c42af41126
prerequisite-patch-id: 0a03dc1c91a2f0c03af823aa43f59a9005eb8607
prerequisite-message-id: <20261008-rng-v1-1-785580a8b48f@oss.qualcomm.com>
prerequisite-patch-id: 08aa18faecd4f3588cfd01f3330eadb1a76dcd13

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

