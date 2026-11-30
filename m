Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027105;
	b=sS8MYV8I0pKPey7JHdctghCFJtYmezJU/P3xS7w2BpMYH9Di/MOVkpccIi2HhI1wpmwW
	 3DjoeP+8NNG5InOUZP8oZcegPMef7JZZEizrQf2mLlTpJu4N106v0bNDo/sOyPZGL6Vie
	 j+U4XCUBBZCr7pQhz4SlF35CH7xZUWkBv+QFMq2jd/PRYgaGmF2RawDqaxFeJrPQDIS/X
	 TUSNOmZfz/h+sjEqYyAIBFZqEnagPsynWSTVh35MXDzTg+opXkuzitOrpU0qBaCD1UzOI
	 yKkC5FJif2WtyGul1ELlNZ9CkA3EouJ38F1UYlzY75FWXrzu0Fu5qxQ8d5+dd88X8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
	b=iRkIjNHPZP9r01lUjm3SRF6CzeDJIrH3IT1YJAjLVCHEowpbhWcKlQ76o73dkyM6kGNB
	 h2AL13pekXcDXUqPsG8Nk3v55nnFxYmseuVPwTLoz9Xi6Ck0QciCbCTuTlLaZWO3bNkZ4
	 LAohqIQC9YoF3VkxSxliwsM5NdNYlTfAYy0xuJkxxXj/HP8QsFfrMPCzO+IXbDqVwNPvH
	 2m2NxBCVSkZ76aN5rSZnd7TZdrgeeYC8lqw9gmfA8U/LXZ+5NG75ND9EApVL6emDThsE6
	 rNffO7SKVEZmkHp9pytPxkpxOqt9LLFdZCPSKhtSkv2ly5mFVyhi7HuMj04FnkTPwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFwKJaHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk6MgNMf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816A6606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFwKJaHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk6MgNMf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUSS1298872
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=; b=LFwKJaHHBnhbaVza
	7jronVvgk4tNAtpOvDLpkPldkNSGZiWNlPeooup0mrezY+d+W9QoIKk7eJce7G/D
	nRaPM903ofT7AaDqPuQLlnUcZmm/U0rUsUSQnEFHJqaNfPHFzKVfB2IJZ6kMhI5E
	BGKPB05JdELII0c83ygNHB0KhiI0u66lAQKDozDwQUCTieIZ/BZyYP3VEuA3Yu+y
	PbHbtOTuxgl+kTamXDVc3j5Gtey611ucZ6OBsGg/3QhEc7AkjZq7Lt0SBpaQUFXb
	FWydDyhu20whtikpdScAU3C1aYAKcjplDDWLLX+y7J2O2exK3qZeZN25z9gKaJag
	Xlsc+Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7db7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:25:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23224731cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027103; x=1796631903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
        b=hk6MgNMfKABjYFSNmia2/Zti6i4KTE9zUAMED1YiEUXMY8w+6UNuyOtLBcXXyok0Wq
         ga5yWbwp4njxQlwihqWC9wjb23xwH7iFWS/cVcmlfHwFF3gdBf7nNte50eBXU7cHtfq3
         XIY/EbvqPFxrDC7rwxTN3hAFvMaoYvpn8TCoxKUVoLneCJNWVehR3ieowxd7D3lVTBxI
         bE3tCgz+nWR5gtL77P/G4GfAQNRV/7DKBca/kOpnMhkHbkexvVsrFbRBhxXECl8FByvn
         YL3BtouQcOVL8H93YitmD1uvd7hbwVta7pQ8BVoIROEojg4CptSbMp9W68y3SY+ptkSq
         OwSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027103; x=1796631903;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
        b=WpQW9noG50Bu3Ipl+sDiYBsdsJS8hKnWOkA9XfafTvZl5xixzlEL8vsiwg9X6l3TnB
         M+vG5APfaFYTdUdg4I+EsQYKg0Xj8QeMRY2pBFgd3RufjBWP1R6PhOOou5dmmaQ3CL6C
         aLYW0lElJgiYjpCpzK2Z6nRgckr/9WF1JHKuUiDtxFYO6fl1+cwLoKWtk2IPDxCP6IzF
         Gizc8lgYfyvhVVn38W0qEF2194L3g1drdHHYmis0vRfpya3DkS5OaEiDpjpGDIMXJ4vt
         aZFWyc13VY7TXkHpscnj8SPEQIrwQuMLwZaAXOs8LWWZIAqUNw078FrAyzqvw2Rw34D/
         rnqQ==
