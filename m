Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148508;
	b=mGvlYdsPe2mHucIPJZBxIomNuJWsoXj/FPQ3JXcnMAYUFMA3gxiGfYHWeIHQjX9LYcpC
	 t7LgzGkIRN0SDT5L2WJvbMEuv+Zg5EmvYNSjm9JbgkmPGV7Ti7I5FRydVWXQP0PLt/R2p
	 iUYsTM00/cAfuw20WHXsTUfzqGi6qc2HnTva2w1iSBvN8dGHHuoXj5ZxHYoLkwcb4b09P
	 qUfCmwkh2wMe2Y8cH7/+3AWX70CWkGFAkMf+zXFVp8ohJD2lA/78tWefEhz3lAVLDHoJf
	 dL+SwCakazCfHDv6Xh2RAw7HNWb3DzpwCjzoZUo1LpQEmjJViZfNqcC7Yx3Apm/14Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
	b=fN1ESDXloH148qLfeqdYwhHCXLitXB8SQ+rX8Kd8YtAUuTeG+CcX4RAs7Zd6fm0CSQBX
	 34tyT/F0DT89GBeCjDxpJX0P6/yiPCFAR4dqrp9IdYkuxPr4l9p6ZhTDp2O0bWQIm5Dz7
	 6ToWOQS571NvC/ohgbUYiX/R9chVw1l0lWn8K9WAcD0+3G+IMqk0CahQ8jvfyeWUQFB0j
	 CE4KdjwLkhDJ6MCX9u7dBpYTUCnQFZHbPFuZHUzF2P/Pp/Xus8ulyMKwUPbhFkvzRoykf
	 h0pC4PmLsL7GDR2S9Z33adxcCgmeEFg5OLl60DcT1NEQj5UWepkMBwku4qBYaH9pEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyqSAhsA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cRyLR/q9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EB7606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyqSAhsA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cRyLR/q9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD0mqxD2581336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZ
	ZbUB18R4=; b=CyqSAhsAYBBFrLjpv5Jj/SeXfFxgmxP0oel0FBqr/1sNq8y1nO7
	VYEF2sCFtSBKVipPppwxg9hWVZp5qshiYDrMzs3qYx2yjrloOertD0B7QnBJUlLh
	LDqHvbbX6u6h2JYqA6lVTgHco+v2Jr647M4gPQ67bYdtFzvdt0f0bL5igZyh4RMz
	wzJ6OCvWBpioLYTRAnYJuZJRBMzNI9E7CSOaz36ixuZG9BFGHwyB1ARTP/aKDGoY
	LYKChXGu39Lmin80/y5oP5gF2TlUTc31GU6ZbLaxz0CTFWPKbn+HFBMizoiCBlzo
	0IyAjRIr/ySS12QNZnB7fgXPRvABj3rI6VA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk627mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3685005eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148506; x=1797753306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
        b=cRyLR/q9xP/iN57URqPXcH0eHl8kyyMrtDtqedsqI9bo+8MfbjwdeKePY+U5GcTGB1
         JheumjgTowCB8n0SJW7EWyseOD8OZtaWcg8/vvhsR9S2CYKg8LELmToQF1ICKSSuRYx3
         K7GB/QgCJny50lmyIZxprCBYCwL4koejL7tzKrw0p1xxWvgVz3vsBRrkR8uPmI4/imLP
         d7MIfH56IyvNkK8Hxq8kj1Zb8shr5VJsR4fa7LXZ5bwVaXhL0hCKujSVkhQuh8qWuNL8
         dgwK3USjdEs2Pmd0hU4gvcFZC9cfBgPzwrNOJlGIEGnzJtQeOjkNnT2EMxYKci8tnC64
         ICTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148506; x=1797753306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
        b=ubKbwDU45Ebdnd6hkVH6fjREVGI9PYZxZDnWBLUGz9bHNOYH3fnjzMvdpQXEkPLqnw
         MmoHiuoCmLxrHYoBnkztu4SvGJavglSVO4WjbUSHyBWxy9zn/eEg1WeMvyIzBA70c33+
         FE7OedmE0WJoRZbPqoWtYDJcxnmHFl/6YcLAVPbJewadqOSE/G9DX+q53T0cH/cf7s9n
         wAu6rgfz2UIU3hEkv/sBTrYX7TMGyNJ4inJZIWRkDzlFe9dRiNgEKeu+lBkkFN7jmL6n
         XbeqqGqlDulRImVBm3UXxLK7MBUTVR28KNrNcodPevZ+fO9/+ddV36iH298MOPalAH2y
         RFeg==
