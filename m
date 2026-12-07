Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675547;
	b=GSaysBg1wHvdk/qOiHNQ12J8ktKQi/26vqnPaRkcV15r7f80mIHiULarPD0wsr0UnrAl
	 M2y8KTzge4kCDjReVgg0fovm+T/wQ/USu395ly+lzBfI3+jdopJMglHZyoIeHQk1lfLiO
	 EDBXR8ZXHwJQKvESGl0nBPBxZJjcX7Yxsjbi75ZG8fmhuIdCYPLrRAWU421ygo1yfFVOr
	 vQuNzqdUmUnHUYvTVaCpLp2fGbhnnEAXWBzoVJFRsbnPz8rkiwPeWLamV2Aum25xnk1yc
	 +2V6iVq1ZTsXt9xRwSK3vZfY9Y5tfU34vh2rU7Phl+4zS6eBCL5PIheieNpXFzgyDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
	b=H7mQS3zbHLzEbnnW+4RrO8rjQwu/wj7rqRVLYrFIPSRq1VviTuhJ6Sci1wQOiMEweSgn
	 OBRSYsGWd+y542Z80CVtRCuv3QAdnBrAoM552ZPVB8BXzf9b8BDLaejII3aynliMbPeup
	 EASfsudG+Y+lzVla12vtMUtLNLeD/gohpno/+Drsv0zKE+PLzEw6jPty/nIXs4cCecp+G
	 y3DUrIkCGyvdZI51eKUHIAjJwlh9Z7Sx9MbMMzSfX2k0S1qfQq/4hJnOb6ux7Fck6dnXk
	 1YImArtCs3ntvzVhxGtOhxj6pZ9w8o8OPnXMnVCA477wrdH0BJk6m5MXPObxGEz9hbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeRkpnG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eG5EZXOb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4CF606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeRkpnG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eG5EZXOb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVTNW076323
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 20:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=; b=VTeRkpnGK2Aqqwp2
	OXSHPFoQoNSFgw5EFXdqhWmvlGSAh1W3hKybPyJ5dOrzNfUoEuoQqGVJQbOrhibl
	lzEUBhkgTvuVJ1Y0vC27vNCKdu64cEUUR22MqnpnHgWvUQLBtdO56gXMjgSssudi
	bWEMkmQgnWCSf9YufRWanEtj8Cq5kcQy+NbqF+7P+YB4RPVEK+ElHDM8uLsjkMPM
	Znuv1xwf1HfA4y7facr+vOVPvFe/lx7WLx1ilBJtmMWbWd+Weu6nMVxSsQkGrCDa
	ADBJLJY7CRn2d3gN8EH2D+sYQInZZduOauhyayuY+ZbMxmb8Vv9Wu/uqD5PfRt+O
	r+fGyA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjjgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:32:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso5025847a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796675545; x=1797280345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=eG5EZXObbkYt+n8m2yFNv7VoQ1u9c4WL3Oscx4vSNFC2YEqPjocSuLtLNZXJcQo4mg
         WxVVuV4RqH+11+wz7LnVI8EKDoIJeC0E1sHuBHlQQWp5HTiBF6qaQVHbj0hI6AtkHMWp
         8Lf+ur67HnV3OZvVwzMO8OOwuw3siiBY1DBGk+n4OqauO0JjMJIkaSIBBbv6mFEnJDgp
         ZESANiA2ov5LwM5QSmHG8bZpY1TySKhnLjKCzeAL2g6iIlzL6jQNEfbK1zdWFo06xIWV
         rWdA5o6GauSZQJbdqTH51vnvjmXXYl6lxZBtPKFtqg0W0A3qyqaKm1ihKkItoIUI66di
         1Phg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675545; x=1797280345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=O5brN6Xrt4oUp3d6Z23SEcgeddh5e45BjEf9KmK3wMzIQdlKitA7cSEl+rRPwlg7JQ
         +MwgUPj1nPSzyZB+FEPmvd7KUfoIeQPeLEhB837VWAgKaHNfkmEGX1s3TjKybWnD8KYQ
         ln+Te1MvqXOZq8NcGnGyJ0FoxN/E8Icq3yq4gtzv3HidM1SCr8z3FuRFc5bRJh744xVD
         CmVZrTd+yUmp549EA/CUsb8Ncq7QcfFAD80Y7ceHkq26dnujnUB7dOhRKdZY/Nz18kZp
         e9mWsLmIfkNxADrdeMVC7bq3K08sWssDdzLoY0SyXuBI/vbXaUpsQSv6InSAw5kYNn90
         /5zg==
X-Forwarded-Encrypted: i=1; AL+hErFcyGXrtVtf4UYkcw8c7+YUaZax/Bc81LDcVpnBWI6sZQbiH5ED9WhcgZZWv8XeeDWyj+CUTyV6zBuIvIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEai8FHAEtCALtrgf1YgS04v+hSREpPh/M/u2qRmBU+IJvmf79V
	B9ADQUD0x1pn2b+ivRz9A2b0cJPqnENRdgAvjuoppnQYA3w/qz6uXFwBxKybLvZQM2T7OdLyqHM
	ROtfmQi4c6ineXr0Yqaq4aD9FA5MrJ6U9kDodh2XnLv5mi4FHod+N66+ASCmVJ7214Ik=
