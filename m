Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860170;
	b=a29UAW+7auTa/c7cetpFtMxf60I6yPkagBTiAtrwVvg19ziSe9KBIAbSUfynTKarJn2Y
	 r0VOgVqanitN6suOPUAgaV+4UQNH7ahsWiHVPwpsGfSDG4TTSzWxV03bk3xkhJBMRDV3j
	 tI0GJVwi+lsxLsKRtO5m15XOnHf2XghjaQpOuy7vAcfzhQMT5Ai4cyaQjA4oKMxJLvI/E
	 MImSEMgFi4z6T+9RbPI/bR4V2TggpByhxnKG7sKBZaR8MQWI6ek3+1b9qsGhC3Mz18mzR
	 hW2xkWuZYicCruAYR318BtO37R8zSWg/Qea0iiQjcPhlbrF4h5zt4oBNKCkKDb5qLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
	b=CCaujMfVMU/e+89mGkJgq8Q+OasYOsTNOc8ObfEfbo7kYAG2IFJESKHF9Dt4lmOOmrFq
	 pEDLuYjrsr4aUIc7nsU5pDVgMbKVw6qOdWXcPasoVQXv4nNiY6nhS0Ee9TtsuMkUefgaZ
	 W1/RGix90br0t0rYh8IVCRcHOCIymBz1iDkWTM1B/rbEJgysJu1HYfokk2XTAabuXcX43
	 bTrA6obpVo+CQVvwP9VqRHsRfbqCv1CIi99w8Ux/8pJ2KEP4auDO20zdnJndVwzADEoNM
	 iG8+zdTQHhRhfCLG5xFTlNlNR/N9GhUXy8zDAyL+FDoVjWo470KCJFW5P8p4N1ZtMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN8fEAUZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F567606A693
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F567606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iN8fEAUZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV91x1289378
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=; b=EnF5uIsEJT2ZxBlr
	1P8iQzoCh2NOkv83yT4klnzF3SfN/evXC+9EvDtkBB05aXGlE0N4MgthYn1S2+s+
	Ovu0c5iMnR/k24r3QYIviYgA8fREZ3fcVi+oCq4HO6KO1oBWZJJxlEzY9pp2oPuI
	BWBJS4jcG69PTvjslskCJRaiTuhpqj6Z8JrAtnwmLE73J6hg7pRKfolgTfTWFq/R
	LU744m+AglSHM7HAGQaQ6DslC345sq65YkxQyaEp6RD4iYdJoSXNO86y3bynlD/d
	6WWFb1CsM4EnAj7krvjIiEQuYmcsQKMuPL/9DiabuAyWeSZFYswznjt349JEOfw4
	N3S/sA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8xn4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9833e1390beso94410241.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860163; x=1798464963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=iN8fEAUZE576XWKUkC6dBMKD7I1x05PmzC7+OHFY8N3Ooa+38aFUsdIB3x+lQG0Ylc
         odUZ2CUIkGWSUmTvKv27pgaqJsIsVWWPiCpwuxrJaytMn8ULaNQ3iS+NfNdaD4InRtry
         uukZTeuMQfevOjfYOuiuIyYfaXmgv8o56SccpI3g+H76JPqW54zb4uWnsF4eQ4sQ7/fc
         T9JB+H0Ym8NYBMX8tqNoJHnVTY2W260kE2g83cC1rnOOW6DgEXeLvmsmRRrqlTmmxJUO
         BS0Ojec0hvPX/7Cak/F1dQbweQ0iB+Xc038dBUjoS0lcZFz1nHtooAxByCsnrZvsUoKG
         TgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860163; x=1798464963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=o9J5/8RHHT4F87iakCwsUHBdk6qnwIJQmco5JB0fk44/2wZY0ZJO/tUV/A5ExCOZa8
         OfN5Rtr1qTUedgt2RnL+/Jy2wo/ais4KYJZy25rKSV1TCM6T9BUK6xwPXSJqWJYTIcl5
         FlGd7CDPnD1cMDRqbJI6UpJ9NlDKt4sTCelZJyM7X2Kpml1k2B/XwiY2j04Y/QsATJ9j
         YVEn2mOtB2t4GvZYqiB5t1ONSP/Qi8BvHCctH2COmTMyr+RJ7t2fpT5s/n1cSTrDiHb8
         H4h8z90LH2EQzSOs2vfGqXCIfLasCtrlaEgd7/XSKzQ3OgK7NhstfIj3HEArqDGYzb0q
         MULw==
