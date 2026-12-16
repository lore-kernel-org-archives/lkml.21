Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436361;
	b=A9A6rtnlJ0tdttVYCxikJxUeHu7GTv3aljrOtizr+OH2l6rD3dlKBnct4HyfIv5YHKr3
	 T9mTMXV47m3QZ392wcvKQXJNyvB53QM5BXDHicKbKTqOD5X8oKki8sIWX1KEJXn7e9ekd
	 GwuTYVBbycYHa73zqqy7rr8FRnVMeEpdw6tvtUpNJJLsH99K639oxCikeih/2WaerPBpZ
	 t7gb3BRyWx8eEAoyS6p3T6VCgVgHGtcn3YPZSQqHEjkNi48N0uFx8PH0mOdyZSkbGDnuZ
	 75HI+AA2yrxAMHylI7i7pXti9ZXHwvA30UlfA8gRE/nUOIzc8KCQKEAZGrBh693Wx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
	b=q38/3TFtXxtf/RGd6bwn9wkbzmFpwl1TIgj0QTXK2+ktdkxRm0uDLFjtj+TF8DGlWi1l
	 4qxu4W2+wOPCzynLJtgMVxksJAFjCC5cjvt62jr2Uzjn4kmjpqSUAI8M9d1Lo5JoFM9eX
	 VYX6rzUrPJuPgkWmXXg/zHL3Sqph6P+iW7YJd/gS8uKUWCn1sC2d1B5jHm1DgHhuQ+5s/
	 dSqgNAVn6Ogcuh0Q5g9cDF8UyoFQmxpWwOFk8NxAK9ATQkI+0GlSUpXs6Ts+sV149FN8l
	 Dvik7T3jxa653WRSdss2fnFvzUrofQcI8maGhzZVGlPcfVRoUCK9c3VCG60Z50egpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oodofFAe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK6L5KH5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF8F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oodofFAe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BK6L5KH5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpqFU1467636
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:52:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=; b=oodofFAeoCIKZrGy
	O1rJ8TtpTDNVoAlFMct49nyFUnHD/h6M5Az2cSOcvPzkMipl/kfd5DVtM3Fa+4dr
	ZGkTHNAJKFEZWHTNFlr2B7ONdOh/LjfVSHkAsOIpkCGg5Q3BNs7S4SHvXQA1osQ+
	DyebsXhJgqCvEja5HpAoy8KaPVEHHn+JAxATbNkCh3W6IXpRMObsjt21+IWEzM87
	wTx3agbeJGn1rv/XQKFGY9jTYWMm/CMwrFtkKCIJ86RvM9tMxPtjk7FF48S5v+xn
	08NbbOhdgOzEF/U1dJjeBWxaKwhg31hBY+QT/LZEwFvg7WSM8zvPQNDCgVWFMeFo
	2TFnMQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1tk43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:52:39 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so132864137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436359; x=1798041159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
        b=BK6L5KH5cvEF3EVuaOEn2V74oyJ/zAhjY7DbFS5WaWb8mKvEL5D2mZFWV5bfInU6HC
         76Sh85RoOMcqOt2JHInd0dtIHwgGlFT0cLGUcqmCKn7VxZYCoHMmhSs1lvqO99IXE9kV
         mqTdohokOOsSWHNyG03oFmODgIKLQgW4lNb1x+0tBJywZr08a4tMhgS+5OSzlfgJd6Qa
         RGqCk7RQjtGBWnglsaZ3FcHvE/z40wREOwf2XSpF6U7V94e1UQSzqZ4ULmBoArQ6snsv
         nJ/IJt7n1r0aFgMEXMNjZiDUkU30IWnBYTRsDS8c8tgakV5KrtsJ13xsqTs9jEQJeJb7
         cnog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436359; x=1798041159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjPKdwdGJS+DRqLFVvhH+gJ66dlmJ0+pnPYMxCkCcZM=;
        b=tFWLC/5a+V4LfGlQYWzv/HyxWNBn0QALS3KPG1cH9tEFDQPvvm+uWEXMsztxE7L5l7
         3HoZgPaVb84wWQLJhcqwAK8vWfdmEOwLIX4JBMkQJom7Iuo+bqbXvwwpT0/38hp1K0jK
         7Kp+L+l98+OalxZy7PK+dkzFyNGYkwVzLDmvuJGyd/mC/XPOsLsGEtaGuR9rDkSVgoCr
         YbDhODTYpDIxYm4/D6Z3XDqAs2VaJuxz2uOgsCUJASXV/9zc0t6zgM2G1j6uP4NjMDEG
         4GHr0+Xxopj47aCNV/6yVwqdazbiOJKAxbK8PCGsasHa8w0gtaV0sp8mPqexAmkLP2nQ
         qMxQ==
X-Forwarded-Encrypted: i=1; AL+hErFqAUXTjLwBXWvKMn5X54jy7ofjctir0gtlhwfvxogPXLVB4l9SizjdrqmySrJXdMJlyLpakUNiFyVZIgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpEwcjPc/5CYYc5Eh1BXKxVyHLsb9G01dm+JwF/wvhTToqu8U7
	k75leiNsiy1xFmPFjinpLyBhIjyhZtmVf29crf9H4A5He6uLiRJ9LkzE3qA70W5l3kgMUkmAX2b
	gc4pKhD2TuSteo4tUti+j3BeC2bEa2iwgyhZAVqaSCdjndDfapeOyT7ia02lR/3+L0xw=
