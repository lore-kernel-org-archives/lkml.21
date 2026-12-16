Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429518;
	b=CpF1BURWXuDaZSG0/1ZFca1DI7D5QwljPrJQXXeKlg92/u1upKy7ZedJWeuE5zpcCcqd
	 HYpR4rtgVtIIIenSnXwfVYQ60N1xvzcp7n/SJFG9e6wO63tSjuGStRV6nis584g16MCkS
	 oQ2Wat60ILcmjG5TnlTR+9FcIcQs2HEOorWLEvAiRWWSXQq3obtYN6nCxK1nJcL5qjzWq
	 6b1SacP4DzZoGaeuUjouPvN4azXdVSkoLel80ZE9XWxKUwYnMqCKqHaMHEkHufgd27tHz
	 9MyPPwgRe5EnJdqE/SmlI/iqRFtOt61O4/uWxqQbCpN/Cabm8LYjsPQQX+snZoXxN4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AA1S9Ds/IMSHGmLI1wru9jbNtBhBqlp1QIcux55dwRk=;
	b=VmjFiY4MUieS09yRGazShCxBDp14lDWyAZPRP2g8qRZIbFv7xcC13llTy609SYq5X80h
	 XNoN9kxLiVochzhPtNYZQzQjrWbkTZuDCM7GzCKtDGyqT7oKQrHchcORi8CIQ+nKpvf1X
	 /wp6mDy6VhyfzU7SGJyrFUPr6SGmybBl2bDiYUWEPLwhLsGJN1sCx4r876HV0lLTbGsAE
	 a7ztRpRtYpTiAfmyPcU65U8jMJzNPyR/2Ob5QzhaA1CGSGDIv7EKcYU7DSW6mYXI8WoCF
	 UmOjNDlScpU4TvREdTWYAn8HCFVCcquvQ0jW9gQl5f0HXKMTbGosT09At4J3geUTDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l0laZQbn;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AF4606A33D;
	Wed, 16 Dec 2026 13:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AF4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l0laZQbn
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0I9E2360384;
	Wed, 16 Dec 2026 13:58:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AA1S9D
	s/IMSHGmLI1wru9jbNtBhBqlp1QIcux55dwRk=; b=l0laZQbnAIzSKUop0WnLfp
	Mk8+rNDdcNwnRz+zZNuiQGhaE4hYS3FiKwgRYbTTbY0zbq7uwnflJK8Jsi0YkK3T
	pMUI/TIgY8AcQX0Q/3iEDLteK+6wK4GaB/Zu8R00GmP071ZwYGrihTPMMzrevWqP
	WRBlI3vYryPuS4pntBhDZ8TLJsed9QOY3oh/RLIhUBrc0wd/WkEWSHAfyihO+oxR
	qX2ttDKIZHMjFGzkQigbYttUGXUfwZelKwiA7wKIFPZiyEFQcI5E9hX40Vd8mwO+
	5btL9IXOCgM6ki+wYhXMLU1ybgOJP3aHlRWY2J93Td4dqdfi+k1CLJ7QfU/QS9Zw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfw8tn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:58:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnc5q2902178;
	Wed, 16 Dec 2026 13:58:33 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbax4k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:58:33 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGDwWcp33686046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 13:58:32 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A87155805C;
	Wed, 16 Dec 2026 13:58:31 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7010E5805A;
	Wed, 16 Dec 2026 13:58:28 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 13:58:28 +0000 (GMT)
Message-ID: <09e67191-5718-4242-83a8-cb5ec7357c5d@linux.ibm.com>
Date: Wed, 16 Dec 2026 14:58:27 +0100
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
Subject: Re: linux-next: manual merge of the kvms390 tree with the s390-fixes
 tree
To: Christian Borntraeger <borntraeger@de.ibm.com>,
        Mark Brown <broonie@kernel.org>, Janosch Frank <frankja@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>
