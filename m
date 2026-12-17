Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504791;
	b=w6+5zZaCsbhSXN4+fPZEeB6iVlTsxNk6roycbZj/qt+j0dwzNWWECKPPkgNsAlgb0k4Q
	 3FVTCS4Lo3gK+bR5wzU3j4uo2DpSDzrI/WUvAeC2FCyVGveKDDx6zv+ntHI/6+GhtPhlA
	 QkpFAV2nqZpQ30TiUynmeOHrI5r99IizA5Jgmi8Cr61eFkf6eWVHmS0g4hDEgEckeVF8a
	 QrNFp9g+kngrE63Vejmfh18TGBKKeV10YHg75sDf0kFLFa8p00qS8CAOlUG6VAKCxdFnX
	 Kyhu2Z4mSfCMLKgaoQjC236LZKtIJ1qFlIvzKRzckRFuMvWnKiUggHT94P5t6BRYHDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
	b=4hjs/AL0dqEytH8di4LyeimA9bybdnWtcZBbpAisiDz7849WMU+eJSOAUaIHBh+gV4u9
	 LZGf/hJ2VgdlAVKJg/scd1etuIGIr9/x2se1C/tSEqzkNHLUFcpsQI7W9R6nQSDsB7oNg
	 0Gu/yjG7oiI6/A4g5/mtYEyGwJyrPJWspMeaS4gI1tRXGnagXKEwzyTpg4slQrSNgtK5t
	 vOg5Ffyydwz1zD3tGQsf6832vnkzb15mIaVKeW9ZdjzvN8PDZybC+ftea1czf5eyb94yS
	 tLVJHguBg6x919kiQuzkR5XSb5QGU9zLAmAYKItnotlh/l26aoMXVjI46kP28pwxlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ki6PDFyN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9IIpHvt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F5F606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ki6PDFyN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9IIpHvt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoosF3381407
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=; b=Ki6PDFyNkWF0LLb6
	fD2ugdOsOW9puUdQbZ/nxnd9G5cFOrSLcsHkF+MsbCguCxGwbADZpaKT75zIWOaz
	ko4MFZxov1GMERR4150qkVGZi38fjtVtpVnKPLaKrneY1GEYU7Eh7m65GPraHNJg
	tiANYt0TL9zu5xfqtzvhh3vhvFNempWANozoiLohL/qWm/2NxOw8THy57cZaSjbI
	nG9dhRUkdwAHEfsgrUDp2JPIHRAqQ6/4gtG7nrZzJVuyAyYODLNkqTRSL2CiQGB1
	SONmYX8CKZEiDc/x4r0ymNygrH2gw3vlvUwF7wxVUF4uuVg6XHaXDaZtLRDEscn+
	cwDMmw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghr8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:53:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso1393971cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504789; x=1798109589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=X9IIpHvtwfg2fxplHLM+cLyWL+g8nAOzVyt0erGLslTOiLBv3d6eIKwZsoz8Zd7MJn
         QN20rlaSsbDp3ICNSsZ8vKFDsVVc0kY4Kf5TaW7G9MkPGMc2uOe4ow5Jr710FqRaZGpI
         Lr+N69xGA/y1edXV4B68GNxQmXAgB/n+P/YPbRgr5C0jbNjOQZJvrzzYz3Pfx8PdV1v6
         mzFoIVgvIPAX/3AT9CbOmS7Y1wkdAUfIDrDrwqojoHf+biwwqBMEEUAp3nyjQU346pbT
         ji7sNlhc+rHMm0rRSXMVA/OboGYxs1ZzIG6fuNYwdrPpu+618ufuoKw2w/S8vMflQHVG
         1g9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504789; x=1798109589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=dSNE3S5uljCVs5IYYpEw3zgM4l8f1nLBgQwTo660tayt6kB6y+a/t3V5JvAaXZKmYC
         v+wXFUB4OatsuewNG1K4QwTQTbutqal69UWRNHr7vGWF+J8uIiwMRMk4sG3xtvNgFJra
         A1iqCSdgZRVa4BP1Z6TsHQnrHyApMn5wGj6R5xNvKDVozDrx80aBRkMOkIZ7f6ZRMhyK
         5ikW0o51muM2ZPLvF1ybpIz7BfV3pqd1J8RRpk9XB8hs8Wq7I2KnbWABLGK1Q8k0GEkC
         Q6nrdjByPNwOcQEIkJczekBvDnu/Ast0rIfd5yofw0Cyxz2egFLcevARipQbVd9GCFDN
         4pyg==
X-Forwarded-Encrypted: i=1; AL+hErGOcyBdHnNzE0GiuUyjUDNQkNHH4DQrQUtm0YOuvgNS1y92R4AKMUmD+yZoNy+xkt92aD6I3j3eDJ7o5Po=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvu382t8CLjqOdEP6hjntiEx/o2EZ0vWzCFqr/X+faEnH+OaYc
	6PEjIcjLUxf0WEXSNVsZV97J8SUCZHpFAzB/FB15kNPITYaF+AcptqxvD5l/lgGl/waqTzaamfD
	925sQF0E6ZB5H3+wvpF8/anReHFHzjttBxRwzf8/8/sXf91qeA6BBNEg55rJUpucKvpo=
