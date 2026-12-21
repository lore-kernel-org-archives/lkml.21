Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826902;
	b=uaknwkJRqrFxc6vxH+MyNRpZUoGoMeHSKVD1JDY6J27IFaYH2XwJZxwwuIBJmO69ml87
	 yr5iig9+2k3Xm6O5OCBJ4hCGLZs3VpQBCaqFFiLg/6x+soticmf3TT3ex3P/b2zfTAy7S
	 pHkZimrj/wCxV/iBhTSSS5fF1J0seE3NuahhTrejSCSpPnm3CuXD45bfkNF36puogMSds
	 D9vqe4ey8CF+KVS79Z2toG+RZlJfrvd6B12v3MvGKyMkUYM4qBJV1X0I9iVjVvFIihiFJ
	 vHUQqnXjuFNglwiN33e/mWYCNPeBTfKgec9TKm7CHUsXpiBVz/yQsp2VLqkcw9H3dgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
	b=bXhX+h41o7gdEUC2DG5F1Upn/ZxgsMYN8GWNnq6CIdo+FIwdd6kCCluFBnjlL7GQLC40
	 bcvBq62ikekinhQvdVMCRWlUhPsp66qfK8xK6qD0c1AAUayDLB2wgQPphv42uRcsrMs5Z
	 OxzaiNd8FpE4ysZuhBMIyTRQkIl+1YzxDBhZG+xv9UXDsociI+oQzqNg/O5ZCTRYbndYG
	 As/b3r108UmmaxQku3adQJQkmUs8+mE0O9IjGlf/M31oa1dEcUG7L9F0DYSww9K8q65Zm
	 Foso0RrfRoeHq9DRVrWzR4ylcc/IeS8A9/ZdvIjDLV1nDXQkQL7VF5t9Zq2jWFL/IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6106A606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6106A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vD9V1880530
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7
	dyxpFeVw=; b=VkIm0C1xWMSRUwE+qfpKJHD8TJooW4+H8aXS6gVpe4GUNeqKOa0
	7/Kp4dgKu5PJf9YDfTtmklmk6hnZX+GzUArZGsBPkcGrAUbqpNudjEmfcWgNoFEZ
	KbfPgMbLQko/FEflxe7TPzws0aDtV8+HHFFVf1P00EdiCchjieM0SRIozz30tN8J
	RpbjQ36WeOOt4d1jeDQ3dqohe+swComyiT0Ntm0pcylWIIPui5BrUFwMIyPSO7I5
	wx1d8nJQ8HK+zYF/nh5G9EsMU/ivaRpLoj5tPQ/acfMOmYZY672LAHcZM5GdPJo0
	Rmxlz15vkoHq/8xlpIAj7ikOVnI7XN4tMvg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mqn5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4060517eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826899; x=1798431699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=KuKJqk+1kxkSHORxOjfVZILMvAneinXLmJQQHUbHKPlj4BKbObfTkLF2rQ9MbSPk1c
         NyY0pg1tpLQtDqw40uMVPPKCRCdmdhbyb6ZLdufRikmgUDYKKiGGBEoaYBvVMEgdjp0Q
         Mm/3xX3SE6d0eO2E2JwcE/slV9CPdz4aCvJOAk9+WWFFPOX6Ajys3gEBgF3DuBAm4qCh
         0c+YS7XwMgTUYb860d5juepPykaWA53wdfZAFClozr1W6/KjM95cn6Tssx/Fx3B35Zx1
         Ek1vqLOaTUHsLx2DSfn4eaTlwwSV/GeQMgtJnLhUwa68xVmRZjP2xtStmiKYFUx24n3+
         mkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826899; x=1798431699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=Q7nF18sY79r8kWVZBTfqFgR+SFJBuHp8/HOJvZIGbLy3R3qtCOJE7mrNko77LM35eW
         HwLIp8tvftvs+FYYJ/zThblSzZAssdDVF5RSUjFZJGkhPo6VbqY6ea4tjAsDW7m4yigO
         BCfIkpPviYKGsYXbrR8y2I/1sjcmJOUw7WVd+S+3YsLwhTG92WtRn83lMFbHA/XFNgZ/
         4bNhWbljUQDlfPjH5+gpPSM9MY5MteeP7qI7jokL+jnplTMBULJFLwjxtXHpfSSgymNo
         bSnngz086zt9f4qZxZK9Oi4j2aSMmVyFbWufihEfyHHz7FoDwoyUPzzYrmVQ2YhF8Mj1
         h4IA==