X-Forwarded-Encrypted: i=1; AL+hErHz+8r1pY8drraDttocBGmUlemctnYFQ53QEfWy4OMSiNkRM8yfxCob/XnLgPkBk+74xGeX/SdraquaHjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gdh7amU1PIQubn3Fas9cIaT4+vaAK1dOBJ7xZUMVoblIdfMfD
	BvEvQh1aX+GhhqBypqfEjXWC8JQUklUNil3Cb9Cza0aLpQp9ckkSpgfAUDkSNlNW3lNOyDW2cUv
	QsS81ifLhkcgk52+kfsXRXq7ieBVK0PO2LcTbXk16IOKCFv24tTdc26J+d13yEsPUti4=
X-Gm-Gg: AZFdTZe+BwBn3Bv6R++GjiX8tyLdgX12J5As+dfwoGDxhBVE2iUuK6+5rTPdCymJFMZ
	7T8AdRp+s8nptYAlkAjTc9xH0+2SANA3+LE9Ht3s+lBHOFjVwDlqZxzB8OZXLskjwtIxfEZATOA
	lYAqBQofduGarankTs8F/BLTz5MXuyjwHbRW22Fxl4gJKTqCRempcSmUPCIA/kDFiFgapBWxuSA
	2CLeU+xt53td1NcL13Vxo76ZETO5B3qaBeXNG8eGNALa2gY1JF9OF0W/fcHxdACW4GEnIoiS8d6
	oaAtHGHAbw8ycbE4XprCjIffvJ0PDvYBgU9h4wXUKvz2l5MEYfFzvuS47ZKr+7+71bhOdaOx69l
	iwi524d3nSMnCVu6yYpkuZwUTCNJ0b5RQfdJwB/lZv+e6+xejTg93N4gW7nQchrOABpJRYmo=
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr702794885a.6.1796027102752;
        Mon, 30 Nov 2026 00:25:02 -0800 (PST)
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr702791385a.6.1796027102319;
        Mon, 30 Nov 2026 00:25:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fbf0esm14062227a12.23.2026.11.30.00.25.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:25:01 -0800 (PST)
Message-ID: <134a9277-97e7-434f-8bdc-bd79192b2d9e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:25:00 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: use the platform device in
 dev_err_probe()
To: Cong Nguyen <congnt264@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128164039.1831620-1-congnt264@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128164039.1831620-1-congnt264@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2jsSnCgCtqiXWGhwHscoUXi29tKRUY14
X-Proofpoint-GUID: 2jsSnCgCtqiXWGhwHscoUXi29tKRUY14
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d32df cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IZnxlIq397hjSffwkcoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX9BMtU+MWlzWy
 mbf6gEdU/cVFXvZhI9R2AnjeQl4xmIn76owTQHXxyEDVFGDp+DoNN9ZcqqGFCH4MlLivc53nBnA
 QL0WdZPUBquuVtmXF1kTiNl4Kuz5AbQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX1RWfQw9sWpvI
 g0xcHoMy5Ji6pGl5j3bmHnSoy/jHJR5Je0PJl2XQvPc1aZD3R/YSidzygYJxnyaVa86QjJBXax6
 RQD2jhSMNId0I3RZFGVqB6t2DLUxzdJTtLjX5BRDGOdZdUOiOOAB6F3KnKFyQZ8CNgSnSzMM2NT
 /K10RHL7Hf8r0qIM8A/R7ocMu5IAZVNJLawYkay9UJzuz7A1oyj1Cme7xg2nAPktbumVkAw6syA
 yeXASh0gwEEK/yEB6TbJdbEGAyW9fhDmoz+BzPj1CBkXHwWbDMRcoYLPZLD3N37aS8X2vj8Yxza
 +V/v9xVjrzEqQyKiZzDQkQBnEOl9NRT3s2S+nBUNefLhXETzrXXbawWi8q5nxDRNgYyKRmW79kz
 DITB8ta7pqMa3dNa+1MNco2EzdMOW3IjvQinnswZGPbhRtbi1nW0bif+o1c2WRKrtpjTruwy3A9
 mLDb/SXbsDBbpvzjUVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/28/26 5:40 PM, Cong Nguyen wrote:
> When the short-circuit interrupt cannot be found, the probe loop calls
> dev_err_probe() with vreg->dev. vreg->dev is only set a few lines further
> down, so at this point it is still NULL.
> 
> If of_irq_get_byname() returned -EPROBE_DEFER, dev_err_probe() passes the
> device to device_set_deferred_probe_reason(), which calls
> dev_driver_string() on it.
> 
> Pass the platform device, which probe already has in dev.
> 
> Fixes: 390af53e0411 ("regulator: qcom-labibb: Implement short-circuit and over-current IRQs")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
