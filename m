Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438398;
	b=hMYdJjFlVUSC9/JCuO+q7T21LzyBfC5Tjq02ME7X5JceQAbWtkDltg1GsIPZj52o1vYa
	 yNaFTVCFOd3k6ULNAHmaP1/Xn6pGyAqLP+zoahF3sZGST1VrrjhlX4vj3e0LdRPx0cZQk
	 xJtvmBCyO4mWvOB+OzcoN1fmXWQp3JV5ZN+SLM8v4twjjm4Bw8WtizGod0i+vqFyYpv6n
	 4Kpx5vt2PVmJlSWtvDhj6WHJMKmKzdJt258cJAo/Ph7Z1cyG6spRqV5Qo0m9Vm7tImGbj
	 r2FJ+oYb5k7Fnu0agKPsAlajA2d3StSmSrwp5TxFAXAExKhFi+vLrQoyofVhonNdoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
	b=pM1SCl5mrVG02ghm9Sx0gfc3bq/zuVHxGBBw04TRR1g4cR4lngKp5BIAM2VYsvWUjfDt
	 v3n6uF8HomR+ktPG7jYD9VkXdu/Xpgf/NlSZKYufD1ytuLABgjBrlYadmBIKTZ2KIi2wp
	 0h3G9n5eKkhOblZm/sSssKoqcybX9rk4Ee+57Uleen1wwzZSuTzjhT5Ya5Ejf2hH8VENj
	 41QT32l7sPk9oos7deeRuxO4enVc87A4GwtaMMJmto0OZPWhpnr8azNo+spnpS+XwRHcm
	 kt5dB9B4QfzfWyhiUEM1A3MJZVivM8k9R9c7KZYCh8UFCv9UZjsTYlmtU0W2e1AcDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9645606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9645606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp6kT1970417
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=; b=VPNUgaGPFK3cr3J2
	arveynh/NKGWT1Gd8r/9dXIMaXVaeK7B8uR53VFCoC5c7nNZI4atLalTtI6k+4jb
	XR8EzDXaPpg4q2acFBd3Yrpxe02fGRsHo0ZQF4uS6anz5m1zue6JUs/FqVCmGcaM
	FXvxTHj04FxE9I+YCn1NQvktO/h8wJAvKOO72LItd3huWb+1QNuwfEE1Y3rT3NP3
	DEg1zC8oymOsdV91rL8aXyHagV8/MTCE1etLAvQur5n+PFBxu5XiQUEEmYa8uPkd
	34NCyKtlv8I/Zj+KBbHoiowIZ+ynL5lf5qWVqYKFSpNH82Paift/Nf5TkqNllyrG
	b6T+uQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h0hq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:26:36 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12aa8ec06so21128241.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438396; x=1798043196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=VRCDZEBycjlK2ymIyQ9qKsTClpy47x9xOvZ7k0dxGL1VbtbYC1kF8aL4fz0f0oLmiT
         MGZPD11bC9O5H9y5YjoVMDLIy9v7s9DgcBu/PrdxR9OPTZvVOe8deTphsFwPpY6gjJf+
         ZoXWDFemt1YJwxsezr7PJ/92UW1mN9Jc15u/hPV7DZfJcgET51WOUUUAD0f+m87QQ+bW
         bHAlSulaWzXNZYZ9BFLcmhpjqUdJXBABnj1Egk3wGj9ZUapSziS5DPGhm7N4vRh9a/2w
         q+ny3CSR4a9iXtrNrkU7xecQEkZ/Qe/sNoNmrbrPBCJquuGPI+Btq7I9xalBXyyD+064
         J8zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438396; x=1798043196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=KgcNBYAOlcNsCs+UdkmW44MyBfpECbihgdEJf4SMdo7jXWYNzKQ6VlXYYPj0r22hsC
         s6zRncIfZRR1h+iPYzxfQ/IZjec31fQAXMXpeaIZgS937a4oSm/N7ADlMFCQe2Gxurde
         1SNwOjCh3vSmTzmul5P3rtcRhlAtMnY+/PSkk+e9Ow4Kbw/BhvID6wuEcgDyggIX6tPu
         4RC/mP8lE/+jb6UP9u8Yax59nq/SaEN2l+aJdpRufJsogG48lZyCNJdDEN44mX8MxpLw
         TIFdgl3wIXn7FnRUv2jpWhyCMtB05gvKSi5LNfy6fkdP+ohceAFqlMBplV9I7mkbIRhs
         i9gQ==
