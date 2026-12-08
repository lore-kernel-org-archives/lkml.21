Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707598;
	b=HSVtUJ/bdxRBBXxa0XgJNPcgOR5pC5LHacEIm9AhSzStpPIikAz60vJPFkNnLwcE00N0
	 rln5JNOetyImAg7oypgYuyWepLNJY6IpBUFBefBrYb/ipt5S8vnjNbvuPPwkllST5rs68
	 gEYZfoGHCG9IobX9ThHWqxp2hZgMHlm0Dt+oe5YE2vgyQYaXtL34Ck5v01v/8xQAoqBiX
	 oBJOHpRGTzsVCZKYT+o9sFX5DGECjUgpsqeHnC8KzWI63ktifZ6ELd8rQW2UCEdDvnHgg
	 gMSre7B8eD40ejNgZaPfML9caIQmwMlT2m3PWK8zD1mrj68iuKCrJG8u0ELslCPOEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SwfRn+HNRp5xEz16go2yDmOMRyRFNXMk4eFcHmT2bZ0=;
	b=Nv3icq+BasvDsXDY3GfkOfDHeOSXGHWGxoapF1zJ85uoaedNTYKAhEL6iLaP2x1wnkLW
	 NPnjutg2VeXIcGVVqKuoWmfaDzpzv2Xjf8mwFXSmpFcsrOwZ1K15+BbSTY4ExssW9oPoh
	 U0kSO8eza9SOqCfIO6Mb8TNfBJDSTA1tf+RorBvUIYkhBRPUhG7dXNOrx1TJ9jQIFbnBN
	 VupmVTXTUoJkd9apK+UxT1LMzyakc/Hoqm+UJlAGx+ZlZHP2NLHEACFQ6qaduCOxTzL9T
	 jPfiQKCWw0S+6bIuyo5wGPqduu01IcDk9cNcNwxnj0dyUeca7PLk+9m8GkYpKfj81NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dgOvV4S+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEA1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dgOvV4S+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUmOd1381497;
	Tue, 8 Dec 2026 05:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=SwfRn+
	HNRp5xEz16go2yDmOMRyRFNXMk4eFcHmT2bZ0=; b=dgOvV4S+vrNf+0FI3HbD7w
	/WKUZT4g2ZFX+0hEGmRtvjTatMS+HuJm+ejjaJmRmP15184+jxsPP+DP5NMwyEr3
	KOdDIkx4Lt0zoXbSTh27fE1Z9xReEZlU1W4a03Zf1gXnDihEdLl41DI7KlZBQWpT
	CuXh59nBDzUOYmHuO4EcjEj4/2sU+L/WnTsHrxifRMygQnCtuFUsgeghLbL2AV4U
	VjaxRN8oUcqVHhAJQpTEtK1qdbGKk1bsgKQuklro4e1s5uX8hjxSX0U2Y3MOzuqL
	ii2zq1TYNV86sTQK3RI4sO1I+lnEEOLjUWHNOaLkmBCVFzNuSKgK0om5aZ4f854w
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qmm6y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 05:26:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B835LTw4102884;
	Tue, 8 Dec 2026 05:26:25 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh91u5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 05:26:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B85QNeJ37814676
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 05:26:23 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C2F42004B;
	Tue,  8 Dec 2026 05:26:23 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A6AAB20043;
	Tue,  8 Dec 2026 05:26:21 +0000 (GMT)
Received: from [9.39.26.101] (unknown [9.39.26.101])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 05:26:21 +0000 (GMT)
Message-ID: <8b03b137-ffd7-4323-a6e2-ad9ad8fbf2b0@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:56:20 +0530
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
Subject: Re: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
To: Julian Braha <julianbraha@gmail.com>, maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org
References: <20261203184304.2549750-1-julianbraha@gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261203184304.2549750-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: GSfdLrSNSnE5EHM5DeRHRd3sfDUlBFCA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX3s9uZrZ8t/cN
 zpH1urN7Yj4zXSh88WJuk+LwbJtVXJeWEAysr/CleGr8aQ6VY+59JUOHlkMX4SVRLdrUn5rTviv
 qJ2AbQgGt2a5vCF1ItK+uuyOB1go9ZIOXn8FxcB9U47TXzu01cCrlIu1oXmAFT55rBRCkIa22Ca
 kZBvziAkXPsjI4QTDTHYCIE+VVSrefs0EgRMEbtY7gg9BZgpqt/U7ecrTBFWYdXASADXtgJ4Gon
 si6BcdR0QHmeCOlqROpn5lnGyobgr7TcMVDd10Xuy0fBUE1ugyoobwk++su7ecrAZmz5c7yh5r0
 ePsnG8st06YtElDgm3aSTlmE5QTUQXdGgWoAQ32xO81hN/tPz+d7+puTLhdI0tbW/VozW8tMyX3
 86z1g6Z91gu3a9IQwtB0tuZ2FmuUmtq/kuQZzH7e3L5k8ti2TRVMUCh3/DQVAUCvo7EhFNyWW1A
 ieTBu7fepnQy7Fd1kVA==
