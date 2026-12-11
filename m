Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998293;
	b=IjCGnsgjIgv+6O6yNsx4MNT2lRdPpqf8qHK8JXbd1wnwkI34+RQ2kayPyKFiU0rM7KmO
	 vbCPAmbbrfZk5W9dcETCRnu6D3szwYuCnoPf1RQUPPvXkJlkKTDPhaE1xFEQROAwYdAmn
	 ZfyysNNp4bx1MuAgIKPBuOpKwBelRvcJ/EjNatKA5fuFQ3wWfPnlFRB/R5N6FynyzeQHz
	 lPUeY559YSgrfcwhE2t6O/h9LH5RV57V5WKy6Om0qIvTJi/DN2ah4NoA4bg55+noVGpIh
	 85Vb92XUHRdrtIGrWXESo0GbfOgFyaKcy2h3sZw+tmvHk2ETfvAxTjnEFQW0T+dT7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
	b=mG6duHlNycUfHCLB9AnUiZsfDyVUSK7ofrHBcLK+UrQAgqF3QVdo9nyoiCeeHjmx/6UF
	 UZNQA8T0Bl8LBCobdGacrZfS6Rkyvk1UlllOe7LAtE9tVuLzvSgtwwLvCTrNsKKre9HzR
	 zV37pMvtQ5S5y8PLoz/ePert99U4EGt7ZXcpVq2NjObfTXnOFdF2BjBqzufySSMTB2pFc
	 ljSbHFP056mUYq7h+35I/wHctG49/QHA7vOg9F9HIM29pAhn5tOdnX+tLkmRFKzJPsNmJ
	 uEPc3dT1iJ3pleIOGgBVvW+UugkckaNQuPx/SLGsvrL4R1U/M0o3JlkL+XYA1VtnsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y08Yxl2/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29679606A692
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29679606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y08Yxl2/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p32K130684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkv/mS926MQVM7Rm/ue4LQ
	1UYYSmwhS8ERa9Xfr2HG0=; b=dFxfidbijQu3DVy0PbpfwlmyM6dgFGvxqAWJiX
	otBx12xyMiFEe+U6E9yhIagkM6S4jID17iXeIDKhm3tNjyOo789LAu4OfDv6dN9a
	axqRpk+TR+xZXUh9V+yjVpmh5V08xEGbfYTWPeKnnLYB6msVXTr9RLy4fiKuA0ID
	eCdVs8TRqhmh6Gl3RvG7ergRzsfFsFA7gX/8ReQVsT5Ywyq88/MuJS5RCM42Cvim
	Y6ve6xjlfPg/XtArFOpG1kBwqRQrTwz4Lo1xwpB0ybpphJu/bcoWQW21tgslZnI5
	m0LF1UDG0JxlX2+Ue7nbbAOMfVRcayP6QxDwwszzD8E/gaCw==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hjq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso1101112b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998291; x=1797603091; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=Y08Yxl2/WI/8/c8402AXeck6YlDnJ9D6nzg8eAZpkPXI9q3SBx97TY+ewZha8TPy4c
         Acfwf78UqQRSWIv+G6DnomEsJuZil9p6bkAUfzjXBacbXVaCOLSAKtmuFnEn2VxpmeGM
         as1s4Dsw4Muws7UEYgfk71xUz49vFiYd5SKJi17BRB4eOEozRdiKMMkU9ksNict+ySi1
         8nvQjLScAMTA4pO8JcVq9wgqFMyKtzfC/YrAZRtCn02K6iPh+4PCzTuJJWkIGWFOLB6N
         T0ku3y4VW5NhUwgxmoDOfFUgn389RqC83yuE+t1YlXwAsM+8PY7gjlMFGrSSzlGhM8md
         WZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998291; x=1797603091;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=udCxjsSAG5FLdTAyaw9U9SjwgVaZYqj4aV4NM0kg/pOycmbfBMb0Set1RdLff2bp3U
         pUFWJRrTh+K9DnxN34LlWRlINBN4Fos2n6HUxruKAfKNtRrkzf9U4LfDgWe7eppac/ol
         W1m5zVhd1/DxdZ2pn0O4XsYqxQKHVxYHnKeMLW+R27TXhCu//AaXWtC099NSzZDYGmVW
         p5rN/rJHUvqgPC8pQ3O1GRDGOVseWLmIumgWCqeXzVAb/8cs6IzOH0xgZc4xWgdxAwwX
         n0Heq0nggOcquotFXX9FFFrEzt8pKqJGafAj8YBjxsT8jpWTbCxQm3jyz0dx4iDsyarj
         W/HA==