X-Gm-Gg: AZFdTZe9RoFXGOwNlBcAB8BSxPYebvkn1g/iPPEcRRu8zoe23K43PH4eLNIDxKL099r
	D7TMlpFDgipiXz7+Xjv8rYc5I5/v7e6cO+RYPPN4hfLlsltav4ROnvALHx7YMkPWdh4tgV/ot03
	tkq1f7Q+IEEy4I4MGhWzCAzhT320afRuRN0f8xVpZPZcIgQUp1mb6BT3XZjOoEUPxloTA3pmUhp
	9WnmHUvM89MnSbsUMOzEY4ZiQ84xpXHCA4RPe7FE+4YgLEM5zi/poYtqMZ94SEXJG/AoO3j5EMo
	q9EH3SaLVYGLK6p9lyXYKLARxFfeNvC+oMvqcpQkdnQ/8ZuKBoRE7qGx+mthbfPmPSNo+Jlevjz
	Otxjp+mWnLKyn3KiUmu/0GFf2jR91+EIrPSTFprksmP0GOEYfV7bEe5wLolEzNKH0FjXFSe5ip4
	Wn2spaAg==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547701cf.0.1797504788796;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547291cf.0.1797504788165;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm158341366b.80.2026.12.17.02.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:53:07 -0800 (PST)
Message-ID: <8b5d530d-8600-4fa8-a1ed-56c48fd231fc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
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
Subject: Re: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>
Cc: Troels Vognbjerg <hekatombe@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
 <ayKphRtVkbZn13tj@J2N7QTR9R3.cambridge.arm.com>
 <864icduley.wl-maz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <864icduley.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0jf6UsL0okzc0wIBPAFif1o2pTk4suhi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX60mSy+yleiNP
 +4AdNOaw/+PLwI5o5FORjatwRyY53Y/uKi7u9GgTFi+x0TpET9grm0FiTOMtHMqQVfIJW369StC
 tFqK4M6o6gjJ+SJjazd/ykA9adXs7T3MUHn+QhJowde+mbGIFGBPIC/1iLA1fV5aCLqdULPLATV
 ZZn0zwSuPvcGQ08C4kwKdnOqzW6vTc1GlYV8KuXpOc7ZehqVlhw4DkUSFbT42jtamgOWa7JXoGt
 /eXgXn+miLRF59FoT8RF8bqV+oxCCXFxuAkSh3kShvENnxZwTCfWNZbw9Ne47ifUggpm8gUwpZ+
 6IfeBGSwfegjFjdpb0H8PVVeDIQbWIy3lHa6tAH6ZOL07gOuuvwcWLXbq76OCKMhAJ1qGMY6VlK
 ao05Bcw7ICYH2B7d9g1XqkiLDvmw3JSQSSbU26M3CKNLhDA/h8t3tQ6aT8x1GOuUDSUcfgGZwgr
 xZzGPV+ko7piTkrr76g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/5DPrs3EWdQx
 gi0xaeIcN/2crcrVzAwcElz7P45/feAxQaFcjzytp6pNc0sbxT9AzNsBI1pV0gV7HupwywvtjW2
 nPyUOC/+UkhXq6oi722L02cpWQ89YaI=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23bf15 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=ki0bxtpz4DEw9ZCaJPAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: 0jf6UsL0okzc0wIBPAFif1o2pTk4suhi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/16/26 7:31 PM, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 15:08:53 +0000,
> Mark Rutland <mark.rutland@arm.com> wrote:
>>
>> On Sun, Dec 13, 2026 at 12:55:32PM +0100, Troels Vognbjerg wrote:
>>> Hi,
>>
>> Hi,
>>
>>> While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
>>> Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
>>> arm_smccc_hypervisor_has_uuid().
>>> As far as I can tell this is caused by Glymur firmware clobbering the
>>> x4 register during the SMC call.
>>> Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4–x17
>>> as potentially clobbered by the SMC call made the kernel bootable again.
>>> However the system still struggles with odd lockups and spontaneous resets
>>> that I haven't been able to pin down the reason for.
>>>
>>> The panic message:
>>> [    0.000000] KernelAddressSanitizer initialized (generic)
>>> [    0.000000] psci: probing for conduit method from DT.
>>> [    0.000000] psci: PSCIv1.1 detected in firmware.
>>> [    0.000000] psci: Using standard PSCI v0.2 function IDs
>>> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
>>> [    0.000000] psci: SMC Calling Convention v1.1
>>
>> Given FW rports it implements SMCCCv1.1, this is a clear FW bug, and
>> presumably it might be clobbering registers across other SMCCC calls.
>>
>> From SMCCCv1.1 onwards, registers r4 to r17 must be preserved unless
>> they contain results. The SMCCC spec is pretty clear about that. See
>> section 2.6 ("SMC32/HVC32 argument passing"), and section 2.7
>> ("SMC64/HVC64 argument pass") in DEN0028:
>>
>>   https://support.arm.com/documentation/den0028/hb/
>>
>> Is there any way to report this bug to Qualcomm?
> 
> The Cc list has at 3 QC employees...
> 
> FWIW, the QN10 (same SoC, same manufacturer) seems to suffer from
> something similar, as enabling KASAN results in a non-booting machine
> (I don't have a serial console on this box, unfortunately, so no way
> to capture a ).
> 
> Also, given that this stuff relies on firmware interfaces for power
> management, random clobbering of registers is likely to be fatal.

I tried getting some eyes on this. Let's see.

Konrad
