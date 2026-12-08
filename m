Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713616;
	b=1TpcEG6MgmgxuvD0eiFu77WSHPsO55hbs5CigxDDgph60uJZnzsmRwejAnYN8tBtLU5a
	 gS0BwsCqau1tv/auw9B1r4H3ju1hnLWtRr76tZN45W7a7S2tP60XEn98SPM40Aq+o1KJW
	 Fb/Jc0mwaAtQwiRvDxjEr8SjxwPIiwyM8fD6deDyTlyzTq+n5+ZBiQfCR6xOtCxGpSpHD
	 5JrRVNDpaueXd1ZqAYdxDIwBaOaGc2o1kV+I/2zVWFC98aHKUatBUDnrZKulzkdRMhn8S
	 4468HzNHLbNKrZYYDp6fR4/PmEdknQny8iDWNX9+n0ED1MwNYb0IVJOh2pEjaXtuwMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
	b=tkA1T2e9bwzF9fU82NK4MlD5N3rzNxj1AuL5Fx/+9u4ham0rCTdMiiGSD/p4yGsmRAOf
	 PzJ1Lv+fb+1R3hhEJeEb0i7KgXSQg7F6sLxvSLiTSKZUTPpgzYfOXx7mtf4iyiDEJPRkw
	 O6d8VqDEjI3N5eSDFIlZOS/MQpg8VGDPMNl2eNi0oze2woQNldHJyYvIjSbj2uMPVevN4
	 DJjxELEGSAd7ur8apM6y4qUGxlN6QJbmDvroVkTvQFy4Cfh/XOASXo0xO8+J1WZ50biu8
	 inUdsBA4u/9Z7xJooDMIKgFgUB4KrKLYCwXgfrqKMh1cpDck/Q2A0fWbTjsAFawyfsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2SGvWdL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9NPRyiD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED413606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED413606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2SGvWdL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9NPRyiD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B869oUT3223349
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 07:06:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=; b=h2SGvWdLc2IgUzxQ
	Ziyv1yAf/RxUZjzxnWBch+cdIsUSmjl0hcZZB9RO2qSdwZBQsqSdRYV0erKen8I8
	hS+ao+Pt1ApPsZeej5DG7MiRuIp2NNLui8fWN73tMd40IM0MrTZXdVoUk5uzcT7k
	3PTtqa3D4/QoHtYV5nwA+vNrAXX6pxWIgGrva+6Vpien/eZaH+3jHfJCBcMoJpga
	orbsS8yuGcRctghcbHL+/Cq5SC41PyN5V8u0xSR6FTxxxbJUUi6+0ERBH9ZHHcg8
	cLR4j+Y8BvUiHbRnT7KOQfXTk2GfVCyVU5sl9b80wIbSXagl4kKfAaIvY9NsHsym
	3V4tRw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsmqsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:06:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so7418595ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713614; x=1797318414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=G9NPRyiDM4sMPdi5El0zs2+3TtrJCEdgP6/wxC27S6XUrubo2lIFpYVgNWwcyPnAvS
         Q+pwz7yecb7bN1SKBaeSyGfcfOLvTAOyTK6EmG5W5bR4tCjr3bMOQIfDJKDz4efXICBP
         6Ausgxt8D9CaGWlZSbgKCDfqPviZFnWnigW/tRSjqjrh/EkciRyEfcvWlr8My7dIYRJz
         DEz6b8mQRo7hSreJt6FIyt907Hu/xgIrXpu1y/H/x4mtn2AOdPSoYPwB97aXRBcwHX3n
         C12ThTyNJKIlASe3mr6GkblslyJv+kgZ7ZZiy1JpORnmqbBIrDpnO63Hb03Ljrp54Px6
         zOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713614; x=1797318414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=RVnRymfB4DGDt0DVhK0ZtiTfQ9/vwlLDw5gde2N0Ul2g43kM3n7khFFK8stYoIgubC
         TSsvhaO5u3Hta4+LnQaeUyZNjbgtSom0wiymgfr8L5JBX8NfoELLdQ/2/yBL76HqvA6s
         57wREVQSuEticFaE+cYNAq1XyDnPEF6Qqje1OFtnzP3fKsOlElhZ8PEgG2lM5Jld1NfK
         MSYjYksz76CGWq0L1JtFRNEPIkRb0PdHBtNSep/qu0l8/qpOoms2qr6GsW42Duc0Fsd2
         Fn8mkStVVtgaOraPNcRUFe1ioykjvQqBcf+TnBI21kmEx8P42YdCxY3kDy6hH9QQu+Vw
         6XSw==
X-Forwarded-Encrypted: i=1; AL+hErH1MclgP48vizw6RBd5eI8RYn6tUerORjR/r0simhJviJeKGkgU2VDG/r/TFBSuK+WiRMznkLlTmaS/XMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKnovLuW3r2BpOhtL9GJu+LIxeKzojY9CI8SeZL9/h26oWzcs6
	dRmTES0TgGHOAIKdYvHCcw/3sFibjcZKnCfxkxQ7tbMvYOSu/jT1fNRRBBs9XDLzBWV8k5JDd1w
	U3NXu3VjDLarG+niMTaOlyUyRcQxlyFnb0RA/bWtpEp0w+gu4mEQHR5EdZJ8SAuwAtEM=
