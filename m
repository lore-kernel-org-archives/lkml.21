Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342915;
	b=WqZtUdiF0zBm6a+aEbDZCWzLKV5nj09TnhDiZwRqb+LXF8l2W1A8hEbudGXGrJ/2bMQv
	 mffOSa8Rr0akh93a5KlmeXlzd8il5WI3Sn2r6LgPg2BeGhlPFwIhB6kX93YzvwggGZE8s
	 wypTNPoHlY2DypsYlr171ZjFBaSlzAc/Q9K8moGowj30mvgxTpvqs9tOZpMMFH2sRMnkO
	 8oBoedB+9/fzX0ies2EjG9ojzbG0Jqz8qt7XK9Av6usQVA3gNfm3v/QdXRuSWEjmgb0nq
	 ZRQuAtv/Ey2jXJu2U+VNxYLGE3OcMCdcgaaHSRzCP2vT8ergh4YVUddZ5IfUZZ/HznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
	b=Bj3D5EY+r4R/kIDSwjjoAUTVUQfpYc540OKm/OyGhUoMROWTiszd8LFPSgOyXvmeMYRZ
	 UgyMz8CKKDijjiHFBJNs2bjlPbOv9rdyQvDqQtOy+yOEa3kvIfSr9BVrcFOqK5bPRjIv1
	 6nr0Po2wP0ks7FD3W9MUvHj3t0U8gAxo+m9Ro/nL/xdufNu7b4o/GzcJn12Cz1a8CnJP8
	 lGz99MU7+APSKGgYdVaUHyD+n83D6HZokjTU6Ky/0u04yV53GLyAL84Hh/layAUmypzVf
	 kRjU3atQtPuNbdAc1Jvewwi6Z2cz87zeZ9o9vKLLIsT9TpTux8hwJfKJyDL5WDjpvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AA0606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVIeLvG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDIrZcOd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Wu4866884
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=; b=dVIeLvG2zE88z0MG
	F5yJIIJHp2+EOm1YN3lhtLZGoWvoDx/k5ZM1FXg2I0JBHEg1I3rkUrp6+MgpSK+o
	ab3iSc53Ls5xSzjuMh317ZhoG6rHnFc6MhvKuYqhaWYbusa4J4MqIEe+tsmznLi0
	gaU8n0NhOyHkmJWKLb1goGraLBFj4UwYGs5f28i+J8rqQh7k52K6SXsdPhx6VmKj
	7ml3Hee99/V0DiVKVifOO1H8PnZ8GXl342QijPQv91qKvafB/D+ULd9GHyB8Uebr
	l6qsn0OqnMJwcV+8OeVFUt3teUENDPdQsgoVkZlfceE6W6J6i7dZat9r+4aqkD7s
	F92j+Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a5gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:55:14 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1768241cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342913; x=1797947713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=gDIrZcOdNVwm2LldetJqarrM7SdSun3ZN1CvY/fbkIjXiM8ww3R98Yk3m4zaoBkBvd
         5E6K7ciZIBhbsgmuKM4P7nw2iRHWg4oxkVc0SQiBoHQ3qaaUH/Hibl+XkwxkNjD9ma6r
         MenCgSZ6z+lcCcNP91oJPNgFQhBAvs/xc40aaJmh6nBBifk9XCKlWKJhnnlZVD4hCwLY
         cofcm4sD6wgjbQn5ATi84LGe/oea5GNDRJt6/a+TQhVgNDp+VieRD0y+K3LrKAtAlNzb
         69CfsSvt3USZWENLB+9cFnb08sjCgMn0SPMkBX4b+4Jw2/kPDI44a82yvzqba6ZYJbrJ
         9qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342913; x=1797947713;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KtmRToqlzQ5uk+5mDamRyPE33FgDRAQqytFkICtu4dQ=;
        b=t7TI8Q32TyXCklIY++Al/cZ0IQyKkYaSdxXERNFBLDOyXmvdc8BCiuKKunAkupdddO
         5NCSyYrrZ3MqM7eH9hT72IeAY38qhkR/VT2oFfqDYjrLoh15ZRSf1kHzCD/bB8mM/qpD
         wWq1ZJIlq2dFa5n3KurgUAjGr3hI4mBHW8UhmJeL06O/isbuTgK+Y20tzk9hVMM/5hxi
         SSzIa1R2lYRHOdf9cDiBVRpAAGA8zUgqr+pF9a0pLHGqOWga2CBQUzEsE9QuDDGp21rD
         IUC0Efg58wn3CGYvMdmAV7/y5F5Q4IsoHfGA1er6zj2i1iYi5VDMzMGDqDfbjxSwTS6L
         pblg==
