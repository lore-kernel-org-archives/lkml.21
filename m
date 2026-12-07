Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605863;
	b=XUH59IHzBH7vUSVlQ03OG8oIZl+vYiF9NIFl/l4PJRpvZmneyu0P5ChLvdN6fhPwYZeU
	 ikobshq+MRczlqIMeOHGdFQL5fKvAEjPMPWbgJwOtg5ohHwOeuiiHuMYV4atJVe5RKQ5k
	 F2dvhIlqAMPV6CqWCrZA8V0o6ySSJZX+mo6rA/aLCAtJfmM0GBEjzS2MdV5w+3ABxMw9N
	 teM0n8uqE0/uGRSZ5cnRlkV09gjggY70gQC4j0qmDtIrJszK6CGVqxN6uI+kqgvc+yjLn
	 L4xQua4YKZjymZjYJ6UY1A4TdUftcIn7KLMKAodHg+jXbwPPmlv3nKxOeT0+2XJpoBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
	b=lDPMk8BQQp2oCz74mqJNqmpjziutYnrHse8B2Ik/cpHWI3gccu43G0q5x4PmBeJL60WF
	 BXcbaUWyCQfRfGwES1pKA+nC6KId/TeltkHXAxx5KocgwaE2i/eFZLGjdL0LgsmGqErRA
	 RseUJof0pm2NW70S6b0blY0QZP0kZ/pVFGe/rGNKu1wR7ENSvg16xrvty4PxJvpPNzxjJ
	 hlcNgefnyqTq9Fw7BI7oo5yVKmKSf72RuIfXaR37rnLdIHDnh13RI5o6c0RMAyY0WCnM4
	 KRnalXqCG0lagDIZG1NgGuy/rOnGNjGzUQjFe3NdfDEfOdnj1lsGgTcmsHbYSMDOm6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94657606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94657606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B707UlL2777717
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 01:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=; b=kahFpdjzr7YwlYJd
	tv96nGV2pvUCcUMIIQpH5hjTivWT/uqIwgxc+gllSa5CELKMlO1M1w8bl+j97c63
	RZ237ii8WyCQgzwGBu0EXKw8bdbUoOs0crBbTrhNPjcT9Q+kIAvMw123KgnjXoVS
	IyyULJVMuOYtKhxf+GE4XqcLBIioNa4ZOjVFkJjB9qrLCG/r6nNTJ/XWa9H/ku+i
	4+4w2pi2L69koCPmAfDQkjVANSOkXi6zmv4+TwUxIyOKz7ANZOxaDZ3+3xcY8kRs
	FTeA0ZAHBEokxdAhvA0jKWG3YCLmHAfU6J02JXHyeP6HSPyr3nsFb6o4vzCi6tcQ
	8cjZlg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwvyta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:10:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso2568852a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796605855; x=1797210655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=UNLSPxDzPoDqr/CiK8HwVsa6WRw0TOsfrJ6ZEtvsyA5LOuyaRMRAnZOdY/iKQdIdFz
         Ej9WidewuxV9fUZUuS2B05zQh1ltZUWO75QoWa1ofxR9e0O1InlDI3bi61z9rNyLKyPY
         QHd3GwfjzWkfqlComAwsZiAuM2Z37Qhpwvmm2o7g5Vw5kT69eSmTftqTadu8aVokvvhb
         U42oo8CWvRJNwP5MRPVDAc+oLoQWaip0Q8gzqz40nVt36mg32fRcz3Ai0z+ki525/KDQ
         RCuN5hv7SCguudurtpJUILN0/seDihQqts2t5z55uwZxjmXaDYDwPMg9mw5wWt8GclF5
         pInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605855; x=1797210655;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=sVpDpESIfldVVowAIJGpBafyyRzcLVwJnlEinGHB9++9pJYgPGvS8q63FIOLLwWADS
         HeBiTJ/yMj1cCi2FyLuwdzfaUkNxr1J022e6l1krgDyPOQcMz+/eA5XEo9ZxPxrXTseN
         Iao7Fc662DiHsp2xXahcTJM1Tj5a1UDKIs/TBwvbjFOGALArVi7PNFehht96zJP4YGDM
         cyyRzqnqrjf0Q61Itgj8S5ZSoViHZ9oS9EnJbM5Ko0Eq51uFHzfLMNIZHxc2ZBJosKTT
         DK8xVK2CKoYLRUPPpw5x/oFdQW0aF6dA1lIs9444z/bOZ3FqFz/Luev5/sdKT5EryJtL
         CerA==
