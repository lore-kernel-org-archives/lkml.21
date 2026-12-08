Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722844;
	b=MZTkrO9jT7j11Cllf3MILHfrn+TVrMhtvVi2ixsw1R+cocf/FOinCbt8LUVdk9QLYtxU
	 Giv2HkRgPnXOCG+M6a/7XNEKmHpIYD6TKaDB06+jw1YfEZ8Kw4yPF3N29IHd3NDFyMbPR
	 Af7sMcvqrQnA9QdTgOIrWCcM6K27/C6g53QSL0N+/ysoOOnyqC+EJNbydG2v4rTPy4+G2
	 ViAJNJY875bQBk36LyoVUY7PJ9WUb4ws9GYvdu/VF1Zq/0/KyrB35Cy15veZhyDKLP6Cq
	 szff5jjkiOrdIiMHe4kBlx+gSi6NhAx15mybDOAfKRhtHLXpBKXpCcVyWK5ndMuEAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eWUB+394YsiJNY/i/ffhVwxQuqRrkPk5OuFhaHqwtuI=;
	b=CJUugae8bvbQO6iT+y2iWjzwTSLsq9JnVYeUZ8YRzQM9opFVY/8fYxlnC9ZIDxmkQNZr
	 A0ugIEyB2StsUYuE3QWesagGf13sgHFYFAQZgZ+NX8UkmTAip1ETYvf86iOmjvGwqw5gP
	 t3ZCADoxPSZRKyMm5xF+AplSlV3uS6kys/nhm5GZn7bYu7aHgLMbqe8IMATH9rUiMY/12
	 orncc8sz5ODStPJO/a/awhDCMc53evOA8mkoDlbtez2iHlD9TiDfjNNB4xqPh4iZWBS+Q
	 HR5k33Tt0/HgwmdhB/5lOJQdJDShBKiof51ZozvIPXYg1dgAEYqGwJGcrXK9tEVNA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bHgJY8AX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90BA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bHgJY8AX
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80LUPP3603682;
	Tue, 8 Dec 2026 09:40:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eWUB+3
	94YsiJNY/i/ffhVwxQuqRrkPk5OuFhaHqwtuI=; b=bHgJY8AX+eqzlX2FfbQQ4k
	+9tivme5+SYEOs7J9g2qNNwhdeuX5cmf2x+GeVLd43ROawIqwSXRDX77GKe0bmPl
	nyGWsqCPEgjEecip+3KLpAVWsu0R3OqTHc0B9gZvcBG5vBvambTBa8M+oinK8d/q
	vM7iqOeNsSfgwWjZKwUPBeQQMfKIgMQU/LwxfqV/O/uDtjUnMvjHqGvwBI/Z9efY
	UBNeeKMVfdAzMo4prFrAFvT01qHmKldBh2gWNGhR5t7QTZcZFRIwPKYLlXHj54L3
	Qfyufx4A6PHYbHrsoeUYA62X1IBY02JTyqUo+cUZ7Rsue3YgGRGWEGtW7RtMUgRQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9tg7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:40:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88g3Ls3029615;
	Tue, 8 Dec 2026 09:40:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxskr6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:40:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89eMoH55968060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:40:22 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3BDAC2004B;
	Tue,  8 Dec 2026 09:40:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F31220040;
	Tue,  8 Dec 2026 09:40:20 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:40:19 +0000 (GMT)
Message-ID: <a2a4eea8-4573-4f69-948b-ba851fa5186e@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:10:19 +0530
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
Subject: Re: [PATCH 6/7] powerpc/numa: Extract CPU associativity processing
 into separate function
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-7-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwGVjhz22rg30
 +CRM6PwsJcIMskw99plJx2BsG9FSKSiPSQOcveMbFSadIv8Ez/UdUJ1O7u8NCgE7XLwhpb7OFfE
 Bdc1O4EZ4qfIAxM4lSbr20mOCin5Wlp2jm9axlSZ/iO5+dwR9wywRnAVCy3Pbul+cisxrQ8wj1j
 BjpFV2nRw4t7fO/6ofC+Mq09pEXnSPbPfWxfjeWcTc2Qx7pjWT5nOutecMYjTzEitXW9Mov5yIW
 nwuAV8Tk5H4q1OYdS4rlsSLlVLHihpBx3fYHpOgldyFC2t3NV23vMna8wqA2XhR3A0eGvJGfAfI
 shx+9NLzpC8ujh1t+RWyvpamiBnkTuXYyJDgrtKqMhT3T8+VwSvqX00810nUY+v//4c2fTQC8cc
 QGRkCNeLGico8AtlIA2VIUPjnMfQ11aDULjDUsm9I3Av3R3ftREaH1Bp7I9MeZ/7Qe1pc/M0rNq
 s+1n0qO/iGyzZvhQ2iw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17d08b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=TWivORXz2jD2NQRf0P0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 6IZj90oJzSXap-5AXMh4IBO3yy43yi3R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4jpoRbrGMHWP
 TErQzivYugLKhv4/aixLAM8GbUC6sPtEjf/F4wuekVKP6/aC9+/++btO1wbbrxxbnXDkXZSffmf
 EsZH7XLxeD/x5XqvyYDcQsHAUpzo7qI=