X-Forwarded-Encrypted: i=1; AL+hErFCt2y1DRUqZUK/fmsc1y9672xVFnWNCm/O0yO/g6o/o2HTit7vnN2vSQxDc2EqONfvZbTo5m2kjFKEiC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfTFQf1pVSWe9jOPNTe+tWsug+UdGiXjJctKnA/5UvnLwIV2Ou
	Kv0Ch0RgEiIWBwRFFOlzRJpN0Mr8SvH6zUCLwpbt1o1Pia4JKHQExY8SxYgA2d7IkmfWuil7Dgs
	yYPkQHn54JW3pkSVv0Qt7IW5cKFGvs+bQUE6sFRuDODXRAt9FD0b5XOwjD+OPNFcebUo=
X-Gm-Gg: AZFdTZdb0JRGz+3ss9H/OkzSQ1j1Ii3SfbDma0XX95VjmnRd/FHxCY+J7LsYf6dJFUC
	VYUxgl2DaOW6m7aF5+hfU0O0f9NcuzRs2uCk47aAYxvvE1RxOinfPT9YPTSG+Nwqc8NWb12poKI
	ibhaOvm+wVvwZY+PxMO3e2Na8q4LeZ+UEIl0jhzNpH4gawIRG7TTvwKTuXR3KkIw/+P3b/MRiUB
	YZdZc/qMKUIWpVB+BgxmsoIu+Ijk4YW4LPfe3aa6dXwP17Ma0DycegyAWP2pUj0lDFdwUXuVidn
	QFJWTG5yBuIb5U1CQBybQvr87PS2xYcbW8OP84RzshpRW6UjHZz5t8Gw7FBz/iC5qDSwfQTydQB
	RY01U+W76CMFwQUKhAjOSxnrDJBbPMc7fAH8jkg3XoQO4DWq8qRRD+PfDht47/qWnGU/HkxKNWC
	beNaRbn7GGNHuxOYsCKFuwwgW8y2qrCZmIukgnXgw+5rI=
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr4607220eec.41.1797148505458;
        Sat, 12 Dec 2026 23:55:05 -0800 (PST)
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr4607191eec.41.1797148504939;
        Sat, 12 Dec 2026 23:55:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:04 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 00/14] arm64: dts: qcom: Fix fastrpc compute-cb unit addresses and reg values
Date: Sun, 13 Dec 2026 15:54:27 +0800
Message-ID: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXy79N0xXMKPlR
 4a6AGWdgOaUr3hFQW0Wz42Zfr5PUJr+DuM8op9Zo+DbtdoVepvJAPZt42/mH7r62pSJ2i0gyffD
 5+oSk2UYXGCJlXnr8gO/08v166I9s8v/7acWuWzRQ5Vx0Mfs3AOGiyCkHFNVsw6TdJbKL39ytpy
 bDeTroEanciN9Rv7UYAa6Bk99pi8RJ0zVtLSTY3ud3vf0nMFaZGbmQuzNRa9Dp3uYY9QpDEnPiQ
 eA0gJwYddj4FY63Q0T0CnD+00+poG/arZuWd665vWZM+0qUid8mo3SPZV9CWgu30qe7bMpXeLu/
 OoUOi7kkCm8jaklwQhiW2VOyDdV34hSc7fWxbGMrCriyh9LIkziD2EQTms8PseSwg7oAWamvyYf
 RSAqcxKQTu9DaaVOFZr6F5daOgekLfZrfjgR1c+T8tnxzcJXITZQnXi7NefgQtzM2sfNtj5oa09
 WZ0PP/pbqY7U2Jc/62g==
