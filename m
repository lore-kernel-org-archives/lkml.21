Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575394;
	b=02/WuIVdqF2zitJgJJrJN1f/Szs8wVNwSHXTBrPza2HXDplmPS19u/dtKWeUWiWk8qwm
	 Xj6n/5wOtHeed71JaAQdBRgunp9/VXiWgh37fqhPaOX5DhmtWhR1/kd/aP/soXl+7bgW7
	 CV6rUq3/MPyD7GCgbzJsaPx2pwL/OzSBBUD4yuNfOvcVJTXHfCgo7wIPwUVRyWeSCxzX5
	 +zd5mQ/tIVRFjHmkladpu3A0DYvP32nlnXUHKPWUevaU45exdifb3ifxwUEiEnqvBnjE+
	 1PTq6qoP8PsnJMOCTImSWHldSKoEmHTMgEt4+aBYho19wOE+Bo4PWYT4gi0Lq5JTPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kLVTqe0Qkdc5fkc6mNDRdlLAz1bN+ER+lHGLGp3wpYg=;
	b=tRDcV4MR97anX0tfcvnlgJVgXKeQizldSYb6MVZq/Zarbf3ZINJ12o/t+A6BrUgFYMU5
	 dGY4nXtxkGB3baVUquLJhl8b7sm82Ta+kVxFrSbRXoLQmza49aXsHKke2bWcCes57xrTo
	 u0oUJxiGmzZAE53aN32jxIEsGtDa3b5URfNtGoegvjn42iQSJWJh134uBk9krn7Ugn/gH
	 PIhx2tuVN7FuTYYI2AJJpPrxRyluHIWWR390Xan/yuvwNNBD1ZkTOXs3LnNhnQgdBNiub
	 rLiz2ZezpmlMq32iHFtVbYKXmGjOibQ64zyJj29udEIi/BNlNas9/3Fr+Fb/AL4vZ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qaeNf4wL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AFC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qaeNf4wL
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Aj92791105;
	Fri, 18 Dec 2026 06:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=kLVTqe
	0Qkdc5fkc6mNDRdlLAz1bN+ER+lHGLGp3wpYg=; b=qaeNf4wL1diVHJ3VVLXve2
	gK0R5El5PDWz5lO5f0txLxVeQOMzpr5RhGljiDPR1QnPAn/HlzWaPUK/+MLAa3b3
	4iXSIyZ+dUAn2gAtLCfDOZBl7nbm84J4c8gHwSlEWvNL7WRcAEt3zhCuGWabpd4l
	1s4bRqidSalfxFdAeD2D3jbDt94yOfz5srY4+uzX3ofUAmtrRCp/aBWZxVq0sq3l
	WobOX90qrTq5PkGJWDhjs7mivOlEV2dyoXWMoGb042pEtI6AIuk0d5JLqvZK2ctP
	ZWYG6rbWBW+z6ye0LzorySvF4ziHRplwKyNc6iXd41eaNlS8tE00WotLnsZKU+xQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemyfts-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:29:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nVRq3951224;
	Fri, 18 Dec 2026 06:29:28 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg63xkn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:29:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI6TPah52167040
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:29:25 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CF20820043;
	Fri, 18 Dec 2026 06:29:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4FCD320040;
	Fri, 18 Dec 2026 06:29:24 +0000 (GMT)
