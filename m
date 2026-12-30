Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620007;
	b=E2Z3A7kervcaaLudBck0x5zIWXvU+zqem6VdQqrbyktmpvIMnn3NeXhOjVDd82XOFZ59
	 HG3vn5DIpxOeT/pwZA7QuahIJ4TNQTjQvfcxk26Bdlfm2MEBQiGuSUHuKfyGK2CUiDsan
	 uolq3riVMgluImit9P5k0vXQvcYF4+IvhGMjyp7zDoTr7A7Rqdx1dGQmRtxhexWbBEvvm
	 e/AGrNbCSs++2JmqWAgxL2ssMkRegN0zvVR75k6TJMyU9Tb3Pb1kA1uHqLOa3BUtT4ban
	 S9M6oDFjNwmB2w6HIAWFq1ma18dAuW6avEmFQ3/r1VnHd4S03+Pw5A33vedXF0OfBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
	b=tge2UwhYfRa9LnneXZc/z52k0XR8a+9al8+SXFGyyauywh1PIjwX/B4LS+PGX59XFlIA
	 +vEeK6Wdzg9kMCf4oPtSnS1iNqLVf0foRbhSDXAFSemuF9O07o31qassairhPJ0oBg4nf
	 jJIUA+jv1AcKe5XvDgkt54UzfjX9ZT4fPi3BJ+w5gArbnKMJ7rxuZ5ltUkARQRKxF+Aen
	 kU9udf/YAEAsbF13NJ6E3l34HVgU0CMMZaqGzZ20zMRKa8/q7aH4qgUGBkS1905K7baqM
	 Zde0+Zk5AINPSDYusZw/+//fv0lv24stXwt6dhBaO10gZ0a3FxxD/ZV/Ft3UDa9mXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IuLMT/vP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5727606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5727606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuLMT/vP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6agj63307998
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=; b=IuLMT/vPaOQBBYys
	TJvRfAz9ocwxWUMNr5dnYaXIq5oTfDhXMwUEYF4sJyoPowyP/QsgkANMp9niRUKn
	JfvPtR7fDg1jl4reUwUVu9vMP1HuH8AYqL6aoNmKz3HYU68bUtpL2j8bE8xuP6HM
	vdHV4qZSXp/GqiuzsfqkOQUQelFEgK/XSwSAoghghNPaMjp3ndBgawVbTVorPqu+
	ruSNljMMf9hifgopOOgZ1o8iwJhXm4hxNkxRtKRmxSWpufqvOagAVoKOhEHEyr0A
	uUtiQ247erSI47aWCg08VN5Lsr0Acpd9euSp3zkcAwwCCYqxmj0TPDB0g/NWVXGs
	OU0Xfw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt374-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:40:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7354465a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798620005; x=1799224805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=N5CovrhdURudIdggtMmTwf3etyURTDGXm5QpILefn6rAp/Y7QkMcxx1+s/MLaPH2OB
         QlVeFP/xke7zrrSIWlMElDdgdpNh2icnUZa3bX4KezCRLEjx3TJ1LQcJ+hSj5qUpZVK2
         wP7GZ0zqPXArXBY4tt5huKEJuiOEx+5EpTIM1pjd/h7tnZMWHedbnuh+XWvnaVtEWL+x
         zN3t3Xa+HxTZ/cKsjm7btUB8WIYy6f+hA4HdYFlEVt2mSj96uHn1FRjvYHpyrC8shr4C
         WRalgp12K7XNsmlew9eZep/Ca3LKPZziF6mV4UooyV6iA/58VTjfujNkCzjfhjeo0aIZ
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620005; x=1799224805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=gv9J7uXqExJl8yNlQVqCuriM10Njmaio5S3lfOUwGdEuHO5uIKOjm0H80rWFVX+p8t
         zsEsU2ruuP0mmc7THU6FYWe+8EeS8O7Bmr2zVwZC79iFx8fYrseJYQB3D62gFYKxSZ0I
         RLsq/OP29YxvP+YEXDKW3QkJkVL26A03nop3fFsRM/vzHQLUEW0Duuf94cB8haCUNNmD
         5LqKKwjrVoRH3oevieb9xvQgyQMKY4zJKOCUlPcJLaD2ITGHUfXnvI8y6g1TWTclV1JR
         +Rrtz81PxsiLSPzoJ5PVfH4795ExfgKV6S3FLo74d1sauaahZVS4r6ZnhoNZaCPMn+MT
         SKhg==
