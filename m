Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602026;
	b=fe4LBbXORehX8ayGktf/+rYbcwCKKRxCicefzTlwOCsiUejrg6HkhFyP22ykEjYw6/s6
	 gFzrXq4e1b+/b+x0DxDMTEh7JXrUd56tp75YA2zNCaPeY6nc20qSOJ3dmWqCQvt/tJHo9
	 U2U+4OjZ5AUpuLGW9qTbQpI99g0OiDPv5SeMZRGcVnod4fDYenFOrltyIDBdz6FPBHfTt
	 96IT5vKIEFbSlT8MPVio5XRCDUCAHp7s0jWOWADLWSC40dF7msnr4rFtfYrtbzrwTl+61
	 rmuVx8aDZjqn5qEAPEDBU54nQTAfJImgl7kAfGP0iC//zfBRUv3sfif2Ngz5gsq/i3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J6nTdKVhf1dy/jsvYYVhzWx/A+G+AJ1/9dWPC6gDhDM=;
	b=o/lboHjmY/e1jAnEvjmzAMxVZFW3P2pHhIWooVL5qw9wJtVRAVSZLQNoNa+zgbwWIDRY
	 uCKo/QTuwgKQAdFGIhTUvAL4XtHFej4It3wsz4xJAxebQyV7WN4yMVaJRg4N/+KeQhRT9
	 9GMoYRf9b9jXklgRsLa4kggZNCH7EVvh5PtrDDN+hWdy5LFtXZdD906yjRxxLln5FWjkd
	 vgEIIZnzOGYMupNxTcf7opwS65j31tXvBlvr094w5osfDXrzP5sIzGs5UPJsHMGO8d/n2
	 BrlVAN2JIIsqpYXVh2Aj6rm5thMwrEWxCoapkmjLRZnmWzngnuQMqGE8rgdy4wpmO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UBiQxgLW;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4765A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4765A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UBiQxgLW
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIC0I331222611;
	Fri, 18 Dec 2026 13:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=J6nTdK
	Vhf1dy/jsvYYVhzWx/A+G+AJ1/9dWPC6gDhDM=; b=UBiQxgLW/jiTe9sDuNbayi
	XABwnTfb/lEUUj1byuNAVT76VE01p2VYJu/IJCz85FJg/pNUShmjw5Xvu67OQ86J
	cnfahvkrMMthY4BVFWBJwMUkVwsgcJUfOmkXdk6DO1Avqf1oykL9U9+6hK8h9uA8
	E1QennNw9Ken9d2g/79OQpoCpEtIXQfPkoaC2nHhAmHSOtm37PdtCuxYO6hMDqvk
	NmGOU3ah8CR1lsR4yG2ZeyS2w7jze6k5tb8JA5jeThVHgEpbNtAuOlQjLl7IaBGy
	Jfz+WglxeP1LCBRLVHGqg4HY9vGVSAHcENx1ohjR8ZdIOkYtR59plMVSNE9Xxtxw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjc04ec-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 13:53:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBnP7j2275244;
	Fri, 18 Dec 2026 13:53:25 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfjadn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 13:53:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIDrL9539649718
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 13:53:21 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 56FC120043;
	Fri, 18 Dec 2026 13:53:21 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB6CE20040;
	Fri, 18 Dec 2026 13:53:18 +0000 (GMT)
Received: from [9.124.209.246] (unknown [9.124.209.246])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 13:53:18 +0000 (GMT)
Message-ID: <16a0cc8d-3322-4f35-af24-0cb5ebb0808f@linux.ibm.com>
Date: Fri, 18 Dec 2026 19:23:17 +0530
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
Subject: Re: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
References: <20261218054322.698886-2-srikar@linux.ibm.com>
 <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
 <0dc7518a-0003-406e-beff-19c2afed4145@linux.ibm.com>
 <ayUHAfaVA_AAXbcw@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <ayUHAfaVA_AAXbcw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: qrpLCD92qDf0j-CR0bg86rpHCiLGk-go
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b253ad6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=Qxlrn7JR5XFRtRixTJ0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX/+jhwEjV+pLV
 X/ZUhCM4CdxTIm4//u5w6M3iKbqivTwuXInvqZCBfa9565rcM49d2uhpyt54ZW0FPx5T5KbcgSA
 EDtNFn5zncS7rGZZO/oz2vrk59Qp4olQ8ULMvZm91J3rpfpDU2g16+LfbXbA4gtVmBBTa3/zDCQ
 gD+KXk0YAJZSU8SQVT+bzHSE4XKwHVNKgNKFaIxt+k/eMDnGYXMXVg5DPQ1909U6fLhxp4rVwgW
 o0DEvAr78gp/srSW26sOm7uy2vfHWOyRmAZbeT6OWprlV7/8j6Czpae9rpOBg25V/vJU3HWND8N
 I/jvWq9RgvU0/uofZhz0PSMY8HgbGud0RTHz87qGqs4btU7ZWcIc9+8I8uxGY4KgujrR2pMw0iU
 qMpmWikA3pOHMs0LyI9vy3V+iCmE9p5hfe+WqVkwK9noJ8/bf8HOI4fWNo/7WBoxzYad90MLqaW
 cStfNBAs/qd/t8eVXsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX24omznLKujWz
 +4Ps2K5FbMUysGcQvN/Kx6G9lmbyBf0CCnNFtVjkis/zjNujIgv9ar0gDSGUHviI2qiwjpf4vxH
 1OxuvfB5I2kmU3MTRNEmAmNsG6SaZBc=