X-Proofpoint-GUID: kKUwFbhxILuATmJoKlm3vpMEr8nJdGNo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7rmCY9HshpAr
 gAyWh5K+QJwrJbGYPjCd94E18Z5sQaM8ZZXCX5x7EbsBtXEVAC2UMSMSE5Ah69OWPt9Hltow2iV
 0+vDemKyGoVMdoSjjQr33e26rUwS+nk=
X-Proofpoint-ORIG-GUID: kKUwFbhxILuATmJoKlm3vpMEr8nJdGNo
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1e4f5a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yEyqoxvK__3C4kGJ0ZMA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

The fastrpc driver uses the reg value of a compute-cb node as the session
SID. That value must match the context bank encoded in the low bits of the
node's IOMMU stream ID. Devicetree unit addresses are hexadecimal, so they
must also match reg written in hex. Many Qualcomm SoC dtsi files get this
wrong for context banks 10 and above, as Ekansh pointed out in review of the
Nord ADSP1/2 series [1].

Patches 1-2 fix real bugs, where the reg values don't match the context banks:

 - sc8280xp: compute-cb@9 is the content protection context bank and
   duplicates the next node's stream ID. compute-cb@10..14 carry reg 10..14
   for context banks 0xb..0xf. Running fastrpc_test on the CDSP of a
   Windows Dev Kit 2023 triggers SMMU faults and CDSP crashes. The patch
   removes compute-cb@9 and fixes the reg values. I tested it on v7.4-rc6;
   details are in the commit message.

 - hamoa: compute-cb@10..13 carry reg 10..13 for context banks 0xc..0xf.
   This is the same bug that was fixed on glymur in commit 59cfafdd4261
   ("arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for
   cdsp"). Not tested on hardware.

Patches 3-14 only rename nodes. They change decimal unit addresses such as
compute-cb@12 to compute-cb@c, and write the reg values of these nodes in
hex. The values themselves don't change, so there is no functional change.
Values below 10 are left as they are.

The hex node names need commit 05c781dfb322 ("dt-bindings: misc:
qcom,fastrpc: Allow hex digits in compute-cb node names"), which is in
linux-next, to pass dtbs_check. Backports of patches 1-2 to stable kernels
would need it as well.

[1] https://lore.kernel.org/r/e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com

Shawn Guo (14):
  arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb nodes for cdsp
  arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
  arm64: dts: qcom: eliza: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: hawi: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: kaanapali: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: kodiak: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: lemans: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: maili: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: milos: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: nord: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: sdm660: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: sm8650: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: sm8750: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: monaco: Use hex for fastrpc compute-cb unit
    addresses

 arch/arm64/boot/dts/qcom/eliza.dtsi     | 12 ++---
 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 16 +++----
 arch/arm64/boot/dts/qcom/hawi.dtsi      |  4 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi |  8 ++--
 arch/arm64/boot/dts/qcom/kodiak.dtsi    | 16 +++----
 arch/arm64/boot/dts/qcom/lemans.dtsi    | 16 +++----
 arch/arm64/boot/dts/qcom/maili.dtsi     |  4 +-
 arch/arm64/boot/dts/qcom/milos.dtsi     | 16 +++----
 arch/arm64/boot/dts/qcom/monaco.dtsi    |  4 +-
 arch/arm64/boot/dts/qcom/nord.dtsi      | 64 ++++++++++++-------------
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi  | 29 +++++------
 arch/arm64/boot/dts/qcom/sdm660.dtsi    |  8 ++--
 arch/arm64/boot/dts/qcom/sm8650.dtsi    | 12 ++---
 arch/arm64/boot/dts/qcom/sm8750.dtsi    | 12 ++---
 14 files changed, 108 insertions(+), 113 deletions(-)

-- 
2.43.0

