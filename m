Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001550;
	b=lFgtcRrTTl/0BS9W3xbwZfxfS3+1EEsm1456BCIeWofCGKKLbPW1VcEIYXPgUSFVWmhb
	 Ykur2ZezD92Z5L9B9SlVzJtpPLK2CYoX4H96tVrn8j4qN4O6ApEMOV7eOHlxaJ5CyX1e4
	 3tiDkqc023bPUhR5YemAasAge+HpvtS5n6kzqQnxDiKDWsHIZG8HhFQlcvQTBKGUeDTNW
	 xD26Z2RCM4a9Jcy8BzY7C+G39mmIV8Z2g0x9tVu7AHLv+8YW2hRdCo/23lVcDwfq2LcdL
	 wd4ZoKGZgrfkOPmI+NkTeh86tFP6w3nzxitOCCI1vtZL/5+7EeAFMB8rp+FFAdU82MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CWk3R3EBBiI5mHxWhlLr5TDcPcg+gfPIJ5Z6OcWhLJc=;
	b=l0pPvgINOJw+DqYBoxBA7b5yfatXQcVwZjf7ugJ/6SUDZFVDtSgaguI4WP6cLarl5JZ9
	 7ZwNkN++AV3eMBkuW9IcBhMEEWEZgN6Vs+FZE6IbSH1NKq2qKgG2yX3W28nYQnRoNTTEH
	 1G9tj4hil/WvPIv23HgvnJcjh4Rs1zzMUvjRs69T9VD0jea26AGdUBt3s2kK9bFoxBrLR
	 BXD1REHdNgFiLtYx7Fu8kn6DNw6jOK6bjt/PPBFvpuJUjbyciZ2H/B/k2vZraeIpPRwG7
	 q9Qqhx4SFB9HxCZuhl61T1pR5P2KXHo6hf/maezgSMKuHjmkOtdTcycH92kCoKk0v6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AI+IZnTW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D47606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AI+IZnTW
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41eAc2375781;
	Wed, 23 Dec 2026 04:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CWk3R3
	EBBiI5mHxWhlLr5TDcPcg+gfPIJ5Z6OcWhLJc=; b=AI+IZnTWHGWjlV0cM8HyDc
	2i0QnHiI5PKyGqeopLiB3H/IidwE6wkOPTzxncgK+gybH21ywrmnkcClzKwBY2Cq
	TguaM2e3H2N98Y4dPXS8FqexaEly+m1NOBI/53N1CJOBIZU9YmKnKDy61s3JRDIX
	JlBYTaGZDk0HZXy5g24bwD9Ycn/I9l+Wl/stNj2Re4M+HrhJeA70AoZlrfrSbC4L
	Fv2FB9m/hNdoZp90rakr8em4sJfNWpf9cjUx+Hs9SAwy7TXBVeE7kDbTlfT7u/Hs
	Edo9WkJJQRKQUD69t4wsYHBWRiKE9ZegdsiRiyUL6RfAJiFGtrWdLdk4wxzdo5VA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefn3nw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:52:15 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44JKw1010505;
	Wed, 23 Dec 2026 04:52:14 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvka6r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:52:14 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4qAs56619418
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:52:10 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0648520043;
	Wed, 23 Dec 2026 04:52:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F276220040;
	Wed, 23 Dec 2026 04:52:07 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 04:52:07 +0000 (GMT)
Message-ID: <31ce3d2a-fa4f-432f-a454-acb87b9e155b@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:22:07 +0530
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
Subject: Re: [PATCH 02/11] powerpc/sysfs: Remove stale smt-snooze-delay=
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        powerpc-utils-devel@googlegroups.com
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-3-sshegde@linux.ibm.com>
 <aytKJgV7NOx1e-_9@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <aytKJgV7NOx1e-_9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b537f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=vqB6OSO0NGtmVSHN0SQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: _M6s_4jLUutJIz7BZbYWRutbsPwKUUy0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX8syw5d/iXh3L
 +vqjBp3WDG4K675Zlzz47Q7voCHtUrjAgI6v43PEgrFUt/8T0HIeDfT02UlubhgvAJbm/KUiJ9N
 snD46Q9UzdItMme5zcpy71HZyQgRO6qK3JZHIYirXSNpWNnJSeQ7ASBXOwwcvKy048lD113B3+y
 0GstRuUz+mmdgobEWE6KcqYX6dRlFFTtXxe4QTb+IPjyB/V2SSUbGNRqr1eGDp8wDL3Q3CJ/SXf
 H0GSNPotBSaf2ic+fF554mE7kneDXkhdAkWxIdpVMj6yxIufZ7ed3O9K74Z9MD3rHtfoXmTypz0
 W77M97v700TI/IqOYZfYrdyXAG9oyARMMZLVA26Setr3piWtsU4qYM0xezPBpHA59SMRXIwOc+Y
 sm0FAdn9XyuYFn+9PVyq2/Y/nD1ZOo96NWkfjBbw+vIj7VKDqdL39HO0C4dqAo5N6JHNanHj8rp
 j/HM1Ak7/5eH/ltpgmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX91pf6FaGjK8p
 n250BV+nWIaihNj+4HszkcIopSj4PdLOfWfOLXZMEvXMA3mguUs7g+4YR+U+yN1Dr+5mFnb1off
 YulW4on7W/924yS1SIOh/XmYHkY/NDE=
X-Proofpoint-GUID: p0Ruabx6BjAavrxwq23wyqa3pM7NMthD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230015


Let me cc power-utils mailing list too.

On 12/23/26 9:42 AM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:17]:
> 
>> The SMT snooze delay has not been functional since commit
>> 3fa8cad82b94 ("powerpc/pseries/cpuidle: smt-snooze-delay cleanup").
>>
>> The sysfs attribute currently returns a fixed value of 100 on reads
>> and ignores writes, while the kernel command-line parameter has no
>> effect.
>>
>> power-utils too have deprecated the support with commit
>> c788e48 ("ppc64_cpu: Remove smt_snooze_delay"). That was the only user
>> of it.
>>
> 
> What would happen for users who may have a power-utils which is older and
> doesn't have the said commit but want to try a newer kernel(with your
> changes)
> 
> 


Yes, looking at diff c788e48, older versions of powerpc-utils would print an
error when trying to retrieve smt_snooze_delay.

-       if (!sysattr_is_readable("smt_snooze_delay")) {
-               perror("Cannot retrieve smt snooze delay");
-               return -2;
-       }


However, the failure is non-fatal in set_smt_state().
The code sets update_ssd = 0 and continues with the SMT operation.

-       rc = get_smt_snooze_delay(&ssd, &inconsistent);
-       if (rc)
-               update_ssd = 0;
-
         for (i = 0; i < threads_in_system; i += threads_per_cpu) {
                 /* Online means any thread on this core running, so check all
                  * threads in the core, not just the first. */
@@ -343,9 +316,6 @@ static int set_smt_state(int smt_state)
                 }
         }
  
-       if (update_ssd)
-               set_smt_snooze_delay(ssd);


So while older versions may print a warning, their SMT operations should continue to work.

The snooze delay itself has had no effect since 2014,
and powerpc-utils removed support for it in 2020.

So, given how long it has been, I guess we are good for removal. No?