X-Gm-Gg: AZFdTZfZvzyfHR+aCBDeZulxlPKLuX5B79kUAaAS/h6Cr+3TC4jHDzFp6Xd3JtIjDSv
	bNbeIDpvszvgq3JOfS1V954ofgXMoZv+IzNbymyVMjEyRipJj2+crk6ZwUPE0ECwVD3MvGB00es
	tmHJZK5aV2VvXro3VhCQEnaZuqHRSX33RfWsGEEf7NjWkgMuv3Itync1hBHlakw+OVtQ3RHU2OY
	C8TNp0pDQkq+W3Lc9EgroRbKkqTf5v+BWpNrol5UAXe5eSJeiKL2MydxanRZSqJTchJOjE1puK3
	ToQ9HlkoVtWRkHDTRHSxNxUmV6E1OP2WKydlDbHgQZVaq3GloZJDe4VHHgy2jOHNLM6EJImox9B
	08Cr+txwJJ0Rw33RV5A82TL//FiIpA1B7IKg6n3gS4Whs5DZ56mtDZ0XpEtvJ8c6WUQYjrokwvd
	R2HA==
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431468a91.5.1796675544675;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431446a91.5.1796675544177;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
Received: from [192.168.0.2] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm756530a91.15.2026.12.07.12.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:32:23 -0800 (PST)
Message-ID: <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 02:02:19 +0530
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
To: Marc Zyngier <maz@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <86cxzr1coz.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfX1R+bdLOzidQJ
 bIdR7J4Yp+fMm1Iky72T0bS6BNPy34K9e4zQ3DRiMuzdSz5jkqrd++OZYnaYMFZIwVvU5RrZAB/
 1yskcegIkXa4Nuz9kPSkP8ig0qwux4zWONj4YslB8iZBGNJTyA3UxKEFIK0J1o2LH4APlxv38TU
 S+jnVUtT1wS7TGC6I8mJpoErQJ/YEW+a7yIUB3awCzUfIgtWfbVzV1z/ceP6TcjaNwOQMG5E8cK
 HeRJt3p9CYw/DRdo12D4nz0cAyAoboyvH8CUcXuFcfdozC0F656ASy+YCdDbb2XrAPAmyG3ljqP
 s7cSCVP8x2GWVVhKRuaRPyRXlSDZ8IqRQ5an2mv1QuWNzMZOHrjcAXD4KHXoHI55yOEO2t6mfwU
 kREB7x/yoSEr+o6h5dHo8VCRwaPSrb5BCmLibruKLP76sApyDF9xEOmKL/DLZsX4P4D3lGkft+R
 9QtNM+00X26238k4W+A==
X-Proofpoint-GUID: laOfinaDs8u9gcIStRY5RJritcPP2aj5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfXzwIlRme96Dks
 z78fUOSCiCWxk/ronmMQmKhaV7EmNVlUItvIURhPahq3exxyWa2NiqWx5pCedNJnbDb9YB3HO6T
 N4HprGS1F4kOWpUKIUOuQ+vUc+yveZc=
X-Proofpoint-ORIG-GUID: laOfinaDs8u9gcIStRY5RJritcPP2aj5
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1717d9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=UpWSYu3nlW_ZY2jd_lsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070071

On 22-04-2026 16:31, Marc Zyngier wrote:
> On Sun, 12 Apr 2026 18:04:36 +0100,
> Sudeep Holla <sudeep.holla@kernel.org> wrote:
>>
>> Hi all,
>>
>> This series wires FF-A notification interrupts up through DT using the
>> standard interrupts property on the arm,ffa node and adds the
>> required GICv3 and binding support for secure-donated non-secure SGIs.
>>
>> This has been long pending after the discussions here[1][2]. I have been
>> waiting for some ACPI story to shape up for almost an year now, but no
>> progress there. So posting this for now to start discussion on the approach
>> taken here instead of waiting for another year to sort out ACPI 😉.
>>
>> It:
>>
>> - documents secure-donated NS SGIs in the GIC DT binding
>> - teaches the GICv3 driver to accept and map those SGIs
>> - adds a DT binding for the arm,ffa firmware node
>> - updates the FF-A driver to use the arm,ffa node interrupt instead of
>>   synthesizing its own GIC mapping
>> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
>>
>> The FF-A DT lookup expects a single interrupt entry, verifies that it is
>> a per-CPU interrupt via the reported affinity mask, and cross-checks the
>> resolved Linux IRQ hwirq against the interrupt ID returned by
>> FFA_FEATURES.

I would like to reinitiate this discussion on supporting FFA
notification atleast on the Qualcomm platforms where this feature is
prerequisite for multiple upcoming features like qcomtee doorbell etc.

> 
> I haven't looked at this in any detail, but these are the additional
> issues someone needs to address:
> 
> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>   brave new world, so FFA needs to find new ways to signal interrupts.

There are atleast few Qualcomm platforms which are implementing GIC v3.

> 
> - FFA doesn't necessarily live in secure world, and could be
>   implemented by a hypervisor. In the context of a single security
>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>   there is absolutely nothing to donate, and this doesn't work. FFA
>   also needs fixing here.
> 
> - All of the above should work with the other firmware description
>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>   on these machines? If not, it should be made explicit.
> 
> Overall, it only indicates that FFA should behave as a device, and
> use interrupts that are valid for a device.
Any recommendation to proceed?
I am willing to pursue this effort further.

-- 
Regards
Kuldeep

