Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434737;
	b=X0tB8wHXMU1/rSV3qxzTzLap5HWIFqj7B5+013LDf00vd+K4xs7OErdYp1fJ6vDwS/XI
	 b7xZ2uopw5VeIO2rOvFVYzoXx3s1eTriXy50jfwYZtT+TtILWoIbt1p1GIGAml5h80J/i
	 zMl6RezNBOGEsTrxq4MPFbluBv52Ra1CK1l7bBz4IrHXSGTe7ELfOqNtcZDg85AlCqlSp
	 1FzUG/PTmx7xnDRMH7ikQm/n+C3eBFZoBEMSJiXY9lAdbY899U9mtXeWPMSmFgaQcL+05
	 8TY+iaZhaQ8q057+sDPtjxkId+JeKesuMsDNokQ97cMilSZ8+n4NlQu6v261/mf97OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
	b=VrbhoFK4HSmRd43cP/q4FKNQOREd4vL3JRvSRxpXkzAq1hMl98XPnJQwDxJtX9Ox+VcU
	 VSlhnCm11FnKoGHFiigkBQMo9aY34HoMjfiqlUCuEjQOAd6MEqaPklG0hVIwewxVmMPKp
	 yCie1XS9zbxv66jJll5qpjz4q4swvgRd+0LGzSx6Pgg8WGX/BUGNA/byXu4+KxVPBiR3F
	 xBrnIlwXWsYPsxvB9b0U5/92995xAsK4i5OwJzlxPVCWexTMdu0m9MCuWw6gwd3YUIcRe
	 nmXO8c5vet1RFXy6DzWgRUboRVOIE61dteBs6Qq5asAsBwiGJwLhkoNdmU3fM3gVbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Phlo0DDl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B41A606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B41A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Phlo0DDl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHlbE1762040
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=; b=oPW85ilronEZZeEw
	gBO4MIYq3T/0sKfQnpQgxHqRI9YgKFLKtAAFKekRDrkeeq/U+IOEIYp/KYc9cks7
	Fr0p52+/VwjBJKjBv5gdRpuGP00/I2d4s2SyeOybPp+xL2yfkigsJev4ykXMTZr7
	zfaNbNtLMpG+yOUygspCeoOfUWAoii0bxJ6O2smxJCK3gADTDBj4XigobsAtWWeS
	7HNXlnvEQY9JjpZaJ1UfvLGUbw11pQJnm7Lj0DfBKniCGNvXNXVJkQ0SxWqYEcew
	mkEiq/SBvUfQVGv6QQkkdi6bZoQM75EB3tUpEjsKw2c6/VlxXue8535NRoowREz8
	5LfXAQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h08e9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0636d859so122901137.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797434735; x=1798039535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=Phlo0DDlPI4ALTsx7rW1snHnuSiwVCuqMhQXR8LjZTWFuBqeQIg8JGla08DqwAgyai
         jdChvP8gAF8vdz9RI9IgUNkoOKi10rsu2381TUMyNfg3l57uxyDp4TD9Ot3F32rcpw5v
         wDd/aDY86b2d514aYIPp6HmLst7ryT5POJ7HTd0W7mxDE8VKrPwqZYxR8dAEPGLcb5tq
         1u3O8bM4mK94kFxPBYgxrSpbcHPWJrq4ytcUCDKurtLWPnzPzXr0tIk5WyMbF3wL90k2
         8Ql1YU/5ysSjBh5Wu5pKUl6Bty0nfyfXIRgeJ6jLKEqSemy8aW3o7+/OrFIQ4r+3KUty
         2P9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434735; x=1798039535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=Gf2dJgATZopALWUFXbv7uCqHi8DE8h75y0p+3Q6v9t24VelJw9ckXwvQV1XLVrIxRw
         dAy27X0t3TaVz8qe3JiSo6wd6G8+aOKkTPP+nkn4qFMFv0HZMD+d6Wa5YnD5dHQHMepS
         mmjTquc8WyjDrb2f3Evf416BliYxqebZja9A8nuIwBwyVohZQqXRU3ykPqpNBmqjCd2M
         k+kS9yPCGKnNcpRYb1u+Ewd1NkeQQ70UezLjD5zWeywZJlhkqZqgWc+VCDMvJDLDoW1q
         VEWxCi/GaMpVHo31pD3Lt9O2JY4QuY5/hrBH8cj4AZqLLWZeuu3mjubY5Lz6gMWso//8
         JWJw==
