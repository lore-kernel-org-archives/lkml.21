Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639657;
	b=dV9q1eqpjVAkiXML6rsu9G5UhIumRIiFutZaT5vS+ku45SULebKQRz/nV1gZz7Tr8G/N
	 x3PcTDZNHHt7JlUksZHfXarMO4N3h5wIiLko78PbniS5ar6tJ1Q7uM++V4b/TsK3JIkZO
	 dYOACH1mnF1A2fsFU6eSkdcv7o/czb7tIC+MIaNhl2tVsbXntti8my0u6+wkpxmubwpJM
	 MZ7l6+ovcCDaoeK/hIS/GgYHvUSD4COc3d+5+Fnc3chZfpxheSgHDOeOgiCSPhBZqcugH
	 qKwQr2dBNJma1ZT3zfEetfF2elxxS5lNAHGtrrzirhjhjo2fsPh0wDcgQG3CM1q1WuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
	b=fm6A7aEXG1vSQW7VvFTXPAZNr8L0+goFRdo3zuQM/L8Yfhvj91RFeH6Fqgu95HN8wRIs
	 4v4uU5+fojuHylTw4u6Q6M/sBXuP/ffokQZboBVa6ci6anV6bNwhTi6c9PVWI7WxOraUi
	 tUdsCG5hP8YnI4YVuf+Xa7rS08slxftz22Eeo1bwHUNfV84plCcJy94acgtCCtN1QECiz
	 jknxr1YWe7B+OsIMre5zXXLv7XEiAScxjxoYFaAB++aNgrkFalatoIEEhsz0+kR3GtcVT
	 QtCp8+h9rfGRZbzrmiY2vCqltO5J7ajxLM6fNkuIsQzIiRj4R0JPDq64M3Wmvaqy9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7YAxIly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsO44GWU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CC5606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7YAxIly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KsO44GWU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQKxp1409410
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=; b=o7YAxIlyCyhZXC/Y
	INwS4ogewglVDVIzirmeDcijYcO1pB0PfmXJB0ZxJMvyzB2qPdCKFJLMO3Pj1o6w
	P4cGcJ2dz0XdadAqOXXs7dWTqnKAI3Fy/XeGT0OcF5ky596DmSNa5rOOBZIvzFNF
	MrtRB1YxnvoWUeLBTlSHNsqMYIzgWrLKu+p3FO+38vWE4XuDu/hT8oxIEteJ7I+u
	2wJL4nmEIGcSLBPRjMzLGp11DAkX8yVYC++pPhP1X+nERcqP46QQEizX8Hp229nA
	gdc3x9FhmDPX7JXBl1xk7HZPzAX3VHOrUaIV/5BBW5zM0OxMjRbkWxJGAmvJQgLE
	pkDWCw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy1nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:34:15 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so5773111cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639654; x=1797244454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
        b=KsO44GWUWNjtxp87bLROYFfeQWKm1qLQYQoXBv2ge9bdKVO9AhZLQ7aZCwL1pnMBhz
         hhHKvEubeN2fwaRx/chBBjh11ElJkykj0B1kkTbX9TiBo28+RNuopljyHzlnh4/SKM5M
         LcI1e0VCtOKwrqmklTzFn0Did8+8zmBVOs28TB0c/lTzaUkBGFLnB0s2IOlvY/QLIUJm
         Km9OVWmesytHrkWZUEM5Dn3KxZU27E3aToerRcxBjHfTFYud+G2oFYKl6IZo/3NVM6+X
         iylIpaRqe5cNIyuukL+EFsbDGDXp/QFF1ThZz7rwtMeVcaX9y5JQeXK3z1DSzIX7vFat
         gdhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639654; x=1797244454;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
        b=tIXsAuTEvOXzNpJAxUVpHlJip2t5LFekeWKNrPcfmgRZKrIr3HTHRdPVVh3R+tgVX0
         sNHUYsxA42hd93aTt1AQ7+ArvpLXTfzvpSJ5pzOJJQ2wIad0iGpq16zPMFMJn5uqzbhf
         MHo/ad/sx0gsN/IfF0x1hNCtcE7qjscE9h1kCZenMVxhbhT4tEZsJNlG0fIA6CRQ3wtv
         VEEx0amBx2NUMGMg9jvO6t/E5FwSzON9jwdtr7+KGVw3gL807nX/LQpUWr/zhU592Vmu
         qBIYJgCbhqGg1gKZK5TsAbXoMl1z3Qy32OztHaOGCidJOt/pMU1wr+4SgwSMBPE0WaNR
         MKPg==