X-Proofpoint-GUID: yKigv8WciKTpdCIlg_i1hwZ6gRIVp7rB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

Hi Srikar,

On 12/18/26 3:42 PM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-18 12:48:45]:
> 
>> [Completely untested and not seen in detail]
>>
>> ---
>>
>> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> index 1ade9a811157..9be20789a483 100644
>> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> @@ -202,6 +202,19 @@ static int find_cpu_id_range(unsigned int nthreads, int assigned_node,
>>          return rc;
>>   }
>> +static unsigned int dlpar_first_cpu(const __be32 *intserv)
>> +{
>> +       unsigned int cpu;
>> +       u32 thread = be32_to_cpu(intserv[0]);
>> +
>> +       for_each_present_cpu(cpu) {
>> +               if (get_hard_smp_processor_id(cpu) == thread)
>> +                       return cpu;
>> +       }
>> +
>> +       return nr_cpu_ids;
>> +}
>> +
>>   /*
>>    * Update cpu_present_mask and paca(s) for a new cpu node.  The wrinkle
>>    * here is that a cpu device node may represent multiple logical cpus
>> @@ -293,10 +306,9 @@ static int pseries_add_processor(struct device_node *np)
>>    */
>>   static void pseries_remove_processor(struct device_node *np)
>>   {
>> -       unsigned int cpu;
>> +       unsigned int cpu, first_cpu;
>>          int len, nthreads, i;
>>          const __be32 *intserv;
>> -       u32 thread;
>>          intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>>          if (!intserv)
>> @@ -305,21 +317,23 @@ static void pseries_remove_processor(struct device_node *np)
>>          nthreads = len / sizeof(u32);
>>          cpu_maps_update_begin();
>> +
>> +       first_cpu = dlpar_first_cpu(intserv);
>> +       if (first_cpu == nr_cpu_ids) {
>> +               pr_warn("Could not find cpu to remove with physical id 0x%x\n",
>> +                       be32_to_cpu(intserv[0]));
>> +               goto unlock;
>> +       }
>> +
>>          for (i = 0; i < nthreads; i++) {
>> -               thread = be32_to_cpu(intserv[i]);
>> -               for_each_present_cpu(cpu) {
>> -                       if (get_hard_smp_processor_id(cpu) != thread)
>> -                               continue;
>> -                       BUG_ON(cpu_online(cpu));
>> -                       set_cpu_present(cpu, false);
>> -                       set_hard_smp_processor_id(cpu, -1);
>> -                       update_numa_cpu_lookup_table(cpu, -1);
>> -                       break;
>> -               }
>> -               if (cpu >= nr_cpu_ids)
>> -                       printk(KERN_WARNING "Could not find cpu to remove "
>> -                              "with physical id 0x%x\n", thread);
>> +               cpu = first_cpu + i;
>> +               BUG_ON(cpu_online(cpu));
>> +               set_cpu_present(cpu, false);
>> +               set_hard_smp_processor_id(cpu, -1);
>> +               update_numa_cpu_lookup_table(cpu, -1);
>>          }
>> +
>> +unlock:
>>          cpu_maps_update_done();
>>   }
> 
> 
> okay, the code gives clarity on what you were thinking.
> Yes, this should work.
> 
> However efficiency wise, I think our both implementations look similar.
> 

I did wrote the remaining bits and after the comparison, i am leaning
towards what you have in this patch. Let's go with your patch.

Summary.

Aspect					my patch		srikar's approach
Initial lookup				Find intserv[0]		Search for intserv[0]
Subsequent lookup			Use first_cpu + i	Search from the previous match
Assumes contiguous logical IDs		Yes			No
Worst-case complexity			O(P + T)		O(P × T)
Typical performance			O(P + T)		Approximately O(P + T) for ordered IDs
Change in lookup semantics		Yes			No


while there i noticed a few minor nits. Could you take care of those?

1. !intserv could probably consistent and return -EINVAL in pseries_add_processor.
2. it can check for !nthreads too. Good to do. but not mandatory. like below?
	if (!intserv || !nthreads)
		return -EINVAL

3. Please replace  printk(KERN_WARNING with pr_warn.
4. Replace num_possible_cpus with nr_cpu_ids in dlpar_offline/online_cpu
    (to be consistent) and both are same.
