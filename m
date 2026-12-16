Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425789;
	b=0HhN5PPzRK7a3bwX5SI81KCXwHYarcJIRtIymbrvCVPBzxZIQaTNnEXgKzTOyJNpSvaS
	 im18nZ9zV3yySb8ZRmlMVe8mXfQ+hel8IAZD3UAD1OkXGQBYsA9txj76Ba9ZC7dQUTQvf
	 nnQwUGee/+8iOC+adBjBU2urVyU8U+TOF+cFs8dPrIikSGRlScFc8ec9qjwsiVlB2WxiK
	 meGxpU3G7i2O6dhJ32JVkXoybampPCXpNUFyfLLpAIdTF8SDp0vWeAWBalTbdvjySP8S1
	 P8hk1CX4oLHJfS2JKUjLurSepJHX064mJmq62H6wZeo9mUPQkuHhkTRbtkOoUSDjMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
	b=sHteUKtUWtxQRrxX1oqn0dMFGDLoZoxgpI2vwjthWC8s7UW4RBA5NyTRQ3T2uiNwerUw
	 H+bPaq7iq4Q5u9aaugchS0PqmiVDQX1aEIOXkw8Aqp2mse33xlCFMg6nJdjW7najr9+8V
	 QpG43FbYXLx3qRrDCJtUv2F0v5KyvwOe9sGZozQh6Ji8eF6fdLwaAzJQlfRnkLamA+NBP
	 JnTCB9sWU73Jem2a/5nbKF44beJhCdTI/uvkVMosEf3YUW4T6rWsBJcW28f8jDzWlNjYA
	 AJpRE88l8UxO5y/JUmiQ1fqyddDz/VGuMf9swUgMDL3j8PZnOpU+rxFhXxL5wASDXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C45606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C45606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7lc2935555
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=; b=EN2GkyST/309xaEO
	xPKX+IAe190hqTLs9qogBUZ9q40V9zW7dO63bHpbmOHbUCk1xpQvb9Xomob2dofD
	hlpod0mf1KTOKNyPC7Q4/Lt3UKlIHC7+AvuZoYaNSrCT4XDLEXGi/pPAxWh7xI7C
	o2XB9hl2EvtSpgPD/DmRMDxD1Sb90AXYeWF1md1tgcLmExQ9FH726U9E6pSU//aA
	28vlIl5QknVKqhRC1is1m4A7IzTRXa3KPuq2Pzste0dBdO64QU3Fq0xsXVBVwUth
	qsVj0lN9va+ULw/Mr0+LqJSQ7NUveeBb72bB030T4mee/x4RegQaHMFSUZtM2BBC
	pTEBrQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gxyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f479e8ccd3so4588385ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425787; x=1798030587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=g2AvFuwMhqo3TgBvy/QxYznvt6WUTJaZXjc03w7Ixyqjgzxou+Wnd0gmEg01NfbC4f
         9Gkn2YpM02xz1wLSeP6kVibjcxWooc5wIXox6TNYz+OXVikoKt5b4Cqk8tYd5MMfopZg
         aFMvfJCKqSd2/BynmwtARWUbJnuROVAEfNB9E27OtnRJapG1A87Hs3v/0lpmYpxMzrWY
         2ZO7YAhAuRoukEVP/igilCwf9XNGhQQ3+Uj6VcSklSbVIK5ImilsTGaaYx2TFnpmd/nj
         60vUG9DpqrQoFLTN6eWcQnvBdvwG/Ult899v47PmLBZe/+XBHw3iz2rm+XCj38zaCJh6
         ga9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425787; x=1798030587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=k6k3UYNrMHqPAFeLsnhQHBMCNwmQM+F2qU667JAMRieaHOoB6ljup5nP1deeUVugjA
         xz7cvMOswtzZouGCZbdenP3H9wol16d2Nxf55sbd+Yc76EZ95odrXXxZmDgiCbaU7amU
         MgNCEdlJ5l+nkH+PihtGmbsAeXgTSee5rGDRhhNIYJ8IE7npz17IJnxocsJsZ6TAS6Q9
         rvUGybfS1img1DUdlGJReZdaphzMP9qq8iRrhxZl2QbOK0buevBrj3F/Dddxu6uPcNTQ
         t+fOyEvuvuSSBLXLOh5v8mO+2ZPEzEFr4sbUpyn8IMMlKnzEEi61ciipfBaRABgd+rW8
         Jkgw==
