Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044950;
	b=USJ5cprC6qvlpFQn0VS6CyNL3ixIzQbTqoIGavYjdlOgeuPkmAZdzekUOHPoaf6sycmO
	 HF+RBEERkBgI+qgjLAGyh4HbGy7I1oc5FqWbrh8ilmVKiMFUbslKsZc04kvLA7PZifuec
	 Jkmr9u/MBy5wP2biZxlwzokCSzrWCwFd0f/zEv7vXJ7kWrXnzG5EIPrhKWVwCK4Tu443n
	 9krK/1hnK6LBmuSIUQkJXpWoGfnj4ZE0ANdJvSkRibR5QaVjJeEGcEB1TtosfG0P0gC3M
	 eTB561I+aE8+qGWjbNRYUPiiB44HLVHuyL+h7nh1Rsy4XeOeUblPkvrmHD3qjT+mfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
	b=KpBAhmAb/vR3Hcx1Zt/Oj/Jv30pJjBFAM1om3hlRtsDpNwhQ6NaoDXSEdZmcsVQTGs/S
	 rq9o7C4oW+uM7GS/ZhHzffv+StfgDJGLCeD/DuxUpndGRha11IWJwccOPzeZAYbKUtMmU
	 YPZfznyVJXmvklnNzwhrnaqCp3mWX1e0u5YXKOKzp5DdzPcyk5Tes/DYWcDZgPxm6xA50
	 T/XpGuMtqYkA2IRksu2r6xWyRjdxzYexm2SnAIj5dnQD3juL6SkRUf0d10XxphaEclphm
	 FwSx+gqtGBYE1iGcLtmWOIzSx8nrC7aBAmyCnD4Lux9aUFXH4RCrJ3ZwfA7KfBAPJ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFB5606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFB5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CnW3703682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=; b=UVuxuMVLHcoV6K1l
	R5KNxedSrYKlhSkECBRXDfHgu0u/r1tqRJ6ws0SVLQmHHd9XhAMRHzW1ACQHputb
	eyNCmrFFvewU/PxgkZP/U4ht14nDVt7Cuu8BVow5UJhbMjdASfbiLOFTiCU37Zxj
	ea0gY+IzUHvIj9EicPnAk/5sXK7+Q3nUpj+/HHfNz973ZJUV2WNAcycceXrSpGYW
	IrFA1P6kt69jqk2rtJPjMlI+OuV+OhZIF4Pz0ZjZ7W7v6kuR8B6nnAmzd+ezTrq4
	6FnOmuuV/FnTkj4YkjMLTcv0xHqYXIwAuxDhP23tuMuNMkIns1MLtPTJDmXQBIPT
	uygSZg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyggf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0e4c2f052so86059527b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044947; x=1796649747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=IkEkDP8w2QiokkhP/rPaBe/QI2PkWq8j/i1nQh6ltDbQX+YaHOuMKSzTVbyUBADAp/
         fm+luldZZeD5Y5c4iGW7yUrMXGFP2o4atH/1suLm8m/L4B12aKIw3fVPz6h8STbmxYcs
         YTn9/+n460R5BDWgUJMytPQb5vtcWnfCVnsX2+ExCKvXaSYjVvENzyDyJEpjB0CEQbKJ
         UA6lD8sv6LxD1zL2MW+A9XS7w/ilmnn+4LukKzTiq5dav6rVn8d4LEUtKC2ZeeYCbby/
         dtBQr+JydjXSyxR6ktOXIWoCbxs6Q8TcDqSK4fmkT+seXKK6ThpE3kLoG4xFumA/A4Cl
         Gw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044947; x=1796649747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=UldsXaAipMuNDAstkHrw96CA+e5iSrG+nQjOexHnA5m1fx0LT13hyXTTvct0hKhD+V
         NbwWdGd/YDuCpuKKnHJ5s9fs/X3yQHiMXBnn6wl9utPvLIzYOnzJYhl0qIrvc+NJL9ZF
         iR/Vvg0PPpPZD0jDD6ox6uchhcENFzn6nnYJkG39rvzTn2GY9iqnzaI0uYVxBGSHBa8v
         zYvCsRyAv5pmLEOE0I0QDUCzZ/I8YMSufJQHjGLmzbe0sGIFmDlu5WPbj+sOlVfYo4DC
         OHFeMlRNIzpAgpR2fm2BoALB9LHpMKbhSZoqnPO7GYNEGJn9FSo0sroOFwQhEDkOalMF
         18Vg==
