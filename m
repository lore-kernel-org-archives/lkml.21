Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641132;
	b=wRI0kvhJyh9qtAoHtzUq95eXMHFoU2VZGR5JeeZZdY9XLPZuReSoI9BK1Bvqe1IpJ1kB
	 Eqno45903//rIgjT1uYJV9lEylzOroiGrBpQPrkJUfEm/Dlfv+zZjbzzNSFcn+7e+cKt1
	 F2kDDhg6B0NvM9byCy+7/YNzNRGhTpCagvVKQl45zDTN1+xRdkpO6pJvIqZ7P2Lh2ixiI
	 g6VLwtYbAVvzFIU1USK4ZB8QmqdpiTlRbWjYCl+u07kC/1JMO2Hh2jLHY8IVubTTtOj+x
	 +uVLi09fEhLmhBGK0tN6JtQTL7sfJAPkGHtqxYx5S7LSVGtCo4mbR5t3i+Y22JwIMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
	b=HlLc5QTJoFF6yD53MA8b1XxFWN33TMIsoRfDYtJGIopqbJLMRV0YIsyEVaNnGKleMJXA
	 o496+L8qrtut8XE1xgUraacyUqxSwmJYsXKdq9qeJcScaZHi/wSJpRsOr0O94CBSxNs/9
	 SdqpEbih3DnOpuT72hB1mNy/KNdRwEFoMkLZyIhsHvrqBvF1CStLAY9WnAP9UU2G6/NGw
	 mC7OE9OLb1xUAGNYedNdy/H8F44xHfK4a0fqB7D4QKdlyKd6nCBBPSsGIb0VSd0xp79n+
	 cTEPK8+7UZ6ccfHiHDXB1D8HK5OYkQl87biw2M6rMNQU41TciBQqoUu3mp2FThxVovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tzgu0nFA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZUy7Ltd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CCA606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CCA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tzgu0nFA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZUy7Ltd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ00a2875739
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=TQEF28UCaxHH7pUjlE7CBN
	xLbdqBmMvbouKGL0qqIAM=; b=Tzgu0nFAgO55dzWWBrcsXHA/4hjSMTmBG3zSNW
	ADXJD33BGZXddo/VAvtXr2j5g7bOJSOH83ZHV/aNwyeT1Syd/55Byl9dT66nCLmi
	Xc3vrdvWDWm5CVmSMxPMl/vIZOq6Sxh8DPZ5HR4RIRG2V3IUiPio8Kct7OFHoGdY
	BHVf9jjaKcoS3/EhLC0fHIDyh47GPwUUUvX3E4J1KTQDnnc2DOkgI8PfNeLa67GY
	PRvgOIQpNMGPOUnpuFqkrAXv4082xpgNR7GRKdhrktAzn+Mu0DcmwASgpqakGzRr
	B1Zk72iQp0ZsDFDK2OSpXIFuYIV7KUX/0AjfUG4LUJh+4CNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau88xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:58:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4309441a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641130; x=1797245930; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
        b=dZUy7Ltdx3jf1KtbHnDT2MVtBJTmIa4iMc+cY3WGbAnMchh9BFNWa1zBFrjS6Uo/ON
         bcY7HiXv6R11vD2WVBRpbjSVVjcTLKYXxQa3DVEcQ9ooH8wxqvDMM96TMXTP9wuMp1Hq
         CCcjHUw98TNLuj3zjQbWjB7+hHYmsjMDiY6yZSTWFp3OKYiW1I7lVXZOr4bjvh/Uiwvx
         bdJuybSXhPzlpOUzmXODBLboLvFUI8KNi7DsAeRaYGP2ZDKImG5TLjvR3c15jXVAIr7M
         5XQYpyMaIPjPeeDq5Wwj+kiMK8bSNqCdKRMjtpwd4FgDwIkZACXvazA+uJHXHmxSxEUn
         Uc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641130; x=1797245930;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
        b=AoYLtC7JZ7ZiHim9Te8HOKgVIiFOnixpQ2g/LStotzLQ69X4ZcRLBkDFPitzJ7h4Uy
         U3UJuOwRleFni/dfCC7QoiUXlLNpW2xsafp7QPDN9fjZ69GVRoL+W4QPM9X0GrDHcl86
         bnu/JgUVGLgSTMjA20ZS9JkbXtfuqr2SIHNdAHbtQzec/dN2VSBGVSXXQ3uwtSlMyrKb
         LSliLEXMGWQMxtF5kbIgV3xmPcKVZJp8Y9CE8Ph0m1x/fi4vj89NItNUoCaOQ+W5JhY4
         7S5BaxSkgoDfko/2wQTEBZ9ItZco0dwnnKshQgK+nBdmHyqgiEnnBW8H6xNdjlgJV0tB
         hL5A==