X-Forwarded-Encrypted: i=1; AL+hErEBQ9yDiv9jSXyhkMQ1zPMDuNFBis4bi61gnLh4fra7t4E0pvvFOEFBEFXEpO5+uFTVefKfVMypWb+5op4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl8Rbi5eicpojkyEhFAKMrPb2pVXXf2UPKHNWuW4Xrg4Oeopel
	7MmguCpgNSSlhJpqv4zuNxNx1PpAgvJWtGRM0LuzMhqTpSJZkW3Vsg8FRqpafTpleO9hE3bf2R0
	h0PS+RLO96FggDAkGetOZb64hw1LjQ4vnGoOYxfmCT2xu1O924oAR/h0SquOeAsS5FX0=
X-Gm-Gg: AZFdTZeErmuOKxvaIMKig4qlAmHz7Bz6SLRxzoEmokX9lYEFBmcSxMOouX2mOYoJv5O
	2LmpBA5n27ZtqtFHk0XmKIc338hZQ8BWk5jtS0TtzwOYbcx1mtPbe35GMy+x+0uIKE/v4zhGgzI
	k0g8wwQl2M/6ThaZb6MZU54fJWPd98RdnxNy4i1r3gNS+OjGPPa1VwC9jJo9M2nYp7n+FdyacQ9
	IDpAG0zJgypYPgq798c+USHp5cBiyfMjHNZC7FpzslOU599xxUdyXl6ORQ+E6GTK1T1mDV7X1cW
	C1HqG4piOBMnwR60XmUjOX6OacgUoMpqC+4nvtFt0Ks79zoj3dtz1/zWBSkdo1jLUYfjO3B4sWo
	mVPYtp5CVxxedLBff8dBMau4nN8wnjL5wX+bAdWEDWhVfosltzC33xcrt0ivwUhOQnnmI9fMvx5
	mcYMBE+g==
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932206e0c.0.1797860162673;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932170e0c.0.1797860162233;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:36:01 -0800 (PST)
Message-ID: <35faf52a-1c51-464f-8f1e-dda3689db0ba@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:59 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX/fOgaeZsirYY
 Dca/UwmyzocLPPvggOHTMOv9BFyfky7f7LKIn2hS7vcfdZRQsf+Sd9cqsEHwD8lc/5wtv4LtIK/
 orDqI3k2OXvZHbuWOCZA0SjS47X5I/0=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b292b43 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=SlmTgtfvocr4oP7HvWAA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: BsfK4zMoBHwwDX0JwxnT1tx6QX7h88GI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX7R9u2RW+K4mH
 Go0MVzqm2985pQ8u3NSW9YiRNyW/OTxHRAkLQ/JeVhW50UJygx/r9k/ZweJWttJUsPGVJWSB5pA
 /2S+InErGxIUB9uh99U1QmNdz3nUauN4BMLlK8LG0VqTh/PwZj8Hfux0DrraHOjPcRJqz5Hk1HT
 0eMnxHpiqVnhb1cELYH46630di59RXOGLW9ofjna6BHJBfR2eBpAgKeiBt0knnuIU4142Vo4TVp
 4OHqNj5RU5sjJO2ThFRQXzeb3F8ruLQ/Aer8JXnY1eSCAHGWvAM2wKabTFS4xENWYMFOcbnX4wf
 R+eGE/fr+E0WY2eQYL4C2gZ89RzZyyWtfj1H5tRL7as9ei4j5QOuoFuufhCJ67lUIt7Cp/wcAte
 8yYyKMG81oSrC7SgF1ccP+0u5Fzz+is1aMXVE2qyqQOMmr76ffEunSPB/jgjhF4YMj74M/vwwkk
 YsbLRyBVv5gKC5qZKlA==
X-Proofpoint-ORIG-GUID: BsfK4zMoBHwwDX0JwxnT1tx6QX7h88GI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza exposes three flat camera connectors, each with a
> dedicated camera reset line.
> 
> Add pinctrl states for the three camera reset GPIOs so camera sensor
> overlays can reference the board-level reset pins.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
