Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590468;
	b=PcBeE/hq2sjRBq7lkIxIXXPzRwyaHvZcjAjQlKC7M1yYgY30rSyrtyOhW1uvcvwqGfP1
	 1dbMHfxcpd8VXqLPOpCpcZ6v4cwr8ys8XTgekAE8d9tlzOii5RdYUSQ9zni0IZGx4HWU6
	 UZz5rl8yfPOa/rer9RHGSGYz2MmIvvJGdBnzjJ00+TMAG3RV76+bLG7XECZvmJFGDFcXR
	 hKZ69Z3u5AQ6EagNRh1q/UmHlregt1RMEdsv0FNqMGaQqa48KOUpbjxqgmxAsbIn20LqI
	 W4NyPUZzXvxbP0frTV5iryM+lrHGeGMg6K3xcIGJYqo6sRPpytaGf5QJBAmMdkqRplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
	b=4InaoDES64O8bYYUAAwO1Z7sJDhJnYTlX9hn2Vo+7FVI9zyNMfKvwNFXOkXUotyVshG0
	 8/Vg6V5TWTxGMjXqOvymIUn7OjWr4tSxpp7nNvLdioDPmKNFMAhCt++Tm77ScpUqBxsLD
	 Wn4AVw8q02Z6mVyJu8HmJus1H6j/3LP6n4MDUMDLheIoBNzVVSLIfjkAum30PMx+G40Ym
	 LN1ajMWAPL1eAKn9QlLFu9iYWxR/fCHETjJpfn+NmUrbtRn2XtPEoYBKW12qtjNXH7hA2
	 QQeKdt0QsduxwKcAMDx0ZP33/FbbHCiWbUIYSAL1HI0KJDJNpPM63s6n0wtZrZL+Abg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55712606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55712606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QfQU3768003
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=; b=FheC+9GlkQKivtLi
	Zc8V3LXlKFVQfRMefxcXedV5kVH/GmWhORfnaRvrTvudU7++/vXLdI+EZjXZbWSM
	wxLCG5vGPsxF/HrI6EvEQwaAk4DqHD63ekYeCF9Ue382EmPcFPCm5DWW6iafX2HQ
	WOoTFOuFMOVxYeXeXvpZ7L8lrV4f68wwr/TT5Y3LfCcnDg/m5DnIJvznn2xyBX6U
	zmSmT7zVJ28Eh2ao5pFnrRHXxIku4P9RxZXZwmBPgf00TOJkhRZyMJ05VqYcBB4t
	F0+A962rjvpb32STWnbTr9xZUhCtLm5ki4AjGBArBcdbv+fg33l/CVxiamT7LIOC
	UWN4hw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vb6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cb06009daso31523285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590465; x=1798195265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=irO2nMR9CY5GIEbeqVJz9SYWRjpCbkJRV9PFBTejkLByy/9yr2nlwyaZH15w+ZVcZ2
         usE6V8of4tQtXrkOzxFsQ8H0AKpZq34uuVbSTuQIZ/SirtgybIoylNTgpuyFfFlWBHfa
         Wk7b61xPKxCq9q6yLYgtnm0a/mXGyXnq1Ka1rDDZdXCjTv2shyUblVGme4jfdMXuD/iB
         btpT9soqNJDE+2LUFlAJ5e2qaYSRwuvkym7Bqx9W3B0aR312I/tjA0XGjYOuw9qbV7Sw
         H40XzhAeoCMT6JufwF2B7wzJXloh7pBw9/dawP+9wd9CXtHx8fpD1sVSQs56QiXqomEk
         cvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590465; x=1798195265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=AuSy2UUn2mPfYF8y3xLMXOzy4vCTGZ/kkwAPk1s56Qs1nUD1YIj4FzDx7EnlYFbui3
         LIgQ3acOYlKP2I8OcFTA7b748HyIaNYuJjPwL/1hv4Uy6Ibt+4Q8+EHkSjoV7i2b5w+q
         7hJh4bjERfVb6IrYcNX2+xbkkMsYMd9C9PMnHH1NOx5o2tWEfjCJxBdRZBWfNREnW8yH
         oF/4tNLBQ0zKqOiBXtXzrdDu+9OYMYwtsanB3JklFCGYseiqHFJ+L6zPEkL3jF/6UZRF
         F8J8GKcETWPysSdHX3P0NpKRP86Lc1mFOjfhgrX8ttqlHzUpLwtrWTR4lR1BURHs5nkR
         kE0g==