X-Proofpoint-ORIG-GUID: HIzN5kiWJNga6r3QdQxIC1QPq9MCrIsP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Move the CPU associativity processing loop from parse_numa_properties()
> into a dedicated process_cpu_associativity() function. This improves code
> organization by separating concerns:
> 
> - parse_numa_properties() handles overall NUMA initialization
> - process_cpu_associativity() focuses on CPU associativity processing
> 
> This also allows CPU associativity processing to be invoked again after
> the processor sharing mode is known.
> 
> No functional change in the initialization flow.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 65 +++++++++++++++++++++++-------------------
>   1 file changed, 36 insertions(+), 29 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index c2aefb60ed5a..fde79f34340e 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -918,44 +918,18 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   	return -1;
>   }
>   
> -static int __init parse_numa_properties(void)
> +static void process_cpu_associativity(void)
>   {
>   	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
> -	struct device_node *memory, *pci;
> -	int default_nid = 0, index = 0;
> -	const __be32 *associativity;
>   	unsigned long i;
> +	int index = 0;
>   
> -	primary_domain_index = find_primary_domain_index();
> -
> -	if (primary_domain_index < 0) {
> -		/*
> -		 * if we fail to parse primary_domain_index from device tree
> -		 * mark the numa disabled, boot with numa disabled.
> -		 */
> -		numa_enabled = false;
> -		return primary_domain_index;
> -	}
> -
> -	pr_debug("associativity depth for CPU/Memory: %d\n", primary_domain_index);
> -
> -	/*
> -	 * If it is FORM2 initialize the distance table here.
> -	 */
> -	if (affinity_form == FORM2_AFFINITY)
> -		initialize_form2_numa_distance_lookup_table();
> -
> -	/*
> -	 * Even though we connect cpus to numa domains later in SMP
> -	 * init, we need to know the node ids now. This is because
> -	 * each node to be onlined must have NODE_DATA etc backing it.
> -	 */
>   	for_each_present_cpu(i) {
> +		const __be32 *associativity = NULL;
>   		__be32 vphn_assoc[VPHN_ASSOC_BUFSIZE];
>   		struct device_node *cpu = NULL;
>   		int nid = NUMA_NO_NODE;
>   
> -		associativity = NULL;
>   		if (vphn) {
>   			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
>   			if (vphn_get_associativity(i, vphn_assoc) == 0)
> @@ -984,6 +958,39 @@ static int __init parse_numa_properties(void)
>   		if (likely(nid >= 0) && numa_enabled)
>   			node_set_online(nid);
>   	}
> +}
> +
> +static int __init parse_numa_properties(void)
> +{
> +	struct device_node *memory, *pci;
> +	int default_nid = 0;
> +	const __be32 *associativity;
> +
> +	primary_domain_index = find_primary_domain_index();
> +
> +	if (primary_domain_index < 0) {
> +		/*
> +		 * if we fail to parse primary_domain_index from device tree
> +		 * mark the numa disabled, boot with numa disabled.
> +		 */
> +		numa_enabled = false;
> +		return primary_domain_index;
> +	}
> +
> +	pr_debug("associativity depth for CPU/Memory: %d\n", primary_domain_index);
> +
> +	/*
> +	 * If it is FORM2 initialize the distance table here.
> +	 */
> +	if (affinity_form == FORM2_AFFINITY)
> +		initialize_form2_numa_distance_lookup_table();
> +
> +	/*
> +	 * Even though we connect cpus to numa domains later in SMP

s/cpus/CPUs

> +	 * init, we need to know the node ids now. This is because
> +	 * each node to be onlined must have NODE_DATA etc backing it.
> +	 */
> +	process_cpu_associativity();
>   
>   	if (numa_enabled == 0) {
>   		pr_warn("disabled by user\n");