X-Forwarded-Encrypted: i=1; AL+hErF9c+udOf6BdS70dOFS6Ry82tTvY5AheQLLht5T0MagUte5OETZvptPeIaVAK1cFUg+GFwjXTzGeZnk+W8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkCM69gSr1y/4FOIBrb5zvuDZKgS/un0f0muoMeoHC7D1tGadC
	+1iEhoHLMbg7FZcjRQ8aBKg23ifBYagTVqGIlD5QugtLDDCF3nOklyo2o9PXX/x4nIxMeObBviv
	jFrzqtKMtW/qsrMhqwgfcRhu9PLxivvse/om5cU2Go/MGcaEc6OpvVJhG9hpkXD85vog=
X-Gm-Gg: AZFdTZdU4fzI6wwaA0uer0/RdXLRYv5lEAjk5/NNJfNULkCvOdfGEBXdoN7V1IrHC8w
	uRm6ADGUZj1i/8jREbTBDYmAptcLacxeXRdFntKo+hG/d96X8pJJrO2CVJ6g3uEoT2TcQrFsAzy
	nEdatwaKUy416C1Oms+g/P4Jlg3Jrb01DfJ7Lq9DwCp5+lbPpUQOgscwU4XmdyqQsttENUzEv87
	aCTq/M6wIca1UCzCOSN4lgK0wytug1RSRJQ0TMckVDICqL80pXDqhlaQRCKhyOQ2Qamf4hTkTG2
	Ml7mwvvIROwRq1pe/T0KLicnGGAnL4FtP7swYbhQE9N+iEb9J22QVAGcpz+dNByb76t69VS/3Zi
	8RdNmcjh7Ss1MCiK+4StdGre7TAObYUzbxOzSWZKeHhBTHOdOTsogjMmTeY+TgXMr2VTRW3iRhF
	xQPOZKHw==
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674303137.0.1797434734484;
        Wed, 16 Dec 2026 07:25:34 -0800 (PST)
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674229137.0.1797434733723;
        Wed, 16 Dec 2026 07:25:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1855824a12.20.2026.12.16.07.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:25:32 -0800 (PST)
Message-ID: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:25:30 +0100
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX1Ff1QJnML9KG
 xy0NxXyaNRHo3Dt8z5St5FNgBZjY/kJ05A5v9q3riPmodIuiyD/3qRIrSWCoI/c5V40+y5oOYZv
 OrftmFtbJJLSmEP8Ubt3NTonsTNbQCuNh+wrsBcxsqiwnIjK1ZmDV6Tm2OhQfQipu1/sNvkIVLY
 sYfqybmKNuD2el8pjuWOx/OaOHZ9HZwhmPR+nrX5SyUUKjBahtK7BPj+0EvclwpVniaGzgauPQn
 6tFY1KdfG6zsYirOtTE9WZupRILC6+iMRAFEwP0rAOCzOzBCl3sUQicliemL4+yV5PBMszvciam
 v9rA3UIFbxQlzXueUROJkgeyAxNcnbLJFX29NB0Ouoyampg7y9nW6xFBLC60Mgicx0vQU/Xq5ld
 am4sXAnLLCSwJdq3IfeJLUbwSIkj4aK9/NVKr14mN128rvV9+1AZNZqOUV0FXR6U3iM/5/cmX+d
 qRdtRgCkcrE/B6xV+Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXz++x+LGTgoN/
 P6Reie2WvoXusLMlWi8jR5DdJgACFlOM51kwOBQzVEBtgAFGHOEALD1Zsd3AuVhJb7gZrFBV4Bo
 cGE18/MeIvUcWhsWqItv25ZiA9frUJs=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22ad6f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9qJJKydTBXxuUsxtbRsA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 8FyszWPjkIesXjBnQ58ZLO0lEDccwqak
X-Proofpoint-GUID: 8FyszWPjkIesXjBnQ58ZLO0lEDccwqak
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On 12/14/26 2:10 PM, Anvesh Jain P wrote:
> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
> processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+
> 
> The primary processor is the Out-of-Band Trusted Execution Environment
> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
> that depends on the primary processor and cannot function independently.

I was thinking, can we reuse Shawn's work here and just plumb
the driver data in?

https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/

Konrad
