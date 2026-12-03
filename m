Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281504;
	b=vujlvwUTDkpVPCbSwvmuno1xhpz4WrV6P8U+yhhg3PGRtf20mJhILFeQpaOttf2sueqM
	 Koo6J1nPkaEeawtCHEzMFCb8ZUylLWSND1rbatkt/5ZNpqbUhjqHWUPuxluWlQMTX5E0N
	 K0ypZSbSV1C69BuTmJQlPXSVWldp4NHK2Xa0EgxDkE50YOGfnXdkXMUvltYaJRuQW9aIp
	 mpMW29TGreohrYZomZFXLkL3mbB2RCAUX+anA7VhHWMqeKUy94c8xSetPQ/tZ/wGymrEt
	 o4UP59jKMeW4I20bde7SPvwHhHLF+yi1yRufDmGyzBTYTWyUg958EvDytfrvaR4GHRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
	b=JgG0+SQezwWZYolQpR/N8q/xgr8sc0JjG9WdNFX9AV/toaN8gUQR20I+9PeIfLePu51e
	 h6h/fP9TQMhB7FDKPvjo7awNYUvZyXE9JpnYWp30KKZG2sx/C7WlPuqLU8Jrb9iuxo4ge
	 Ntd3RXefZE2bdjcwJZIF71ffr6dcCHtDQB8bP0CioEw2uGWmLrElIJ/9OcGi7Z271q9fU
	 Y4sZ0aRdV/e/GmUdQpU6QTd1Y/ztMhrujt4ZKogekryyN0G9gmkYIbhLZLMPKYphkmMwz
	 dDMjm8LIGzZXtFlI5pXobY0FbL0+cqD9xciSdqIx1F5f+P0oaV+m307XH37cd9hQwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dL/wxN5G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66605606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66605606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL/wxN5G
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jwJh4058576
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:05:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=; b=XOJKNlQIpibWr70H
	z8q9hdNimaKViB3WgcQazqxP/EpfyH8yIihY93fgyqrjpLETE8zPvdAPc80aagvI
	Td89xzB6aKeRzdsogYGV58DVMFJdkE7tLG0blHNR5uOY0mJnVIMHI197nxB6YpGH
	wlMiOU2Rh6+HunRVX+VIaa50nhWvBfSko6yCQ9vbMB8w/g0exNPM/UgllxDs9XDm
	kGWKLwMgVb5KelV6K4R7x12CcTuhmq4VNXS/NdiWN36d2vOIvzb/W5mPbUful0RN
	Lx+yBpA3R+ZL0R7GewjK+G5rsbKNLoquCeE/lv3wxgF5i1YejzFcq7kwHaTm8gz4
	FvLUug==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqg863-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:05:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso12044713a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281503; x=1796886303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=dL/wxN5Gl7+mCfySTB9WSvHCsofVcjd8x9TIQtOn4niLlv3phwiabr1J+tcFHC/cIl
         suYu5pZaueNVjhGzjvnfaxN2tHc0yTH8OinEn4H4LKdHqdKnj9aBhOuNycgOFHRjkaRO
         FS0iMbFUDB/PMNwviVcD03aymXkdJm8MV2AZLL/9UKYKIS7zPbb+AZO7KxMzfMdJxhzu
         9chrWPul0Zkycdfo41pB8Fotcy7QxHGdecdDxckXGWynM4hHc3MQvdI9eeXWOQvGMsBP
         w7EJQMRX2KrbkkjlP87QZadkbjWGYIz25lU5HBykxsa7RAFxiGaK7zq1HA3j5KC1/Ufm
         C9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281503; x=1796886303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=Zs5yeVbSa6httqm3/Hi4spDK7vdhDhWsIMIeAwC+ihDxcxqjqh7jg6fdiChXiO3aIq
         snQUw1YjXHmiz/+o3mDJljxpVTvJ3MqcZwIQNWtR/rG6FBo900MVeer3IMK/GNEt66rJ
         ok5qGXbGKj6fpfGBWDozBIl+i7AkyrpCGmxACnrgU/9pZYb4wE8J9/fPNyp+ziCwjEo9
         0vfc34fb4QygvWz9ygrhmUNDQZ13JZCDARbYd5/uglNAoOBbzgBcL2C7/JNF3elIRK3p
         k4qMjKIMdJwC5mn0+kzbQB2woONGG/+NurEVQWT/OSHXsbL7dJgmgotD945FZuhJUM22
         72pA==
X-Forwarded-Encrypted: i=1; AL+hErG4REjCsnLXbiRo6hwZzgSq5jKD1/hKRernhiMVN6GhNV8uPh4j7rMjw0DxpEXUr89/N9F/J2uh5zr9o7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JPGW3EB9sjqh6UvaxfdCPV/mKPL9DvQdiHFLSMDFEJRJ6CA9r
	oz+123knNrVTBLjI9yzMI4LSzTuh1v2wF1w9hAHJ8lFC7EjU51VRyRgg+JESj6+SFtHOzyZUoqC
	6WkMgUOD506eivEQLPxLthFYNi2GIH+solv/Cud6ouvrRdcwF5NFEGSwIUMIDfEFHVQ0=
