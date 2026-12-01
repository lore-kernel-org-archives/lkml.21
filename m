Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119555;
	b=rgk3qnmuUUIlFDiccw67qtIdR+PE0OppO+EpZptqts4FxiYyzwLOwyv4qX/CDKa3G5jf
	 yZU7MIsk3UT/EtZ1HuNxnTGsUeS18r0Vog8RYmtAzgI1TKuCBdXRFF0sVh2J9EfxiTYxY
	 ntyXT1d/Ld/+UVhbMrCLznDHzwFkmuWSW9FLzAUIptLL0XlnmnJvlV2QUX491AFOCK2wC
	 VxVnMdyJ0TCT1VG6ioA4H34e2wg7xiZe0pBiLuncXH/nVuCX7PwuIpE+2l5BRBUf8Bk4q
	 fWOeh/R0+w3ggHh+QWEpJBaKeB8wi3ZHLuhruDnyLiRnhERzgl6H+iSlSOYn4+rw8Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
	b=cLaRT6eqQzWSnwBk/jfJnT/QXF9v5obiKMN4ph5m3ckfZO+Z+rqwTF22aIlFF1+yns3r
	 VxkRyoIp0+gU6A0Nh2ifoZnL8fwgdlV9Np0zx2yQE+wQtd/25pM6n6e5QmdZYBqVtk9y9
	 BkZYxg3KrOrjWmgETqtYdcL07tb3N8x5f4I1u5Cq2DegSjCFUFx5XI5cmWcn74K4SDP9z
	 V/rTygt1pQ6fX8mmkAVsun7+h3TB5o30lc/jtze2obIOprK2aEA4c2C76joZQ9Xpr/I+P
	 32lXCWIphYQk3wprgsiG6UHLavhnY21tcy/Kolpy2+RrBNyRkMxe/FSrELt1pVPvnpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0CA606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LRKK3573230
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=; b=ae74F0IU0GMJsShd
	Td/RcFX49WcSvOD2UKlWk82xO28G8ogWu/s4zA99tWy/K59YlO+V2yCgHj4RiK+u
	zgleeh7nVyox4SjjQRmv/nJ5uwFR+EPSslsDNiHjeezH99i/uFeugjRDXBEg3N5/
	FDZuK5CBEN4lnk4PZjF3aUgsnLBFRJ82Eikx+mQPP0cC/+4tbHLlJNk3qKOucExc
	f5iCN5334Su7JEtGGp/gpJy6v1uZhCB1bYaefWogroFVNeZ4NYhvL+iy+Ezj5doX
	r8PGnruSNuWd0+IItVyTxujM+LIaYd8AaPCAV/BsCmQ/18VjvX7L7OxzXECJWaX7
	np7Lyw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0fyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:05:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so8282347a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119553; cv=none;
        d=google.com; s=arc-20260327;
        b=Lv62R2LeVTZaN8c1vETPlnAO7iJwH2N/xhX8GcEOWdFyUIUbCpv2sjlsJm7j8p/EhP
         dpgzRMnJcjkJucYB0ivrE1+1wnFgGCEDYKuF5XptyKnCxx4AFUwav1VvQ39BcXUlBDc+
         I1Au71xzDpphVtS70Ei/mzeE8M1wyc5uZStqC5pGUxl6xxGUQzj9F5nlHi9iDlgUY3b8
         L14Rz0tabB29V8e3FpzCKhyAIf6cbp5nXFwa+t/o0tCyZblglvxMMTY1p7K1vr+u1NI2
         Gg7z2vX3UZLhh6qOtFTLag56eGWjKE6SaSIPaS8reSt6ITPaygus26LC34CKhaHBqA+a
         ynfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        fh=AHTVFvfBhCs0K21TXkwXX1TUSsOGrqPMsHcYfVm/ps0=;
        b=s5w2/AiDqJApdzvJCGR+ZmqYbJYBukqLk8puloqW68OGpC0pKerREAgHcfKfeS7KEC
         /pf16aK1KBTc0Iile3n2WVdg7wCzveh0+O62AC0VkX5Dow0bE8+1p6Cv5LZnr/rCXXgG
         yu/IFdjS/ZdSLb/sI5F0oAmfrCrt2iBnZH+JP5onDXFZeHB8egEFnjOIBGqnEkMcv9W+
         zhEcG3N45O8lGTkCt7gmn4N1tSKOnpQ4PrtQ9Ud4e3V4npy0rgFSpFQ3+VwUafwGkgbN
         BSQabberhrPxz4tWzTh8CKARaZPvYqrGeQogk/Qs41y1z5RSkcoS6pqURwMSaC86HQli
         u0NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119553; x=1796724353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=XN+sUYJullcrBsKZZWRQk6NN5xVKKIqcOd/ZLoRFYGjBrt8b1DQ2ORJ4NBKpvKhgio
         YN33GJQjnxF12VXphpslR8oNIqDvW98K+rdm7KAYjuwGk9T9EEipASaK8uUUFr4ErD5t
         E7W/V2uawOXIWGhOS586QO8AM4jtlFknPiTK9/Wn/Yb6yVmWEHeMhDx/xwhb6bkZcNa+
         1+HiLTbXpep/TWdP1iP4d8lutyhlj43CTSW6GfgEgDpuQt7EOHMmX1NxaIv+Vrbg7VU0
         g4gnwDSgabHmrxmst9S3cwTSTwLABNdpM9DeP3IP/7rhwQ0aYsiF4Wlb+Q4MI1rESXoV
         7tWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119553; x=1796724353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=IRAQa2DFvnDkFA7u0Imj83e4/0JKCVqmqxa7fsC6HqX0X04Pnt7W5sjHR2DhylQzdW
         1QO2cmxi+b8yVVAezOhFuKFcPBUtU/duGdEbKcHT1MeY8C7uwhOsppfE+lOdsVvfCjLe
         WAqYSMlEC7AXFvrA3fQ4uk3gDEx+h1oSLJOQStsOfEmtuBU8xdmnxeuubxzdoTlPwByw
         vLB0Lp9JcQ8cCXMeZSosv4Kfd/daCcjJQgt0SSVk8KHQtNC+d36AHCXH4IIiYzoymuPo
         mwgLM6GZ2ajTnb5kNKpSkCaA/rNpiAbv6NpxCShhRnyzm7M5C6Q0zn67QK3WlIVoYX7T
         BSwA==