X-Forwarded-Encrypted: i=1; AL+hErFOb2zQhU83W5XfmcCSWKm6bbIGn0jfMneY/jHbKISMc+YM9kUKZiHUauQRiQOyZm+Ao566ZA6DeyAtHcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wV0bIJEACL5dNonLplLPlM/a+nfy6KCr2hyVe5gq/1fQfttG8
	hINO8y7GmX47xL+CPi5iU0plawNerqISfTg9Qn50agkH6kbZUCBSyGl/6jUknqmC/utU3eAvGRa
	iAdfGy252k7ypg+1C4bNsdy10/U1IJXOeB47OsB9YUR6uiS2jB9jKr+tqm3DEYUDN+8s=
X-Gm-Gg: AZFdTZc6idEUeik+p8ks231x1IEN43gO2Ljikmbgmn+JptoH5z/jIfFncu5hJcvnAyO
	WKNiPdqwBSd/PKgK7FXcI/tPcdOfKsk9D1naFo8Ak2I5CyG2VWELXIHo4IW0M1j5wzaIQzSzxDi
	V8OywP918Qr/N3HyPA0GLmxU5TdXzJZRMu2cSp9mMlqkLNaw09/3a1U5kNYZzTVwCqIAvDrIDzI
	AR2i1SoxoYZYV6Otu98pEnZAWJYLIS6Uv/AHh6qejaA5MJzdQsi80vDGwwxxPZlfC96UDfd0MaK
	rHsFYrvNpy8uc+ln5RP58/RUOoYoE8o7DnMH6FpjKpFitCXFWcbLavh4sZsyt2YXprDM6sVdfkk
	6/DOuP330dFZf0h6H0/+g1bXggaoRcsLos+Mtmo1e4Af71ZUruKhTqc8JwlwUuD2U4UxQ2A==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110534471cf.0.1796639654229;
        Mon, 07 Dec 2026 02:34:14 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110534001cf.0.1796639653550;
        Mon, 07 Dec 2026 02:34:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fcf5sm399526566b.29.2026.12.07.02.34.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:34:12 -0800 (PST)
Message-ID: <9a6e206b-fb04-4c9c-8ac8-1a025769cdbc@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:34:10 +0100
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
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
 <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
 <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cHpOdDupyFymo_hwLxERDChgO49-HNB_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX0E7yrC7AH8wG
 TDhwF1ITccgXqMGOE/kknCG2U8iP6CdiPjizJijzjytHvQsyg0fBKYRFtQf8VyXUkOgMRafki7u
 nfzOCSg+TdDLmzg4PocB9og2nW53Cvjo9UWihEwbllwW7L0YQDhHVXK2yLHI0z+UWmg8pOaBR9v
 p5PoPpLM3S2rjvLwboeXMikBytAkG/NLVzb3lZwOn6NVyCXCbxtok2kZIND2DHVFbYvo3SuBJ8i
 2y1ixnOqSxK3dfaaSzWiLO99eIL4AX0SSVWuslmZZ2YT4XxgScVjF8ubmX09N1veYwacwTJqSeo
 2uNVqXw79t324kAPTO/IQau9HJ+Rj4m0JbbEIbWWlq8oFnfh1PmVmbdtejLojruE6MdiKxGxbGS
 ld7JvhxzjMdi63SShz+H1nWGPKHdQ2az2kQjBCjLu0HjNvclwuQvvxkChTGR9JRLLcVpdmBy+jq
 FNLiXCsjQNJo1Jq5vSg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168ba8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=5Xsz-dgqcaLEu_x9Q6AA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: cHpOdDupyFymo_hwLxERDChgO49-HNB_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX44xC4Am/Y7Tz
 DelPyLp4TSIT1kVQKFDLSUt8pm/Es+B8IH6KC4qfXeWMyfVbJvolSz8Rpc5sR+exlyVisGLVY1q
 0NNcD/WE+VIP+xJ/UPCW7WbKEpLUfV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

On 12/7/26 11:26 AM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/7/26 11:23, Konrad Dybcio wrote:
>> On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
>>
>> Assisted-by: Grok Bot
>> This tag has been deprecated for a while, checkpatch points that out
> 
> Okay. So only in prose?

TLDR LLMs are now treated the same way as grep. You can say you
used grep, but no one expects you to.

Konrad