X-Forwarded-Encrypted: i=1; AL+hErF0b7QQH7vG1kQkkaprHIErrGXAw5mPJmJQt4+UaiXEp+ysEutK8BAYkG3bmOMiJslSjAEGMxd8RlZAXAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe6fxGAXHeFqXm4yOjB9Yf1lTql45Cs4UZU76O82wmvsqqsHpm
	EmjXKrt1l4z8xIBx1Iil28eqEauYy5UT8YdQZqDCpCZCcKVrQ46iOz5CJZBpkJ60i01Cqe68VVt
	CZWiu1VleBA9d7gXJVmGbizBLGl/WSKgIwvmZCkZYQcc8ATJYlEhdSHshpbKH4XPijbo=
X-Gm-Gg: AZFdTZfuOgqQr06IybF0D+04p2lWqC+k0tIJLLyhwAFtBdneYn4+XBDSjDunmUWeCkQ
	7+v+vrhDPEr8npn1+8zaHwBMOyhCrdQHgIrFMbZ2I2Yr0jpzv3Riu3x0iK8fXxNX7bHdlNZTv9Z
	FSxK+OKf+2BXelYqBmoF6qyhYEh009pjrQ5Q+tb1nG7+6U+IQdGIJBV76O7CDTN9ZN14SZNFtm7
	q02L/gYkUxzbjzDrpolkHq4zgZSb/8yv1v1f4Xqmb1vnHdFoKwTqHWHBXPzuLROSQsTmIjEJi6N
	oTJhsdOBK2h5/zwzPDFiU56SUtmXXf+LddEciYB9uNOh7G6PODif+9BdjFy/IWulyLIyUYavpV6
	sRa/Bar7J9H3kWmN30XPKfwX146PitgazIB3rOBsF0njby3EIHmKzqsMWPYVFCdSfVkC9qRmOvY
	pVDDMB++GzbR6orv3wrrOdufxz88rNhExhDFXhW+R60AU=
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933152eec.31.1797826899072;
        Sun, 20 Dec 2026 20:21:39 -0800 (PST)
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933123eec.31.1797826898626;
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:19 +0800
Message-ID: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX9ch7iweKUm0a
 qnTEWQQ1meAH5OvJm+YsnGw+bltdMNywhlrbClQyeCjeuLsf31usb6F8kqGioVV/thZg7CMbF25
 bD8TMvhOcSa5oC6Jurp52m+WbtSsCmC6qZ1EY5jvggbNkaX08/4NfKTnrdZPROisQU66N2n84jI
 1vq6KPI80fTQ99bmzoivonBDUWXLcQmWU8gZuvgeusY3aHLM8OZQ2IhNpoQm5wro6l7vG2OHIHn
 ljoxvzTGZLCdgZplMIgT3wbi9e99wx/I2tknT+KvA13fO0wsllpyVA3mdqbcgP8v7/wkndgx8OY
 mDx1t9UZ4iHOPKjyDdqeBu+8ViIaVppNTRrL5xfYIM2OhSuF7UlnBZ5XMb2Kwm98nifCwL889k0
 0gIiLe6/JHlzwMoEr189mEVDvL4HwpQKWve5z1LyKANadzT/0IYTsl7MY3wR7Fk6ARDbtp59D1N
 5VI+inMiQPfMqwoQVow==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28a954 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: oWyA-eIlpTwryaLHWlbuq8jLvyn8UelC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX7yW8DlGiwfIW
 IWdBwehVEoaVxWx1AZZsKM616EZbjTnVX0WXExNwM7yWje8JXHiDUUAux7dA9DmzXlOXRuI2VVt
 1oNUgSLGeXBXmHUT7E6QSDqn9u2Tau8=
X-Proofpoint-ORIG-GUID: oWyA-eIlpTwryaLHWlbuq8jLvyn8UelC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 5 files changed, 278 insertions(+)

-- 
2.43.0

