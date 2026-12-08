Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723550;
	b=TXEFYYA8q3GAxQezkGIRROyHu0aR6solxgYf56EkUDAmfCKij0D4icdRV258xywuW44L
	 38Zgg/+PPrZkziwdKodCOFdABZVmFcV0jsqtMbTfiaHjJa/kaUrbW73pmHYMEr9GgdSWs
	 uQav/okn7DaBBXpFXSBd1cas3Gtuxau9OPP8N+DnbBf20JD+H5o7lPR/wMZlVRnUml0BU
	 YFBdt585kBpqc4EWUf3QBs9uWMC1mZ2jA166LhHNOzNxgDBpybGc9nBDfFOUiv5x/niiQ
	 dNEp19mlwVjfV8DykvNjEnZ5Sadj9+AAWJYzuZ1a9f8J3YFarP74eWFceNQ73ftwnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I7WNflzHP0kuFeqtdi15OVJy7jrhMh3XrFuyjT+oxVc=;
	b=xV3egR+EsrovC1SChQFlgLfbJU12/jcYWBCng8w4Syq5Yf2xwkigg/MaLU6WhyKXvIbS
	 viIsNU1fidXXbjTb1B6y+aTa7ohIk4dKzjmSf76ixV2yJaVCLk4YHv+ix4TPrKyrt0t1Z
	 t+WO9+KGhgRTSlTbFAdT6+MYABEuoJxqBPXy4QY6LjrVXDXkgAkDeT5HnL0izqU6Y5MLA
	 pfsGLBlkAWia9d1w8bpgmU4Idlucb7b/uMBUiylIUZNdzscENkpJiV/BXzr3RyJzyJHag
	 cls3UCYFTsvxd84Ev4keurY2kZqCPlh01d143SO+truTxPNc9wmW7dOcd53iXzZEUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C0pqFu7x;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31316606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31316606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C0pqFu7x
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8079ca3559123;
	Tue, 8 Dec 2026 09:52:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=I7WNfl
	zHP0kuFeqtdi15OVJy7jrhMh3XrFuyjT+oxVc=; b=C0pqFu7xCK5tZvUkEx5qE3
	4gYqtBRdNQhEMPZgVoYS1vzlAtGvkPfp6I+gzjdDGkGyGVdnObEey2sUZJONOkCS
	hNXwGME8E4lbvEJXXWdtWEaMOGAO1lSO0LL1RIV3uqEqpRYbWTo7UQaIoyOSqmVM
	TqhIylw2++D9rYLFx8k9IQQSCb4HWC1wDEPYFHMvjFhWWJSO+h/V6eU00qP3avIl
	h/phJFURecRnKa5m2U7Iy5u8ndKLHS85BljGOrBgFq8G8cnyU3xZRQqUIpWM5gst
	2Bn0w/cmwOgM59Fnd4/l2hvsyPVKubiWR8kcuFh4HTy1dlneFyJqGK4Wmny1dINQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qa7p7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:52:12 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B883lne1070783;
	Tue, 8 Dec 2026 09:52:11 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280bep-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:52:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89q79d36503956
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:52:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5344420043;
	Tue,  8 Dec 2026 09:52:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 64FA320040;
	Tue,  8 Dec 2026 09:52:05 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:52:05 +0000 (GMT)
Message-ID: <309d2a41-3950-49e8-9d63-198a31d61523@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:22:04 +0530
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
Subject: Re: [PATCH 7/7] powerpc/numa: Enable coregroup support for shared
 LPARs
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-8-srikar@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261016110412.1380298-8-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: TlyMpY7AII_dW-CaYkRoXMweEb5FrDsr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX7KXhl3ncfep5
 Puu85Z/KOGEKxeMxDlyKtDEMRybQIb257mfZ/S/gQyDGfO0ocqNeOxpLyv9aCsKW8InnQ5dmsHc
 mUS7ykbXCwpJhfSVPAPel3QM5trDVDPICMyjcjT4zju8xD6Em5adAsAkXySaIM5k8JxVenx86Mg
 U0Hek+gr33SVPgTgYEPR2K72tj8wwp8ukdC5xgRH6W2l+azQ45Tk3buR9yJ/cTyQjB4ABRs9yBu
 4AkCKAJvRyQNxyddUFNUdnP11kZieO/N2j8M873dmqgBq0c3PpCd2AnkT4ZGCZMOzYw3WCR9Z1N
 st70vOh5rHqT5DpGeGHoAmE2gYytCdqwCNzYQFRxspmBBAWWyzE8A2xClIYwSVpEazZCceV0NTD
 wNpeCCL4/TdH7RXPdyU11fhg1sS/AQV8Di61LiMy7eh53iiMoqIJYCjR+kgtbUsx/3b+bTkIKGC
 ksGs+BDkIPNu4aZ2Gfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX73ml7BecYAJq
 rh1lLf8lWg3YMorYHk21sdv5T4CwZ09WkTMXhhUfIM5DIjzDAym7tp16Xhy9BHAnq3PmZy2NC4u
 1QPpYy0FVd7QSU9t1y4k8kTH1fGzajs=
