Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583509;
	b=tWJV33g+miu2E2f7hKcKrBewloriVYNtpkBGwaW7F+j+aY615QmUlxkcII4lv/S2Mk40
	 YPrbuH0LzlpVMa9Eo7FyExNAwj2KOrZBypO2Mln3GLUVgWMiwDECyU9NmfAXEkNmXcpOw
	 g3TqaAgHdOpuEKUUHnFEib9rCmINwn5TnmBn8hj34aqDnBcQGa7lquK4w7fsmrJ5OeyYQ
	 iDQTkC19MGX5VV4C7ag7zu4CbFdmGHvWd6n/N1PVcA5Sd+jV1PI5i7wRGsdVWONUJx6Y6
	 ZGDh1/w4TGfN3yDp8XN7KhC8o193dB9AoO4ERlr3E6Robfur4SKtMw7RCfwh3jy4YSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
	b=ABP8AqcRagWLFpMvsifjAj3IS7n66w3red4NEnI/adg2J6025sLJcTgfPRV2aNiM/iPV
	 bALxypPuhOTQpbKHKtyPTNon5g8R/YgubJh227ppV6nQrJQWIafMCJT89pp6gB8IWRQxh
	 ud0HlKOVX7N+n6hrB8oHhDqdb/f/aw04set4aBe5aXxlU1Ntx/MF+cWSImhghegIz1vfo
	 010CCx0R4Wcw4kQSuiosBTaW730JTuGSE/YEkWOjrcps57yz3exA23WGzsN+47KpAJ4Ns
	 sJCK1hx4C6oPU7h2ywjg351bby1WitzRLfZ2WDRSXsY0bdfR/Zom+ucZBV5MJjebDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMTSpl8t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMWOilb+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAF2606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAF2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMTSpl8t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kMWOilb+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7T5479595
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=; b=iMTSpl8th9TY00xh
	/esG/Y19LlTF66GnbaTTlYJfUCK3qWMRn0X0dmvaEVfU6mzupwa6unTzr5Ex0cH1
	UK/Tz4CtfI7eIpHtchwRp3K/AoY/dMyu0MhqwMTkEQ9N0IBxBzFVijt7f96a6hR8
	WhvSmsuVDjZxiTDBfXPgD82zhm2o+/0lwrU6+pcmxnh4Hi21nvwhT3Q27YJQgctb
	SBsbhJrNYdD81q/B7uhvUcvSB8oTkpdWEd3mFJ8gweRy9d51t0LfvKg79fH0PPpU
	eQkYnLQiupTtmO/+13ojhVp5deZHTqd9D5h81pp0a4SZLXi8oTkKKA54vHEQgVKz
	J+zIMg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hasx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:45:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b95ced7c93so2056239a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583507; x=1798188307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=kMWOilb+4e9sqT1O5N9Uqj2LmrpB8FBinVbKEHd67MhPiuC7XMefNJAq26kESNEYFq
         Wc2sPlCdL4QpiuS3F79wLKWJWMAS7g7PVFOQDuk9x3K0dVELOgNZpI5nsWzcJwfsRV0D
         AIKFLPj2x0sO0O+rYQEvdn6GIxAD9Ad9dzqcaAf0SOKBdyai57gDKU0UcYZlXuFIWYfJ
         saKOQsPvF9WpLVy8VmN2O9OH7KinuJFxIXQX4TXaQi6b4mWAGP9447LkYva7qaY1OgVn
         19IFYu2i3hMFjjsPsS2iuYTXI3Rv5Rv4HKb8Ybxr84w4FM7q+y8Bw3FAvMdkjWzDoV+I
         brbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583507; x=1798188307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=LOuHHiuvh1LIpygwuYY4KzvYm/eFmbNKt/7Q0swHD0kTUgxK4SwIDeNzRZfLJTyAGb
         DcTsQL+FQVYbAVhWq7NQI7P1bwWzG3DiDIlMhKFB49xVOLLVSpX1Wuz+j35QusBcNyrD
         jeo65JPmaOdq/oP1OrpRu/iuFX8/g578Uwb7rX8+NMowrvdqlp8xPDIZxnxqZOKCzQWe
         C69GOoU7AgB90C+tvH7NfBRMvg6/b5BzjJP7hqGTNYwEFaY1Bfn1g/k/qg627yrLr3Qr
         xqAUwJukc5b+elJxbetraYry/7JkF8n0cWZdfoCOkD7rAcYq900VnAYn6JxfI7Kp7jvZ
         +HMQ==
