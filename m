Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347386;
	b=Tl4CjxuT0Yzo8mBUQtZRD/p8rznLtgkuqZ5DussbvisDcWYOkDdXOEveaBryxW3uKko4
	 bfHJ5RfOK1dOQDu7iorYJvMryIshFsIvx+1pc8D/pb96g90zN/vRGKZug2hxfFcREUEke
	 SrKzu+4+YxOZwVZEXR2110CRVyJtF2TpoZcliy0E2EXsQb5Errh0url2fCOalKV7UVrjr
	 qELJJ6tLyo+U8Z4yvXKuXdCnvJVj4aAeAgMPj58Wr3dOoXOvpmIi0tuPZuVIpwWcAd+C+
	 rEjPWi54Qiw4nXGvYMGffp7RW2m5pAZA6u1SjVxG+dH6CjYBynDGEITE+As2OzCthqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
	b=CJFsVAxi8wxPydZ2ohzqEG8baMrUiNR5Rdcaiz3CGRm4OlibYXkUeYNA0RnES+g40X9F
	 GnH0iQeuQPUmboZQ+aswBFflnhrVNVXVecd4R2MLXGDkmWb9H9VTWsDgc9JkijzO01Jbf
	 GeSpOg2nBYPfJeh8c5+lMLzMLY/hrVovMo+SiBfgzx2tR31wxVC/0FnKfDDG29uwroxt6
	 61/K7nHpgu5SyquU+JiLQfw742JghATx8qGxoIB/W9gz9aDSVG3Ol7IPInvT4etTo1lwy
	 oyEezCWi9nb3jkFNhZz5eRg34SzXNsnHitZIihBcK1NoSKdpk/9pToaVUEfOTjkp2EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB654606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tvm3493818
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=; b=nRArzLP8m2kms6WM
	Ej3vfZKwwKxqOursklTz8K3wOaIOnvvHG6o9G0sloxjsOOiyzbonisxdP6CEEqn4
	kfu+5DjxT9Pe7BrqC/wKoKX0iNEyoaUQiTEYwLWgZmgALF40WGizcDv7gnaIj0du
	E83R01X3aXBzlaKrom2eGT+OU6uqn5X85nyXNAyZHmYK24ryypK2qsy690S4LyDe
	KO74UkDT+5OZZ1De6aeRJdGtCMCIbPwxmH0Kk19Yloyh6U09GXfNBSI05u1U0icp
	y5RnhoS4bdBlbyxSEb+Eac0Coha4sOuWnpxKP3EgZA9iS3zFChptQNtwuouKMC6t
	hRPGaw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2h7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-716f3d38655so65793eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347384; x=1797952184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=SlcIN9mkFV0OiDLIS7wGZekVC8dbPmZ9Bu7XV6h8KmzMWC1NxK2MFobVCDCcKQl+eJ
         Tr/y3nk6KmWoC8dZtZVAQxfHlh/kniEzMtZW2SO1rBTkQCSbsB2/qKv6Pc8+8sFL+mqO
         2C4Q6KM7JPGM247ajd3BW4PeSUUPZycI9i9JTnrx1C4BQbd+TkFxaXPjv1brpHylHj/U
         qwP+83FYyezTYivW4x8CymJy+JZyfmWYXKWuKTwbCf6WwUWRZ+0OuYzKsdyWWQwsOeg3
         9A/n9lE11SbVr8489Lntt7/E+Mi8Qbo7MRr7W9xsxX9gOtX9hPGSJFBza14Ar3dCmRLw
         MtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347384; x=1797952184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=pbSu4OT6R2+lCQpIPsbaoaWQ/+1sr6Bv1LyBEPYHL0peM4u7fiJoOE7cS5keyvNb/+
         qTNv1dYa8gF7jz6JNJN5dGDfjHJhHZ16UrUz+SVYVnDqYpuAMBVqIAy8nU3cZPUhFUmp
         z38Q+KMz5rojVsVaNmCoexEw61JYojxV7K/g9R/awrCDCljWRm6u0TYBSbLHs4Etp3yM
         jNV6WG0h3u3oV91atDeeLjhQ0F/jFfqDag9JdChnh8b6pAV2NZ4Nm3UQee49vHFbChQX
         6KvnR9fVaTOdZhl5aNO6KTc10FdOYQyT4gS4ExCo7F359Lmx/3tKfNjYx+V59pJQ4cLa
         65xQ==
