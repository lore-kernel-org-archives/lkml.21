Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415610;
	b=Y0oocz/GgHrksL1CJPCIjSm/vwp7K2sNm6fvbM0W/6FsFxlwJK1F1oOn/z8XODTSgczo
	 4VX6CPhGohqFSXFxvWAR25BJKdu19uA5hwiYi5U3shRx8/zWcLDlWvS8aZZv35btsl9gq
	 +8IDTaNL538K+AlrLri99EliPHyndmC+ksIBNQz7SS83XvN7JW63DCSdn8R/j8k032y7k
	 W3BtkwHavSK3enrATAqaADvQRzx4KQ7wL/XUi3muWP5NBV/waMRbOTGODP7WqavS9Hq+i
	 ASTXjMiPdITBEYkm3anDZOv+YseXOqP/jqLaau2BUXEiZTYYsRFniKifMbmeFUKH3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
	b=r7t355hczuMVI4/DN6VVmumCeoaxuRrMFZfG7QifujI6vh8sr8QeLjIxtHfeqv1mNSzw
	 f63lCxBwie3Nf3VCCE3uUefJrmoQfGroWaTB+Gayh0L4tESRTlf//4wdVETQQCuEgCrV8
	 ZRzv6i1VzsQ3DGF4SjePOX7gV0EbaeIp95ZTiU5pm6NpXN0scTFvqYMdAz8kJs/pR4jtQ
	 9c91Dd5D700aBhe9KzTVTdqVsC3ktGznTK3eTpMe8YPVvs1/fxsjH4hs27guSdnwQFNSs
	 O1pubn8tN2E1NhFQ0gmNfeiGJOlNiYP7k8LuHX7o4k+Diaq+4nh0pZdYVXGPTbENj5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I06pLox3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYUwX2XX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF01C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF01C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I06pLox3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYUwX2XX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHoW3828018
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:06:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=; b=I06pLox3TzPlPJot
	uOhU/mSVXtXki5ObO5NyTVNcRzh6pK6g9QUPPPXqrzN0L0gAB6qRaMMGhEBoEw9v
	v7/zSeWqVYZqsR+3Jp/uAfwXSe9x/60d3ssktxJ7iiqP2XzAqqYQNZOOU6BV0vHQ
	UB1VAOgc1TyzqNQ0zAiSUDV1vEeAw2wfJzdZE4aDVIhaSKCdsLn6IAG9xbcyJ23f
	mUz0dEgGovJcmQyOXgQ+1sHhS9/kuNnLkC6LxyabPNdIPbr9S6jy8B7/INtg3wQm
	XGIKl+TLNGq3c4DV3HelOFaCKLxkff0YI8u5VsgGLjkaikUxXJcGi0vXpgLmgMF8
	DV6q4g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3ax5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:06:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso3885901cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415608; x=1798020408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
        b=DYUwX2XXPoDzVrOdPdemqqXC7iAsZJFO4f/DPvljhfmkqaAhPBfjC40ni4UetIBHdz
         RWNLbMI8JfQqs+FiRsO7uOnL1FD9yxApM3Dtm7/StEmFjKWumA5X+PZWKE/N8khzFGhR
         T8jcQBKDlC/qv6aED9YeDMjU9ZKA6PNwnDe5fkFH3uzEnIgp220JNjjo7aOhokJKMwcL
         opzShx8LK0DWh0Ikio96glMes43UxPZpJB88eTe/2Laytc/WT1s7rEuecMFdwVpWpGWU
         CpJyAaDSdKvTAjwSBf4MENzSaPnEVaOkuuKRfJdRL+IK70PpFFMdBfNmFF3ZxJpGN207
         sydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415608; x=1798020408;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9HCC7gVYPhV8eo9o4fWhtQ9VUUGyubjEH+f7MkgViw=;
        b=wW+qO6Krt1LNZDuCnezzr+yFwWpniOjlV5vFxxQXEDKTPZu8710peYGXUylxLAZylG
         0MZCBv1szDqH2km17oiY+cRQjiCWvpo0Lv9aDfZNv9lXQtdP2/0b4OEGZSlvGGDfSQAH
         vCRiYDxWYOShLDQ3hhzABvrJ5bn7yub6hTTOtlhIKcpKXmvBwd0EUmjGVbMVEmkEI8u8
         jzNZW89Z5A+xmbqiO0ehrZDAzJ7f4Zq3MBTBmBY0f9GRVpJyREukQNQPuHqSSgmxEIeQ
         oAsIAT/FgNFuTh7FA2CyYYoY0v8McmQ68Cg1YQql3Z+vcPbIeGbHMtQvFQ+t8CgLVUbj
         TPQQ==