X-Forwarded-Encrypted: i=1; AL+hErEr8mzRLDA9L3zwFO1Y+O3x7mkKuProVcObiz5TIC5rZq5kgPC2a+knYGQxl1WyK42kb9p7JFOEpfeXW54=@vger.kernel.org
X-Gm-Message-State: AB4q+uELg4zgnKTLLF1dxV7KUyur47192IOiFbv/aHCPpgSBv+d9Q4bF
	8zYlU+cxxAeXSUxeHarbQwFii/Nv9dJPrXRvksKQEt7dU3m4iJpStMcx1ZURIz6r7tzV268bsfw
	nzg5+Gf20ctJj2/rP2jifj9AdG1pJl8VTm1ZVogucblVYEZ8iT/O6T+OqU/nh6UNOBtA=
X-Gm-Gg: AZFdTZfDAGTqrYhxByXu6XzWOps3DZyQgNV+Pustf3pjoaJaY7I+Msi7tm+9K13K8w/
	YGQCw2DMbJYs9ZiRtQPf+r96Z3fAVqPHQTtNDYF0CE7LFRfQeTUCkMp3YAEDoIrDKFy7QrzBgAm
	ztBdbCk7JI+Eed0aNVSvunK09oQBWduuKc7czfo9mleYD4ArIds1X5JzAaG7ftnhiGsFNP8RHes
	2dor5bA16ew3jKJ7nUPXEYyUWPSWXj2xEqIa52wErIJLngf/zXhSS+wYDsemrsYzL9alTImAA5F
	xyCcXcqD/+qfNzYM+jEav/sg9pPXFkWhv1vCdSXiG7EuFNH675Y4QQEQE9ERC1X0OyaHrsDyGGH
	c+ff3K3ZcSoYRlbO7D8K9x4nilVnI6+Agj15OfkHnFNDWygWCueRXvstiQEvhlLxsL+lDzKy5W3
	HizHBVcT9Pqt2MYEdf8JCNeBd1sVLiL02lcyqSHyDG8WG8p55mdso5JrsDreRk87kINTUsFa39t
	gI=
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748645ad.0.1797425787192;
        Wed, 16 Dec 2026 04:56:27 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748305ad.0.1797425786711;
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm24973085ad.76.2026.12.16.04.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Message-ID: <47d61ecb-42e4-4420-b1cd-520a95e2c484@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:21 +0530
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
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P
 SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228a7c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: vOL5kqAIHvfYQuVX6hkHQfsgMm75ktvb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXw+4QYKAhcmQ6
 vHVD89o9iWfvvR1rh7Zp8NAbarMMtnKdwSNdXSdYd3VpYMmDPLS3ee/IjUQl9yq4b4wPkRSQUJW
 h4Loqe7uLZHdiZqW2a1mQkeoQGHr69E=
X-Proofpoint-ORIG-GUID: vOL5kqAIHvfYQuVX6hkHQfsgMm75ktvb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX3K2mA4wv+0d6
 VAOP4iBL+lu1w33SCGJnWcumfCvDXD5cuMsXuyAAbjr4cC7IfRQk3+Rq4m3lYp/gw8P/Hcq81RK
 RoeD7ssmj+DpXhD1Nj/Hi3HYLdwzVuHv3/0bIoAzQfpRinKmjOgiF+bdMZsUcIuhBzZHPFiiefk
 niQtLpBYszMZLggWKYkFC+ODHrdFNZVb9/c1NTv1CHDOy/2RvNvVY875VV7qBKmBwdC6gH+IL35
 Lnohsxr6AvQ60AiZlslgI5sSIOTU/sbiLnDSm1edb1K8xvhNwvB6IdJmZ7/joLj0nigUFIxyhbH
 H2FHT5xN1DZfe7/l94dXZhlSCk5fiem1PX1LRHU9zZa6AxUr3LmRjE8f8mhnZNSh+UluWrmepqR
 d3EDfmLIUsf9yflXMul3+CYw9ykeULR0dCnuI69YaBYtV8G6f2fKMrm94n+ACxUVf5Vy/pjLLAT
 nuZeogvNhNQynHu8USA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
>> compatible with SA8255P controller.
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>> SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
>> where firmware manages the platform resources over SCMI.
> 
> 
> Best regards,
> Krzysztof