X-Proofpoint-ORIG-GUID: KVc_IBTJ8xg0_rpGb5G2fDbcyMooL_cz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX2QKuUUuF5hlo
 lpw42b1vnfbBdZQFpR3tFlOFDXbTcDbDe58wFFivW4hnrrJVPfBbKCl2t/BbCcdSoC/ugJHAJEF
 NkpW7P5Zi+1WaMF9xoa+XW+9KFf+Qbo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b179503 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=gOSujLXPXy2LIOWMRWsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019



On 12/4/26 12:13 AM, Julian Braha wrote:
> opal-tracepoints.c is currently dead code.
> 
> Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
> and interrupt handling to C") removed the Makefile rule to build this
> target, but missed the file itself.
> 
> Let's remove this dead code.
> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

> ---
>   .../platforms/powernv/opal-tracepoints.c      | 87 -------------------
>   1 file changed, 87 deletions(-)
>   delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c
> 
> diff --git a/arch/powerpc/platforms/powernv/opal-tracepoints.c b/arch/powerpc/platforms/powernv/opal-tracepoints.c
> deleted file mode 100644
> index 91b36541b9e5..000000000000
> --- a/arch/powerpc/platforms/powernv/opal-tracepoints.c
> +++ /dev/null
> @@ -1,87 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -#include <linux/percpu.h>
> -#include <linux/jump_label.h>
> -#include <asm/trace.h>
> -
> -#ifdef CONFIG_JUMP_LABEL
> -struct static_key opal_tracepoint_key = STATIC_KEY_INIT;
> -
> -int opal_tracepoint_regfunc(void)
> -{
> -	static_key_slow_inc(&opal_tracepoint_key);
> -	return 0;
> -}
> -
> -void opal_tracepoint_unregfunc(void)
> -{
> -	static_key_slow_dec(&opal_tracepoint_key);
> -}
> -#else
> -/*
> - * We optimise OPAL calls by placing opal_tracepoint_refcount
> - * directly in the TOC so we can check if the opal tracepoints are
> - * enabled via a single load.
> - */
> -
> -/* NB: reg/unreg are called while guarded with the tracepoints_mutex */
> -extern long opal_tracepoint_refcount;
> -
> -int opal_tracepoint_regfunc(void)
> -{
> -	opal_tracepoint_refcount++;
> -	return 0;
> -}
> -
> -void opal_tracepoint_unregfunc(void)
> -{
> -	opal_tracepoint_refcount--;
> -}
> -#endif
> -
> -/*
> - * Since the tracing code might execute OPAL calls we need to guard against
> - * recursion.
> - */
> -static DEFINE_PER_CPU(unsigned int, opal_trace_depth);
> -
> -void __trace_opal_entry(unsigned long opcode, unsigned long *args)
> -{
> -	unsigned long flags;
> -	unsigned int *depth;
> -
> -	local_irq_save(flags);
> -
> -	depth = this_cpu_ptr(&opal_trace_depth);
> -
> -	if (*depth)
> -		goto out;
> -
> -	(*depth)++;
> -	preempt_disable();
> -	trace_opal_entry(opcode, args);
> -	(*depth)--;
> -
> -out:
> -	local_irq_restore(flags);
> -}
> -
> -void __trace_opal_exit(long opcode, unsigned long retval)
> -{
> -	unsigned long flags;
> -	unsigned int *depth;
> -
> -	local_irq_save(flags);
> -
> -	depth = this_cpu_ptr(&opal_trace_depth);
> -
> -	if (*depth)
> -		goto out;
> -
> -	(*depth)++;
> -	trace_opal_exit(opcode, retval);
> -	preempt_enable();

This preemption manipulation was icky. Didn't realize this was not
even compiled.

> -	(*depth)--;
> -
> -out:
> -	local_irq_restore(flags);
> -}