X-Forwarded-Encrypted: i=1; AL+hErEZxbPcBzIXT4xP/7N8W77BlH8XJFnZ1TiNE9lAVBp6HNx74PnTLeB//FTzldLdGpextusP0Ws5DAYuMeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIVBO7hMdsFb+cEL0llbDG8eEMX6Bc198eQraH8X9RusmeFQxt
	2ld1gQj1Bip4lrCSsw6lAl2laPcapaiYmQY+EqpA4sQSy/zN2DfuAwX/o5um3l1IXNJDQt63wl9
	gV7nSbhlINKxT74pc8Fstf/tho524OPUXuboKKBcjuDWITj7lt4OdjGmyZTfIwhx2vYo=
X-Gm-Gg: AZFdTZdsl7qkBsF43UwJcMCPaq9P2SHY8stWYl3H0RWPAGgrYJ4mCt0xzY4qvL/p6Pa
	5a6tRP6uaPs9nO52QlIvhySZTH30ENBJGJSu4t7feiQz9F0YLroFUCfrbhmT8i8RInToA9+4Yvi
	3fyP8/0rAgWXhM/lGZiA7UJKDTbYacWiw8fxk9W3TxFesaEM1huleHSr99U2qF4rIowshmOmr/Z
	lV7ZtVjP/yjczOn03VMINttUzxysBlg9rBbGh9GOXk0FqktoiPbwF5F+xvkToEPpaCuVM8pxjyG
	nNetnYkP6lJ2+mkekt3RxFVTbfrNZ01atlAd4NBX2wf7RAXc+tBwffJAsvcESVQwVrABQWGKv44
	o0yyOSS8OgIf/Rxxv6SfmsB90B9wVW/fiNiUmOOw8+O54Xsvzg94bK9HrM1O8/N4pi8dZB1E=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1954025eaf.2.1797347384344;
        Tue, 15 Dec 2026 07:09:44 -0800 (PST)
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1953963eaf.2.1797347383850;
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578943f5sm68264666b.63.2026.12.15.07.09.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Message-ID: <17f843ab-3a85-4cd0-80e4-fc117c676014@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:38 +0100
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
Subject: Re: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwafdHtTDO5Or
 bATMFBb8AZKkniCe+L7oAYZCEu/hnN03bXz4W91scntDS8Kfvbq0v1Mm7XSEzIAhOgLIMm15d4I
 VerNOq0eBAKmgTr542PtRVTuZaX8Qgg=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215839 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Eal5563yRDCgSl6DJigA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: a2YQyNL_Y66nVx7VriFpY-Fv7m4hb-d0
X-Proofpoint-GUID: a2YQyNL_Y66nVx7VriFpY-Fv7m4hb-d0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8PFfah7gd4Hf
 8tbg6lj7pVs9pMKJ6LqvV9TaIr7YcNQ09K9TBFbaMZqXziSv2T6eDWNZm67N5wcenVNexH4FKx0
 4bdcYAQwW7+a5IvJtf+msyPRqkwwZo4HOtYMZb0CIfld9BcsYYW6TJzetcDsMZ8axmUTnzszLZd
 W0DotVRY1450VT30Epsamj1sgQ0rdSCFr5jpeSh4x/dt/FcTPClVJcLOxRfw0+tgFj0vHrvFgdK
 PPUi9JGQ9+1ioUcPtHPZ4PqRVAYOukKb81ZhyK+JlKXNycGLicWDJ9diLo00szMVwfaBSubvIdT
 j+BNB2DrlqSZgP42ZHyad4iAYq9eNTs5pa2CpZ9LAkVZ3e5Z5PKaUlCJeResgxYEMt5rgvf+7k9
 5JbdYAt+uDhlwFY8yqj2nHm9Ge1FJuHHD/CDelnj/A67040XDRlJ5XBm/l4vz2eeSz8ijdbnlMY
 3WT4lmsCC7yYL293sZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A845 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 845.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

same as p7

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
