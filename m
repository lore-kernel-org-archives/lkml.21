Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228590;
	b=M1usOUXKojueQU7aEh7SPysYoenu5FuN+n36mJ6M0zhrnzKSn5xNucBgJqLv8B7isM7m
	 Ykhebc3opAKAH4luxuNcTQPTYLNPW3J5PhYTOOnMPtKX8rBHulimdqyM/9/7NqHtl2woB
	 PA7jQsWn3NYxcmE8+iahOu1mkRAG3ZtKKPkBHQ1ElMfa99jOe8u5SU4+Vl6nm0inBich4
	 KCFz7/Euh+DoVBpF+l/zlYyXNQEZOUZzUG953SgGRvS4JVLznixR2XqcWjfaFj/prxzjU
	 5HOJuu2a1S6Xa2BdteyuuKJChn0+33nUzsx8h2DZeJxs8FmvLM8NM0KDTTPZZQQUfzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
	b=Vvd4MhASgzR5//3qOD6OEY643riq7n9CVlt1e6wFXQinZZW/GTPp7Ylr3rfbBMRJ5lNF
	 kwManNb5Z9E/XfjzHL8FxlEtSMch7YaQ0oLI4yHd6KenuICGe/TtOXioiU5hOK5bRxkV9
	 g3aJsOj+Rj9H0sZE8Hu8y/8+IbPcl0DXRU9GqmRJY3xoSZ/b7Te/iHmhDaJk99INawShx
	 rLVRKv8VtnS4pwMBbNTXd4OywUTF6QUOPd6A8dS20LyKq54biIS2HJK0Ign0TZ36aJL1n
	 YONQvxufBalAs30qUFnjkk125/IghHsIccE2zgKuW6GGYGVNwLZ5c//EwOeEI5JqGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66B7606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQMlE418685
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 16:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=; b=BAMF52QkB4GfZNHq
	eDLUkm2OexSxHopQ+HAXQ1ZbKC4LLvNGkTJ2lirREWaCCf/TV//qXqvmuwl8zuon
	M+s0DX25N0S0jCqiD1b87QlKZiuRictMIZhkJThBoQv+LEmWbhkHhwl5m/li/8Vd
	bKRJCjKT6qGFFqk4+BuPHmGlnIfg5xfmXXbaaKkprFPOTHSq94rR9yMhzTVm2UcV
	5OlNmNupalCfpw0dg4GktXp7ISHg5jEfvDWt0d2FwkKIkV4fg9Z0GM33snYALCXA
	hd/fwmIFhT4V361PloMXxcKeEmgfvt1PyRjWvqJdcYA85OQK6mU/98R4NexvRDl5
	mQgGTA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a19ce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:23:09 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c97957d83bso497270e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228588; x=1796833388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=SSyjnYcF5yMdToOI6csR9VIU7oe/odNkrMzyM/6w2PI2pulPX3at5VS78RJalYBFrc
         WNvWclPWrRj/zGu6FJObAwZIG/A9DnmmVOO5Gjnve9aRuYdBbTc+h+jL7BKje1yHP9oc
         oj0meqjs5naFWX1OOTJhgErhfEjTOCccWlvF5HAJO3IxdcshCFBQ0aAuR/FUmEKIkWNM
         vqYewBkyNGQOCGedBDwbypqiZkcSaK1eYLRek0W0uX7YaSlFWyyAZlUt/yQhBqnlghK9
         yx320sy/fPqQNDY1ZpgOpjUoJmh28hEn52Hlv0t2iKBDLBdixfqYB7QhJ5r9rwRJpkBH
         V46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228588; x=1796833388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=s7eIldGqpBmUQbb7sL9voLTJycYFCsdMBmPjbGbzD8WKHMNg6lrk9xlo71D7MN/ir4
         gW+7CzeL4u3V9DpmTDfHuSfrVWAy1Iqh6vCnTBG86EnRiTx3auwXeQNk9BDiWHQrj565
         ODaXgw6tmJiYKOnXXIqHUukJInQt9Gp6Am8frxMjHu9YVe9Mlb5V1cqs1IWo/AfFFPK3
         7JB4N2YivmNl7UIOysTzjOWlFFC/HILbORR/yPA2tnVe/NSd1t4GjAdIhLGQl/QkW3xo
         MAAZMjMlS+bPNamc3szEryfoxB0b19ROmamSb3bzlB7/z5N28AF/BxkaYHaTfMguLVlB
         NnKg==