X-Forwarded-Encrypted: i=1; AL+hErG6IvptxMvvqvpYXy36ecTiiDzCOaTAsSGJsW85a9m5jbWZ4RQbpCmIdhtWnZeeDTXBVJeGTnw3j1EnC4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ9AjvD/X0mJLEoiGdt0KluahvVvp6hdX3Xgyz4UY5q9SAXn+x
	8zImVx5PG6JgMyMT/bS0AGevm4BrkhsNyL5QdyvVanS1R0xA/pkWFuyLio/4P2Ll1o8x1msMjsL
	3QEBaqOJLSlyGzFWfpFoYGSKZEoijxWls8k/qDRux7OxF3AsuiTxUc0H31s/oOrvD8zgOMJWS1N
	4=
X-Gm-Gg: AZFdTZcElz51bmJDl98N6399XI8TREsgJqzcZlfHerZYYWx1bUwaTs5sn/7/5rlnNqf
	J7Gs/TyOgXwUlItbtrAPWtJNaI2CW5zosTta0HwUsmQttuAsIVKQXcNV1jJpgwwZ2eekxniFyVZ
	wjuRXXaJvUu1Wza+lR3uo7d3pWltNvT+eRdyVvNc6xfsL0HxS24EE3OLNsnAHV4Hxk40Scg7U8E
	//q2Z9jc32j0M+ylV5JpqaPfvhyzHwJJaX39LR9QjHN6qzutfxvtp0SrRmG7nKhw9VDfAaHXIFt
	vTgZMwhqKj8Worzu53uKPND6k8TWJvhTaillmXw05GGorbqR+sXjaqcZKpVZ7th+a8pZGSgpH+D
	5QxnqcIkIbHOxiRrC7VIxfYFBMIgYyXYNRruqasPAQWs5Awwiu3u+fW5+Dn4t3/w79HfvpbY11V
	rUsphpu0zsuPyvLBALtJJivEIiNTuh758N
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr9925372a91.5.1796641129724;
        Mon, 07 Dec 2026 02:58:49 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr9925350a91.5.1796641129181;
        Mon, 07 Dec 2026 02:58:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:48 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v6 0/5] nvmem: add Qualcomm eFuse Ethernet MAC address
 layout driver
