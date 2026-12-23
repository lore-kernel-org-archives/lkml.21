Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000197;
	b=Fp2oAEONs7o45pMop4HFCapDa+xIp4ehoYx01XtX5XdLxy+4o1wmooTXYMrT9bm3/YmV
	 wtdK6NW/EHjetwLZFT49ZTuummmdOegDurUiQQCoH9zXQci2xteR5OoYzJcKsJziapwXm
	 wIAtPJo+sxIRk2RkuyLP5s+crFVrqOfSZjDVHcXA8OTUnL8neFKGI87H7l0Ko6kKSjx1O
	 aSmO6GQK1DZ6QCyOtbvvgnng8Z1UIzGh54TGU4AiM7os/SuylcKRReDsdUip0KeoutbZN
	 P0I291V1dnoO/OGj9UOnxGBLOMaz3JdZzlXJ03gqqk9548s8FAYeJM01XL/ilD/Yr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6I8BecEPp2T8de2307Luve73H4CvlUvTjNKO5HZ3wIY=;
	b=I+IOr5fOPpLB93LOa7+9aXjaEAC2AD1l/Tbr1RTQucRMdeeZo+prsX7bzdJYh0J/gNxv
	 TNV85Haf+hGoJgujuqpnfEx27PAhQj2+uFdbD8krkI1m0J2/TFZ05PSJY3dZ4EFdjxMXt
	 GX4sRUOLy17tjRKelj22IsYiEtNDIKl8/Vo468q8HfhsAIclUb5xmJJrY2dCAeL5uwTa/
	 Nk3xYooK6EdU80xS++Ux5MyTY+BDB12PYBOqlX/36cKXqZkrwUb/gFllLc6HooGmE+9le
	 sfUEadLFupvkz/HROSNThdi1bTEaQvMaFJDh+rK9dFfwN/AO1kRJBjzvlEYmz7LuMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RLIHSpv0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A448606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A448606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RLIHSpv0
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN42LRp2395300;
	Wed, 23 Dec 2026 04:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=6I8BecEPp2T8de2307Luv
	e73H4CvlUvTjNKO5HZ3wIY=; b=RLIHSpv0UCrNYEZ7HIGkQOojTrUHyIYO4osEr
	FK35KctNzWOJ862MQBbZSPnXqp8/Eeg/CmonrnIhbwIaoVR3jDkNEaO1iPgKo0kO
	jdSY3yaZ2RQZ3WJTJ+hpj8FtdOw2MRnq2bppVXYRvLlAUQTKz6FVRg66VLA/0fZk
	Ap/9zYKwpvw5YIjN4R+zdwm5js75Ujy4zLYcJIlPUjW1nAtrDpvOH+cjdIAyt8ls
	F0pFv9Y8IQqijA///6EVTwc+LLR8b4YV7X+8bQrrwpOYCeF18cgyjaZq1hJ8iFTO
	+GHx6LcDMYt3+GbAvyVXBYbUufB7QX1EH1vhID1zZYFEoImgg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgfdr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:29:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44DEP1641510;
	Wed, 23 Dec 2026 04:29:44 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtjbe1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:29:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4TghA63832524
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:29:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B2C05805A;
	Wed, 23 Dec 2026 04:29:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F19295803F;
	Wed, 23 Dec 2026 04:29:38 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with SMTP;
	Wed, 23 Dec 2026 04:29:38 +0000 (GMT)
Date: Wed, 23 Dec 2026 09:59:37 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 09/11] powerpc: Cleanup stale comments in __cpu_die
Message-ID: <aytOMf2031ewNK39@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-10-sshegde@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261222133726.206675-10-sshegde@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 0ZZQJlEVGN7P41Prc3AfCkucc9W8ulLE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX8e75DKjaTWmE
 8qujWrarnuDtFofPHlRUeZESfaFIxJrO3ZELzilk8quRoc1W7NRLc3JP6cT1kiL8OI9/JXr21KU
 WDJ9ScIKj+NZrvjdSFX9Gjz0BL8DrAU=
X-Proofpoint-ORIG-GUID: c21fAwfm7o2v8CCZvZUKQbX6Zxkt1iHv
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b4e39 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=fL41fln0xjgCEMaY6uMA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX61O5BbiNefOx
 INuP5U2EJwG+Gq7MW5khpVvFInvpuXyzooUaeLGXj+x72/SyDgkbkLlCyn0LXkDiv/6C9v7FCwL
 pCXsooyn7ffrQ+zhLC1/hh5KjuQJqweoMErE4TPAdQSBDlFZzr83SQg8rR2twkfaQnDT7vI25Rt
 aTw6T6KEat89FNe4hfCrSHI4LfflIbXdd3EBau5EvzM+jOKKbYwkNJeDXGrjOa82rLjb7L7yQLW
 2m5zCuvEPf19z+hH0iuHHwGxYjyiQiILM7ExMeRT7qBxx+2syvt5YUXHSYYCfi7gNMVBpx0yky4
 IQjNuK6y8SjR0yKu7JoO+U34roVS0kkKGby0FIlL4sjA7wXOtahYO0p1MZahp5jRy6KrvixAHuO
 DjzXRHFTGFrbxF7Dez1nKgCW06oI7ruWDs60+jdVzs3J5pXoUPafrDojIMiZUOW9zjebr1p7ZRn
 XRB8WfPHuy0SsmztiYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230015

* Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:24]:

> idle_task_exit was removed as part of
> 879ebf19774f ("sched/hotplug: Remove unused idle_task_exit").
> 
> Comment around __cpu_die referrenced to it typo.
> Remove the stale comment.
> 
> Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> ---

Missed it when cleaning up idle_task_exit due to the typo.
Looks good to me.

Reviewed-by: Srikar Dronamraju <srikar@linux.ibm.com>
-- 
Thanks and Regards
Srikar Dronamraju