Received: from [9.124.209.187] (unknown [9.124.209.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:29:23 +0000 (GMT)
Message-ID: <c033fc9c-62ae-43f0-a6fd-628ce87fd351@linux.ibm.com>
Date: Fri, 18 Dec 2026 11:59:23 +0530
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
Subject: Re: [PATCH 2/3] cpu/hotplug: Extend CPU maps locking in SMT control
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: linux-kernel@vger.kernel.org, mpe@ellerman.id.au, nysal@linux.ibm.com,
        peterz@infradead.org, tglx@kernel.org
References: <467A0178-2508-4981-AB20-28778CA95B61@linux.dev>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <467A0178-2508-4981-AB20-28778CA95B61@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX/hO8cg+E/UXr
 NX4jI8vaa/3qQUVR1IHI/zPWYowMgrYctM36YRDM90uqAuh1eW0GNtPRUs7HSenZCSCzhYXleqZ
 dUGB8j5SZRL+BkUH5+pfTwIE2vq2Un8=
X-Proofpoint-GUID: onLk4EomHKrw9dtKNlQ-DiF5m-ihQh0U
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b24d2c9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=HRwMQj4psjNUrvHfjD4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: onLk4EomHKrw9dtKNlQ-DiF5m-ihQh0U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX5ez3ud2mfogr
 M7EGJHWM1VIj2+nZ14CFmPhe1n+LLeKUhi7vTMjtpJsazPFBGbi7bbEwOVjo88Q2V2ZhD/dpTKn
 7cDWJrQ+Y6u0+fH6J6hhIPJT85EEgv1/7S4+P0sJmxljE/GDr22fq74NQat840ZNsy35sqS6Nnd
 nQk+9YC232Ye6yz5vNC6yAxS9hI/YcZkxLj8DmvGHeGDBR0o1qjLqOMVVgMFIYWGtRO9tF1U73E
 zqLvPaj/K7dFCyBsUuCdTmJnk+eBLqilSyyR/98hQxARK52r+gyA1vst8Ebc68cZYX2FrH/0Ed4
 9xM7NLnPeZHvJkPxK9XHFokG8Cr3BEr+OwhZ1S9j8TGXO9f8w7DZ8z7uEE6eNYDtJ5ANw/zbxbw
 FfNaoZ7DuO9iv6mvvQdhbGgqRuq6MVUmm3ZHAnDRQfk1+rS/EL1H/joLi0FhxF/rsOPWi3+fpNp
 zGUoWkFNHY2LmsiS6dA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023

Hi Bradley

On 12/17/26 9:49 PM, Bradley Morgan wrote:
> On 17 December 2026 15:18:31 GMT, Shrikanth Hegde <sshegde@linux.ibm.com>
> wrote:
>> Hoist the CPUs maps aquistion up and use the newly introduced
>> internal helpers.
>>
>> No functional change intended.
>>
>> Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
>> ---
>> kernel/cpu.c | 7 +++++--
>> 1 file changed, 5 insertions(+), 2 deletions(-)
>>
>> diff --git a/kernel/cpu.c b/kernel/cpu.c
>> index e7c8ced62ebb..c55718fa48d7 100644
>> --- a/kernel/cpu.c
>> +++ b/kernel/cpu.c
>> @@ -2946,16 +2946,19 @@ __store_smt_control(struct device *dev, struct device_attribute *attr,
>> 	if (ret)
>> 		return ret;
>>
>> +	cpu_maps_update_begin();
>> +
>> 	orig_threads = cpu_smt_num_threads;
>> 	cpu_smt_num_threads = num_threads;
>>
>> 	force_off = ctrlval != cpu_smt_control && ctrlval == CPU_SMT_FORCE_DISABLED;
>>
>> 	if (num_threads > orig_threads)
>> -		ret = cpuhp_smt_enable();
>> +		ret = __cpuhp_smt_enable();
>> 	else if (num_threads < orig_threads || force_off)
>> -		ret = cpuhp_smt_disable(ctrlval);
>> +		ret = __cpuhp_smt_disable(ctrlval);
>>
>> +	cpu_maps_update_done();
> 
> One teeny tiny ask, cpu_smt_num_threads is assigned before the work
> runs and never restored if it fails. So a cpu_up failing
> part way leaves num_threads claiming a level that was
> never applied, and a retry write of the same number sees
> num_threads == orig_threads and skips. Same stuck state
> patch 3 fixes for EBUSY, just a different errno.
> 
> Restore it on ret here, or in patch 3:
> 
> 	if (ret)
> 		cpu_smt_num_threads = orig_threads;
> 
> before cpu_maps_update_done(). Partial enable may have
> onlined some siblings already, but num_threads shouldnt
> lie and a retry should at least try again.
> 


Thanks for the suggestion. Though it looks simple at first glance, i think
it is bit more nuanced. Restoring orig_threads would allow a retry,
but I'm not sure it is right thing to do after a partial failure.

Consider a system with 10 cores supporting SMT1/2:

Transition	State after partial failure	orig_threads	num_threads
SMT1 → SMT2	6 cores SMT2, 4 cores SMT1	1	2
SMT2 → SMT1	6 cores SMT1, 4 cores SMT2	2	1

Neither value accurately represents the resulting mixed SMT state. Same
issue exists across the different values.

Looking at the existing users of cpu_smt_num_threads,
including scheduler heuristics, retaining the higher value might
be more conservative in both cases. However, that is also debatable.

I agree that restoring orig_threads would make retrying the same
request possible. But I think partial failures need separate
consideration rather than an outright restore.

The hotplug-disabled case addressed by this series is a bit different,
since it can be rejected before any CPU transition occurs.

> 
>> 	unlock_device_hotplug();
>> 	return ret ? ret : count;
>> }
>>
> 
> --- Thanks!

