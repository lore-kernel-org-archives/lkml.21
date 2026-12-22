Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911885;
	b=wAhkTMdPzWHs4gpcM02bXfA9eeqDmDjQcVLwVYN+riIUehFbnNSIWeMCJyiWMsxIR1aw
	 yy2isFEmdmP4TAkkSWxZyqzvPHsWFANuHAhSgwcChBXbW8Ho67sRnbfwYWzRmgSObIEMO
	 oEqHJJQMt16dwNwEH4fhvg+qcQhPP2OzHDvWSsAslbegpqyG0JpQOI2tZC6VMO/MY330e
	 KuUAg3cMYzTEZqha4axcqsTbAbnKv9Um9LKeaRMkR0wkX1Oe2A6b3Q6K8zNP9jCRvtyGc
	 7oOHzhtUpKnXbNeU/3o/W0aRpnRgetFTTV1s6DQTcKTCCC0vcWL2jjxJ9OheBe82v8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XHomhtxJXxnaYANfIgu/OszrBOnsp5QyghSXw0veLFY=;
	b=OMwHwr0tEtCm4IyMXlhutqSv0wvBxVcOHOftQvDgl7az4df0c8NSg0rWl0T7XgF+/s1z
	 FyCNxjR89L0nzntvoVfYQaFyPO30I1KWIDPlL5pVUd41nRO4QW++o2UyPvJbMpEBqm7Fr
	 6GzZENfwgWcMstXmSnb0BRWCVOuiTqJB7O10LLIVJSrKdtyvG3+OiPFOcZBA4494KFTKh
	 9I8KN4YtivKZKj+Zc9qvkW8ihHreTbHhhpgS3S2fpS3inWFST0939mE8NP/s2cwa0kAuk
	 IxYnUY0euAfeIK90dO5FFwCRWGL2bg6irHhdO9v+DoStvkyY/4KJt1gE4ukDqFnQ+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dHDFa50e;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DECD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dHDFa50e
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM10ANX3090870;
	Tue, 22 Dec 2026 03:57:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=XHomht
	xJXxnaYANfIgu/OszrBOnsp5QyghSXw0veLFY=; b=dHDFa50epIk3Dmtpd76PHL
	/hbXvWO2lpjnuPIvT3sx/XLUg1ln6FIq2TcKcb/7/9MRim0GkOw3D5MUcPYb+EYi
	T7x6AS+JbhkTs7IpEFkASvHlKvPQuzO4rNz5N/KUq/3l3l3+4JoGBvHcRbYPtQLs
	67nWIQjJN3cVCZ6cXGbhUWOo1sZlCs+rBgNUa0ANJy6oB/Pr4qOCEUKsjVfs/j4q
	duwM6GRi6lqwvs85rnaQdqhc/SANeR+bMZFThlIscDKf5Gz6Ck5uMoIImc2clDnz
	WA4Et1BCIqrxcNAJv/ktv/WRoQIcy5oo+UKss8eJA/5ya97z+ZhgpU4czTjofQTg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefgkyy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:57:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nUgP1507333;
	Tue, 22 Dec 2026 03:57:50 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jybtj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 03:57:49 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM3vjFH48562668
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 03:57:45 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C3C6720043;
	Tue, 22 Dec 2026 03:57:45 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B8D720040;
	Tue, 22 Dec 2026 03:57:43 +0000 (GMT)
