Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329798;
	b=pCwhYWYG/8+5zOqLxjKOBk631QtXsFTb2k7mITuD9yYAJ6RgOA9zvg3/Gs7SMm0PsN6H
	 Y8Pb4yjgbiVT4204X6lCa0PcqqEYrWdGhwJV1DMabPLYG54CY6nVjrBgc5fP3vdNMoHYZ
	 uWOIq2WgYa8IdoQ044zt2xvib9M8o+EhuBFqcSzhx5+KcLvr7q3/wZ8QN8H22IJJc8My8
	 sapjCVAPX+q549jsPf0xSjKvDXGdS1Xdg7hnyR+N2IW3T6yfu3OmsuzjbwI/wz2BdefID
	 iJxio8i/p0uw5leqA4C15oS5okEa7ZAiRQr91QxhU231k3zxhMU/sbnJnpeXviZnK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
	b=f3PFJFpwYASV9aDorzSKuq16d2XKoIrA08Ayt+k2+5qquIriaAuqxFIUyaHzGohhGHOv
	 KX11eDidTUrpHUDr6e837Okd5Fy9KQ7aBO1Q7PqCKDLLRjAli0mkAugCD2yPd3tvniTlb
	 DFnUORSgB15aqcUWS4A9dVTSgTs5/ZORhErJN48mnBKRSCzCBZ1kTraNEt3W0jYMgkSUZ
	 MSMytFex3+J6/jmV6WN1k8c9cG8gnfUPne8FEB7hpJnaryGzbER3p9sDV7J6mYin1idNz
	 kAx2k8VkF5A05OI3LDm37Mcc93r2xyJmEd9deAIYFoCJRXUp6L8nRDkUKx0IYzbPqCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRs0ZbUh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D20606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D20606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRs0ZbUh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Lrit726373
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0xVwDOq/V9w5OPol4DJ64
	zUpGdYl85BTTC99v8lo2k=; b=GceZfOAYcqOyXV8uEDwk6wLA5M/bqCaKkA7N7J
	cJccfYP8JT4ENGbpDZCfANZ5IjXa++B7HzEl/sMPhqrjLB2qiyuvBp+vfede5Mo8
	Ob3KY9tsZkhyB08cRkaEt0in5/RwZeCHCXukNV2aQsJkMC2SgAV7Duqox+zKof2f
	AFeMQ1epr9XD0wZ0NdS8R6PkTd4BZvLjrQew3pLNzS+fTr6whVAmaHIyLKS8OjMh
	Vmi6l5TKa6/HglOw9xD/J16PAof4ujDvw1iVU3OOUtrfNMSKh3ZyTMbDdLXoY+JO
	VoUKLXGluH+qC3Nr8judMgYd6V9XCBhtX63MVBaintwwKj3A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht58t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87860so737733c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329796; x=1797934596; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=KRs0ZbUhojWluKSBwrjChJwxHpVQhp/Ql/1fEwfi1ADNhEHPZxQ2VSzgdUAgyYR/w2
         0vAT361Z/bL7xbH9cteh//ESLgSotrzhKvOpb2wCMbVaMPGCS3enX2Ya6lhDiippXM6l
         hv8MxFcKoCELuxz0y6Vqt9HGn3aeFQSAf0gB1a1cBb5FEUUrBeIowxQPKLpLKwZW/6k1
         l9uKjT0876eUPus0Egb7mBuWTyV3Ee+9zxNgfbfKAlzue4VjdLKezaTssqTW0tyUfiBc
         ExcncOlpneorx7x3UBQqNHe+0h5kGFcVwQw1OAdIHJ9WXe31Yb+iuhoPNPMhDgMR7grE
         whrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329796; x=1797934596;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=K4GlOHutRZqD4s2S5XavA3JOFjA7x1vn/RQAXORpBgnXyCD6iSik+QuuU7FFMGuLvY
         1QQpBGFEpYfkNuO8jFs3aqxiMujpRROm9pHXnbY/pv/e2gqZz/yv0R3TeT0aBk2RDJcc
         m4+A/ZIO9uIb9u8uyf8N6aKC1oKa0N2lBOPTNQzuVPst2cEBTSJ8JSHo39Wzoji6AC+/
         A6flswHnFkjnaogxT7E6uX+ECi3WGDC7piXgE5TXxMhtfKMhbb8AgY4tTVmdrvPu1B8f
         tYv+bI9mnm6hZhNE6pHBiiWqLyrBnqA3EU9KbNTMVXXlRFCb/hutDIyJBWxe03QbivHU
         TIEg==