Date: Mon, 07 Dec 2026 18:58:37 +0800
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAF2RFmsC/43QwWrEIBAG4FdZPNfFUWPMnvoepYeJ0a7tJtlqV
 rosefealNIcGvAy8MPw/cM8SLTB20hOhwcJNvnoxyEH9XQg5ozDm6W+y5lwxhUAMDqk3va0vU+
 W9hg/qBsDjdeLn3I02HWBolSNRuCaVTXJzjVY57/WjpfXnxxv7bs10wIvG2cfpzHc1yMSLHu/f
 aKgLwFlFIR2NVQOtIHnMcbj5w0vZuz7Yx5kqU18C6sSmGe4UU4iM0xzJXdgsYXrElhk2DAOda0
 q7ZTageUfnEcJLDPMROOgZeiswR242sKyBK7WHxvg2DRCC/cPPM/zN16Ws/xPAgAA
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=6625;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=zbmM5PN2rX62q2am9rtqPvpn4WZnZ9VGoODlVUMUICs=;
 b=NQNRSwFJQwYs2GZeoD96My5TkDOJfT3s6BJ7rAm4d0mJLuIncGQGqbM3HTRp/7l8Nv/wUpEDT
 Z3qV0qY2mYkDyAhHKi+Gl4pTvMllACwEj0YHwsjSH0HcCZbLVLYxaOq
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2tMJ1Ezoi2hb
 qcLbe47LgGhEV/tvS1vTWsDL0aajDQHo/ZSQpi0Jtfg7ofczml8zmHOVLA5dSNbKccIRyB4nOBx
 GOUt4EQZi2viJZZvaxyW+2d8vTwOL9s=
X-Proofpoint-ORIG-GUID: sx8S4BrKMJPtgVceMwEQfEb6FXQOmhT7
X-Proofpoint-GUID: sx8S4BrKMJPtgVceMwEQfEb6FXQOmhT7
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16916a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=k7RDWn3of4RUgN19HO0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3Pv+b6axiiI9
 mEVVoiAYml16Uf3VZAxF3Wc2yvc18tIOS7Vo/IBPinK8ygf1heIbL7OEvVcK/ZtMxmdC0tfYMUj
 elT/FvAAkTycDbpYX9UKhOhigKP+5Zae3mS7JmEvdNearPLx3G2zXs1/FosjnGDz3t/rRXZBvCM
 +BcOHUhaXj1J4RzvkFulGIEfKiteES36dvVyoT+sqQwY10cyFJhus6KFQtYmqUjfNl2WBQw1PMb
 rLzNxXntk1w+kx6R6o3FFTqHitbvM3UeqOsVbEkV5aZob3F9wJA/WyywThT66w66rU2POhvmL9H
 1im1GUOeTi5EXfskoadC37zeHNy4XwObv/HY6cMtN8Br8XtviqXWZ7da6Tc6uH/DtuyhYbsMkEF
 6fMOfEbqZjQU5XeD8NIxbNCv8Ly+YgTPvW/vHIFbAdzs93K7Bxm8TTVoBcovKuf89jRDr4c0Um8
 BlJS2nIfBGM92kxs/5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Qualcomm QFPROM stores Ethernet MAC address bytes contiguously, but a
given MAC address may be formed by selecting a non-consecutive subset
of bytes — for example, bytes 0–4 and 6 of a 7-byte region, skipping 
byte 5 which belongs to a different MAC.

This series adds an nvmem layout driver (qcom,efuse-eth-mac) to handle
this. Each cell node in the device tree specifies its physical eFuse
offset via reg, and an optional byte-mask property selects which bytes
within the span contribute to the 6-byte output MAC address. Selected
bytes are compacted in ascending bit-index order; unset positions are
zero-filled. Without byte-mask the cell is read as a plain contiguous
6-byte block.

