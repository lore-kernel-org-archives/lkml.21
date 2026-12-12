Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650631;
	b=dltafRUP7zMXLx/dApW2Yur5cshcbweIxwo3tvLL70q7dGPVzA0boWKk0Zj6vIY3IcsA
	 HTf4z8clN+BUkZofiboTCf35QIQfv/aMCPblqnSxWNFCzeGhNoIiqY+7Sr7i2zEXsFMJI
	 e2puQUM0xuY2i11FsdlkV5lQD1ifrg+lxWtZb08Jo6fVcVkF3s/uWVQ2wWFJ8I1mifxPL
	 hCJ7ozHhmASO7ZUDtFVA3pKyF2htgHWtY1HSTPa8fjmGpfK1onm3D6TDRhDiMN9YKPgrI
	 NLiOGH9cdydeXXn4YrCwulOJmROPIMs4eTHgA81c2wKIXCQ3FRFgAc3S7KcbJBGmSYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
	b=SQm4oS5NoTl27jWIqF/9DX2neMCie+WnpdDYcDKl22W5nF6g1SU3ODjyrQpVGbkNnVtK
	 VoRaVhp4OZa7N3pRKfnOHbhFyU4Z/6lQ6nFVr8R3Rb55kJmJ+pxQV09c7BUqyij7SVV5N
	 JOz9Im0kkAaYrijWOt02wTuRjVIBSZgzE23S/1V5XplMz6K9iHjtGgyPdgMX3ZHcrsJ4P
	 tgW9+b+z6SUKKChWmEoeyBERHANpd1eYDeZ1HW+8wA66HQ1eHgCUg8x0aJz5JMwI6GNOe
	 FjgNwaIpMvtgVV1LovYExCeYiUvqBhFGa+T7gOoN8V1RwS2DEOe0fs5Mx9Uh9KRmuOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EA6606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arv6P3839905
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=; b=IP4Z3KWMMtd4lIEE
	cwzIFdzPYucJuy+AU5zVPoFguyvbTA+THXofYCfJfkIC6uYg29l3/rHAYV8EYpoG
	KsFxaXlf3no2n/F9uKwBnRMZ3Nl45H+HFP2Gtz4DHCCSolYjTqmcLTYUdrluT0I7
	SiKxdkl3t0WSEB87oJ9IWzkBIuLWrBvyRYMvOSY5VHwwP6JNNUQsNx2WYRddxCeT
	APvaaziZqGskcV9ZtLqj1JJhGIKq4Q3kQbaA6r0f+amGVQ0/vljJ5gwGJVJVgwti
	wQlbOJuj+ep2GywfB1fi8smjEOXficakSeMznNJ+xGWEov1Q+JbQXqz8IPconnn9
	rZuZOw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8jh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:37:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so587391185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650628; cv=none;
        d=google.com; s=arc-20260327;
        b=d1wdJ41z1SkgkCl8QpNaaHos3VDYzAc8qFpI2cL+GL011nw3OxzfNfJtr5QdOlY92E
         Sp9Nr79P3q5h+tgZA0vA5jS5L8HQ/QSToEWM9EWe5ZCjs10TGCsE+HPCNhpH2fm5JYXC
         u1g+4VcAniFPbM2/6rYMwTPs8LyHtI67jnJLLaeSC8TFnYAyftnVjjFQDjG9yGqSRYeQ
         beblXhym/zbArFYGXU+16Zn5GvJCypsbvlnFjqHxLsUGASi4Fs6VhyC8/RDG6ui0AjgV
         sisquB+K9fyQC8cxLigiHi1wYVOFYduBOx+TY7AO8OJdd1aH/OO4r27v0jWExl/y7qqc
         7wQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        fh=q1v6FS/crBiqrMG8fo218aZLPi2beEF03XbaPeTPA/E=;
        b=L3zN822bUlMt3aULeGvjT/Es249GCQvOFTF81XYZ8/0kmw/dEspdmGhR5ne1IBky4D
         6oVeegicICM+lf2OCb1CcYw6+osPAaIO9jQ/wNds2w4deBQQFOkbsQt2gBk3/nm4UZF4
         o+Um138ZCMi/nh6jnKwO4Wqglv5HFxQTtBE4b0+PZmuNFHCz/0pYSeGvceyqi8/hkwTn
         C6q5XjAckxGNGh8lqEodIs08jmkYp2E7z2Ajv6IkFy0/rxrP1urxDz+KVNLPy61zhJHx
         EzpLZKXMISDXKFv9/4UAzmd1WEQQfufjVKlM2rA48YM+XRIv67Nb+FmECu/5D8vRYmNW
         XJYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650628; x=1797255428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=U8Du3lU84zyYP6I1K2ro5mlzHjCoKgob7xlck7Uo09K8RFptgpJrqYT1ZEtC3u7E/3
         aafwPHk/Ng4b59DX4Fi2TECpGE7G8+oQN8cHMnvcAxuceyiwl98Tf+UtD5Y6XBrbP4k8
         ylkBAtDpBupWRgzRcgymg68SM7cyj2UF5R19ePqA2TrU8KgyX4uvxB5FeTqWzAWT9DFX
         G6qfCziqcFWWZeA3p2FaeoQjT1yDAU+7CLColmV42AMTLUrZ8hDlzkAN86ivu2s4mKv5
         I2VuX7N3woNUV1U2UxB7M/ed3OqmIu0EO0cMbnk2WHWK9JA6FQWLd7bwFI3nhVh7OTlM
         mZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650628; x=1797255428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=NxADV5TCMn37EvYeZW1ehdwoEFuo6tkD51VLRqFp9sWBb5uIi01zjz5woPczbNnsu0
         mWKwOusbuJL2jQ/oW14CjvZqwtX8psemvAZKH7SnZxw9ADyEYmpbijV9yNwmBXq/HFuw
         xrsKrIGp8yMkwHwtb3Cwk3iY6s2kkEsPGgg2UI/iZGE6KPCOgnO3w8Jrtt0lwr8P1co7
         KfVSzyOU01eZ1X+ysaQusy8izRfzhziOaFSwGdExj5R48H1mHBcPN9Sn5P4TQSyoIJz/
         Uzkg15CbRS+2M89FdmVIfC73UPTMv+wolHByloQB2vjLfkNY4J8Ye/QSFAXoGIWaeaFb
         ug2w==