X-Forwarded-Encrypted: i=1; AL+hErEPS8/UNWKdadJvBC4OyPPyRGvs2IdMH2G4iO8xB+AF9D7jpF4jhNufrUSTc17d3jWUtUdATGtEFll8KKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/84n+nCe+WpC1c1teGs0EzQu3MVSBRHN3fF2iTe+lMVni05Lc+
	yVi/JhyqyuNbJfe2YXIStBH5YWDlRY3LRScKDK85RPR+Lex4FIUUzrADcMLGy/kBFOzmz390tOi
	/RH6Ps91RMzanUaPj7CEEJCTLnwIRCBXYEy9swwl8FfskreEc2gpuBf15pVIFvDbr4C0+lE4qD6
	6x0w==
X-Gm-Gg: AZFdTZfleW1zSohBk4IJegZvKmmhmRb/AikNvM9Y3zDUYou/ydxQuNVj2w5koBnXkC+
	ZuPDQ9vbJxo7Tu2aDYuC956/EfYFIFDal85AdIOBzlvjjFkfNYWJew4egqo59rVmFEUYNJMex88
	lRi4uAOo2gqmlnJQGP4wR7YW7D02QfC36xgsrmqktjL8zgLYu+0oKLv2TIvcayLQF7ryO6qVI6G
	GZTTSjxCQQR4sq/1pTtTNHAZsGFAvsmz7tZxm+pjxRGZchgM8dVsXElmsWxmW26o0u8IzcIa7bh
	nM/tOONEPjSjHC42xBARrhT28M39H/lUYH1PWox8CPK7x0tL5MhDbq23+jWV3yvahn8DG8ezaXk
	6NB2sLpBJvLKhgaHFVhoohWIY0XRzGawHolpjpXOt9JVteLuwfuJUAwMQRqzQbf4GAgTSVGBdx0
	DFdOKpRLkrfHhJvmHX
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109438b6e.22.1796998291543;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109387b6e.22.1796998290943;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: mdio: Add AHB MDIO support for IPQ5210
 SoC
Date: Fri, 11 Dec 2026 06:11:20 -0800
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIgEHGsC/yWMQQqDMBAAvyJ7bsBda0P7lVKCJtu6BRNN0iKIf
 ze2x2GYWSFxFE5wq1aI/JUkwRfAUwV26PyLlbjCQDVdkBDVbMNoZJpbwtp0Q29GJ0E1Tl81t5q
 bM0Fpp8hPWX7fO3jOyvOS4fE36dO/2eZjC9u2A0jtcauDAAAA
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=1726;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=+1EKmLRVoyDjV0P8eCJ0OhNSPfnf2mZjPjA55AyqmtA=;
 b=aU6p4Y0kWSageaNeyq6b1Tpc9XXt5PWlaPs5I07iXssoV95g5HMX2JnrcrkHeqjwD7duepMMJ
 S+RU8u5vNqZDRCA9SzqSWi8J7RbaB9UGCmH7A8+kMM77/zJGx9BM/Jl
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4nGxSsh7otLc
 i5bPZIkkfeNeigyml1Qj+nDkSp/pXtdYHD6dnqlM2dusq6wzfjBFhGki7kVzOS0Jf068G5BjXHQ
 nW5sU796TD+iHpkdvEao8Ywik8ht92Kz7nknC6jgetdwGKIFgWCe5ivlblDYxze58anoXxNxJtz
 hfwzAsbRPHQ5bgGRadMWxWhX/TMMKTpQ+BVACYREz89nOWGqbRVk+SbzRAlarD2PdVjLcYSYlY7
 LJBVoInjQVFpJ6op1Z5RnY0e3+NbqIkN2V28/y7tqIFdt5g+Ak9J7xbrfbR/GLjeBQ/OO9wPmUa
 4XM/oyf2o56ED2baQ06eTUAlrX26GAv2pCGL+zR+ZnI5MpcLG0D9EMP1oF8pO40tj9dcltGtw5z
 pmeUTCLWWY9K7UxDYxVUOr7IF74y64Dk7+2kRv/gyU7Z1geaRldtrgJEvQAz0i5Zv24d6aYa1At
 Y86Dj2gDld7O4abVU7g==
X-Proofpoint-ORIG-GUID: 81IklX9Hm79uYE9ox5WwZv4RZ_yXxy7g
X-Proofpoint-GUID: 81IklX9Hm79uYE9ox5WwZv4RZ_yXxy7g
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/PLvfN5kgHlG
 o2U3IHG0fsVQ4/hgIir/3LOQj5X6EJIrDVuba7pcsHqrVjAURpNKn7ejteKrpd8mftjTHx8RQWa
 lyZK7x9pOSrHx2a1oYej2IASXDMQAmM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The bus serves
a single Clause 45 PHY; its address is not part of the window and is
taken from the PHY node in DT.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 234 +++++++++++++++++++++
 5 files changed, 354 insertions(+)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