X-Forwarded-Encrypted: i=1; AL+hErHp0b7gqb2qaO4yPlX519v0benRe9+3AmS/gtQtsh/hXbRM1qNWBWBHjmRtZzK/nofiVjcP924Ole7HJcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9xocV6g0b/Ko6vF2fd2kGPJFZ82zDn3VzYd1bSJ13ukB5SpxM
	dTax0g7EwCGLKeWHzAlp/5rag22WJgidouUJLDc1aFcLR/y3R1jslq8xthNMKHV2Tn7PnaPoVA6
	8PLa/40KlIawEGlTlfZDLiT6fwnPVaO7P2r90Y9eYp6pv+7CyNp7fK97MAfOMYEmGcWs=
X-Gm-Gg: AZFdTZeuBS4/zTUYojq8mCbB0Jbfaso4O7ohU6vTuYIobjfpyp02uUOAVQWPw7izB5J
	inN3GXGFVcWjKmCXh2WbcbccKgy66oyrzUZE65ksZLXtVl+0aBgzmONIe7FWlec5bjhD9+xEpNK
	TyfDw1qsxvqwH5XpbL2Q6HV+cis6LlF7m+i/FV+ael3LCz+xsj9iDF/XuaMJHrH4HE9yRyVlMwZ
	EkydBPri2nCHPXBS6ICbRusZygM6cbUZU9H5TXP7dJXW9T63N1eoJ+8RvLnkVyreWDLYlsdNE93
	0UY/4i/GlMdVhYaBY8pSSOaFqQGOagnkeqDhghDycSux1pHZeishd769LfMnvBYC/ZoIl3edalj
	ujdogPYg691xXqUfbF8rZ7R3EHxoBJ8cE/wtGJ+VBUHkcmHvnih6XZuu0e3Ct61fXhqo9CHI=
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816741cf.5.1797342912954;
        Tue, 15 Dec 2026 05:55:12 -0800 (PST)
X-Received: by 2002:a05:622a:5013:b0:55f:df53:2577 with SMTP id d75a77b69052e-5603054a328mr41816321cf.5.1797342912402;
        Tue, 15 Dec 2026 05:55:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm742863a12.0.2026.12.15.05.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:55:11 -0800 (PST)
Message-ID: <ecb7e579-9f0d-41c1-81c8-d05da9722222@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:55:09 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
 <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX320Exj9yyewh
 7l4D8FKDBP9QWjpqlhXMrMqVKiPqOQWMJ0+lDLld9e00YgS5lVJq7jzwEzM1GxTgbyIhXx022Xt
 3jlYpSvgfeR7NLACe7pmY8GWWn/l1dImqW+j57tA2msvCbGLTlVWlUzrIBMpkCzNL8nSym8HvNg
 bHYRcfu1Rc/og9IyYdM0DziVJ0URIuJnYkQCDnbvjHE6v7QoDe3RcxJvbhssqwxaABSJ/AjUa5T
 rDAGQXkf+Tyhp18DCpBZol4VDKeYP/4EWzOwllGsA+pkJUc45m/szrTQA7CpuIgrzB3s/HjBapS
 mHF87GJPPLYoh8OPkGZ3TWrj3/0Ndq4ZYKl8CLRsafRhxcd4gEuMqY4g1TNm063OfL2D/Wb7Lx2
 PS76lR2Xw/OWhqHPqtsPf4fNpDvsxA2JZAk81blyIIIZfaGk0CIXZ7cFDSob6Q+jdiJu3zMQ4it
 9KOP7PiBiF0zzoJUChw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2146c2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=8BLFrtxI4C2ipGD1exsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX33kkUoJTOEQE
 edxZa7tjSU3En+9js1epX1fEyVX6VsnrXyi6sQck1dB5Z9e76XqMj7ybOiIJhFx7BmmZSHLB7LJ
 0G3adzEaudA+F5xykJoZevtGdSDbspI=
X-Proofpoint-ORIG-GUID: B_tkk1wqmI1HR-AKi6H0oehWRbo00du6
X-Proofpoint-GUID: B_tkk1wqmI1HR-AKi6H0oehWRbo00du6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:37 PM, Abel Vesa wrote:
> On 26-12-15 13:27:26, Konrad Dybcio wrote:
>> On 12/14/26 10:47 PM, Abel Vesa wrote:
>>> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>>>> On 12/7/26 1:12 PM, Abel Vesa wrote:
[...]

>   without this patch: 993600000
>   with this patch:    974400000
> 
> So without it, the rate is off by exactly the parent rate, as described
> in the commit message.
> 
> The mclk3 RCG still stays on TCXO though, since the sensor driver never
> calls set_rate (19.2 MHz is already the rate it reads back), so pll2
> itself never gets enabled. But the recalc is what this patch changes,
> and that is exercised either way, since the PLL is configured at probe.
> 
> So I'll respin and drop the RFT.

Nice, thanks!

Konrad