X-Forwarded-Encrypted: i=1; AL+hErGJauBPrA14eVf6nuEr5zA8kAslZ6zPVyZSO0WE74Y6gnd29P8jiFvvV0OGd6neNb8XAwPU+LkBjtyNBwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGgKZBvV7OsW6ESrueWKnj807G7JciLC6qiPDT68GXHM62we0
	DStR5HyHuwxuQJBXhrowxA5uQlLDLRpMuEdBKoPTm15uXcWvX6lwSZsUM5a4ujYhHMxuQS1jdZa
	UHFyBtypF/4I4lDqA5pBgEkL3EgT47/Mlj59iapaqKV78T4Zgbr33h6qADIy5Sc9hixk=
X-Gm-Gg: AZFdTZeIBDOnb/CAAAw4NnEBHqFRdLb2wOeQShe/0CxILZYqKeN2jOtgFQAP0GaEm2x
	2x3aS/DIYyr6dls3f7q9VVkCImBxil8AFzYH0yZXc3SJw4yUJ4XRdYr01r4pBFXoz/ObCRNUdbR
	6G8lcwhl/eoJ9HVLe/7zFjpoSX+8x5630N4fBb9O2FuXASkEe1OHy+nmqO0hTZgEmUSVTZqWNgf
	gwWZn/rg6ZP3K6ktMMfT3WymnSCFeqIQGB9Z/N05DtHp2O/mdPSQZ+hShiVcHQkD/tyKdYlgHh5
	G43pDzkCDLAGzIHXQXiKQUROiRwhW6y4L6UHmK1OnmxOjRBiaYhw/YBJ5eH8usUVYSy/ufRZEVP
	St/BG3O75I7WVQIqrk9cTIb8yUKFUEd1Mkg7nfxXZCnbd33k/JfYtxhQliDffEPpy8y6VSx7lQ+
	vXTAc+DtYDvcZJ0u8=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522534a91.60.1798620005124;
        Wed, 30 Dec 2026 00:40:05 -0800 (PST)
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522519a91.60.1798620004637;
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm28810486a91.4.2026.12.30.00.39.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Message-ID: <b23be1ed-56bd-4a0b-8175-9733da13aeca@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:09:55 +0530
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
Subject: Re: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
To: Rob Herring <robh@kernel.org>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, conor+dt@kernel.org,
        krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
 <20261229225720.GA3951628-robh@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261229225720.GA3951628-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfXy+Sg6Fhq38v0
 MtmDS3TcXovrvJtxlYfzMkh4tLSnBAkaCwgPEOl4EbRDZWYcxJ1E/1YteNPKbYxJKCc9PV/BMDF
 1461760OSa4FQZkupbgwHTxn4UxXw9Q=
X-Proofpoint-ORIG-GUID: u_K-lhjvgoRxfdiKQUbA8xbvKt6yqQNA
X-Proofpoint-GUID: u_K-lhjvgoRxfdiKQUbA8xbvKt6yqQNA
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34c365 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Bh36NFpEmk95YM2S5RoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX8ftvkFTw/K+8
 5egpgmsZPB2hLM0sptSjpwdsRKAB7+WQjVo5l3aIfz8RJZIZepJBVM1ABFyGVkgK76yI90bJZjL
 Z5EmYvdfikjQt/+aw0vSdu/oPnSKBbybpZuqguLAay8FAz9j1HDP7gURDADkMjGHUEfbK/Rj5Zt
 TUKWbQJif87Zyi6Hy35Ry/ptbCiwKu88FhScQt9q47P+zaCCbvdkrnW23DQ7DxQ/SBxdLiwUJ/a
 GsjAupvU2gdmFTvZZcs9avvvKX3o725RvMd1Zi77q+uW5m8rU6sVV3f0gqICQMPR4z++/6xXODP
 XZXIFLE4Qe0fr4JmDsG7n87bHRe2pe1gXvI1trazJ/BCuBpqvPKUPlUosir5B8ZoEd3Ha6fukM9
 mzKcObK8egNAHiYO99AWfnetP0qvwkGP/A4LGT3Jws7pW3QBfUSS8tP73DaPwciVEIHLBJZ3yoB
 LMyVABUahQ2Wa52PQkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

On 30-12-2026 04:27 am, Rob Herring wrote:
>> +description:
> 
> If you have paragraphs, you need '>' modifier.
> 

Thanks. I'll switch to '>' and rewrap in the v8 version.

>> +  qcom,select-utmi-as-pipe-clk:
>> +    description:
>> +      If present, disable USB3 pipe_clk requirement.
>> +      Used when dwc3 operates without SSPHY and only
>> +      HS/FS/LS modes are supported.
> 
> Wrap lines at 80 char.
> 
> Can't you just check if there is a usb3-phy entry?
> 

Yes, agreed. A controller without a usb3-phy entry is the HS-only one. 
v8 drops qcom,select-utmi-as-pipe-clk from this binding and the driver 
selects the UTMI clock when a firmware-managed controller has no 
usb3-phy in phy-names.

Thanks
Faisal