X-Proofpoint-GUID: J0sTJxV_kQAWrPb7XN3rF5rSmTydlszQ
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17d34c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=y96gKqKOIisdEQYTmrAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Coregroup support is currently disabled for shared LPARs even when the
> associativity hierarchy contains the information required to identify
> the coregroup level.
> 
> The associativity hierarchy differs between shared and dedicated LPARs.
> For dedicated LPARs, the hierarchy must extend beyond
> primary_domain_index + 1 to contain a coregroup level. Shared LPARs have
> one fewer level, so a coregroup is available when the hierarchy extends
> beyond primary_domain_index.

Could you please give lsprop of ibm,associativity-reference-points
and One of the Core's ibm,associativity to one can easily get the index stuff.

On Both Dedicated and on Shared LPAR.


> 
> Remove the unconditional exclusion of shared processors from coregroup
> support and use the appropriate hierarchy when detecting a coregroup
> level. Read the coregroup ID from the associativity level immediately
> following the primary NUMA domain. If no distinct coregroup ID is
> available, fall back to the core ID.
> 
> The processor sharing mode is not known when NUMA properties are
> initially parsed and is determined later in pSeries_setup_arch().
> Therefore, initially process CPU associativity using the existing
> dedicated-LPAR interpretation and reprocess it after shared processor
> mode is known. During the second pass, only reevaluate coregroup
> information and avoid repeating NUMA node and distance initialization.
> 
> This allows coregroup topology to be enabled on shared LPARs when the
> required associativity information is available.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/include/asm/topology.h    |  2 ++
>   arch/powerpc/kernel/smp.c              |  4 ----
>   arch/powerpc/mm/numa.c                 | 28 +++++++++++++++++---------
>   arch/powerpc/platforms/pseries/setup.c |  6 ++++++
>   4 files changed, 26 insertions(+), 14 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
> index 02c3c9ab3ea9..35230011ef84 100644
> --- a/arch/powerpc/include/asm/topology.h
> +++ b/arch/powerpc/include/asm/topology.h
> @@ -67,6 +67,7 @@ int of_drconf_to_nid_single(struct drmem_lmb *lmb);
>   void update_numa_distance(struct device_node *node);
>   
>   extern void map_cpu_to_node(int cpu, int node);
> +void process_cpu_associativity(bool first_pass);

can we name it as init_numa_dist instead? If in future it does more stuff
then we can rename it appropriate. Just first_pass doesn't mean anything.