X-Forwarded-Encrypted: i=1; AL+hErHBQW44wGtWqG2GwRIsHSI9iSUyx3hT4KBuB6U2y1iwQbmHZWperpy60R4PrZ6+vH4IeryMbxCVezP57PE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG56Wbw/rwLFxopW8iR4lkynqwnV1nqRprpw6u/Ox7UlqalZaxl
	DZ43C69NIExG+e3ZLrFvfIbV2Oi33KHv3PND6nLfwAggaJrkzreeCi1InTDppoK4Gsk1iGyVIWV
	JPcMn/iCnP0MMbb5ZugfFM8YUnvb7WZLSyXJuMQKS4mH7Tit6wl5K+19F5Yt2bgDGb00=
X-Gm-Gg: AZFdTZd2cwn8vY3Q9VDw4Kf2a8TljjelfykpRKmtAW48Mbadr/wjbZnTgvf4bu7lhIG
	J33QlKmRvIjbXrHH1H9vksxQyZmH6720TNr/TJiBmbRXtCQHwLx0M1AQygPk1GQFCiw0+Q9+qfk
	uaOuyaJ06GSVRz4R2R6HFQ2lii3JQg47Bu1nNdbiyPZpnkeSzenEqsXOATUx2Zz1+H8MzL4kfXB
	sRjnXKd78s/7kVO7N7MmgfOjIVNO8J45I1r2cXxAfb7M5Z4x6Ocwhzu/Ock5FKGPaJcZ+132JmN
	gYICoLTACBhzTLmFBO9HCtcsa6torm/auRjPBPWdGkogTSdW6vRdBFlaboFrDgq2mdTV9DrJRvm
	pgZ7YpMwG9OcaV3b17ykkB/hKlmaRlwAu8abn4h4MavAU4VkN9aNeBlMj97+Dq/8gPLvlkasYg2
	GWl5sAjg==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811889385a.6.1797590465456;
        Fri, 18 Dec 2026 02:41:05 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811886185a.6.1797590464892;
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3905198a12.21.2026.12.18.02.41.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Message-ID: <492e403f-8cd6-4a48-aa97-4d8a7a014e0d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:41:02 +0100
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
Subject: Re: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WGouKPU5av8ioq5AsfkL3FhQnehmB7wo
X-Proofpoint-GUID: WGouKPU5av8ioq5AsfkL3FhQnehmB7wo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX0xC35zynh+FJ
 bA1cfoW+KhO9ysRPeqsV7Hv+3B4aMmkPzBgyrjpUeRaDEELXM03+92mKUDgjAVvdqlMyad/sfU+
 2AnSXKCsc6Z3E/+UHYIZW/VxxfRDGKRExgKgrURTwN3Lr4Au5nXqfIIwURNygyWFphWa2ixnouj
 uafUkBaYG8Pd6O+uYccHmTmKYGAQcyAaEa9ScjeoSKzm4g0OfQX1oTA4FVDC3BAM89ZaLO8rU6n
 HbXoBtvCO0FvXSmPUWDOZYY3ELeMTGk9Lf5AtuBR0AZ0rKwNMq2VhpoYFWQRk/VqwdZ1UCvmMa2
 Wf7+AB+iVisTFIr0LocRaj/6e/XfPBimIZDwcc4yb3gi51ea5SDjkUlsByKvuVRSw6e1Rjq6dSs
 WFKxkyufUXEgMyE39xIzNJJSkGPRjGLX/FAfBRt6evb0p+6tfoiC9xEqfjO8d/TFTeKc1rJt+P3
 h5nMGWqKHTHSItUhF+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXwr2Bt3Ww7Seb
 CGqYZQxrN4gbyiBI50MmvQemMuw9xaFZ8dDHcN59cpL+2GwgzEW4mGdQoT4+S8ytkf95CSDr83c
 V9rfwoeeF7VYwtzm3q4ub8Hd/mF7XDk=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250dc2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=eTmPQc-1Utp_Pc0Npa0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> If gdsc_register() fails, the power domains it has already initialized stay
> registered with genpd, while devres frees the regmap they use.
> gdsc_unregister() does not help, as it only runs after gdsc_register() has
> succeeded.
> 
> Use devm_pm_genpd_init() to remove the domains both on probe failure and on
> unbind. gdsc_unregister() still runs before that, so it only has to remove
> the provider and the subdomain links.
> 
> Also remove the links when adding the provider fails, as genpd does not
> remove a domain that still has subdomains.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This reads "I didn't think of touching this area until Konrad poked
me and said it would be a good idea" whereas what happened was

"Jesse thought fixing this would be a good idea, and Konrad
suggested a different approach", which is normal during the review
process and doesn't fit this tag

> Assisted-by: Claude:claude-opus-5-5

And this, again is deprecated 

For the code:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