X-Forwarded-Encrypted: i=1; AL+hErHkz8nHTt/LbXYkrZ3T+deexaazOd6egLfil4A68lBBATRZkUZdx39MlZcF9hqyXmslXQQ+0OlkpyK/SMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzRgYQ2ZwveisNArlgAb5NMm5njCf7zZ4mVtSjuHNo+v7AhBzx
	THlHHMY5IeSigrC3vuz4wGBNoriPf44dZy8Lp+gQl5TVkU4uVLlsZixvVpDe0bZg28H2/l8h/6Q
	n9TP4UjY0/buUdPOkI71uAiugb3xMUW2cNyIyTozzfjIhMnCQ/JPuRbjgqjFPDG4VTy7OUKuccs
	Y=
X-Gm-Gg: AZFdTZelkXvjD/W4KNwDi6sNpz2O+XVHSNG3fXNx+Te+XoWJLtdqlbQVIQHmkP5CMAe
	Ppri1SCFcht1lz8plvfWT++PEPQFRGoE5ksLgTKmD/mmRJh610Tk+5EquAzY2hhP2T0Vl8A30yB
	t+bdoHHIMtuiGQgRVSWQjT+wPEnFJ+UpdLJa1DJoZhke2uJVfb8WmJnMOHsHvZNKModdq9abD9g
	LJyO+X3d5Y9mHn7EAjqtrUjDzBrDaFJGqUQPRY7fTeXQFMlhEuRR743XxvfzzxKyu1DI6vkbCQm
	XgdULoQsVGY7I4UnJJbmWJvqJnXfoVBVKgQe7PzJZIsNW4GiLwkC69H5arvYEitN6se7UI/mYbN
	4RvmBd+El7XyHr3mPPgeMs3joxJOgt8b1yacA1G5pbpDjqYguur6DOqnLdsh8aKpPuak6pqKsTl
	/CGkBbmA==
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537846137.2.1797438395963;
        Wed, 16 Dec 2026 08:26:35 -0800 (PST)
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537808137.2.1797438395484;
        Wed, 16 Dec 2026 08:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm666753a12.23.2026.12.16.08.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:26:33 -0800 (PST)
Message-ID: <4223fab8-13ea-4bfe-8ccd-73dc75b5a4ec@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:26:31 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU
 thermal zones
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX0ODu27VU4dbc
 wSxHv3OzE5S5UTuam8eZrMaDWgrdWhN6eAjQX+gOg8B5izwtRYb/OQnwFCGgzcEXSGRL+mwBrjf
 9iM8umcIEhC/EGteTKolG7F7PdsU3tBTjRiWyt+TSA2OE1vX+z27Y7PmVL0N7BiMMWmYnrHTL+s
 pqSAOsEr8pr7L/8dJXCKOYAI4MuKd85dN+zRWp7xDoBY/t8P4Ps1bTVYZMqB6VrCFroeyuW4rzJ
 eOdvkfLWX6+WpLWUevyxUHV/FxtzKeoWZ/5RD3vB7J9CM3X6XIjAjmjCu1pLxPrNbylSH8Uq0rj
 a3K6yKceswf23VErBt8bSm0C01T/s/AEicqgNMsjGDHV3mq0tCNPxr9KEb97/6o8UMbyR6Ki+cB
 rOg1zzMG8880YMt7GqEQckBiUTy9V+qh9ElHKgV4P2zp8giBl17u0DHkD9C5zG2oHON3sKHHIzq
 mKF3jQruvBQi81N/HEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX73maE3kK3SoK
 ayF6gXpM/CvPpIoLIyew7QklDp6aLSUPHylYUTczI+01RRk2uObYPZUoW9C6Fyfj1MS4SHRAcQ5
 dnjZ0HAaOgpSV0lwLBdpo7cx94fYd1s=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22bbbc cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=8KxdPC1K-hfj7rwQTngA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 4OfBZA2tpunPcPI_rjn32h9MDKVWBf7l
X-Proofpoint-GUID: 4OfBZA2tpunPcPI_rjn32h9MDKVWBf7l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Board device trees that add trip points or cooling maps to the CPU
> thermal zones currently have to reference them by path. Add labels so
> they can be referenced directly.
> 
> An AI coding assistant (Anthropic Claude) drafted this change; I
> reviewed it and checked that all qcom DTBs still build.

This is something that should go under the --- line to not end
up forever in the git log

Konrad