An example: assume a MAC address is assembled from efuse registers
0x360d4320[31:0] (bytes 0-3), 0x360d4324[7:0] (byte 4), and
0x360d4324[23:16] (byte 6), with 0x360d4324[15:8] skipped (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@360d4320 {
    compatible = "qcom,nord-qfprom", "qcom,qfprom";
    reg = <0x0 0x360d4320 0x0 0x8>;

    nvmem-layout {
      compatible = "qcom,efuse-eth-mac";
      #address-cells = <1>;
      #size-cells = <1>;

      eth0_mac: eth0-mac@0 {
        reg = <0x0 0x7>;
        qcom,byte-mask = <0x5f>;
      };
    };
  };

  ethernet0: ethernet@1a00000 {
    nvmem-cells = <&eth0_mac>;
    nvmem-cell-names = "mac-address";
  }

  With byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
  (byte 5 is skipped), forming the 6-byte MAC address output.

Patches:
  1/5  dt-bindings: document the qcom,efuse-eth-mac nvmem layout
  2/5  nvmem: layouts: add the Qualcomm eFuse Ethernet MAC layout driver
  3/5  MAINTAINERS: add entry for the new driver and binding
  4/5  arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
  5/5  arm64: dts: qcom: add eFuse nvmem cells for Ethernet MAC addresses

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v6:
- dt-bindings: rename byte-mask to qcom,byte-mask (vendor prefix required)
- dt-bindings: add minimum: 1 constraint on qcom,byte-mask
- dt-bindings: add $ref: qcom,efuse-eth-mac.yaml to nvmem-layout.yaml oneOf;
  select: false without this reference caused the schema to never be validated
- dt-bindings: update patternProperties regex to ^eth[0-9]+-mac@[0-9]+$ to
  avoid duplicate unit-address warnings
- dt-bindings: remove labels from binding example
- driver: rename byte-mask to qcom,byte-mask in of_property_read_u32
- driver: add fls(byte_mask) > reg[1] bounds check (highest referenced byte
  must not exceed declared reg span)
- defconfig: change =y to =m
- defconfig: move entry to correct savedefconfig position after
  CONFIG_NVMEM_LAYOUT_SL28_VPD
- dts: rename cell nodes from eth0-mac@0/eth1-mac@0 to eth0-mac@1/eth1-mac@2
  to avoid duplicate unit-address warnings
- dts: update byte-mask property to qcom,byte-mask
- Link to v5: https://patch.msgid.link/20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com

Changes in v5:
- Moved byte-mask handling out of the nvmem core and into a standalone
  nvmem layout driver (qcom,efuse-eth-mac) instead.
- Dropped the nvmem core byte-mask patches; the layout driver is
  self-contained and requires no core changes.
- Updated dt-binding to describe the layout node and its properties.
- Link to v4: https://patch.msgid.link/20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com

Changes in v4:
- Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
  MAC address cells using the new byte-mask property
- Update cover letter usage example to use nvmem-layout style
- Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-split-macaddr-v3-0-c02177658f66@oss.qualcomm.com

Changes in v3:
- Align cell->raw_len to word_size in byte-mask branch to avoid false
  unaligned error log
- Remove redundant nvmem_validate_byte_mask() call from
  nvmem_add_cells_from_dt(); validation already happens inside
  nvmem_cell_info_to_nvmem_cell_entry_nodup()
- Fix DT binding commit message: remove misleading "multiple reg
  entries" comparison
- Update cover letter description for bits property limitation
- Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-split-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com

Changes in v2:
- Move nvmem_validate_byte_mask() before the nbits block so byte_mask+nbits
   is rejected even when nbits is set (mutual exclusion bypass fix).
 - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT path
   so the provider callback can adjust cell info before validation.
 - Set cell->raw_len = fls(byte_mask) instead of nvmem->size - cell->offset,
   limiting the physical read to only the bytes needed; avoids large
   allocations and read failures on providers with protected trailing regions
   (e.g. sec-qfprom).
 - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
   word-alignment cannot push the read past the device end.
 - Zero-fill output bytes beyond the last selected byte with memset.
 - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw_len
   since raw_len is now bounded by fls(byte_mask) <= 32.
- Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-split-macaddr-v1-0-138f715f18c1@oss.qualcomm.com

---
Hongmei Xu (5):
      dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
      nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout driver
      MAINTAINERS: add entry for Qualcomm Ethernet MAC nvmem layout driver
      arm64: defconfig: Enable Qualcomm eFuse Ethernet MAC layout driver
      arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses

 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml |  93 ++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  20 ++
 arch/arm64/configs/defconfig                       |   1 +
 drivers/nvmem/layouts/Kconfig                      |  11 ++
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c               | 205 +++++++++++++++++++++
 9 files changed, 339 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

