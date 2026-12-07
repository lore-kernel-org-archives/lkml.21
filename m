Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649566;
	b=BvQ8qhEwnZJBoOZbT3CQBXaaEJFELEm6NOV77y2vwl55K33QPs8F3rpLCcocI6W3FsBW
	 VAsph1zu1RHI9I7WAdY2bmCyUlcwRhg8Y8RoB6J4uHfKURvjSMU31fckxPTmogn22H1dV
	 yDnJ/3+qnIXHj54r2TWCuH7ZbvYacnO/uQWA5oy6lSaJZ6H7Pp2LN5ZYueoxLLB3qUVQH
	 7B22D6Bgqfo6O+LUMuched9JWjvvOwJAruNHnG6n7GdXBF6PwIka2KQyWkrvRRT+X9D2A
	 jbefh1EyBgNhDPoXiBKAnYFz/igrAWeRCpZrWsuObw9X36tPiMu/wphVP5vOdWTtMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
	b=XCodq6AUgb9QqJG+EWVuxMQFDvlERRGjHhrlsuwFPdoNFqc4XqJmsyoxawo5jReQLf/Q
	 2nFzfroLIY+80g5VBUuiSkOavtOibJCR+hGifzpgJdNUAg0gGmX7Fj8vvM7ItESBmxvz2
	 aA+ihiorKFs0fLMt9Wr58NXOmhGLJfxtWGEfCE0yPtZ4ByiazUE490C30jD7K/1GvDnGq
	 ZpzloFEIQFbyDsw0xIX7sa3fw/Ob51zUHGs8FPFrRQchsIPFPxQbbEZPo4N8lF8xXNWlZ
	 zcP9xXlnhPUJL+rvgND+eRMv33XG8/oLFArvxOz4y2+XjZxbySRJ7o3F8Iu8jMlRWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A0606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhmnc8Cf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrkTYmTm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ARAc9840517
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=; b=nhmnc8Cfz8FP7YRk
	UpTatyOReam1j5xyOg/jLXN/y7Re9luAwsi/nZZAqbzBFbwQscb9ztZM3hkuD5ES
	pfecCHeh+RAZ18P1XzvuoSt9t/uYxOmvWpQV3zmeDJyNFBJ+h50iz8i7BhwasN0c
	31LT7jFehY0kKBcaiYwpxlRCRuerHEwHsk2TKBH5hlMKoG0z105magnwLNn0uVbq
	CWFWRlAhIXYKaZGP64xS0AOVuQDOofpO9yGgVYUBw+xbYeY0zmsDQroh0xnTOcpn
	hu/G+8u/b+zlHcU2sqnTcovZGrltvoVPeIH2WXUDvvti/QuYU9o2zHQVEeoZrfW4
	Wp12fQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hr5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:19:24 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e18abec80so34084241.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649564; x=1797254364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=JrkTYmTm2+kGrq+9PsnTF3JV/VzdgciYIlxZEGPN1PWb4fevZX7Pt4Yto9ZUjyxV8D
         ZfbHtqacjOyXm9vnQ9gsJ9ipKGpq/jLAQPgAEg7GstwU//V0Bmtt55pjEYiH4JJlIsk4
         Wr5fpjzVUoptNevX7VTd4HZBVBQHmu6VBsaqRlzbLPyJFoHQq1zYE3ky4z3WM7oeI9LX
         F0/jtM+H5JsDB6ug9NnorkYphzvuMrDcXwfwTyM0Sve/jwdGotkKdb3/siankAopqy1b
         GYDhJqq9JuDsRvR0ck1/KgtZzx7gWiM1VcCuRAP2Kl2GppmO/qKNlHIYCZd+RxuFxaH3
         +u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649564; x=1797254364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RlpktgWAXdCjLZcw/X7wDxdx4LRD2ocW/Qxps3HYIcE=;
        b=oEmsqoAdL9BOpvnWVdLEo27OnHJqESOFc7R9O5u1mzPpfj+Cn9BMmbFwk39ANUoeu5
         vOWe1WHKbLH8e9iQ386xU1KF2XzYJZvN6Zeb8KCZj6ve0L6p7PFPqDDKzsGt/INvYfzV
         6nAfa0ba8L19KkAuPyG3sGwG4EDCLcHafjTLSrY5NTsUsJc1WrQRmFQoI90H5IPxnOgR
         yR856/cWhSk/AsIud9f4el4Uih8X/OWTRYHQdWLsZL6GBfIe7pOsINLFkSOIu5eDwtrb
         qUrDycPFT+xshU8MFPg+MpQFfq+nduNTW6qy9X4FPddKditl0RSc0Q14erL9zEU5H6Em
         Ke6g==
X-Forwarded-Encrypted: i=1; AL+hErHQEBdo+DklIMQDOHXZ7pPg4NPe/hmQSHHE9HhmBnoSypszatjI9/98gE8L3jzETFJg1/BAt4JVyO/44q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXfFf2Vi6yhbafhXzGmeZDWCGC8m3zg0q18G0HOuqvCN+36dxC
	GJLbKHa/WFk0MWrsLMV1vS/rDmBMx2hxAnm2fTO5Yla9Z3gyrSyXuH2Jkw1rE7OcF5Ac2f44E/E
	CrdMO2Xx20YTN6O6mWsdMbubIvFnQIUYvZQ6CcMZhP7evbLbJF4JJD52KYpYKhwJOiQU=
