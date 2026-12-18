Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596618;
	b=BnyD1B7/wkVCpw8vYgP8nbQYbMUcl5ApkBXEzb0Nb2IgwJap0GpO+mKwV/BWVHJ9AXF0
	 o7MMlT34IJPj7hY/WImA4BtuIEl7O3yj9uYESMFqlwWynUc2cLfYhjXkjHUFskaZXAVrI
	 qQ6tjM23jDCZCYgxv92c8WQq/vExjVNE5fd4kNBvOmrbmjcUYcCGP64zXhWFLt95edgfs
	 pIAzOoNnVIGR6lGbexMezykDMXcfBhUhmdXsbaZQBEreGXG5o5Cav4r0NpEehC5bObBGt
	 C6nM3/sEqh1COeUIHP0ff0I7LmEzEEbUQlfpUliK1Eyq13kvr/W3WoWF2TunLa8AM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
	b=AC+MwZzHURzwvT7ZJXG/D9PJGZwQPC+vqDOVLnPgGyHtZDZV/Vy2v3D9p7bPta6rwGqn
	 LPpMqk1hEti1xErTwPpM93ztsVpG+Bd7oyjBeLdrpPBro9gDTmMsqbECQWNM9WsxkFhoZ
	 UkFbm0GzTlcMA4S4yyfmzk/ZGrxHqiMwmH7OmC2ZkoK4yeUjsPCcNetiPeuMnsXMGo31/
	 InrmJEuSrvqaAKM+7k8IZLbnZe/H1p5R5JkTMyrHmaIhvS9iYM40bwc4K2sfpUFbVYW6l
	 PMFnMiALhV6Jl189UKsH4rh2R1z+YBqbQ6LkmKQ4lR3muFOoiF1Cv2/NfSBM3MSeVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEBC606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEBC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfddZ471304
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=; b=CS6tn1nuLrYoeyyk
	oVpnduEHt9PLLimlBYmOgo39MxY8OJ0Z1YyjqzYbS16cAwK2UuwIWhkAUjX6ysmQ
	U6YbzPFz+jxyoxkSqS2BaAROtgZH5zMa8FPcWC8IYg9njYM50M/a+hEeVSJLXNep
	uXtzQakhaWLDKuaiA2GIVcqvfdgNATPlzlRfn4LjmbM4dmeeviDIiYQNYSB48CIr
	CA+Ez8GswQQEgVqck6DjNmcWWF01NrKIeLqbHYZNzEWcOd8AH7dmFdCyomB9zbXH
	VfcZ1wcJzS4a65pebxj4vTiozvgbQhSkKj2euoamY0NDtLUKLyx2AWmIJYQgJffr
	kVE2Eg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9x8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f587d5a2so2765356d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596616; x=1798201416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=KRyUwuwTd1KsI9PIlpC9EusEC7b6blEjhAL392jr3zHVUZrh0he4lBH2Xv18Yj59aG
         6HPdwndgBa5PWwwYUYuzsocgQ5pnBaoaldKiNnG9oe6Onj9nicosu7XOThVlkIugv9Tk
         fr5qAjy/B4se4nHetzHIYclys5sa6V0tm7N/eGqBO/8g9II2DU8P2MhydwWD2K83/oqQ
         7SgsCxhkYgnpawcnuB3i/oW+NlCsnKfUMgL3W3a87HEOoQA3yrj/2ZaWDiC2uRUC0dQ9
         a4/6zM9pX+wtMSWe/2iXqaElK8sy5RJaBxj3rF9SlrBRVO3mhQogm9FU8kL+hlgwuxmw
         ApMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596616; x=1798201416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=Pu7BrMo000ob2+bct3TIB8Yg2pdk9akJtVHvJ+Up4leJJaR1EA/lpA4W3CO2Cqoeyu
         2bmKN36+i362MZTVh5byRhasIDiDmZIZ3DW+TxzDbUpULb59a/Zxn5X9UNUD/aCyEqRT
         8ZL8LgNechoMCdUuNgUAF81Sy6ADTMjAJlo3Ng74F0Gf9SOJKM20N/YkCwmihxQoGoJZ
         RY68agx4S5buf2CmqZNXeiLTQ/mJFkXWjwVoE5261zl6NZ0EYQX+tKyngvPJqgzvGgnr
         dw++gpSwZejXrZeJHyPDGHA0LMP+gfFlwfER8DARpbQFHR0nE3QecUJoICFMgEzOgn5S
         dUuw==