X-Forwarded-Encrypted: i=1; AL+hErEXMezy9Y5PjfzQkJHTrB/ep/0+/+Xjre+PY/SivdTLnwfeF4fHDCeqPWG2ppOKAOCigHMtV4ojAeg5WAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/0CYCYGf9fm/GCmlMsLd6RN29+92CGDSW3vVQ85emmMcODaeX
	v8OvQCDA9sF6XbSWLUbeeBEaM1ioyVyuldfDU+3xwirseRTdHB6CH5VP4O3nQaKXZGkkG5h711s
	e1dLeKBN3DbePwiIRMR+1RoMpOeUGbYBn6wM/zxPvD1hnmwuYNNQs/Hcp4fB8NLeljlM=
X-Gm-Gg: AZFdTZd7NYg3gxyQ/wThVsP2FSklkecOndfy2j+g7OHx8XB0VtObWztE4fyF7ItOu6m
	cCHbQMkLWh+9Rt4MJRdBOI+ffbqfR2YQpDdFwmIvbV2yfYnY0hFEUh0aBZxaJ2O1HemwJhK9O1Z
	RBqLZvjpzEJEdhMt+tnLOYK0LQ0HEzRNozKPw81Co9iZKmAvgE/rIn4YMViOKhf4qbkZwwjSqH1
	Q24fxjcb1bAmxN7uMEpWeO/EMSFAdnXTZDIycBrpg6fWpGYK+t0C169pocyw4uLeEgSQpLIriSr
	ZaSdkuqTupdaDaRH7CqIqfHYxugqxDHCWinT9sxnaoch6Zt0xgoXnFzzj6fJNxM+c3IOF6rba+p
	YCkGDhidHrbffOz4reRgqyLyD/A8eYHGirSAd5V73I3OZ/YFraL9AVvzj8RfRpJ8Z4kmt
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245923a91.29.1796605855247;
        Sun, 06 Dec 2026 17:10:55 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245886a91.29.1796605854814;
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm14155578a91.2.2026.12.06.17.10.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Message-ID: <cb8ceb75-821b-48b1-9b14-7a4c1b41f8af@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:10:47 +0800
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
To: Joonhoe Kim <26rote@gmail.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com, james.clark@linaro.org, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, leo.yan@arm.com, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
 <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
 <20261204203455.16-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204203455.16-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -kWwHK3jBxAb9xksCJrAK5yZPhvY55TK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX2HN0h4ceesKV
 uD8VL0/rOBFO+YnOxRtOMYXM9QCeYiGAIhCDXEMCQ7w/uQBQTECn9ZZs3har6re0JAFhUHOakma
 GQXUAoDtcXQuqokCZHGk82AdgZJifbc=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1607a0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Yi0U0nCl-qdG9Gu2zWIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX9mPKn36m2W+5
 iV6fBDl7zp99nztkWsriclBjICn9nEqEEx1tqRkKEZZqUV8ZRPKExyuci57bMVO5pCDWHzRG77A
 U8MMGyZlzsKI8r1DETWre8FM+EKEGoUsjezwg1AzY79HNr0gJTxEvwux1WwcNpeDrY8KMJXwCXQ
 UPEFdrgwv1Kk9pThU93tBZWdpH9X+/u3MOkycdKC8BgXnThQdvramA3gnaQqZjOZqciP0/lwztE
 2yMhjsPpe/KXvKIaFiP0QY5yg3f8XJXj/lBkIP4rx5uPeiPtaYgsloGVhseF3TgZclqiCo2ITUx
 xdMURkPVGqDkuTgsRqQwCZCRZWlDcoBYC5TGF/6M96iKslZcVdhg7PbXdwG2qeLJkm1DDO94eBT
 lPkZ/PwGqCZnctO9v0Bw8ut6K2cuwe/Fn3B63FQhiJKJczE36BzSLhb/1kPYreng+o6FvFyPwh0
 7yedh8vM9pwqBIcxqRA==
X-Proofpoint-ORIG-GUID: -kWwHK3jBxAb9xksCJrAK5yZPhvY55TK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001



On 12/5/2026 4:34 AM, Joonhoe Kim wrote:
> On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
>> Do we need such DT bindings changes ? This is indeed a documented
>> property for AMBA (arm,primecell) and is used by the AMBA bus driver
>> alone. What is the recommendation ?
> 
> Hi Suzuki,
> 
> Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
> does for its DCC TPDM, so this patch is dropped:
> https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/
> 

Please mark the device as fail. The root cause of the issue is about the 
power domain management of the device on the secure device(commercial 
device).

Thanks,
Jie

> Thanks,
> Joonhoe Kim
> 
> (Resent with the original Cc list; my first copy went to Suzuki only by
> mistake. Sorry for the duplicate.)