X-Forwarded-Encrypted: i=1; AL+hErGQYlySEJ009sX0o6vNeedqU5ZA9LzqUK90iGG4l2CJ7n28W/QjF8/pTQ3m63Ahuhpi7fSFhdTlKjIS2fE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NYeNWzi1BsNrfXdNM+oFmxdE+LxlMuXRHI9QYMj4dUCICj1ly
	g43WdxiNyMosH4JJ59pEFNVGYqSk5fLCJIpW8PkHWDq60sx/Yv64Sl3Y/FeG72nJB2J6P3fn37o
	l2xBg2QwtCx1ykA0IvOtIYVqAVsjBHLaNWIWEx60c6Nt2hzUWb+Y4rQ6wVpN+DXAk8CA=
X-Gm-Gg: AZFdTZealVh9/XJCK9/YFyfmJH06RsbIp4Ndj+bb3io+JS7JhjHagHjQPKotXGiHuvb
	GKHAKsTx6/ee8MI9jQkbGxSY16q6QwdaRSYxUtCY8ekGP9L7dLjOYDlEowhyGTT8Qx3Yh2wqxWj
	YXVwyvNH3O/ZM145o/NV9Lr0mCalsfUjzwCKhEmTVHV2YqZv8+jVdMXmVoM4DcM2tzwfvn1Cp3S
	OaRLeqR//PQ+ZaMZ9rfiUSLLSGO0xTql0G7DUHBn6dZpqJ+7cas0nb4081LRcH0ppKMreZFHp4c
	UPvOwfpwUpqJQTs9wP8YBBilqdWmRkWdwdPqBL2gUil/8U1HeyUajGSTEEETuY44UwH9XbYEOAI
	MRO2HKHu6A3PZuxZFAvt+qWYP1e0xEawHzGVDh/W7+AzClU4bahNxP5eHehgxiqohq07Ta6iy6x
	Qn3/XeSL86YML9TA==
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167696227b3.55.1796044947135;
        Mon, 30 Nov 2026 05:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167695827b3.55.1796044946648;
        Mon, 30 Nov 2026 05:22:26 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm65119661f8f.41.2026.11.30.05.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:22:25 -0800 (PST)
Message-ID: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:22:23 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX1dypKZWBIPAe
 Sk/7N8b8Fduni3cfrdGg+F0jO54OpApCLUlZcSNcgEFLwOh9k/TrXtsP+eeRCyg6hzkkG6B2xQz
 wLPGMXJTHkgwSRAIeaEjAK+0sIFcgdIKPjX1M/EwQM2H7u8FYXC9X11ZXuxAgT5EJd6YwcHNOBk
 svcNa3iaQIPLsl7cBSS9X24IAG4HQ0bJ5b0hp1Oq1IoQ80EFpMpm7ho98n0mclEuyOSQgrcgcm6
 Y8ZorxL2ZJTpBPn2mKCJHwESVj4ppg+HjDCTYOn+D2K/fW5obPkCXMg2xHmGPojEt3pB+T6x1gG
 AK+LWMK9ZRSrTqGF71pEJUUm/ja/205e/vyPMloQEfiNO/oXig1/G30c3P9M8/GxtOWhkTtZp6k
 T+myCWcIoxCskfLB6AluMbvZfNs4R705XDTA9p5CUrjDwEq9xwriCZH9f/3vPwsRw61DyYnvfoJ
 XKBZxUnJfKZeOC4BNvw==
X-Proofpoint-ORIG-GUID: 497YzPmw94LHNnUHlVGVXZ6Pfpx8FSrH
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d7894 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX8Btdso2do+Yz
 hrobQjJcL321rr6OHLCQA/nQG3ejiTdMh+kSIwaxfw6EyhOe3DVAnsNPS4KVrwW5FwHJpl9pyje
 jovo5sGdJQO/NX10AFx8sUw47OKd5F0=
X-Proofpoint-GUID: 497YzPmw94LHNnUHlVGVXZ6Pfpx8FSrH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

Hi Bryan,

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.

The CAMCC proposal was dropped. So this is what has been agreed, based
on my latest knowledge. Separate icc provider is a way forward.

~Gjorgji

> 
> ---
> bod

