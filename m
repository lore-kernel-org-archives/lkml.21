Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722704;
	b=eWnAu2y5OrsgEmzJFL0rztwlVwtkExgj2N8d57P5yoBwcRouU1T6qtW+4NAqIdhG3RwZ
	 CClzO3cGCoWoy5qjTavt7JyilOGPjBGdDF0fPyc7vPN3AxK1hfffsZ0q2UbQRvLMgnK0s
	 5FmMcPC8toWcq/4PqE62ITfD+WZagLe2GRM7J6CDdlJQ/wusQwBajSwaayrGDf/wBM8ct
	 yqUIUmFOHNlCy7gHta1+hPViV3iLvEuTpQEj4xlOaQaNErBLq5O+icBdLBuHGlQ7jw/7O
	 Tt8xkJ8iicGwGWnEobsuh+t1O9Yhrma8/yRelN6j8J8SK9lPmt/JSgtXHbkyFqYDo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uxgw1U9YT5sHndeNu6sslta2avrl4Tqez5c0KqgJvC8=;
	b=PkC9sDBUVOxhsSGfV9Mkz5XrEdH615H94BZYs0D/dwWRjULi9tDMP5VYFMSHFCRlfUJC
	 3PAMCWopL7Pti6yrcg23A4rDmySyaD9qCEO+CGPwfVdGNMcj06PKipOB66rGw7X2ZvAoI
	 3owXfNuZ8KEHxSWb9gQoxO6NrqdEx8arEt9ewphTi7uhn8pA4tHmGL6uNnblYzGRiy4Dn
	 XPmo/Uoh409X1mGIFcUhSSvl/rOCrpWu+UyUiDyGPkRYmGPS9aVSJtYJo1qD/W0IlucBU
	 +kmVUkeWj79jwwVC03m+M76muWQNYOZNdv8PEYL0FGJkaU2Rd+qbs+QogPg4NNyNJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V92X6d9g;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C702606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C702606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V92X6d9g
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KQdX3602239;
	Tue, 8 Dec 2026 09:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=uxgw1U
	9YT5sHndeNu6sslta2avrl4Tqez5c0KqgJvC8=; b=V92X6d9g/2PIH1J6IMPiuT
	skAsfZK9GE4TyboAU2+5YkmUAdEBR6fPBRVwpBe3i5qx+AYmlPYYEsouH6ZKNNEc
	NUBTCB+G3S4MZ0iH+x5Cqq4ApCXr+cf76q58TY6WTOzwfle5LKrRdPY3UWU2GGQG
	WCLSBJafWW6RgSUFiaOpE9/xEk0PO3oh0eW/SMS4uN5GjPWU7YGrk56RHdhaqNjL
	7msmL23Zq0ZSznOJD1MfkpzLuDzdDjgDAdRH1Zy+TuafJPR398UR1bUtcib2t8dH
	MpeKgen1grb0q/qMg2cO+eroALZkQCSixEqJlEmRSRk4n7yl4OC+GwHzFgcUjFqA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9t90-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:38:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88J3fp4102866;
	Tue, 8 Dec 2026 09:38:06 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9sq4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:38:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89c2Yf46596510
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:38:02 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6AB1020043;
	Tue,  8 Dec 2026 09:38:02 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CAC920040;
	Tue,  8 Dec 2026 09:38:00 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:38:00 +0000 (GMT)