X-Forwarded-Encrypted: i=1; AL+hErGWEl8mOM+x6V2HTEVMcb5g1qb4WY9r8MCKS9VI/us/v9pw7B0s6ITAHUzZrHE1od0jBeUgvxT8n8NLlFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tNvFr4zmyk4kJH9VWT1sN9stYrEny6YcM8xj7A+qIn5DLAPNF
	rhJmvuFAiVa+jlk4QAsNkGF38omihdvrmAiR4RTn4I6IXKIQu0sf+KR8OL+EJRh9VfNhsJy/ebj
	DdZDn6IOJZWXCShI95U6twGzVimoOrl5iYJPkbnoBYXcAqkAJr//7HsxYprQ0AT7Akhg=
X-Gm-Gg: AZFdTZd7qLVlRpBN74RnucpybphFayL8+mBQ3xTxottWNokBpzRwNAPWqU3+OegrP/n
	HhpOvLm/3MWzxXNq1XnwpvXwI4VAUAXPHqcFiW7zfk+PEOex8vE1vxzSDSlvdq7aL26vIrI7a3K
	6X2vzAA2s1caQl378Kqw6mSoj30+Fwd8dV7EBARLzhHL/ibz/Xe4vZs0xWjsj2bw8VX6fFJqGLq
	a1AvmwRV5uQ8bFGTXQHRJeEkvGPrUwKTTk1Jc9XnpnZaKxc3cGPnKu7UkvpRXGbs0xFV4Y/SwOr
	rVv/6QVNkjXqQYtpVzoP1junRWqGUYVJR+UathzlYto0mUwghUO2BzGtLZ+K1463R6pdElYvDMZ
	OzkafLkllxhFOjfu/lq49LHQuVrwrl/9AY7f9Znr+zaKoMfhGzWcZEw/8FYJ4zUrp+K5qE7QxLP
	2EQutVSrp1+IVJKDjJ
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388709c88.0.1797329795518;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388672c88.0.1797329794822;
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
Date: Tue, 15 Dec 2026 02:15:07 -0800
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACsTIWsC/4VOSw6CMBS8inlrS3jlU3HlPQwhBZ5SIy20hWAId
 7fgAdxMMpnvCo6sIgfX0wqWZuWU0YHw8wmaTuonMdUGDjzmOXJENjamr9QwZhzjSnZ11bfKsKQ
 VhaBMUJJyCNnB0kMtR+8dNHmmafFQ/hQ31S9q/F67ezvlvLGf48KMR+LP2owsZiKlHOsCL5L4z
 TgXjZN8B3sfBYBy27Yv2cngnd0AAAA=
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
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
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=1996;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=puq0++jDNsAn65Si4W6rwtyPHxh6rlw7gXc+S54fk3k=;
 b=PuY9339rzWTjKkGVV5Hoo/ciJNs7LSxF98RBS2knaBWxouOi3yXqWmjcPZbGL7tsf6i5ehWwh
 xPJEaFXPiBjBATOvnSSzabDhHUI+QmZdmQ66tfVLfFVmoy+cJBP0ri8
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX3dtKZUng+oF9
 v5+3Q1QlZu0ncMpl8N6XUcw+S5qWw8OIUi7LFrXFHsRzQCIZhwPxbM3qwLFd+tBodR1kPqp5ZD/
 w4rKoh81z22ppRx578jN6IH+77+ZREDTRrUDKPYbDxOV5/m3YBmUf+ENHOBjfYbVx5xMKKIKidV
 YZnW7ib2DZVcc5w0Yfo0SwGrK8Zl7NYEb2ujvhO6lrnc0POpBlcIqDzQwfaU1UE4hvZLN8uGRKl
 CWhn9juo+zsEVWqjkoCiyTV84EVTkiBHuKk89jdSRxGGfbeaR2X4E+pHmxten5zlROrDWak3MEp
 3XiDcUL2O7yCkZsillCV6R95cDSRRPlU/z+7GeuQ6Ds4kbO80Nb4Zn7cVl3mA9UMw6B34IOcJMp
 1ZIWFtJd721uIv9uhNdNI2YjZxNGUGA299IsnVTScIl3Bk59BkE2sgGf5YWBOnIceM0FcXgEPGt
 +KwZgk1ItoxXaosWlcw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211384 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: s10enx8Kv0Fhp_7GRABkfJmLWJX4EMV5
X-Proofpoint-GUID: s10enx8Kv0Fhp_7GRABkfJmLWJX4EMV5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8k/q5MQudsVc
 I6EohxFpZJbnas6+nbk0+t6BsFyL6VXhlhi1T3d/j3PPG1hLtmXmVSEGaulAuSAOMEkmpUE4RkQ
 Eq86IrMBAt3yQj3A08LkK2UqeF2paOc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The PHY address
is not part of the window, so the bus serves a single Clause 45 PHY at
address 0.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Changes in v2:
- Validate the register window size (2MB) at probe and drop the
  per-access bound check.
- Check that the PHY node is at address 0, as the binding requires,
  and drop phy_addr and size from the private data.
- Link to v1: https://patch.msgid.link/20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com

---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 231 +++++++++++++++++++++
 5 files changed, 351 insertions(+)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

