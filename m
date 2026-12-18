Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564295;
	b=yzN7WP04a3KU/fwdah+/QZ9rpzUwIphF6C0DexG8mURaY7FEkcjKzs/U7znlwlDBUtzv
	 3nJWCcI6snOAXW+6JZlYIvruz31zqpkM8UjQCdnadA2R7kLXpdo1OC3thag7p61HY24N4
	 kyvwhF+H28nTY3M1YxVe/KcSzlQiGrQSqw6clbYXS/vZA25EKegKAzZ2F4OZtnoZMkLY/
	 xxyeoPiJmSBEJNT5nc87ZNtyGkJ3kcIru9YF86IUXMA3Xlw86XjtHf1Xhoo3VEajbqAVP
	 +n3HFWrXhRTGm4JT3Yv2xPwyJYZkB42aawPVP6wfG6aDUJdknoXWgYTfftgPdU3BNiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
	b=EonTi2aM3WwCvb51x5wrN4B7Rhd5zov7kMZiXMY9+/lJN06nccTNMgjv5hKu241V/Jnn
	 O+XqQ1Q7TsMvErwTafXkBD5uHPshLkVnC013QGS1DHZd991OaWVKh6znoGDlY+9J8gGXF
	 kSSn9TFOIiFBzIHiWc8J1tLD107rmrAJ3D2/YlBndQSYaFJh7Yvjw9cfae9JUzdVBLC/4
	 EyavUfNvQjJ2oMpX4HahEMCdNVAks2L/jOHY82YtxWdgdGWJDACBBVqRG9BK/5p38NLlf
	 4PcEGn7twZ9+ksRH49EQ2r/3TAmPAi/uudgHfJB+HBp2A/OEepLsaDDBts6fO4nuX8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkrQ59AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBTfe2HO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5D1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkrQ59AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBTfe2HO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtsXf1821390
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:24:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=; b=FkrQ59AVmWCqCnDi
	6UYvQQeMMwC8vXwPipoAoDnqNX1t1dE7l+4oZEwfLSaqjHROC/7IGUqlkhU2Iru3
	hEx52CN2TGmzB3SdX/dFJsfTIQTRqWWDpmLnYMy+sF8MRXlgwZSTi/DTg+cHzdNv
	5ViRKzdeI+RhRQdp8iRqKbD5wCmXIdJtCe8Mf2g/wfeuo57yWB5OWdGLk4Qo9hvl
	+oNAe0+0ZWEKD7LCNfK/e5YpvcvwAxM+Boqgf0cYqoyW1WJXHOj1dEd67/r52gjo
	uN9D6soV+gZBwUH4cS9rCZ2oMYuXuEekc+SfldaoeE/1/qDFg4fggLNXM2M79gSj
	cesxgw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3tft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:24:53 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7c5c67171so23079437b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564293; cv=none;
        d=google.com; s=arc-20260327;
        b=A0a+q5mUN9U+JiNCTzrsT+qPBTBz/FceaQMSCSBoBjjZCZ9visDGIz64Ah7lp0Vfu+
         Z9IE9p0SBKlqJWDFCkbaOeA1tPOYEDPamGCcwD4xxuLYgCNQHXCrg3XCOB998fuZhSNT
         1Tmww2QQ0g8EQY4wGuxclbtm8TqaEsuaHmvtq8xC+aTr5FL/c2Sn7pvhBBgu/5FiNfhh
         ML6tsEi0qNVa0v7O41KPTpE7bTiaJVq9i+5Pdaxso+i/z/cavHdQ3W+n0uCYTN8pEOua
         NaHLwiJNppK5T5jhJpis84fbWgaC59YFUMuuPtF0kWMXUlkrrYDH6Q7RmgXjBSAp7Caj
         l+Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        fh=kBS1IjOZ9t0bsoAksYhxL26qTqvgwJryQ4u5rqV4Pbo=;
        b=hfxfMGiNykUHZQrU53eaqMXjO4iY0JtMVfn4q0so8Cmti7LDfCSbg43HoKJ/aD8J5k
         ekzOdgrqKsD6TPZETkvXVN0/m/LyuXl9jI7ZbEF+TfPcAWQKfyD4g3W6aSzjzrHyh6Wh
         7wmUi68lcQz3q2OLB9H7vUaHF06ZhoyuoYhbQz2AmL8X/51YV9BSmRjWGx9xw1HzYYwl
         +DqGR1KaLOJckqDbWFUBR/q+npuEWLxu2RhvFdhFzsT7MglNIObLGGXAqj1p5WK9SQe+
         Qhl8zyOHhg6i7DUmJMJcucTSWzMBZqHyUwT/YyOIvyb4g/3iLB3cCEfvt+CODa2KLvuB
         LOCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564293; x=1798169093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        b=UBTfe2HO7fkwnSoPdv1f1NOxfdC+h/cbClTeCAcpE0iqgioqXoqxbBi96HoMPccpQF
         pt6ZA1PD3wqbP+fuxKtGZfkuj2ovjdzMjoULA4VXEspJFqH43ghyLaPp+EEnt0WhpVd4
         GSHHVJYWSOBPyBYwv8WPQK9Xs3nuoVw4Z2Mly0smtecy1ox9JS6OYj1z8ujAXs9CL5XM
         KjkSOnYMw8mQZrwdjDCeiwjU3Ya9P1H4hPF2kSgJrLD9rpLAXq2JBnw4Pt3AEiZtCujh
         pmZ4auyhn7NE/8H+6819faZ9XCPFphbtbj4hMBU+izbL2bHJmHZ5bB6Y01ahmXzcOZPI
         uJ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564293; x=1798169093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULb22dWGj2M6dohU2Ac+wy1fVpfPg8d0oappKZ7Z/4s=;
        b=zbOFYYZLIWPMssIiOmDEjZUO7Yb8A3otN68KqNfCQ/K97+9nBy1//YGN6jYyI1DAEB
         PA5ebJbCBDvs3stYdpvxdNMKPE0kJWXHMOkhRHi35zpaS+GUHppmkTxIAQQzxp24w4F0
         GRTOS8B6s4fSMAXq0fuyYSro5VxC0GacBx0Jm3kQcKn1bGwdrg1qZnXwlMKXaW4kSS6J
         9yNERnSCsavrKxf95ntjjFaDyWXohlTZ66J8px3z8Tx0L/udi7CnnU/vmdIE41GBcB3V
         MVur0m5mbEQY7fesS35sDHHljlSYKRu/Q19IWutTCntL2VM5Md5F4VXvxB5LYGwSeB/m
         oUoA==
