Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721708;
	b=R6IC8j3+CWh0HbGGsYEG4tn92Z+nwNBGQD5xLeD/cEzNsKdbZ/xkpA0VXSD9hAoPdnZm
	 Yn4sJrcs2Z+o64pXhRq3r0uqzCFyb2JqsLclkuxs3Rk3wcari4CukGM8rx/4zVb9ypR9w
	 Tid0/X7npHXGXd1oXni5GnK4RQpvjSwttHE3Am4kTXs3XZpihDjFA+caaGnaoArjX4eHa
	 gqc/knuTuVfS5ZOtSY1vQK4Mjs/Z0+uRCrK5+H9w/Xuqr7Mg4h6REKhqMubHAXoJD0rqf
	 bPcDxNF0eTyBSJEv+4bQFCM8eN70jLeeg8Mv1q3DvV2IagqQBUAxD6xPzkXMZiMS5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H8v4HCdqZ2vJfjdSaJtgmLhhuJDFwvihjva71TLWYsA=;
	b=Ov3vsZ/x08f8YEj/c8i5VziZ5eAi6lCE/YPVPe3kvpMLiPd1/HiY9/pNe8hFtu28evu/
	 JnYkc0E1qjJyT4hU3Y9jND9gMKZWQiUgAPThKkZwpE3XvAeFJY9xCzMiKHvw5oVWDv/zG
	 auuAadNtsyP8h4H50ZNv7B2HzPhHLCaH3ww4YqofhP6NayOwpGgM92u8piRumdnKi4TuY
	 pQWFwVLpGB9nBvBwZHo3LvVbFOKnnClYXIqyN1aX+qGemRw24sw0GBGAqiPQKu8NxkcNz
	 /CMzm7ha18BWc2a8DiUdu5UrsSbNwyDr1VY8vVqEtwUGcHbMYkiiNdcdY17kS0tHKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jhk4eEYe;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E724606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E724606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jhk4eEYe
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUjJW3167977;
	Tue, 8 Dec 2026 09:21:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=H8v4HC
	dqZ2vJfjdSaJtgmLhhuJDFwvihjva71TLWYsA=; b=Jhk4eEYeuA7uwBE+UWFvjq
	xsPQbRsHPaLPg2dLPpTRR0eB3OxZRuuRwKRPQaPDSiyC2SENgr/wGeHxo2t36lvC
	HTWEZe1DdXo8p6JRyrynvp/UZhmEq1EBRHqmd0UXi5+f/dlutTymLdtLblKRsa0E
	mCQEe/0vUp7lbpJVAt6GY7hWRL3w8l/YR/Y/dR+Aps5aNvjKPVqTMBdZfNFB0o55
	N62nKU8PW10qhhF1GKP5zWDY7dEURUkaaUL9GU5ZLMoAIXyhNxWW3/IZWhHkiAfS
	WLi3rqeB7e+sz6603/nt1jCa4UF6n9aUtf5RXrssktFTyPUzJlc1Hfy4Aa8uygfQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435g9v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:26 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88o5lg2906839;
	Tue, 8 Dec 2026 09:21:25 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpsxnv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89LLED39977318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:21:21 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D016D20043;
	Tue,  8 Dec 2026 09:21:21 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2C8020040;
	Tue,  8 Dec 2026 09:21:19 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:21:19 +0000 (GMT)
Message-ID: <293dd802-a5eb-4d6a-bb7c-3a1c1e823890@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:51:18 +0530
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
Subject: Re: [PATCH 1/7] powerpc/numa: Remove redundant coregroup enablement
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-2-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9L2a3IJQSOFX
 zIELU3M98CtYhURxRTUjvXciZL4iq/YjBAWFIBQREDc7bg0EC+JPNGwjZ163/D3rKc/GbOzbJ0A
 2DCztgRjQnvF5FDkR9Qw5HMq6yKz69UzKdKoAlH/h8deu4vyal/XW/boPTuVHPmiJPZ65V9np0D
 N5WQmLwfr2/NvWYvDds3ky8+t5LkjmmZySO9+Yg6zM4j55jQd672LCIY//RCTMiAct5GipiL7Yx
 sGHKSzPI5DV9Mhh9GCNYTdCBdOIw4IHg2RM/cZAHKG3AVVwKJjzS07zf207k+J9N57X+CzkowJE
 SIti2Sdp8cxUhImDPyn4xyNmsz6rwRzBvE8QO5wULW5XIYR91D/bILmQj0gJN+BwgFd++nWZeED
 d/NNxXwGb2POHFFGPi604npWgic2SF5i5pA4WHHqpYqHP2FyEIDXBZketQZPmC0apR7YpN2+VcM
 NQbFJ2n3dl40QWcDCAw==
X-Proofpoint-GUID: 6ey9tdLewmS2kwZXVZ0nw7rmRrWc4Q5D
X-Proofpoint-ORIG-GUID: iMFdpl_5gfvRNGGC2XXbtkPu3gq5kkjb
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cc17 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=Gb4BcfWVewlp4rFA-CoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4qtvOw3QUGzT
 uMSDywEeoj5shFyfLseQNQ4kawKGqC/cI5aQK2T3MY7ZZw6Q/6rogaYhctfEx/VXdXzCRiNSj/+
 1FSK2Nee6Uj2JlrQ0SZMWG7kjrlZNlY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> parse_numa_properties() determines whether the coregroup associativity
> level is present and sets coregroup_enabled before find_possible_nodes()
> is called.
> 
> Therefore, there is no need for find_possible_nodes() to determine the
> same information again from the length of the associativity domain
> property.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 13 +++----------
>   1 file changed, 3 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index e97b624203ea..09f7e7b2b192 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -1124,7 +1124,7 @@ static void __init find_possible_nodes(void)
>   {
>   	struct device_node *rtas, *root;
>   	const __be32 *domains = NULL;
> -	int prop_length, max_nodes;
> +	int max_nodes;
>   	u32 i;
>   
>   	if (!numa_enabled)
> @@ -1145,13 +1145,10 @@ static void __init find_possible_nodes(void)
>   	 */
>   	root = of_find_node_by_path("/");
>   	if (!of_get_property(root, "ibm,migratable-partition", NULL))
> -		domains = of_get_property(rtas,
> -					  "ibm,current-associativity-domains",
> -					  &prop_length);
> +		domains = of_get_property(rtas, "ibm,current-associativity-domains", NULL);
>   	of_node_put(root);
>   	if (!domains) {
> -		domains = of_get_property(rtas, "ibm,max-associativity-domains",
> -					&prop_length);
> +		domains = of_get_property(rtas, "ibm,max-associativity-domains", NULL);
>   		if (!domains)
>   			goto out;
>   	}
> @@ -1164,10 +1161,6 @@ static void __init find_possible_nodes(void)
>   			node_set(i, node_possible_map);
>   	}
>   
> -	prop_length /= sizeof(int);
> -	if (prop_length > primary_domain_index + 2)
> -		coregroup_enabled = 1;
> -
>   out:
>   	of_node_put(rtas);
>   }

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