X-Forwarded-Encrypted: i=1; AL+hErHdLOsqvwUyo9EsguHk41olutfDd5Qmd42w0Y2ejCQwCDttssZ70R6tM2T+Fc6kUBAZRjRzl1RjZCzCQVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHufhCPxtTsd7H8t0s9chXWomHgueIh4HIX7nb8gitQ/xO/P2lS
	k4q5M4Q4svYIIIvullVmQ4tsf/NTk/qlcCKrisAzFmviXyOwPzrY94Uz5FrybQYfXOFEamrr5zF
	ry4JmhxTRUv2oSy6zO81TSq/fMVX9lWOkIOasTapCm/Ksteimnhk52+6HXOWmLi4q2Qk=
X-Gm-Gg: AZFdTZcbgm6fnSqHjuSjL9Mxhh+CW0uk2M0ZUtr10rS69kTVM+VVkuTPxPNquDSM+R3
	afWHS3ePcdM9uMeBKqD9PVAd77A5cXNBTjKkG5Um4rGuwsO5uPwGXOc8E/cdd13zQL0chE7Tahj
	dck8Qj/X0ZbR9Cf13f+pPooK0Y225e1oD/akl0041CKuTMyHJWVN5i31W+CjCb290ucDTdRivx3
	f9UGsY3gLDB3XNAkc0qzyQXconxnwQXziVwtAPLQK4C2CB/qhT+M4651BlmuRA0DsNcbP+S7Vx0
	I154IIg6TfW89wkk49JneqiLB4atr0avMYHew8PGMeTpGPxxz5eVODArZy+/UJ+qP5UAnOVS7cA
	U07X/VW4Z93CJ4boU1A2UkueG2skg02q/C7DdBk3vakEayhq3jLKU98YpN7h/Tj5cOi0056oxtL
	MHhkgW5Q==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858638885a.2.1797596616547;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858633585a.2.1797596616044;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm257995866b.26.2026.12.18.04.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:35 -0800 (PST)
Message-ID: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:32 +0100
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXwILl8bBb/Qoe
 0QnRFpuFY1VlcwYoh6rD1HTivfyu6zZWyRlWzihthcbwbwXjZ6XDvdAZOZDRxqGw8Po+5Onz1nZ
 vdstZkeuPbybmc8r8crwPLhvneC1qS4=
X-Proofpoint-GUID: ZQkdvqGkFePQqJqy0O34wBc85S3fM-8C
X-Proofpoint-ORIG-GUID: ZQkdvqGkFePQqJqy0O34wBc85S3fM-8C
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2525c9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=S8kDzppMmWJMqCPq1XIA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX55U4ogzqz+qJ
 ziuX77bF8djOhWdTJKctgfdefQ4DiiQx068K1GgVOemuqcJN37CCEXUmRCzCi3yyt3ZUHy0567C
 KsHXhNnwLp+crZhRZApVJXDUTnQ9GS83huvik6PXt1kQmKzqMSp9IEn9EeL+Oqf0flyernqppIX
 9vWjKlqW14iSUift2RPrFksCrjQ6UaRlqp3ODZ+It3wUDshtR70MKImAh7o/e/8HBWfRZ4GbeQJ
 InPY81KrXMEgOtMWc4HDvB//m63ycgZX5xy3Yb/1FTfhyN2R9q4ke41bKanYXvCN6mtBhmXPSaz
 qJi419I02g3waoFHPGh2CzlWLQHNpmhJKJutcZYJ4cHJXtVKsr47lI96cG0N2ukQha/wLYOXQLO
 udrNV+kYfyuxo2YIZXo5t/JLQGghBZTjQQYc5jvllTWy1ORxa1qG1caNkgSGvNyRizvRWegfQ3k
 4sn1kNdft2mEfQIBbjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/6/26 2:55 PM, Loic Poulain wrote:
> From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> 
> Add the Offline Processing Engine (OPE) device tree node for Shikra.
> The node describes the six register regions (cdm, top, qos, pipeline,
> bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
> and OPP table.

[...]


> +			iommus = <&apps_smmu 0x600 0x0>,

This is the CDM stream

> +				 <&apps_smmu 0x620 0x0>,

This one is for OPE reads

> +				 <&apps_smmu 0x640 0x0>;

And this one is for OPE writes

And downstream limits the IOVA for OPE, TFE and CDM to

base=0x7400000 sz=0xd8c00000

do we need some sort of a limitation mechanism like iris is
now fighting for?

Konrad