X-Forwarded-Encrypted: i=1; AL+hErE1QAlEGOMx2pBFl/zYrUgTZApu/lkjGSb9oDpKSX/HBiq0EcFMUE4tOvmFHlKzr01LcLbihLEoS3k0gHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9QGd9ZKolz1DyZkR1IYPc1jawzerZa6GHD0SC2qy85j0ms5Cf
	BsLjcbaBSBubV45E0TAS4MWIuUuXsWg+fSYstGDCsM2A/oweybEGmUNDQwIlRpf/j0DFPV536+X
	PxjzyTZufX5a/aNRZXdT6Vj9ewgp1GFLPd0Kr3x8ziHbc03R2od/0iLteLViqKbv9SBmCxoq0tv
	VK8S3ExaAmKcJM/7zlYoihv42HV4tS3+Q1udN1rUMisA==
X-Gm-Gg: AZFdTZdcoYiJGYKJvQsGIWFyPydHLZQIFY2ezjtQASzxM5TP39kPhmFk/jwajPF49t7
	oCWs3u2ySglpmFcrJw8G7UUpx0FkQWJNrAKpdvuZYY0Rbq4boDx52eCFrMSaI32Br0ZyC5kwDbx
	PBlDWVfa6RKJg0DISw6tLhis2Z4AOZV6JHbUXqCIChlqdHLdqJLBYv7m5gRX9f+mld7V+K
X-Received: by 2002:a05:690c:e295:20b0:8b3:2eb4:1429 with SMTP id 00721157ae682-8b7d8a419c8mr12944517b3.65.1797564293533;
        Thu, 17 Dec 2026 19:24:53 -0800 (PST)
X-Received: by 2002:a05:690c:e295:20b0:8b3:2eb4:1429 with SMTP id
 00721157ae682-8b7d8a419c8mr12944427b3.65.1797564292895; Thu, 17 Dec 2026
 19:24:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
 <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
 <179751037721.2824968.14348740136148532525.robh@kernel.org>