X-Forwarded-Encrypted: i=1; AL+hErF4c0093WrQU6FKL2n0wX9qPHyhFGzhQN2p60rtfbz0fq4b6qf0pktGQ8aoya7ES3kFuuSxcZydi8CM6do=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/FwhM7BwkrPP4Yb+JbnLXONnefpE8831P1BqtvukPTCriBk8j
	GY+8prXkQQD7WZVmdGEnGz61oOxFPMjH9tTLXzcUO6NeM6iXJhCujnyEWeH3q3KF4lWNnsSzKGs
	2b3dG8xfmWGo1ymW+o+2HtzV+ZGp7N+xaqLcxaqFmwLnl7hKVmnTtA29knxak9zYWTfg=
X-Gm-Gg: AZFdTZc3fnPexSQGPjoaze9JaOC+il0NpGHaEuTFreNB14xpP7sWOxJaCVT+8GTS7Gm
	tcpfSn2Hd35IF2L4lVzIy07dnFaPh7k01PJ+KBWqWV4RZoR3Fn3NCv0xR5zbWcNulxE2YK1+X/J
	k90wDLbayyRK4M+AOlB7z6ap+lNGd1AHupQbCpbJKFkStMReGWpZfUmItyiujh2ccZbfOwC/jf+
	Mu1d72EQ7bISLNaN6qx5cS9dupxBcMiC16X7cjHf6QONpODCsRruKuEvbdoDJkXtJzfsfn/N17g
	zdV3aot0CXImqQ6xwON9tf0gPoNWLCGmlAubsunxc/MfkIEndM1LgT3gxgbcBw5Zeugp55spI79
	vplF8z2MkZv8Wp5srGp08kP1RphWeP2vTxiabkIQuBv4hJal5L4mNj0uWrwXhjQqMWF6ErB19Q9
	NSn7WIS+jC901mU2u+lZHfXtbZ9UXfxNHi+ll+qFk2
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312760a91.41.1797583506535;
        Fri, 18 Dec 2026 00:45:06 -0800 (PST)
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312716a91.41.1797583505886;
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Received: from [10.133.33.157] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm21120782a91.11.2026.12.18.00.45.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:45:01 +0800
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
Subject: Re: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
To: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
 <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX+1kQdcE2zMws
 fx4GgSHkSTWs4cWShz57tEu4T/qRhZlC0xbWFTbdee2/fSb3m2oZQ3YCvFVKIaapci9IFSgDgzu
 jx9mNarsntADPZyamx2qmc00mh+lbTztttg+NK2IczSRz9K+iPGC8acA9WOeZnaCRcXg4Uxb+T0
 dqYbfeeMLgxbTYocRsqAs4NkrQgkdLrvf4fD+h50fyqYbR3MkNPWkCU6TwzVWDeamepy7/CJhmF
 /jgXiM3XqHnfv0InUoE7YuMUnsBXQrDw58/MqqM2zZ4b8ilqan33B7VgIp7LEPg68RsVe45GUbo
 7ENXAJEOBGClMHSLd+va0PJWHURgmE06tJVwRHi2SRBp9+xBQxb497myrs7YFkaHi/If4ECKzoK
 KU6MgFX4oQxq0X0TxBTMHJgGcQdqEMKAvnji2ArCeC4rgfqv/EbJxseUvuo74ZWUZLaB0s1kdjo
 CRpH5JLv+0YxX9X1MDg==
X-Proofpoint-ORIG-GUID: 6jpOcDevL0b_FvtYebw3uvJFlk_rZBF2
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f293 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=5FUyZtuFr3fXgL-TBx8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX1dSHquk95MhK
 oWNeSI3S3EIzDH3QThAIY4WqodCFv+/1x/KZHe7PnRjfhuG2IenzX5zee16Kb9tdc28xXuUWbz0
 ujWLpxlyb/kQz9c3KZtNQI2CfrOkLM4=
