Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363564;
	b=RLJFmdIgCfWnNuY6t0wTayxR46pvnlmjlM+2+pcnVAEUyN9vMtqiOOz79u2AbVepbWG9
	 Sco5NKtIbFcVZxRqBh+YWXcSUAkT+u5mDlEQ7hzfn1VBVUNaz0+2ZXLA9+qIjKM1KJhz/
	 NwlThX13Tk1GRZQFyV4o8hrWFp7qOi2GttFB9Igr5J5CcJAnjyqczS5ndEJe0vJbv2CCz
	 KE6Sa571YdxNaErf6PsaHBfwe1YSLXiabmMNZUi2kfl/DzCCa4gxa+sRgl5P+KLRb2oBu
	 Mec1H8evPX9s31bJR1d3LwK6f8p/fiKHXM+zEbc77QT2rocv93d3XbwZYpCeI/usaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
	b=MtU7mMa2u6uhuFsgTVU1bfHu2Arl5oht27ImCyJ+h6ShwuJmR5hS5Wbw3xe35RCBioyU
	 4YV2ueWbUZCjg81YDtKYBJrEFNDVlDeyxt3kiahjgFQB981trUaAOcVza1m2lHb1uK4BA
	 Hg14Gqr+9L6rgJyrntqQVWUQypvLFtvakIr4nOiXULxQGM/DHERKkIg/3lA7dN0SUps+F
	 J3qcquoQV66FoG0oRtx9/tduZpa820uhm84ZTn6ZxBKvHnhq8x3ClSbLtF4rkQh46Oif3
	 tGHpirkdTSPnXGoy7gL5Gptf2kcenbgyUrZVYRVrslWSuuse9l+OQt/8FTnuF+dmAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ARKwVJfT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864AA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ARKwVJfT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KHSc1695144
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=; b=JFtUd4SpN5U7+J1y
	93RkHqh54dsIpPtpHlfODCmdd5fsgcl9LIieTz1t+5ZDgyS7wHvEHb+EL6gHEb6D
	rUyT93vLg935Xk56tQYKEfY2D034ITGx40za/GB7OlLeJJfPQRszOLD0IK9R0Jd5
	0EmbidJadvV75q9VB1AxhBr6y656LZtsav1/scJQ0agnKgXqioZdx9j0O8vi0zVS
	0wrWVLxJaFXFrjzM9m2Py5FEMEQ9hVKDVthHBLsCsvX9o5D+jxOeliQJSTaW+Y5X
	WanTULnb8dkyBrBfg3YlGtMjkvA5+OUbsUrdl9ZLnzbeEgqTV5+jOnvHFTWt+FUw
	y8IBnQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr3kk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:52:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so584668a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363561; x=1796968361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=ARKwVJfTSOC6SFZ1UAvw/HX7rJjkCBmYLcu/lLqr9CJrsZtCiI4G7Qq3qQcKlbalKu
         o4l9BhOLrok/phiz13LMd176S9L7EdPAECO7oRauEhDvdOYxkH4fHEFFGE47ZZwtkYcE
         +KS31uH/gUIZ1No7BMLcvq2aXdUVAJsF4KKkIF5vx/IeqAnMrllbNfiQY4SaaJu6Bocu
         boojT//md8ZBQirodVjtZ4HLovCd+xeLZLC5hdh3zsqTlTiebILwv5eCoyBvSnX7fU5e
         ByAFLvC7jFgdTulejaB/VE2pa3O0RJ0D5igTUW4eZw7pSLamLDlcXSWFJEVXENMJv76G
         RF1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363561; x=1796968361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=HuuwzBtp+ajwdvhppOk3k7WAbPbBqdXQHGbgMfKCSQX4XjZ0bmlPCVWuBzPmJBsWQV
         lQIViXgL4IZpNa2OQ9cyIqdVQ1ieDMJZ/dme0o19+E/VCo299HTyVoCo4Clca2sgNuc1
         8J6cJH62S+aLE9pk1laCn+ID0zRq40lfgUGnrpYNkhFmE02oVau+qdlaGp7c1GenbIBa
         T2PIbkcGKN/3np9JTuJYzEtV5sAJcwNmX7NNV8x/fsgUfLUBrOX+aquglbLgwhrJkwTP
         pxs8xbSYGSfkotqepxWjEBWO7wb5y1cK3FXnu+JAgXVZlqFyOoxE9p4S+nmV6qbO2Pax
         pCWQ==