In-Reply-To: <179751037721.2824968.14348740136148532525.robh@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:24:40 +0800
X-Gm-Features: Aa3M54pSAEMWn94T0iQXfUNU3q9We_P5kXU-zPkhSQH9lTTgcfBUR8rmEumTXD8
Message-ID: <CAPTcHHTp1Ef+FeD5xQcAUpR3ua+vAjPN6os_Bg-90xZa_B6ysw@mail.gmail.com>
Subject: Re: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        Srinivas Kandagatla <srini@kernel.org>, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: OeZApMD4GaRo-U4dz-u9A4fbqJEDWFFE
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24a786 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=WDKAYucIsvLUd7uitsUA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: OeZApMD4GaRo-U4dz-u9A4fbqJEDWFFE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX1zfA+MYLQ8hs
 K5A6cMfs6LeXRBW7DyMBIwBnWCX5XanDklzKdoytckyfHBGLL7/6ekBIMZ9jdaNXnbuMhPaMDO/
 KMvMz80ivMIMQDw/Xa7/CXoQstYEFXhRqMNN2uqhvnxKgpmIPVuoooViJLg9Yemrh2iw00rGAha
 j9M6175SRtBeEuHx11xzmpaxvPOrcqUy8pdv+Y+NsYnnlAbwHUTPHo5Gh26M0hZXc4h1Wyqg9Ax
 1p6cO8rieAa8XI+c2cVhUipECDOOpOePjvTyW8XCZaBT+2DTtNXLFDqUrfDlwL/g5bHJJ+i48m/
 dAGr6Rsiqy3m9/ZHRJX9RuiM9oEf0pVSbya7+HgUah3DPn2COPbtDEaDsr536eHneqAtFg9znVI
 5ambbxCr9SIu5hCUiRnmYFbVbADvjwebnzU7R2n/LvPDakUI5gvNgUmtU56w30pAbQDkNK/A3y2
 kCL3JUeJttF5SybE11g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX5rtcodPKSGJF
 gceQ8UVJ3X02o7VJFZbXIlrgQGyPrbLVXRpK0/2fqzJfGaXx/clGfjpMGEOcw++cRh8C/d7cb7S
 XIwbjX28lm9STj2gbkNcZ7HNz3jt+lc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On Thu, Dec 17, 2026 at 8:29=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Thu, 17 Dec 2026 16:27:20 +0800, Hongmei Xu wrote:
> > Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
> > driver. The layout handles cells whose physical bytes in QFPROM may not
> > be contiguous. Each cell node specifies the physical span via reg and
> > must carry qcom,byte-mask to select which bytes within that span
> > contribute to the 6-byte output address; selected bytes are compacted
> > in ascending bit-index order. The bits property is incompatible with
> > qcom,byte-mask and must not be set on layout cells.
> >
> > Plain fixed cells that do not require byte-selection should be placed
> > directly under the NVMEM device node alongside the nvmem-layout node;
> > the NVMEM core handles them independently.
> >
> > Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> > the layout and its compatible is referenced in the binding example.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
> >  .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 137 +++++++++++++=
++++++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
> >  3 files changed, 139 insertions(+)
> >
>
> My bot found errors running 'make dt_binding_check' on your patch:
>
> yamllint warnings/errors:
>
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.=
dtb: efuse@784000 (qcom,qfprom): compatible: ["qcom,qfprom"] has less than =
2 items
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.example.=
dtb: efuse@784000 (qcom,qfprom): compatible:0: "qcom,qfprom" is not one of =
"qcom,apq8064-qfprom", "qcom,apq8084-qfprom" or 47 other candidates
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
>
> doc reference errors (make refcheckdocs):
>
> See https://patchwork.kernel.org/project/devicetree/patch/20261217-nvmem-=
byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com
>
> The base for the series is generally the latest rc1. A different dependen=
cy
> should be noted in *this* patch.
>
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
>
> pip3 install dtschema --upgrade
>
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your sch=
ema.
>

Unfortuanately my local dt_binding_check didin't find out this issue,
it passed cleanly:
make -C /local/mnt/workspace/hongmeix/nord-next/net-next
dt_binding_check
DT_SCHEMA_FILES=3DDocumentation/devicetree/bindings/nvmem/layouts/qcom,eui-=
48-addr.yaml
make: Entering directory '/local/mnt/workspace/hongmeix/nord-next/net-next'
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   ./Documentation/devicetree/bindings
  LINT    ./Documentation/devicetree/bindings
  STYLE   ./Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
example.dts
  DTC [C] Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.=
example.dtb
make: Leaving directory '/local/mnt/workspace/hongmeix/nord-next/net-next'
hongmeix@alfred-sh01-lnx:/local/mnt/workspace/hongmeix/nord-next/net-next$

But I have noticed this already, will refine it and re-send.

Best Regards,
Hongmei Xu