Message-ID: <354866e7-4ac7-4004-9b50-f3a17d371234@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:07:59 +0530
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
Subject: Re: [PATCH 5/7] powerpc/numa: Consolidate associativity lookup in
 parse_numa_properties
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-6-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-6-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6IttJJw0gSeo
 t6S84ijAwd8i0mUQLspPnfECrX70BmxaI45eeKkdphN/pi3hSd0JRaUD8T/AmECt0J5i37iJTGh
 lCWU/7k9d8tRqp2zzmj3x44Ti1UsQgzRbEzkMuAFqzBvChpgVXcr6wfTRaWz+LHB/mvBLSzPg6/
 J8K38kRK93fClqMBn/vSPUKiN7tPSYyUiqjVzp6f/0V93cCqP4H1GZ7UQY+nE9QQ4jIcPBL428E
 q7k4Fgyo1XMUcEwpcKKIwXQOIVjzeYEvaUuGRu8afhglkv1gMMapyTsqmmwXR7r0Plgrhp227/g
 rW1O8dCC8uEOXl4lYlyh3Dki27GA2NUMADYqbMEbDe/k3KZ5CwKXcc0pMj2QSh21S4WEPsv4ppf
 zL2ZxuwYrr2PlLLLcz3f4FZ5L7HdvPb9u+HULdKd8gf5k4FU/wbnFr1yDC+00Pq/vk35qg5zcZh
 RwAiQYJNWJb8Z9DD0DQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17cfff cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=k7X8_iN7eQHxbMp3URMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CT-kecNrSmiok5lRfUbr2hv2lhSdIDiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/qwjiGJGosAi
 EXTsxkj6OyXImB2m6GjtKpDwtIFDR45tXRFKsDVn7fauhNrF56ZC2i3vOo+EnDD2Y2weG7QjtmX
 guCuj+4+EM7+yK5hMKqogVOrkIF2MMA=
X-Proofpoint-ORIG-GUID: JGYqBq7GEWLQ1yPfFkQb9zQbj_MTy1-M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Refactor the CPU associativity lookup logic to reduce code nesting and
> improve readability. Previously, the code had separate paths for VPHN
> and device tree lookups with duplicated processing logic.
> 
> Consolidate the lookup into a unified flow:
> 1. Try VPHN associativity if firmware supports it
> 2. Fall back to device tree associativity if VPHN fails or unavailable
> 3. Process the associativity information once, regardless of source
> 
> No functional change is intended. Both VPHN and device tree paths
> continue to work as before, with the common associativity processing
> performed in one place.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 31 ++++++++++++++++---------------
>   1 file changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index ffdb07b995a8..c2aefb60ed5a 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -920,6 +920,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   
>   static int __init parse_numa_properties(void)
>   {
> +	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
>   	struct device_node *memory, *pci;
>   	int default_nid = 0, index = 0;
>   	const __be32 *associativity;
> @@ -951,17 +952,16 @@ static int __init parse_numa_properties(void)
>   	 */
>   	for_each_present_cpu(i) {
>   		__be32 vphn_assoc[VPHN_ASSOC_BUFSIZE];
> +		struct device_node *cpu = NULL;

Can you name it as cpu_node please? other that that, it looks good.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

>   		int nid = NUMA_NO_NODE;
>   
> -		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
> -
> -		if (vphn_get_associativity(i, vphn_assoc) == 0) {
> -			nid = associativity_to_nid(vphn_assoc);
> -			initialize_form1_numa_distance(vphn_assoc);
> -			index = detect_and_enable_coregroup(vphn_assoc, index);
> -		} else {
> -			struct device_node *cpu;
> -
> +		associativity = NULL;
> +		if (vphn) {
> +			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
> +			if (vphn_get_associativity(i, vphn_assoc) == 0)
> +				associativity = vphn_assoc;
> +		}
> +		if (!associativity) {
>   			/*
>   			 * Don't fall back to default_nid yet -- we will plug
>   			 * cpus into nodes once the memory scan has discovered
> @@ -971,13 +971,14 @@ static int __init parse_numa_properties(void)
>   			BUG_ON(!cpu);
>   
>   			associativity = of_get_associativity(cpu);
> -			if (associativity) {
> -				nid = associativity_to_nid(associativity);
> -				index = detect_and_enable_coregroup(associativity, index);
> -				initialize_form1_numa_distance(associativity);
> -			}
> -			of_node_put(cpu);
>   		}
> +		if (associativity) {
> +			nid = associativity_to_nid(associativity);
> +			initialize_form1_numa_distance(associativity);
> +			index = detect_and_enable_coregroup(associativity, index);
> +		}
> +		if (cpu)
> +			of_node_put(cpu);
>   
>   		/* node_set_online() is an UB if 'nid' is negative */
>   		if (likely(nid >= 0) && numa_enabled)