References: <ayKWCDE6dG1czhtG@sirena.org.uk>
 <964fc173-60c3-47e2-ace2-e33d13f2db7b@de.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <964fc173-60c3-47e2-ace2-e33d13f2db7b@de.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: MaKH6n4NdVAEG_OGYKuWjMqCTA3fimVI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX+/8FpVrOydou
 mhgmo+Zofs1gXAEtHPO2X2L+f16Yy7Vows7l4TF03KabDJw+4TKac8DT909uiQd7PyJykpq8KaK
 DDxDsIh13J0Dmtkcn0fFX95a9YRZGQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX2cYtGamKTgUK
 TNxM52GXpWMEvzLn1xkzA+QZogJyUTno/KY0j2Mk6a/HhBsr5vW9ppwnWPHvsU2voLk9euUdJpf
 AOlOvatLGBnumle70sNE8E98NB78Y1NIkYwFZt/7dnfs9ixF8P498R/PNpvJzf6OMC/zA0WSxag
 VWYK47kpJiNd75KqhdGe0k+6mAv4BCvpKnkPHl6pwGc5Mk7aCR+FI+gVDR6P9W1ghCZWMu2WG3Z
 L13EuAV/gSBCLW1lYSPzAU8lBhzIGJp7qTZT1IVbk7VyY++jtosdpcLO7v5bK/hSlUSByK08Qmg
 4zhef5gUAX3m4fZV6AjjhICb3GgoAt3QxPhVC7CpzX8Tjh46FfXVsIVJ81qrExGBenJI+Clqfra
 jKBTJLowI70CtE113MGN5fUaIt/FMlrxAHKHXDmDAhtfLq9hsHgZRMMmvuM+4TtTJNJCGNibj0s
 mU/FxbjIE86/kHeg4CA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22990a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=hT4Mw7Wt0m6LzLdjrPYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: MaKH6n4NdVAEG_OGYKuWjMqCTA3fimVI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053


Am 16.12.26 um 14:56 schrieb Christian Borntraeger:
> 
> 
> Am 16.12.26 um 14:45 schrieb Mark Brown:
>> Hi all,
>>
>> Today's linux-next merge of the kvms390 tree got a conflict in:
>>
>>    arch/s390/include/asm/kvm_host_s390.h
>>
>> between commit:
>>
>>    98fdfb5130f70 ("KVM: s390: Fix noinstr for sie64a()")
> 
> Heiko, Vasily, Alexander,
> this patch is also queued on kvms390/master. maybe drop from s390-fixes?

Ah wait. this is on kvms390/master (and not s390/fixes). Sorry for the noise.
> 
>>
>> from the s390-fixes tree and commit:
>>
>>    36671d962bc71 ("s390/sae: Add sae_entry and sae_exit symbols")
>>
>> from the kvms390 tree.
>>
>> I fixed it up (see below) and can carry the fix as necessary. This
>> is now fixed as far as linux-next is concerned, but any non trivial
>> conflicts should be mentioned to your upstream maintainer when your tree
>> is submitted for merging.  You may also want to consider cooperating
>> with the maintainer of the conflicting tree to minimise any particularly
>> complex conflicts.
>>
>> diff --combined arch/s390/include/asm/kvm_host_s390.h
>> index c439bea102b12,6fc38813bac56..0000000000000
>> --- a/arch/s390/include/asm/kvm_host_s390.h
>> +++ b/arch/s390/include/asm/kvm_host_s390.h
>> @@@ -696,12 -696,15 +696,15 @@@ void kvm_arch_crypto_set_masks(struct k
>>    int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
>>             unsigned long gasce);
>> - extern char sie_exit;
>> + static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
>> + {
>> +     return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
>> + }
>>    bool kvm_s390_pv_is_protected(struct kvm *kvm);
>>    bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
>>   -extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
>>   +extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
>>                       u64 *gprs, unsigned long gasce);
>>    extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);
> 