X-Gm-Gg: AZFdTZeQvPrfthbHNk6SSzQamzlMfXB32ojugbrrSYqYCUV0Ljfo909bzUQ3uojoYWQ
	4PrWubgI3JQGQjL1kO3tuhrWg2yyVEfFAvrjasDDGQ1Apw9zNqUcOhkYYi1PzcmTofTsNuotfhT
	0K7+66IGhxUzKLzpq4dANrjKEm8Mas7ZT1zvfK3gTnD1/1d5o7/FoZggLNJ2HPlcbTjvpWetI0a
	fLand2d5QQE2hf09iRXp8gP8ibX5Pk/nu9YQSngd9gfciW2l09ULkx8pShWiSxK84PqPArYpiUO
	JgHY12+tVnxFQRoeSZxQr6E/YVojz/g87vfMf5LNVeDq5/KVRSWzg54u03BDjX/vP/RRaVWoUh7
	51TLWt5FwgWZ4mxWnfausQ+FmyWRHPHF68lTX97q7o0ZpqtxqjoqnDglgoYTrLZy21vO6RQ==
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557712e0c.3.1796649563794;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
X-Received: by 2002:a05:6122:6d05:b0:5f0:3d21:edbc with SMTP id 71dfb90a1353d-5f03d21f3d4mr1557674e0c.3.1796649563148;
        Mon, 07 Dec 2026 05:19:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b91a1sm429551666b.8.2026.12.07.05.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:19:22 -0800 (PST)
Message-ID: <b6148897-af01-4e76-ba4e-375a6f3d3d42@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:19:18 +0100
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
 <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
 <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <b2255c18-7e73-42b9-bf09-50d13d05c2fa@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX67ICpkgTLF6v
 bEivrzd6TLd+zpWkBM7Yf6JPh8liWhd4Dbqz1ui11xNSk6RhUVF0/bPwIIMTkF/TZ8zlBLkGmQG
 V2JMXJOn/SG/yDSsJymgEno0Zy1m+y6y0ngBMBpjnJ3FfxccQowD93fEc8xxU8EhOoYOvCeI+yt
 KhbC/TsR1FYyF7YOm7yhgXBSftNvCi85hEzfFZek/OXoopco6bCcRD537VIkI0LcOCsHo2b//v1
 W13kwJgin3c+ixvUFtw+MEJU+zqS536ODdEFEYbLhipjLqDaQh5aDshjqDW8z9jYBEWy9BUKDAc
 k9rpxZBQZNgcgTH8phIvXAB5j2HflJyVrexLkAui3Tt2rbUmR18+mirjOLc5MiIRoZnNEH08cpF
 2yNdDJC7r4UuAnAN+9ZQLHTUjLqVz4+fSpYho120sYZx8Ddrb6L95LspiLA4tF3eKfb7QW3MeMr
 NSDhtSeeYv46UjBZDnQ==
X-Proofpoint-ORIG-GUID: R3fhcRav2z34g2DVenWImLM1RYInLERu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX3PrzS63GQci9
 m7MyMYncwNOaiRRiMDmB7rbgylXdk01NTcTMVFRRh3qUyzCh7HSQRZZAq9gHtgcQaEPjh/Zaf0t
 ZtUQCtJ6crwDehys/gqrOu/7mgcCv7I=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16b25c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=GXe3awW-x_Uqrz-KQJUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: R3fhcRav2z34g2DVenWImLM1RYInLERu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 2:09 PM, Nickolay Goppen wrote:
> 
> 07.12.2026 16:08, Konrad Dybcio пишет:
>> On 12/7/26 1:46 PM, Nickolay Goppen wrote:
>>> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
>>> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
>>> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
>>> ---
>>>   drivers/net/ipa/Makefile                           |   2 +-
>>>   drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>>>   drivers/net/ipa/gsi_reg.c                          |  12 +-
>>>   drivers/net/ipa/gsi_reg.h                          |   8 +-
>>>   drivers/net/ipa/ipa.h                              |   6 +-
>>>   drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>>>   drivers/net/ipa/ipa_cmd.h                          |  20 +-
>>>   drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>>>   .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>>>   drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>>>   drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>>>   drivers/net/ipa/ipa_gsi.c                          |  18 +-
>>>   drivers/net/ipa/ipa_gsi.h                          |  12 +-
>>>   drivers/net/ipa/ipa_main.c                         |  16 +-
>>>   drivers/net/ipa/ipa_mem.c                          |  14 +-
>>>   drivers/net/ipa/ipa_power.c                        |   4 +-
>>>   drivers/net/ipa/ipa_table.c                        |  28 +-
>>>   drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>>>   drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>>>   19 files changed, 632 insertions(+), 503 deletions(-)
>> A 1000+ lines of diff with no commit message doesn't spark
>> confidence. Please describe follow the obligatory:
>>
>> https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore
>>
>> and if possible, split up this commit into smaller, more
>> digestible chunks
> Oh, my bad, forgor to add a description

Please also run b4 prep --check for the next submission which
will run checkpatch on the whole patchset, it will point out
some obvious problems like this one.

If you're into that, you can prompt an LLM with something simple
like:

"""
We're in a linux kernel tree, don't build it, don't edit .config.
Review the patches on this branch.
"""

It's not as good as sashiko, but it gets you ~80% there for a
couple cents (with the cheap models at API rates) or next to
nothing if you have subscriptions/a local setup

Konrad