X-Forwarded-Encrypted: i=1; AL+hErGKRWQhVc/wsNresqXlsU03HV5acDXhmpVsXkfqfLCIn4/VajBQI6VU3eInIniJLhWCeJF7vV3eWCWq5iA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ga4+urYbaTmj6QvpnqLXJ++zaqnP5e14oi0nSj7QGw6LedkTu
	0SI4x/jIEcdwu/R/bhjSve3wdHRQpfgJSUsTSdVQyccKvz07S7uJcvSfKkY00yn8RcMTqykMU9Q
	J0Oeo9h2/YWtxizRqIlgKYIgoVUIBJyGRUe9PUBw2to4YSDLadx7983w6xK+YjUXZLdk=
X-Gm-Gg: AZFdTZdfUQ1iyBqEcTDJypMAEDIBV8K+p/T1lR7js1Ip216DT2GWkz9BqLQq+oBJj86
	W+O82b0dyvOyOB4w5JRLLim6fdZaTXpdRiNGv0/6J80nsYqy206jl4UTRNim+4rTD4aH3ltvaa9
	9aYyDRp0KBcFsArdUOo65+JFTmD4OB2sDA4uVTppUH3sC5MBgK1rOV2A+ZbmNqVkGoLt/wcf67c
	ezMzU9rmE4BOk1hNq3TL/7LrjDpCQbLfLH5svomx3yuSb0RQqdyFqJnTtJOwcYfC/XgDF1h+oVY
	k1x+l3IRk9w2J4Y0Nvwvp9rW2pZhd2lTKx3IPx0FI8FpsYNxTHnvpxjVyZ3TS7npsHhe1jEN7DF
	PVC73hCDVMxu0brw52FsF5ZSzAyG6Yk022h7dafeM1auALjzlE/RjnYC8O4r8q+Bco0jNSkp+EY
	73bux5S2U=
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756709a91.24.1796363561407;
        Thu, 03 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756688a91.24.1796363560911;
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Received: from [192.168.1.102] ([157.48.129.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm2019164a91.14.2026.12.03.21.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ee30c110-b91c-4f09-83e4-8e0d327b596a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:22:32 +0530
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
Subject: Re: [PATCH v5 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261202165724.GO43081@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261202165724.GO43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12552a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fBJvoH9xoVUJs2kXBR+3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZT4s7uTawWzJdlgTruIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Zq5_0bMNf--y6SS62eIjbK58gbFPH_1y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXzSbeK8ZDxk9y
 2fLyTX7Sl/zugNxb55axiZg569kQxd9YTq+cJ6Zi+tdy6xlJWNnk32vFB7X5vevMA6cX8/IH4BX
 gGUNQHcu68ZlUJE3HJXEuzDI3i8Hg3W2CsnplwdGS9sQDBXolpYh+UYyDbNcYOf4AzKWPcOxIe0
 KWv+nkGUS9L8/h7fpcGa9ZgiR4hmobynyslfmDnx5WFqfMA4hnBzdw1Gf8X/1RothVgDdoe06Oa
 9WTcJuLERlQrJx2FoFh8lBWNDVNZslDDdYVl1e+8AHnQI8X8h5/MCkKKaQTDpmnnGGtggb6vzI4
 rP9MB/cE4o1uTR/hnJn8H1MGRKq5gK0PHtbVi1Zz78MnQultwc/cmqGLy6hYwnTde+XlvgO3ZTb
 toILoA41wCpKKFc5je7shRqoB0IB4ff3qumTzSe/gtE833Es9hDd962KkkagS505YHE1z2UIJgz
 tEDMMkofNEAdey3yDaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX9gLjl6cJi1KN
 PODFrwRbM2AqnPbOibXhN7VXLWzhU4VDCKcn/b/Llp+mwwl+pJiQU4dpcTEYWrcwfW/qqteT0jt
 1HyRn2qx/dgRIyU0HOFL3mthSNP0KJs=
X-Proofpoint-GUID: Zq5_0bMNf--y6SS62eIjbK58gbFPH_1y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040023

Hi Lee,

On 12/2/2026 10:27 PM, Lee Jones wrote:
> On Mon, 16 Nov 2026, Jishnu Prakash wrote:
> 
>> PM8010 is the next generation PMIC following PM8008 and has similar
>> functionality, providing 7 LDOs that power camera sensors and associated
>> hardware, with some differences from PM8008 LDOs. The series also adds
>> support for skipping interrupt configurations which is needed to support
>> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> 4-7 do not apply to for-mfd-next.
> 
> Please rebase onto it directly or -next.

I have pushed the next patch series, now rebased to for-mfd-next:
https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/.

Please note that patches 4-7 of the previous series are now
5-8 in the latest series as I had to add one binding patch in the
middle to address a suggestion from Mark. I have confirmed that
patch 1 followed by patches 5-8 also apply cleanly on for-mfd-next,
so you should be able to apply this combination. The only change
I have made in these patches is to fix one merge conflict in
"mfd: qcom-pm8008: Add PM8010 support".

Thanks,
Jishnu

> 