X-Gm-Gg: AZFdTZcUUeqe4VyVPMWV/fKt7zin9iGhnjlSIMMEwDNCyurGS49UDobCp+8vOGwSvKU
	n/M6Noe0Z4yNBvg3iuoPUd4JRSfKlryPDYiTtCpXlxLOKHF3V4P3jL2z/mLoWyplQjx3YayVPcj
	cicMHmWzvb99bmcA44dSor1n90W6c9Vmjzd0kXoA26DgPlKt4BPyOi7z/8pxMcqNLiHkO7iPNBJ
	f1Ct+Nj3zyfUssxcVbhezaAMhz4kKM6We/7+oq77hV05qpMI6OsLRPsGsC0ldJwWi+LAGsWVPaV
	3+xizGUPPBKPhr/QTLuetuAFgKomZCU+xwja1Fs04yeRJLwOWQB4zRgGOMja9Fl1lX3l3+04xrY
	uKdlRuHZEOg/HO3VVHwSmN34ZXBd5tBH0ExLWN78oRK5B2Pk1Rwn2e9t2JMucC5057PV8soGJdL
	mkBh2n/ZgIXxtftTNLJ0fpkF9QFtTyZ5Ra3HEv5xkoVnPuJgxfkieib11TWg==
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710765ad.14.1796713614473;
        Mon, 07 Dec 2026 23:06:54 -0800 (PST)
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710455ad.14.1796713613902;
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Received: from [10.149.105.41] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm62170015ad.11.2026.12.07.23.06.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Message-ID: <060a4cb4-c766-4f79-80de-01135185f80d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:36:48 +0530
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
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX6JEYKmuNKgQm
 hIXKFXPn7PPhd0EFJ41eFXEWei90aX/CtsnUtZ49XO1kqWEcVimy51MG+/EgezvqYuqOAbJrspl
 +CVf2yS/5qk1h/LpZuTtA80j2B+Csw4=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b17ac8f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=v8M19bUfHcMb3K1ErM4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: oCeLu5ltJBLal7uAQJoaTnGx5h6PySM-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX1NWzLxdhITIn
 Y+q5eZZCj3m8xHMgELUr2qdD/3BY9FjdHOHu9l2qvMKAJ+dM7mh+7GsenYAr9dHMUODoYT/6lOQ
 21viWwK2e7Iwshz3FyVb32AGqzvpcUUe/b+zBZbYGeQ5CgEHXOMSb8/QFNOul4i7lXisI2wXQbD
 FkW5/OUUhcIFOPMm9AOdl24BllQDu8zxFfCgo6h906sofSZU1ehQFEx3PPXdRVD9HumRKcWuaR+
 9y5OOMuOxkSHobE/M4pvBDVQbPKQn4Mz16o/GAiAdtTOAISPTarkDFNT+UoDxv4vWsHkp8jWf4c
 oJA3Dhdf6v/MP/8IpOn2Z9wyRDO7YVl5V7sejm1CJ74RZzyge/YtM1VbJB7pqwhQopzu4A1+pKe
 HaVSxX4QXaEK/RlDwhQ1Pc4kpnBVHJ26GrnKrqvrdsU+EbEw/2h2CRNv+kFFgRreWnF1WIlJhk0
 kYc5A1SVTZelS98ZCzQ==
X-Proofpoint-GUID: oCeLu5ltJBLal7uAQJoaTnGx5h6PySM-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025

Hi Will , Mark

On 30-11-2026 01:32, Sawan H N wrote:
> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp == 33 yields a tiny cycle
> count instead of a saturated one.
>
>      UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>      shift exponent 62 is too large for 32-bit type 'unsigned int'
>
> Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
> exp >= 9. Return U16_MAX for that case before shifting, which bounds
> the shift to 7 on the remaining path. The min() clamp is then
> redundant and is dropped. Decoding for exp < 9 is unchanged.
>
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
> Cc: stable@vger.kernel.org # 6.17+
> Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
> Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
> ---
>   drivers/perf/arm_brbe.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
> index 073d14584741..ee096d8eb2e5 100644
> --- a/drivers/perf/arm_brbe.c
> +++ b/drivers/perf/arm_brbe.c
> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>   	if (!exp)
>   		return mant;
>   
> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
> +	if (exp >= 9)
> +		return U16_MAX;
> +
>   	cycles = (mant | 0x100) << (exp - 1);
>   
> -	return min(cycles, U16_MAX);
> +	return cycles;
>   }
>   
>   static int brbinf_get_type(u64 brbinf)

Any comments on this patch ?

This patch is reviewed by sashiko [1]

[1] [PATCH] perf/arm_brbe: fix shift-out-of-bounds in 
brbinf_get_cycles() - Sawan H N 
<https://lore.kernel.org/linux-perf-users/20261129200217.3193798-1-sawan.n@oss.qualcomm.com/>

Thanks,

Sawan H N