X-Gm-Gg: AZFdTZcQVa2xuq2YFmrQ1MHovIekVs8QMPv0+oZTK5MhBej4ATpx/Nchkr9QaCtihhF
	jFYEQBQK0T4u9jV+RuBXJbE0erjCLhnHe1ZQvW7xUXPJ9aWcctTt4jZtEz3WywIVQ4X40Vj/sAD
	iuqUxCiT9/lckdnjPlMD4NJ93xfgISi1LAS8KY7nZ3KSduniuPGUaio7+PIoEQmmIvfNfwmcOgg
	I6u2Bkuw9fZaErjnV8kldiz3grQZj6TtPsxAwFjqZUhPAbYhxEdAxenunB9P35ZQxAHDVXUjEb6
	DJ1HM2PyYFX4CYN/ERG13B2EGIzne+Rbr7ipXdbzqprEzxCg92EUQE47hj4Jy9VMYlxi1JYP/DP
	8dKQ/n1hGWMv75hSasGwBtrrmGqD4glYRNO4pO59DiONcZ+/iEA95nGyq0ggwsdW/iEmYjwVWhm
	jUSg==
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057108a91.20.1796281502843;
        Wed, 02 Dec 2026 23:05:02 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057086a91.20.1796281502400;
        Wed, 02 Dec 2026 23:05:02 -0800 (PST)
Received: from [172.20.10.2] ([223.188.104.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm2871837a91.7.2026.12.02.23.04.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:05:01 -0800 (PST)
Message-ID: <bac9843d-d77f-49be-bb94-2a2e467d00c0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:34:55 +0530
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
Subject: Re: [PATCH v5 07/11] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-8-faisal.hassan@oss.qualcomm.com>
 <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX3l2uR6cDbNXv
 UOHxfX+BwaBVCgWf7E5D2PI1+UvtGfZJKDUoh+R15kvHIj7QgYh8Jp9CCW0WkaV2D8COJnVHrb/
 Hyy2u593f3IBKm8c9ogC1aJbG9WvzneTanTuxB9F2qSuUQyxAGY+ZCGVqfyWzUKhjr3PtTEJIS7
 UjEUFNhlQtuoxHtRtZmtPMHRTOVpaNCnBOqyxq8v00S6XpNV45sKob77fei8gEN9Wx0e65DSFQ3
 uc08FWtnH6ZxIXsxO5GDQd75fAPWfUfaWt7BE2JSnG8w2r270GOOaaZvSZ7xuAECSLaCxl1+hLX
 9EkmkbIq5YrNnUAZPnWkGEp6FdR/B8n6vnYPvTECZCC37WfgmoaOnj4qPSTb+p8Kt8nlWhPBFjX
 wWTnXT2LuW/SCTILgR/eEbVOyHXxu1A73fkrhC6EPW9idNeiXV/yy6Z74WPcxR1uz8Dz1gp1Sww
 S5ByxS7GFQipHSYkbCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX5i1FGAKeY0hL
 nEQbWGGEvdIGJU5o2B+5XD6KESh0zUk3LwVNuOC/UOsac3DBHbU71v/3yk+tP/dT0sjzjzZMgZ0
 uXTb4Bi31zH+t0K/l83/v6GEMEkm6ZA=
X-Proofpoint-GUID: A17XoQ7kzhXN28zQowBxnpU9QOcdk5WQ
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11149f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=P9BdI5F+mvP9aojgogbvCw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=o8eEje62bycTRHO6m7cA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: A17XoQ7kzhXN28zQowBxnpU9QOcdk5WQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027

On 26-11-2026 03:22 pm, Peter Chen wrote:
> On 26-11-23 16:17:22, Faisal Hassan wrote:
> [...]
>> @@ -741,6 +773,9 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>>   	probe_data.ignore_clocks_and_resets = true;
>>   	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
>>   	probe_data.properties.skip_phy_init = true;
>> +	/* Controller loses power on system suspend, even with wakeup enabled */
>> +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
>> +	probe_data.properties.xhci_reset_on_resume = qcom->power_lost_in_suspend;
> 
> There is a xhci_power_lost flag support patch for dwc3 at [1], do we still need
> "xhci_reset_on_resume" or could totally re-use it?
> 
> [1] https://lore.kernel.org/all/20261125181116.121-1-26rote@gmail.com/
> 
> Peter

Hi Peter,

Thanks for pointing it out. We can reuse it fully. xhci_power_lost does 
what xhci_reset_on_resume was doing here, so in v6 I will drop the 
reset-on-resume plumbing (v5 5/11 and 6/11) and base the series on that 
patch.

Thanks,
Faisal

