Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575894;
	b=i0/s4EqQDWik1IKJukbtz+vYU7CFxj2SkCig1meNFClOcOdooaK6zPSi4WEdcqbLosjj
	 JEhcx2o1PkERfQVtLNRGBHWPGeDMxloWmbquOxDlpniATjBK6msgHxRAQ/RvmvBhLLQ5c
	 NmBF8rESjCGrYvHIIUc/TRcYpjH/BGT58Nx6uIM84s539ac77y2WiuAInMtbdVQoZviJN
	 zLtmlFGtJ9FFS+xKtQHsFsbVDqZLMaKkiFfzRavkle0COqXFp4bhIqbQqAqK3LU0qYoBX
	 IcqxDdurg1Ah+cA/XzVKkNxi/7jT0kaBG6i18PddWpcoLc4LbNp3nY8fpTZqAgLZKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QC8I1kSD4hJfVs7akoMuPL0Ikheq4tK1WrneHWRU7dY=;
	b=fVOUOZVFgBphARacu0TCHNYFU5VX1V2igBdZaYi7//GgDzv5bII9eVRtopUHWCwPdO9T
	 ursxAA5AywsNjbUTAauJ46kU82bml5PJlEEz7avL/B/miNei7gdpeEidBRyrmwNejW8Qj
	 gxRRNWSmaS/+EO/3E6y7HtXz6JVrAm1hNcIw4PMVuPBhe8A6qRijqVEgBbc47Xs3lKk+T
	 e6QaAmSSjlBpiI/wcLBZenET08GZdktrYNBZ8tN9gnpd0tOvXbcSvP5zMpcdiJm6ZCy5c
	 GvVbgKMZbUI6Lh1BSALjnaj5yfRI169wYID8sgSB2fjSk17aXUT6bxAGFAEe/5h0Xvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lG4FOsj5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A17606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A17606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lG4FOsj5
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40IqK2791176;
	Fri, 18 Dec 2026 06:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QC8I1k
	SD4hJfVs7akoMuPL0Ikheq4tK1WrneHWRU7dY=; b=lG4FOsj5GSJ8/7LUt9dUWZ
	IeIYKifHCcJWv/q2ZkrPWI+GWE5XqMfO16yOJ3rrs6G2AnAAh/DSK+cbMD/u60k+
	Wweh0iSHurIIuipSdT1tTlJY6Aydj5nauzdTLXKIHxukVN2nElZKBPq13/uU8AYW
	Un2s51mSLkrYylwM6E3dakcfx5W+RucFi+BhJrapL/vub18/y4G0kaYOzZjnCTrw
	1DUtDK7X8O7IxQbUvrbcSKbakC0pbjmsdcGzA8InDN5zw4cgmlR3xsZhYNTTWl3v
	sqrimNiPXBWMt2jajCYbbhRxjINFQhzbmMsFrfakzkYdphH0H1iEVHUO+cIiy8sA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemygjb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:38:02 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nVTk3951224;
	Fri, 18 Dec 2026 06:38:02 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg63yde-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:38:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI6bvSH39387432
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:37:57 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B2332004E;
	Fri, 18 Dec 2026 06:37:57 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6C60320040;
	Fri, 18 Dec 2026 06:37:44 +0000 (GMT)
Received: from [9.124.209.187] (unknown [9.124.209.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:37:44 +0000 (GMT)
Message-ID: <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
Date: Fri, 18 Dec 2026 12:07:43 +0530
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
Subject: Re: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org
References: <20261218054322.698886-2-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261218054322.698886-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfX00sz/cOwok6L
 846bH4LwybS0TtQc2YjJsJADxospnWPWLYMMo2Qt/MGqDL73dWqX0B9VOhL8wv0BgY5CxMU5afp
 Oc3xYIP1UMe6mdl3K7bLMLQ5w6jynCg=
X-Proofpoint-GUID: hOKMCROCtN2Ijut96tqezmrE3MFenOEi
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b24d4cb cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=w5RGuL5ujWUV93xDrRAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: GnopxVCpci8vZURp6VlbpZWmWJHxvAd2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfX962EX1VajQF9
 2PMKLRkkSgYvomLkYeAQlg9nTWNMUdwgNUr+ThUP3l9zvoDjM6Va99ryyXZYGIYd+c6IPtTuap+
 SCuerBKmqtYlBxwKmJkv8OZJcYrvMjrhxOKoMcQ65+FNfhyEtDub2E8Wvrs55VBIEYAQ46Mn6JH
 yBG0bkiZ2945toMHkxyQLan7CvcNYj+J0hoFTo9JwLslehxbanAbrs/LFHXmVxsf8AD31VPYsbE
 +TMT4rmAi3r2n3paLja5iHdTxaHE1Vd9vQpsn+5tGJwJMllZNsfHw/oBTzfjBPJGJqMgJUocoJL
 +4iiK8MtvmmZ/FKa3kwGVlrg2gZU2wwMAXJmgzb84Ippv2qlKzZhY5bfPRrSRy/KNtaK+8O519N
 D5AOIZz5d5e7POu4yducurpd4WwwAEGZLUtBCYql/73Psa69PIhb8qmb/semT6GL/CWgeDuwAro
 WuS/IPoYVXRmnIoKI9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180025



On 12/18/26 11:13 AM, Srikar Dronamraju wrote:
> In pseries DLPAR CPU add and remove paths, finds the logical CPU
> corresponding to each interrupt server by walking cpu_present_mask.
> Currently, the lookup starts from the beginning of the mask for every
> thread.
> 
> Avoid repeatedly searching from the beginning of cpu_present_mask.
> Remember the previously matched CPU and use it as the starting point
> for the next lookup. Use for_each_cpu_wrap() so that the entire
> cpu_present_mask is still searched if necessary.
> 

I had seen this code path recently, as i said in this series,
https://lore.kernel.org/all/20261214104354.200832-1-sshegde@linux.ibm.com/


3. powerpc method of finding present CPUs for DLPAR Add/Remove is inefficient.
    It has cost of O(num_present_cpus * nr_smt_threads), instead it could
    be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
    After finding the first cpu, it is always going to range of
    [first_cpu, first_cpu+nr_smt_threads-1]


1. Introduce a new wrapper to get the first_cpu.
2. Use the [first_cpu, first_cpu+nr_smt_threads-1] for the loop.

I think this will simplify the code as well as provide the optimization.
what do you think?

> This reduces repeated traversal of cpu_present_mask while preserving
> the existing lookup semantics.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 13 ++++++++++---
>   1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> index 640f52b799ab..c9a35c10f4ab 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -300,6 +300,7 @@ static void pseries_remove_processor(struct device_node *np)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -310,9 +311,11 @@ static void pseries_remove_processor(struct device_node *np)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
> +
> +			start_cpu = cpu + 1;
>   			BUG_ON(cpu_online(cpu));
>   			set_cpu_present(cpu, false);
>   			set_hard_smp_processor_id(cpu, -1);
> @@ -334,6 +337,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -344,10 +348,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
>   
> +			start_cpu = cpu + 1;
>   			if (!cpu_online(cpu))
>   				break;
>   
> @@ -390,6 +395,7 @@ static int dlpar_online_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -400,10 +406,11 @@ static int dlpar_online_cpu(struct device_node *dn)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
>   
> +			start_cpu = cpu + 1;
>   			if (!topology_is_primary_thread(cpu)) {
>   				if (cpu_smt_control != CPU_SMT_ENABLED)
>   					break;
> 
> base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17

