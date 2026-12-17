Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493429;
	b=e5bqkGbMRg6qqygQiopSDvsalowvCVfrq+0LkMIS7Qml9H6+7ALCEPgfAjMEjjLNB3vm
	 FULm4StFMTy+YGg6UkuOyfVV3qlOCjg28tRqi+G8HHvZrVXYjZRWtP+w2cjx/RwgFfVt9
	 FBQO2K3xLEs39p49OnVpiRmlVmm+R4xqnaLu7BbahEddRijIv8ZAfI0UWCTB4YbuKBSqZ
	 enoWUKTwjq56TjmjhV3mepTcgqGcnLhsoTIbJ+vzt3YIDNUdpn/HbcJj/gUDr7Ba+zefx
	 6m2PDl3ok/k1AG29DXVK71gpEaEzlwKJemWEnmw17A81zFbGtyrkXF83YRrJ6VW1Krg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
	b=B/OFljprS3BnyNim8q58s/F3A4gEIH8IbvrsTcSFREmq+k7ZRNZVHrt55abf/1WTA4n1
	 ccT2+ZZ+rAwz12IvLF1BkjLxlNmsc1N5VoPzyTstRzxj1YACqQ1OwTP7uXnVU8j7f9pQp
	 m5KDVuRVBtBRZkzYMpT0rtZLTWLxEuAOluMyRKVE7OYjIJ8wHa3FO4M7VPuzpyja6QguG
	 ErWWEDn8eoSLaHXrvIRQZl5kAln6LEyk0Cmap6IEjpw1cMzLjUHFetz6osu61gN3IGYz8
	 o+6LMcV/FY4AgfZpkO9E2V/D1JMLGcOBe+wgTbC+x1Sbw/cEhmLv5F46m7xzFIJ6/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuTHA2ba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRyLYXOf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A77606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuTHA2ba;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRyLYXOf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2uc4127953
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=; b=PuTHA2baPo5Igz/J
	AT6xjZW/J5WL6ycw6uOLc5GMMYH0Ma1QiCfmcIu7anPi9IJV32qpR6OMfDBMmjLz
	zAaR8BYeLqEqksTL/ER13Vw3M0ZqKyEJjnd3StO5McOu9O9h3N0oUb14SXPguPP/
	bEzEo6ZFZZOwFNRcbKWNiwPbYGM00S6RbEPcLMUrdceNTsnvysUVxfjuWewLmTpi
	7zR/tE5qhM+J4tXCUfekfGGHAgCQbUWp7axHGdXy0iRXKy6kLIjY3oW+92GVp54f
	TtqGIT1K7wH91gac51L2lQm349W83hngfKFBVDy98db4zhx0+PpDvwJDBOHTee8z
	vUIlIA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2r2bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:43:47 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so5900775ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493427; x=1798098227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=YRyLYXOfZBicOmunE+7Rve44eFYlWwcnEj0Ue90OmmYxmEMvFcXYOUtjUbYMdhT3dS
         MdiVVmuHaXk0ATUcIgJoIhNJbrpPMFO7KsEXI4Rz8sm8Y3cNgwALoQi7qbb0RwnVypU4
         Xz7QWyYWt7FtTznANQHaaqMXgENYRiQ08OrYvLgCGIeW3ETqJp2lB5pIvJFnFqorkXQR
         ioTRYRM8/qOM1W6BgSkELp8fQF2nTDfcnGDkIzOnOLYuVLWrZ8vMhZ6MaYPbPf9awTcj
         doGnl+5TSw1vI59fbkc80CpprA3BJxjkSkmw97yxOYX3+ciG/PjAXoMVbNczl3fCWG5Z
         wk1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493427; x=1798098227;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=maSX8hiI4Xx76qL8z1CpqZCDy/Ex6yWksbgWi4s+sl7QOcMKaOTVKmfYKZ4DTkgH5b
         5Ph9xBZQeatTbyU74Ao05cpYqtzKO0ehZDPEaBN5A4r0I1vNQNMccAJeKqOE/z1jt4bJ
         s+He1gd5wxfNI8hJjD2e/mx56PQ1YCU4Qn4vMh0aVGuuJ1I3m8sJFzVI5S+o2ZhZSIz6
         qoYWckWu30WlyKDBqX2YufhQasl016bx4WCPx73t02nPjXpRniv46qlvJDi3Iy8rH3vZ
         NnIO1Lh2IkcLdD72P+IxwuUTJ/7mRpLRmHTb627pxHZcNP4tmx9v9YCKZgRLCy32SVC/
         uUYA==
X-Forwarded-Encrypted: i=1; AL+hErEudf55gT2odm51bhLIJ2ASizlZRfYPiJqmsfXQuI7coeiAvQXcul+j1sBXkMWgmyIOBO+9GJxOsEYp4e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHv7P0kVhXSSOR0yECm+zwPuxpKhDosW70vB0aD8flOKAzFU0a
	gUyOn17l41+Wp5AOkk0HeTizehL565dfo1MkRquALARljyTuHhxj8UAIzBvS3Hp7tXrvC0tcmNB
	2AVmrryPe/CebcJcfvoblNILPIiT+12Z1O5H3QOvdEhdHb48X5hA/M9b99cI9bqDhvFC48PyXX8
	0=
