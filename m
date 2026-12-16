Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429387;
	b=2yx+zbNnjITE1dSuYjODVPdBtJSQGxS68m13johoDm16eyROCSDiJkKMlL476kTE3GA+
	 AbHEDJ/PixjVuxh7xX9PhcCBiMqMdL1SMQmXUFnVoaPs3KNZJ4BlFOXPcb4+GY9XnbAXF
	 wMwu39M/Py+y0w66y2ZfasncV+hZOfx4U9xSK7UkoNWcgk85G7TGtjN4daCvTwGrN3XVB
	 VV4VHqqaZABcZKMzOsP9RymNRijAjRlKp62m73uh8CLs4KE9UkhHHT2RBDCNBWmNCWXK7
	 XrZY/HNLoeO1oQyQViOG0JBkppmeGuOay4oFr+zXrIbmXorgssYDbgSKAKdP8LRCkzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AfWWkFY7YKPk0AeyLtLGniHva5Ll9fCVrJ69rJ02rwM=;
	b=ezemgShIyLHH+3Vk78dBDzp9yY9tK8yILDf2N9Ln9fmlznPf1/v59zwAEeRWyvOWPVaq
	 TKH+6N+XoymIntsQfcGoE+54WoRZxcSu8H+s9wSxD6GgvB5eN5OPrOMqCNtCtGyftn0Ka
	 8DFneOlG1pFvwaSMvsyBa4GVQYYgE0pcWE9wL1IqOjQaiaYj4y7vW5g5qsXWjr1Qbsy2t
	 XKr6/bXOi8LgA1UujuDct9oNunNbh+LXun2cPQuskRRV7iz9H0s/pzXjyyL+7ex1Wq3mc
	 4rUu/YX9kUFx9dEtrvQkDdnwLy8qT4Bzn6MFCx42oK8YzVMBkbWUWprFpu6tRFjn8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="tUs/8reU";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55F4606A320;
	Wed, 16 Dec 2026 13:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tUs/8reU
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0Y9M3609757;
	Wed, 16 Dec 2026 13:56:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AfWWkF
	Y7YKPk0AeyLtLGniHva5Ll9fCVrJ69rJ02rwM=; b=tUs/8reUv5DtMZw+DKsoAn
	Ivw+1YWGbwhXWdlDDfa1Yh5u6eOcqkg1vGUMYnSCh9VMGW2IsEsnh7QFTnt8UqIT
	Vioq+l1WWidBRYIUlDau+R/X3i7nOUq42RfDf1IOgLZ60b4QhcTSDoYFPCVD5VVD
	vOenek3Dr6DVpl8jO9mcdHq0bn5pkbv+wvDn1fT+PYkXir9qEkKxA2qOW28xImNd
	JYO6E/i1uW2DZku9ByGpPTCLQz/myIE+8VeLzcax0q6kPbljB7Ny117/cXrliyq4
	h0yEAuKz2mwAjao8bWh0RaSgFeZdRp3cpXVjRC3xSnuPiGYb2GXtcvP4vya2geVw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbnbg0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:56:23 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnL4L1297099;
	Wed, 16 Dec 2026 13:56:23 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k35pew-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:56:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGDuLdS33555022
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 13:56:22 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7670C5805C;
	Wed, 16 Dec 2026 13:56:21 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5083858051;
	Wed, 16 Dec 2026 13:56:19 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 13:56:19 +0000 (GMT)
Message-ID: <964fc173-60c3-47e2-ace2-e33d13f2db7b@de.ibm.com>
Date: Wed, 16 Dec 2026 14:56:18 +0100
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
To: Mark Brown <broonie@kernel.org>, Janosch Frank <frankja@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>
References: <ayKWCDE6dG1czhtG@sirena.org.uk>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <ayKWCDE6dG1czhtG@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: j0V0SNmC6woTpq-e0wV7oU9uTptGouqt
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b229887 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=gATmyiv86aN_oNDh548A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX9uCBsquOZylq
 G9B1z3W9maSppfUzglGPX3Xj1VrbIzJE7qBtSdt+sI2Cw4w73Zo8KMLbghCuh+N9VTqXX+oOJXv
 9/SdrNs2WL40RL2RnceHLitpM8DO8Bxn5Mf2DB3zryJXuhjAOHjKJXgHQducUeg0Mqas92hKpBo
 JOSwrO2ycKm/Mhzd2Bxgpps8/lbPeHsr7VAFk8JX4CxbWT0Bo41ICXg0f81wHRLcG9bov9eEj5W
 ICdH2X6jO09I9mnO4itVDLd1/GIO3e76xuUE0pXupo7OfkLJGpspjbP68p93p2BB0Mx3lFpf4/v
 zS8z6pyXS8rXvVNnoPZdNvrUrscPlI0n1zP4KkWZ62TSnc/ax1n5jcu1NGH8PTJ+pH6ed4WvUNP
 8B16IaAjeM7Opr4xL7cbcmrpfN01xPJn83ptLHlsrb2vnPWX9LYRwh3YixXg5gqWawj902nI76F
 w3nD2eiVdyyakoe7tKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXyZDlo3tKaKN1
 QjMn3YLSeEsuxXunAsbgXDZtQivQPFbOonPnjC860n2mdGG12G82qo+z1IsE/9WX1Ai4XX9j8i2
 3hQPu54yN0jAi1siEG44kMeWAD07zFY=
X-Proofpoint-GUID: j0V0SNmC6woTpq-e0wV7oU9uTptGouqt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053



Am 16.12.26 um 14:45 schrieb Mark Brown:
> Hi all,
> 
> Today's linux-next merge of the kvms390 tree got a conflict in:
> 
>    arch/s390/include/asm/kvm_host_s390.h
> 
> between commit:
> 
>    98fdfb5130f70 ("KVM: s390: Fix noinstr for sie64a()")

Heiko, Vasily, Alexander,
this patch is also queued on kvms390/master. maybe drop from s390-fixes?

> 
> from the s390-fixes tree and commit:
> 
>    36671d962bc71 ("s390/sae: Add sae_entry and sae_exit symbols")
> 
> from the kvms390 tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --combined arch/s390/include/asm/kvm_host_s390.h
> index c439bea102b12,6fc38813bac56..0000000000000
> --- a/arch/s390/include/asm/kvm_host_s390.h
> +++ b/arch/s390/include/asm/kvm_host_s390.h
> @@@ -696,12 -696,15 +696,15 @@@ void kvm_arch_crypto_set_masks(struct k
>    int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
>    	     unsigned long gasce);
>    
> - extern char sie_exit;
> + static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
> + {
> + 	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
> + }
>    
>    bool kvm_s390_pv_is_protected(struct kvm *kvm);
>    bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
>    
>   -extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
>   +extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
>    				   u64 *gprs, unsigned long gasce);
>    
>    extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);