Received: from [9.124.213.38] (unknown [9.124.213.38])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 03:57:43 +0000 (GMT)
Message-ID: <1706306a-afd7-47b2-a35c-db8be138a4de@linux.ibm.com>
Date: Tue, 22 Dec 2026 09:27:42 +0530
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
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <2d628a4c-cada-40f9-b9a2-bfca6bae0d41@linux.ibm.com>
 <aynINAWpCpqSeYz-@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <aynINAWpCpqSeYz-@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b29f53f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=0bByXvwNNEv2o51EgesA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 8Y0TarZdNHEiIBKwxVEnze8t9DVKELhe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMSBTYWx0ZWRfXy5qIRGgn8zy3
 uBxo8IJPR+Wk9w1EWkQXL7+hrmv6MMQwqSCXO4OaftcJE5yObYewEVUX5G5ZcE/iwQtYUKWO1Rk
 cONcteEO5OZaRaNgZ4sTz2io/jU/Rsebo81/ceFjxfM2vouzEox52+xMH1zQRG0pfcRkaDP2jrt
 FTKqM+RO+dHENv6aJcGLHg8TYjKdc1Q0VqO3R6BV1FQlHL0ksaRZ/1dObhHcl5QdfjhB98Zi+qY
 chfICYCezlCOVglk0nITVVihybTdLwOd8Uy+M5FEAMzCbrVr18GWTHIj9aIgsjzEwusxH0ImPGT
 XT1cNTCREamWQeKfu6AXBSAaVuFEhN3IPKTT5qx+8NYOBEbP6O93O7e48y+FVoVVgoTFVQMCqPo
 3BTmOyaB+No0YqjQNQTUL7lZVRLnUhdgabnuz1sHC7ev3mVHYQeCyN+7y/XvmAwcLyWuEDcmJf6
 uGYe6S5/YPe2YfMEYYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMSBTYWx0ZWRfX/miIo1WP5K1Y
 76Vkt9Ar+cPciKYb997THgVUX83jgk7Rnv3NmJhJRAteNEmgxzbgzsq4EKRbHwaxCTA3MQhkys2
 lxGRTro4lV+83aR4j1lMREkU9Snl8Oo=
X-Proofpoint-GUID: DY57-fBndWs-uLeRovMqdHnQlSKazwte
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220011



On 12/22/26 6:15 AM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-21 19:21:59]:
> 
>> Hi Srikar,
>>
>> On 12/19/26 8:09 AM, Srikar Dronamraju wrote:
>>> In pseries DLPAR CPU add and remove paths, finds the logical CPU
>>> corresponding to each interrupt server by walking cpu_present_mask.
>>> Currently, the lookup starts from the beginning of the mask for every
>>> thread.
>>>
>>> Avoid repeatedly searching from the beginning of cpu_present_mask.
>>> Remember the previously matched CPU and use it as the starting point
>>> for the next lookup. Use for_each_cpu_wrap() so that the entire
>>> cpu_present_mask is still searched if necessary.
>>>
>>> This reduces repeated traversal of cpu_present_mask while preserving
>>> the existing lookup semantics.
>>>
>>> Also add few changes to maintain consistency like pr_warn instead of
>>> printk, check for nr_cpu_ids instead of num_possible_cpus(), return
>>> -EINVAL, if property not available.
>>>
>>> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
>>> ---
>>> Changes since v1:
>>> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
>>> - pseries_add_processor() now returns -EINVAL if property is not
>>>     available or or not enough length. (Shrikanth)
>>> - Use pr_warn instead of printk for consistency (Shrikanth)
>>> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
>>>
>>>    arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
>>>    1 file changed, 17 insertions(+), 8 deletions(-)
>>>
>>> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>>> index 640f52b799ab..7dd44acf9a26 100644
>>> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
>>> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>>> @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
>>>    	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>>>    	if (!intserv)
>>> -		return 0;
>>> +		return -EINVAL;
>>>    	nthreads = len / sizeof(u32);
>>> +	if (!nthreads)
>>> +		return -EINVAL;
>>
>> The same check could be added in other three places.
>> While there I was suggesting, to keep the code bloat minimal.
>>
>> if (!intserv || !nthreads)
>> 	return -EINVAL;
>>
> 
> nthreads needs len, and len needs intserv to be proper.
> Trying for nthreads when intserv is invalid would be wrong.
> 

of_get_property will fill up the length if the caller provides the
placeholder.

we would need the above check, if ibm,ppc-interrupt-server#s"  would exists
but has no value. Likely that never happens. if value comes as 0,
no cpu is added/removed.

So, i think we don;t need
>>> +	if (!nthreads)
>>> +		return -EINVAL;

Sorry for the confusion. my bad.

>>
>> Other than that, rest looks good to me.
>>
>> Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> 