X-Gm-Gg: AZFdTZdR00ectrgiCWRnhGeiwN+OU9ZxquYmMUiBKywU8gQMx151pjVeWKOymTjWMxO
	CqlSaOTVq5VntVArLoPbvHfI2DaIvl+1CidOF/0Y3vzRR7PjybFmMqxIqudhjV9xmh3ZgFN/X1H
	AA39xJTJt/qaT4LcsRX+MbEeGTTlOquo/L/IN6Hy/oztu4pi8gG7HKlcA2CKCxah9PcpFLNl5oA
	F19wIDtBbbwLoVIp7hdijfZd9khMxkmnW5h8v67CcBV0FQYWh+1worPojCLMIWR8zQzerI71QVl
	gFUGYLerFNb0ByZXrfdVqgaGOxa3VumrT4J0Fiv+Xsb63vhNE5H2lAjVdiS2OB57JBnYwGpQbNk
	+6KQZ8TmaqjE3rziDShfRh2sYcXEjwqFdsl6zIANjPin6gIpkDZ59apxpmAh8ND1lZsR6D7Uolp
	UKJsInzH8hN9DLKg==
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574965ad.33.1797493426779;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574855ad.33.1797493426285;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
Received: from [10.92.182.55] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a5d5f4sm66433205ad.38.2026.12.16.23.43.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:43:45 -0800 (PST)
Message-ID: <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:13:41 +0530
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
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
 <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aDL82gx0BF3LY-TJjcyW6UPPqTh6YGg6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX4rIkOUsGvE8T
 DZfOqBwVloTE2D+0vcdXq8FLYPQuy9RTsciK8cPXyjmI68FIrXsP/GCzXq/+50hs/4Y9wHbAfYK
 /2kO+7UR2bwSBWVSLo8k/5BX4XF3UjI=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b2392b3 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=lxDU_4yk_78MxKKUz0cA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX/GY+i8nIRTDq
 P6xpLmchTx9BgInANiUxy88/5nP0BdzIhycARlWXYuC/2jJhWbDI7xG27euJBlAzgal3nS7+HlJ
 5UHeZF1FLv4eVq2kShKR6+k6gkuXzjMhHPViPEypSRHt8lr32P9keBbOsyDLWjeQHdZUtFaavxx
 Ra5BGnrrlmIE6sJfvcNx/Tba8f/4/1MReE4R9nF1tft7dG1b+Lwpa/dkQwvqhGMOPcbbBkV4ih+
 De7ggFJ/C8OvX7GnXmh9iS890goTAUeCJ8C4XX1ZYcCAjipKsr9t/qyalYVSalFGmK+f/ElG1pL
 i9ZTmswaYNHT5Y1mNliTAjy69Q1eePNSzhlG1tqCXe0BfJJkaVOiWLcVUngKQpHwvyvt1gYI/39
 lk5KlUbfQgdFD8QEVBB8288zJBWSu8kms35LQ6YcVsxfxAfwBrc42it06X94c1Vq4Ji+zbm2Vbi
 KEE136xUasTKqKVWQjQ==
X-Proofpoint-GUID: aDL82gx0BF3LY-TJjcyW6UPPqTh6YGg6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170030

>>>> I would like to reinitiate this discussion on supporting FFA
>>>> notification atleast on the Qualcomm platforms where this feature is
>>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
>>>>
>>>>>
>>>>> I haven't looked at this in any detail, but these are the additional
>>>>> issues someone needs to address:
>>>>>
>>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
>>>>
>>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
>>>>
>>>>>
>>>>> - FFA doesn't necessarily live in secure world, and could be
>>>>>   implemented by a hypervisor. In the context of a single security
>>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
>>>>>   also needs fixing here.
>>>>>
>>>>> - All of the above should work with the other firmware description
>>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>>>>>   on these machines? If not, it should be made explicit.
>>>>>
>>>>> Overall, it only indicates that FFA should behave as a device, and
>>>>> use interrupts that are valid for a device.
>>>> Any recommendation to proceed?
>>>> I am willing to pursue this effort further.
>>>>
>>>
>>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
>>> in progress.
>>>
>>
>> Sorry, my bad I pointed back to the same thread, I assumed it was much older
>> thread.
>>
> 
> Thanks for following up. As there was no communication on this series so
> I thought the thread became abandoned ;)
> It's better if you can continue.
> 
> For the series, seems Marc argument is to have generic infra to signal
> interrupt rather than focusing mainly on Gic v3 based SGI donation.
> 
> Instead of SGI donation, a target with a reserved interrupt number(be
> SGI or PPI) be read by arm-ffa driver and can do
> platform_get_irq_optional + devm_request_irq?
> 
> This makes more generic across Gic v5 and Gic v3 both?
> Or do you have other plans in mind?
> 

Sudeep, do you have more suggestions here?

-- 
Regards
Kuldeep