X-Gm-Gg: AZFdTZcK7rUc/+EY9plFZe3SFyoXUjd+nbTVQQNP9N7tX1PNw1hMo9xjWkZvE9Y9iGn
	qanzqoeW4vVurIlY+RXhB9xib9uHtf/eqw3pOEQj4pm6zn7IZbQODGZ3pTk8a2gntjETJQOIubC
	6f/TyDAws+4YVTSIV3czyrNnt7khnfE4yk+FkZHy/SYaFExpsXxv3LU6itYis5ZXuZdSOeDVVNV
	t+kvyGxp//anfindzT5OS3Ipy5QZhERRk1NDNItQLMKqHJ9xpaLqaGR/ZNmH0BWRDt+hrDaIV9E
	Sogp4dqAXgqrexjZm879s+vLw6YcKPTMXnBBGksI019g+cRni2YXpdWowmZmwG0ywIUWfmFgOHO
	gHpIl9bMs0NsFUphlZ7Z4YSU/dtcubycjU89ENKOsZxYdTfQWyctTux4MH+Cmop1hg9MtlH/e4/
	ymwUNyFQ==
X-Received: by 2002:a05:6122:1282:b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1b04de19emr853905e0c.1.1797436358632;
        Wed, 16 Dec 2026 07:52:38 -0800 (PST)
X-Received: by 2002:a05:6122:1282:b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1b04de19emr853901e0c.1.1797436358240;
        Wed, 16 Dec 2026 07:52:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901ffsm90100366b.24.2026.12.16.07.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:52:37 -0800 (PST)
Message-ID: <3cca7c4f-29c0-4795-9511-269479cfa92b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:52:34 +0100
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
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: nord: Add iris video node
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
 <20261201-nord-iris-dts-v3-1-70f2111338b8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-1-70f2111338b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfXw0ZtyH9CYVsP
 Vs4yQ5LXDIz848urSUIwGD/BbvMUahgZpuOkkLec3ITBnTjuejtYnLiqc4t8uD+oScZFMOZuz2/
 2Gevc4gn22gCk6Uaepcof5c1IvUxfJ3rrqJr218xxQ9aD3CJyNDH/8t1hQrT4eOOhlf2fc0Duk8
 E+XRekfDbe/uFSntjGIP7RQzmNwiTFWg4EzOQ3qymrv+KCsIfqKyEx0RYprslYHMjbarI3p3ALb
 c1jYbnsZ2P5oXGiMZEB5VDmQ70X9cq/fFU7oYE56FJiaPBFi3cILuBIsGAh4kEPaeSIgSeP8aky
 ZaR4RIa0+V7RospBqqnU/dShngOHwL0JGV96RIfL9sPDfr2qCpJjXglEDki2HtoepvA3L/u5Q/C
 gSZ1wOOSf7R3jRGKVoeo1xMiCL4ej0JO+ic+UqByDHALRkfAkG+uOgJM45cxzCJN0IUDOCyPjJd
 PjH/1O6Na7JNmrOAfDw==
X-Proofpoint-ORIG-GUID: xlGKKRsj0VGIsf0yKedwcd9PgHI4eVSQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX3u0kc0F6H4Uk
 5rmotswTpwvP/Ayjb2sdAdqzRy9g8ZCkxH7rI7I987/VtzCoXLe/melODI0TOL6u+w1R25S9up8
 m5e+wjJxwxZIFXONeBUnOLI1PJcfHyI=
X-Proofpoint-GUID: xlGKKRsj0VGIsf0yKedwcd9PgHI4eVSQ
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22b3c7 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=5MRbM3H1rCXtq7msYTEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/1/26 1:58 PM, Gourav Kumar wrote:
> From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> 
> Add the iris video codec node for Nord. Nord integrates the Glymur iris IP
> and reuses its resources, so the node falls back to qcom,glymur-iris and
> uses the same clocks, resets and power domains.
> 
> The OPP rates are derived from the Nord video_cc PLL0 rates (720, 1305,
> 1440, 1600 and 1680 MHz). The first two clocks of each OPP run at a third
> of the PLL0 rate and the third one at half of it.
> 
> Glymur has a single video interconnect master, while Nord has two, MVP0
> and MVP1. The iris binding has a single video-mem path, so only MVP0 is
> used. A separate vote on MVP1 is not needed, as the MMNOC scaling depends
> on the total bandwidth requested by all clients and not on which video
> master carries the vote.
> 
> The non-pixel streams use the stream IDs 0x940, 0x944 and 0x960, and the
> pixel stream uses 0x943.
> 
> Describe the resources common to all Nord variants (registers, interrupt,
> IOMMU streams and DMA setup) in nord.dtsi, and the resources controlled by
> the OS on Nord Embedded (clocks, resets, interconnects, power domains and
> the OPP table) in nord-embedded.dtsi.
> 
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---

Please resubmit this once the dependencies are in. We can't do
anything with this at the moment.

Konrad