X-Forwarded-Encrypted: i=1; AL+hErFKJ/ykTXjWPD8ZB2ToEdVBO+m8mYpUnNwXuySvw6qjjB6X8i2LHrw2+PSYXc3JKZEpZJFiOucVq6YTlm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JX4maFPE/WZakyfQv2NE+gNPuJr66i+WbAeGCatvtFy020cB1
	eH9JZpF0IlQgOwyCFLRkXqIml02TjaO3ZUycfHil3CyCWRzTcjGSARZMAtFdBFBfNQWV2/AzbyS
	5z7nLUoXVMqGRJfaHmyGADB5jn09E7PV89z6qggdcUYfUshA58Bc5YYaMtbsr14ghj7UhMmtZ4L
	e8JWKWwtRmEwDe//epv/wUNC4lZ1Xx7pQre5j8MmReqw==
X-Gm-Gg: AZFdTZcBlkXtQ0LnsgBnLtfM/4fVzSE2gm+KuQkzy1dZ6jTk5jWFhru5vEn3JTDqH9n
	afQlMdTU4OW6y+iI5tiW+7n6FyE9Y3XX7FiIfmn8HnfaRI+WKMCu/OalQfLIfiL0zUs4wm5jLYN
	tSve4aMNrz3FQ8xwF28RxsBZofFcD3iEt3jQxNMMkYF4g79vQBBFMKL89FkQ==
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b41c8e0c68mr25156813a91.7.1796119552956;
        Tue, 01 Dec 2026 02:05:52 -0800 (PST)
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b41c8e0c68mr25156795a91.7.1796119552468; Tue, 01 Dec 2026
 02:05:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
In-Reply-To: <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:05:40 +0100
X-Gm-Features: Aa3M54ouNjmFGwqbr-il9mQFyUpzEfm7rSpJHoAxgr5h3UgKvyXdEYu8F5MvuDg
Message-ID: <CAPx+jO-=eRP0EpVMSEoNchh6mTOXSb+jdAN4Obm2cmDO_VAQ=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: power: st: add STM32MP PM domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: AQY4UXzPo_VJh0WhTzwRqcG2MgSlwB6w
X-Proofpoint-GUID: AQY4UXzPo_VJh0WhTzwRqcG2MgSlwB6w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX/WgW6Ejmc41J
 fLFeheY/JeVh22sD98En0dc+b0V3QD8lAIjGNU5nwjKzr1kIDQ0tgtEZ/3dySJfQaCu0lV813x5
 2rzW8Dqkh1eef/DAerhwCPb7XhadHAUwPR54ESmhMboLFn+jfXpBEyZQJplHzsZKHwJ73nKgthu
 929uWgpwZPfccz+IdE/5s51YssVN0WlheW9yUApIx30j7D91Z1uyEKCkyax53R34Oo+Nl5xJLrU
 mtIOaI5INwX0xaPZ0W+3eLQK2E6hXPQ75sXA/MXQ9epA0S5ZydcN2dMCAOf3WRhH1sMT08/iR3g
 vPGIQvEgA9ySySMwqJYq6H/RIGySuWlZr4kF1Zq90ClQ1yoObFZBwgtKNWuJdgjY4bypCs07weM
 bywc1ZB0vkckFsteyFtfOafwElteS1Ud1Mg8X5r2x7reMMidwA6dCnkNJ3LqL1ToPJINMS2vJ1C
 jjmAD0sHgPnCWwPW5Wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXzFn53ylKJIlv
 j1PJiqXb5bTDvrmf0RNfXEGdGxqcDByO+QT0zspkubuLOOOanOOgrR94LL46r+JMyvkdbVRb7r5
 cTXfqtVRMnGySmvHV+S5N+VgDbl4y7I=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e9c01 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8 a=8b9GpE9nAAAA:8
 a=AigpRn4E1MYvACxCfkoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Document the STM32MP D1 functional-dependency power domain.
>
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
>
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

For the record, this looks good to me. Let's see what the DT maintainers th=
ink.

Kind regards
Uffe

> ---
>
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
>
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm=
-domain.yaml
>
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain=
.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines th=
e
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD=
_CPU.
> +  the devices in this domain are functional and clocked by RCC only when=
 the
> +  cluster domain is active, not in Idle state. The devices in this domai=
n are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power mode=
s.
> +
> +  This power domain node represents this dependency (see PWR table
> +  "Functionalities depending on system operating mode").
> +
> +properties:
> +  compatible:
> +    const: st,stm32mp-pm-domain
> +
> +  '#power-domain-cells':
> +    const: 0
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - '#power-domain-cells'
> +  - power-domains
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    power-controller {
> +      compatible =3D "st,stm32mp-pm-domain";
> +      #power-domain-cells =3D <0>;
> +      power-domains =3D <&cluster_pd>;
> +    };
> --
> 2.43.0
>