X-Forwarded-Encrypted: i=1; AL+hErGdBuxYIkVDRdFPTgUPIDG5yvIrhP8GE1pAYyUjbXVDK5hZpxB+fK2U5Oj4jNtHyRmFFLb64khnvX12qnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiPRk/kwyL33efdonlhUXF/kOtigiMEYbamfT1xN2ShBV8fYxU
	TIbRPPAJFOWl/Gbqwh/WbdtgbiuBr7YAhz/0GaaPitqaYEyEDedUk9/ejkw+qj1lGsLGgRL1bhD
	KE/M+Ev0rrN4K+qMwcYBHUMpu1stLcg/eiW+d+DSgB7DRMplOyEiYMgs7VRqGdVnPZOc=
X-Gm-Gg: AZFdTZc7L2EcftahkOkqXXywoJ+DBZd9a0bjr9c9EtU9r1ECLDdnVOLN8G9wL/B8h8C
	tE4zmraonImpdfqG0rV7sOFuGCbXIjCjAIAjY+u5Kl6ZTkMa0WHb1V3ni6t1K7YpwjWp/2jvL0c
	t2Q3XG9RaIMNyzpkNEtQfZOglqEU+a60aMktpY/6tMDiFXLCO2qSIEIk+5TfyJUH970xUFu72UZ
	8W6jEndFg6x3JEljFAbkbu1pa0PaPFJb+lZ4RkiXW+/8zBs8p+Q7H7V5l7aEEnvlAsaG0rH2AvA
	cRaXZAkR6TR/EvK9G7iinJmYKiE0g7FxES4bfG1mKkg7fiDGCFfQaTo2d124jmjxiD3ciM6AtYJ
	FC3esM0kZ+EYsilltGSObmFKl7KWBpFnrrxtZyKHF793g+Yt6Jh/V64hO2PsOZ7rPCQ872cv5p+
	nOGerM6Q==
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr30294871cf.2.1797415607771;
        Wed, 16 Dec 2026 02:06:47 -0800 (PST)
X-Received: by 2002:a05:622a:a70c:b0:560:4026:fa88 with SMTP id d75a77b69052e-5604026fc5fmr30294531cf.2.1797415607296;
        Wed, 16 Dec 2026 02:06:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm65829266b.10.2026.12.16.02.06.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:06:46 -0800 (PST)
Message-ID: <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:06:44 +0100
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
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration
 fails
To: Jesse Casco <jesse.casco@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261110173354.41274-1-jesse.casco@gmail.com>
 <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
 <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TRSEeGdVonJbsZJkm16iNqraC55Pe6EE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX3Ywtc2X1l2TE
 tZgQw/37+WzrFeYMsZrn+d07jSIcIWd6y3N+Uysg+ti7mvxdm6HY7kQ4VQcEq1wIamOeIfhLVFs
 opIuFkFPuhm3+lcQrdvzXppc6Z0CLHvUXooZszeway+D3uH1nNuRdpH6lxED8MwQEG8L9KOpAzj
 9y+PoUyY4FykfF5Fq202F8i4VyiQ9ErCi8KTY+6a5NFobD38HYetBwrW7UogsVwzzr0FNuYnD34
 au7SSRPcbp0u9Mwefqv7Kt9Q68BVl6SSxMEJMidytl6VhqrJt704kvzibYEAU6eCPs+/BlSdPOA
 gvR5aCKEBU8P8cJxHUIIRVD7i6Z7NpdsggGjUjypVZ+517bL/vMvA55HPEmBpIOGteSKI3dSEt8
 Zxw6z8P5Rpcb5Jt5nzMN++Tv7FZ23VHV00BuTytXH5R4VPTWTZhbfv3OZk4G5yIh+r7yuBVT1T0
 PavXPAo4r6DUS5iyi5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX/POP296piqhl
 +JmjKWjvvYdNJirfEYbJ5DXExtYVTRepoJdmelvun50G+YrOayMmlwoNrIEBsRsz+DAznANbmgz
 tAi13NaWPb+3NeLzpm6j5qU/66L8GWY=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2262b9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=WLS6fPI_9E_TmTtwIuIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: TRSEeGdVonJbsZJkm16iNqraC55Pe6EE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/12/26 12:15 AM, Jesse Casco wrote:
> On Fri, Dec 11, 2026 at 05:05:02PM +0100, Konrad Dybcio wrote:
>> Do you think we could introduce a devm_pm_genpd_init() instead?
> 
> Yes, though provider and subdomain removal still have to run ahead of
> pm_genpd_remove(), and a new pmdomain helper wouldn't be suitable for
> stable. Happy to send that as a follow-up if you want this fix in
> first, or I can spin a v2 with devm_pm_genpd_init() instead.

Stable kernels are more or less a thing of the past given the LLM
advancements, so I don't think we should spend time on that.

Plus this is a very rare path that requires something else to be
broken.

Konrad