X-Forwarded-Encrypted: i=1; AL+hErHD4T0dC3mbEIsharpsGz5t0V+4i+gWjvXYBcKEamBrHOPSbCdw99hPl6S2ty2sD7SCrXoSocm9OUNtOZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+Ymaf1W0qkXaL158TM4H+W7aRtCGdAF9lCZH7BOKbv1SgU5tW
	zwQn5CFe/OuJ/gRbSbey9CuJo/pdutY/LY5LZxlvxdizFs74z97GhR/iqVrgK61GipM1M+O1mH8
	RTEWDcgja0kEEfYrmwyClYsE1sslJ8zmsEMrdF+rKv/qX9Ea5XsalYYW24HP/06TE5XiI6k2SBQ
	s=
X-Gm-Gg: AZFdTZekwi8luETjAtBrPaXaIDxvD+/DEl4vtCCk5PeBxKdFgsThsJQn4Qu23CleemJ
	HIwrBmtckZ9I31tIfpFn7VXfz6CL6FZWIi2jComolUmXdqDGpYbLQjZhundznBbSgd+n63ZhEQB
	ILiaZMrsaDo2jJ2IYXfB9mwqC7eWNjWu8xgFufAcTAWJqQJoLPkR5M6jRoMz2Wk7p8ymY2nwUgc
	l7ep5lHNzjAvGsOyFTTjc6UGqG1+S4qY+FRQU20wDzzoJK2Wuk/otDdvosHztSVudr0OvS+hhnU
	Q2s5P+42cio7EQORvbXvwd5pS7rOkvXQdZy/c1fqQW2ZGcNBbqMHOqNlIAcYlDHU7tfwV+Eh353
	YB5NchgRB0yRkCFxc3d+i4udlipmC95KtFhAERVKy7nl1clHNpuXPQWxlfyWBwmXGhmaJQw==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494272e0c.5.1796228588164;
        Wed, 02 Dec 2026 08:23:08 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494228e0c.5.1796228587664;
        Wed, 02 Dec 2026 08:23:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1339937666b.49.2026.12.02.08.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:06 -0800 (PST)
Message-ID: <ea255147-c15b-4b95-8062-3fee53dcaeb7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:23:05 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8150: Drop non-existing
 enable-gpio in PCI
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
 <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: OIyDIspbkKER4-xJB83SDXwnLTFeHUUH
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1045ed cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=gzbE7YxsFfvZY9qmZLkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX/5cwxlPUP2Ll
 rFt6ALexXaG9ThTX9noazmYhK/s0OnjwveWXtqwSsKLZYqQUU/gRe+JqSV515QhN+YYKTJjOYBW
 5DZEZgH3MYo5oBWvjKwo7iNrRXxRyEezwHXOdala8iDdhFUBDshSKLpRYm+FfREn6e0bsggDUsI
 KHvUrugWnmP8BWD0biPUFB7U9NNwyMc/DXj6s6w3V3luouGq/VnwEOLlwPBPbxK12o/sgltQim5
 qlG+OXWyLWpGCU8mkmeenn7iyiS3fEmxkxQQKAaucxVeXb21KRAdHXly0jzjzDpgnjzhwvwRvuG
 rDcXYngwUgCWfxHmALm/BSGAxyEfuEQZRY6FDYgirrbH8PpEWFsOBLg7hwuHu/fbh/69e211J6A
 jPwqzWpyudMAK9HxzCk26OoYEbCRcGboJgNK6/K/px1yFY5Q0lgqXoPXC4pk+Yq1Yuyckdo93cp
 xIaOfebuaPsMqmFcZLA==
X-Proofpoint-GUID: OIyDIspbkKER4-xJB83SDXwnLTFeHUUH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX0iACD2Ks0KBD
 RpBSSAEQOBeecr0h7Q6HdV8D1vrx5QC0b7iSnNxA46fJkUa3d5q1R6WIVYuPdiT1ogZSbxHrbwN
 Rhe5xeyf+R/dniOW/LrqhoCsFIDoXN8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> Qualcomm PCI bindings do not allow enable-gpio.  Linux drivers do not
> use it, either.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