X-Proofpoint-GUID: 6jpOcDevL0b_FvtYebw3uvJFlk_rZBF2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034



On 12/1/2026 5:37 PM, Vijayanand Jitta wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
> tables. When a naturally aligned, contiguous range is mapped using a
> supported effective CONT size, set CONT on every constituent descriptor so
> the hardware can combine translations and improve TLB reach.
> 
> Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
> IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
> can then select those sizes, while io-pgtable-arm expands each request into
> its native leaf or block descriptors. This keeps unaudited consumers opted
> out.
> 
> Dirty tracking updates individual descriptors, but a CONT group requires
> identical attributes. Therefore ARM_HD takes precedence and disables the
> CONT opt-in.
> 
> Suggested-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> ---
>   drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
>   include/linux/io-pgtable.h     |   6 +++
>   2 files changed, 119 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631af..333343084d70b 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -86,6 +86,9 @@
>   /* Software bit for solving coherency races */
>   #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
>   
> +/* PTE Contiguous Bit */
> +#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
> +
>   /* Stage-1 PTE */
>   #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
>   #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
> @@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
>   	return old;
>   }
>   
> +static int arm_lpae_num_cont(size_t size)
> +{
> +	switch (size) {
> +	case SZ_4K:
> +	case SZ_2M:
> +		return 16;
> +	case SZ_1G:
> +		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
> +	case SZ_64K:
> +	case SZ_32M:
> +		return 32;
> +	case SZ_512M:
> +		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
> +	case SZ_16K:
> +		return 128;
> +	default:
> +		return 1;
> +	}
> +}
> +
> +static bool arm_lpae_cont_size(size_t block_size, int num_cont,
> +			       size_t *cont_size)
> +{
> +	if (num_cont <= 1)
> +		return false;
> +
> +	*cont_size = block_size * num_cont;
> +	return true;
> +}
> +
> +static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
> +{
> +	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +}
> +
> +static bool arm_lpae_cont_size_supported(size_t cont_size,
> +					 const struct io_pgtable_cfg *cfg)
> +{
> +	unsigned int shift = ilog2(cont_size);
> +
> +	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
> +}
> +
>   static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   			  phys_addr_t paddr, size_t size, size_t pgcount,
>   			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
> @@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>   	size_t tblsz = ARM_LPAE_GRANULE(data);
>   	struct io_pgtable_cfg *cfg = &data->iop.cfg;
> -	int ret = 0, num_entries, max_entries, map_idx_start;
> +	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
> +
> +	num_cont = arm_lpae_num_cont(block_size);
> +	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
> +	    size == block_size * num_cont) {
> +		size = block_size;
> +		pgcount *= num_cont;
> +		prot |= ARM_LPAE_PTE_CONT;
> +	}
>   
>   	/* Find our entry at the current level */
>   	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
> @@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   {
>   	arm_lpae_iopte pte;
>   	struct io_pgtable *iop = &data->iop;
> +	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
> +	int num_cont;
>   	int i = 0, num_entries, max_entries, unmap_idx_start;
> +	bool cont;
>   
>   	/* Something went horribly wrong and we ran out of page table */
>   	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
>   		return 0;
>   
> +	num_cont = arm_lpae_num_cont(block_size);
> +	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
> +	       size == block_size * num_cont;
> +	if (cont) {
> +		pgcount *= num_cont;
> +		size = block_size;
> +	}
> +
>   	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>   	ptep += unmap_idx_start;
>   	pte = READ_ONCE(*ptep);
> @@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   
>   		/* Find and handle non-leaf entries */
>   		for (i = 0; i < num_entries; i++) {
> +			int cont_start;
> +
>   			pte = READ_ONCE(ptep[i]);
>   			if (!pte) {
>   				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
>   				break;
>   			}
>   
> +			cont_start = (unmap_idx_start + i) % num_cont;
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
> +			    (cont_start || i + num_cont > num_entries)) {
> +				WARN_ONCE(true,
> +					  "Unmap of a partial CONT IOPTE group is not allowed");
> +				break;
> +			}
This loop runs per PTE on every DMA unmap, so it would be nice to keep
the non-CONT case as cheap as before. Could this be nested under a
single check, so the alignment math is only done for CONT entries?
Something like:

         if (unlikely(!cont && (pte & ARM_LPAE_PTE_CONT))) {
                 if (!IS_ALIGNED(unmap_idx_start + i, num_cont) ||
                     i + num_cont > num_entries) {
                         WARN_ONCE(true,
                                   "Unmap of a partial CONT IOPTE group 
is not allowed");
                         break;
                 }
                 i += num_cont - 1;
         }

IS_ALIGNED() also avoids the '%' since num_cont is a power of two.
> +
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT))
> +				i += num_cont - 1;
> +
>   			if (!iopte_leaf(pte, lvl, iop->fmt)) {
>   				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
>   
> @@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
>   	arm_lpae_iopte *ptep = data->pgd;
>   	long iaext = (s64)iova >> cfg->ias;
>   
> -	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
> +	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
> +		    !pgcount || (iova & (pgsize - 1))))
>   		return 0;
>   
>   	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
> @@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
>   	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
>   }
>   
> -static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
> +static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
>   {
>   	unsigned long granule, page_sizes;
>   	unsigned int max_addr_bits = 48;
> @@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	 * translation regime for a particular granule. Aim to match
>   	 * the CPU page size if possible, otherwise prefer smaller sizes.
>   	 * While we're at it, restrict the block sizes to match the
> -	 * chosen granule.
> +	 * chosen granule. CONT sizes are added below as effective
> +	 * mapping sizes, not as additional translation granules.
>   	 */
>   	if (cfg->pgsize_bitmap & PAGE_SIZE)
>   		granule = PAGE_SIZE;
> @@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	}
>   
>   	cfg->pgsize_bitmap &= page_sizes;
> +
>   	cfg->ias = min(cfg->ias, max_addr_bits);
>   	cfg->oas = min(cfg->oas, max_addr_bits);
> +
> +	if (arm_lpae_cont_enabled(cfg)) {
> +		unsigned long sizes = cfg->pgsize_bitmap;
> +		unsigned int bit;
> +
> +		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
> +			size_t size = BIT(bit);
> +			int num_cont = arm_lpae_num_cont(size);
> +			size_t cont_size;
> +
> +			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
> +				continue;
> +			if (arm_lpae_cont_size_supported(cont_size, cfg))
> +				cfg->pgsize_bitmap |= cont_size;
> +		}
> +	}
>   }
>   
>   static struct arm_lpae_io_pgtable *
> @@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
>   	struct arm_lpae_io_pgtable *data;
>   	int levels, va_bits, pg_shift;
>   
> -	arm_lpae_restrict_pgsizes(cfg);
> +	arm_lpae_adjust_pgsizes(cfg);
>   
>   	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
>   		return NULL;
> @@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
>   			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
>   			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
>   			    IO_PGTABLE_QUIRK_ARM_HD |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
> +	/*
> +	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
> +	 * with the uniform attributes required by CONT groups.
> +	 */
> +	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
> +		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +
>   	data = arm_lpae_alloc_pgtable(cfg);
>   	if (!data)
>   		return NULL;
> @@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
>   	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
>   
>   	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
>   	data = arm_lpae_alloc_pgtable(cfg);
> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
> index e19872e37e067..016fc1cf1de9f 100644
> --- a/include/linux/io-pgtable.h
> +++ b/include/linux/io-pgtable.h
> @@ -85,7 +85,12 @@ struct io_pgtable_cfg {
>   	 *	attributes set in the TCR for a non-coherent page-table walker.
>   	 *
>   	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
> +	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
> +	 *	tracking updates individual descriptors while CONT groups require
> +	 *	identical attributes.
>   	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
> +	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
> +	 *	page-table consumers that have audited support for it.
>   	 *
>   	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
>   	 *	mappings, but silently return -EEXISTS.  Normally an attempt
> @@ -103,6 +108,7 @@ struct io_pgtable_cfg {
>   	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
>   	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
>   	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
> +	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
>   	unsigned long			quirks;
>   	unsigned long			pgsize_bitmap;
>   	unsigned int			ias;
> 

-- 
Best Regards,
Yijie