>   #ifdef CONFIG_HOTPLUG_CPU
>   extern void unmap_cpu_from_node(unsigned long cpu);
>   #endif /* CONFIG_HOTPLUG_CPU */
> @@ -104,6 +105,7 @@ static inline void update_numa_distance(struct device_node *node) {}
>   
>   #ifdef CONFIG_SMP
>   static inline void map_cpu_to_node(int cpu, int node) {}
> +static inline void process_cpu_associativity(bool first_pass) {}
>   #ifdef CONFIG_HOTPLUG_CPU
>   static inline void unmap_cpu_from_node(unsigned long cpu) {}
>   #endif /* CONFIG_HOTPLUG_CPU */
> diff --git a/arch/powerpc/kernel/smp.c b/arch/powerpc/kernel/smp.c
> index 6a5a5469aaae..0213ef8d855a 100644
> --- a/arch/powerpc/kernel/smp.c
> +++ b/arch/powerpc/kernel/smp.c
> @@ -1052,10 +1052,6 @@ struct cpumask *cpu_coregroup_mask(int cpu)
>   
>   static bool has_coregroup_support(void)
>   {
> -	/* Coregroup identification not available on shared systems */
> -	if (is_shared_processor())
> -		return 0;
> -
>   	return coregroup_enabled;
>   }
>   
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index fde79f34340e..2a5d94550dc0 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -890,12 +890,15 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
>   }
>   
>   /*
> - * Coregroup info is present in associativity property just after
> - * primary_domain_index. In dedicated LPARs, coregroup info is present only
> - * if primary_domain_index is third from the last or earlier.
> + * Coregroup information follows the primary NUMA domain in the
> + * associativity hierarchy. Shared LPARs have one fewer associativity
> + * level than dedicated LPARs.
>    */
>   static bool has_coregroup_level(int index)
>   {
> +	if (is_shared_processor())
> +		return index > primary_domain_index;
> +
>   	return index > primary_domain_index + 1;
>   }
>   
> @@ -918,7 +921,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   	return -1;
>   }
>   
> -static void process_cpu_associativity(void)
> +void process_cpu_associativity(bool first_pass)
>   {
>   	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
>   	unsigned long i;
> @@ -947,15 +950,17 @@ static void process_cpu_associativity(void)
>   			associativity = of_get_associativity(cpu);
>   		}
>   		if (associativity) {
> -			nid = associativity_to_nid(associativity);
> -			initialize_form1_numa_distance(associativity);
> +			if (first_pass) {
> +				nid = associativity_to_nid(associativity);
> +				initialize_form1_numa_distance(associativity);
> +			}
>   			index = detect_and_enable_coregroup(associativity, index);
>   		}
>   		if (cpu)
>   			of_node_put(cpu);
>   
>   		/* node_set_online() is an UB if 'nid' is negative */
> -		if (likely(nid >= 0) && numa_enabled)
> +		if (first_pass && likely(nid >= 0) && numa_enabled)
>   			node_set_online(nid);
>   	}
>   }
> @@ -990,7 +995,7 @@ static int __init parse_numa_properties(void)
>   	 * init, we need to know the node ids now. This is because
>   	 * each node to be onlined must have NODE_DATA etc backing it.
>   	 */
> -	process_cpu_associativity();
> +	process_cpu_associativity(true);
>   
>   	if (numa_enabled == 0) {
>   		pr_warn("disabled by user\n");
> @@ -1463,12 +1468,15 @@ int cpu_to_coregroup_id(int cpu)
>   		goto out;
>   
>   	index = of_read_number(associativity, 1);
> -	if (index > primary_domain_index + 1)
> -		coregroup_id = of_read_number(&associativity[index - 1], 1);
> +	if (has_coregroup_level(index))
> +		coregroup_id = (int)of_read_number(&associativity[primary_domain_index + 1], 1);
>   

This means the coregroup id is always been at primary_domain_index + 1. If so, it would
be good to document in that in comment. Earlier we were deriving it based on the associativity
index rather.

>   out:
>   	if (cpunode)
>   		of_node_put(cpunode);
>   
> +	if (coregroup_id == -1)
> +		return cpu_to_core_id(cpu);
> +

It is inited with int coregroup_id = cpu_to_core_id(cpu);

It can't be -1 no?
of_read_number return u64. if it exists I think this will have sane values.
If it is possible at all, put a WARN_ON() here.

>   	return coregroup_id;
>   }
> diff --git a/arch/powerpc/platforms/pseries/setup.c b/arch/powerpc/platforms/pseries/setup.c
> index f29e7547c995..fd8163200b97 100644
> --- a/arch/powerpc/platforms/pseries/setup.c
> +++ b/arch/powerpc/platforms/pseries/setup.c
> @@ -874,6 +874,12 @@ static void __init pSeries_setup_arch(void)
>   
>   		if (lppaca_shared_proc()) {
>   			static_branch_enable(&shared_processor);
> +
> +			/*
> +			 * Reprocess CPU associativity now that the shared
> +			 * LPAR hierarchy can be interpreted correctly.
> +			 */
> +			process_cpu_associativity(false);
>   			pv_spinlocks_init();
>   #ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
>   			static_key_slow_inc(&paravirt_steal_enabled);