X-Forwarded-Encrypted: i=1; AL+hErGlE6C+hkEoylDre0Awg8J8h9cqvbx/TDZr7bdwesxTWnboo+zz20qAGWBSgNTuQsSzwFspjvh13ECVza8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/azkpjiwvDSfKt5z47KFbRAjO+lYRmceEiAP2xk7XRoTdTs+55
	9crmMKzeLaqZyjXJfZkFcWQQf2ZclSdOcXgsNK5CBIYEuTZkmQjyqBiWTKgxF/tamsZXck03GQm
	MllX36s2PS3k2dSVo/gxuGp4TuLAwnVMHYJ7TW+l6eIjqQ26+wHcPJvZn86EJAVc7YhCJkzjC8Q
	Su0ODYaa/mBhyGQgxuCwtR7KifrwHSWoT12IMSbfVJwA==
X-Gm-Gg: AZFdTZckeFrnJZ+NPXUtFNgpKlyU382GqRJxUN5PowtyBLJSxo8EdD5DC6BVFLC5L+q
	dnewbD107OHlr1Ss7BsdeKzl3MZSV6QoTGtYtr5ycRqcLJDR9iX5V0MLwfr2Nv4u3RhL3rhM2kL
	JbRWM9ul2SOtpq1r3C0l+ydw3/Lg63B2oArvcnzRGrK9eBV/DWxByVs33tvzkj8lknk8DIbxAQx
	4aTZV9YDqttliMGn1Apmj61SXr/EuONR/8z67Je9eRk1a2zK1mGkLWxv38dlyKmk0ZSufI7LOJL
	CtkxnuNrb8Q6x97qAb0LnqUMMdqc
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id af79cd13be357-94a82dec972mr1562893185a.42.1796650628342;
        Mon, 07 Dec 2026 05:37:08 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id
 af79cd13be357-94a82dec972mr1562889485a.42.1796650627835; Mon, 07 Dec 2026
 05:37:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:13:00 +0100
X-Gm-Features: Aa3M54pU0cJcXtvTG8ZYqXTNcICAkSIeh2W3zPc_IxpZz_Izjs9y0LfigBb56Lg
Message-ID: <CAFEp6-2UrNHiH-H8X9fF44oAmifpjoKq5GCEKJ+W7c0ZM33nwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX9CyS3iSF5pFR
 BcQK70fQffEeNzky2faJJvC0E1QHIT1eDDg4/iLVEwKUcVuNiJw2aJ8yeVPv4WlBdSw2NjNMNOf
 32FXMqYWe7gBGkNuHniXmYtUwhtFFG2FI9BAde8DyiJWut1rl0mNhWfEPPlioJYR+j5hby7NiKH
 NXawjY8+Ob7s8ic4o5yUJkcpNBy9GG8svvr3dSAVk9TVl+3EFdJxIYm2dLU6muzj50qU/+O+QNH
 mWtHLBOh1SRM/Kf4MsUszukKopH1Pn+A15NFn6W87m/zvSZ5h4OvREhzb5ygiXH95JeI/nnUbBS
 6Ayop0bY6vrHq9/7BNZ35bTSKu5I49GWvG6Ij7Crn3NpaGDwMiKBa3mFWcLRXtb2jXqhz1FEvek
 0sBzplRhYXdM/a/VuQ5T+Er43L/DFwz7M/RPi4gZcSfImnH3DqJFoulDPWVI+LhbMzRwQhLYk3g
 7d+3Ua09wB3me2OueSQ==
X-Proofpoint-ORIG-GUID: gnwgJomSiY9ZNmjIi03zoiBDyWxMRK7y
X-Proofpoint-GUID: gnwgJomSiY9ZNmjIi03zoiBDyWxMRK7y
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16b685 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=YzdV1Kk_kSow_s6W1ZoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXyqsz38YyjYpT
 CDmACmJVBgyK+Z4k+wryKThdgEaML/PIA5+JNIFnqDHHJ+oN9sBnmMSoXhPVPEu2hgrFAuKrcZR
 EzzhLVlocrg548+Hp1wiqbV5oyDOTHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
>
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Do=
cumentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> index 1e8def25ec0e..f43623895dfa 100644
> --- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> +++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> @@ -33,6 +33,7 @@ properties:
>                - qcom,qcs8300-cci
>                - qcom,sa8775p-cci
>                - qcom,sc7280-cci
> +              - qcom,sc8180x-cci
>                - qcom,sc8280xp-cci
>                - qcom,sdm670-cci
>                - qcom,sdm845-cci
> @@ -257,6 +258,7 @@ allOf:
>            contains:
>              enum:
>                - qcom,sa8775p-cci
> +              - qcom,sc8180x-cci
>                - qcom,sm6150-cci
>                - qcom,sm8550-cci
>                - qcom,sm8650-cci
>
> --
> 2.56.1
>
>
