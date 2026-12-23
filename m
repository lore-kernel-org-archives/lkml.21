Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004097;
	b=Ar3wWddCpzDc4EMzck94uQxU6l6jqNHraJZnDcLj5X3pnV52iPw/EJxIrCkDi4H3FYM+
	 PrbNnhsOK3iL+sYnk7yiGjBNfw3kgEnx5s9xnmqP9fMmOD/xF+iKzWbRbLoxwnJTgwIO5
	 G2zKsmIqRbN4tdWcs1099hSoIyGBDmPLUUL1hpuQ97no5ZmcdRfb392PenVoro84DVXc3
	 g3e+biqFXhVfT8n2ENWAvWBVqU579K6I7mx6bj2+HZpjeT1kl33zSEsC7MR+sxO6C9mKp
	 YIhA1yHgD3g51OX453Dntx2G7lHh6ixf06/qxALn6auFvY9PeyOGdTTTcYhCIzbpXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=;
	b=HJ4nkmpehA4X3cUAaCwuiTjzJrg3GAX40nzX/ftzrea4JFZFNXahwBskp87FLJAPB9J/
	 kkaD+4/a70BXARYMzEclB8C/YjTpQ4MkpLZ22/fgDpgqCqlgw2ad+tHvctQLdITrSWfxO
	 f0BriymSVWmo7LqN87Uihufkzv4/L0SzQIa7jl4Y8Y6OyCRNwkrfyD++vl+5b82o4JBdy
	 QaV++ivsG5NC4mjJXGlcPbsEX4bHPerWhJ3NI5np8WoY8jaYs/WdFU5Xve99mfEtz9Qii
	 kHn7uO/nIArQa7aLjuOdhEbhZorRaFNq+8C3Qju02bJ3YSNmNxLa79XbASzXKS3cSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ft2rtuCf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MhTbaHyH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67B1606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ft2rtuCf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MhTbaHyH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KHh3123050
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=; b=ft2rtuCfJcAx3AaS
	bHJW9cnVAibSkndIobVVsm/8v76juHr4IWI8v9ZtGPZJaSM8z5MDVfyQA98k7QEQ
	OoBiC2sQgiPdrDR2fAWQfdj8poh5byn5uyFTRGkrzyJBFGfLIj56jRoTnssNSXDy
	IWWPCqIS9gQBFGMvEQXbOOGXSEIFL2P97FQ71TVCc0BMC0jWyy4icTU+lVJ++TCw
	cW04lJJp0HaH71vnGWWlzbGeO/VDA12uS+awCwhxD5nnXCte28IeEfuIkT1E0q4U
	BeWGAagUvyJFUvPdAv8cW8ZoJwdR/3cn1YTpwCIbK6GKB6iWvBmSFjhIFIe4rErn
	c7GRBw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0xsd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:34:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7720c6979so20223385ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004095; x=1798608895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=;
        b=MhTbaHyH91tyCSpQC4tiAJIi2j5w+iaZbJeVMjRKl7enU7fVTt95CC1xX1PeAZ4axF
         2imZNM+QHm2yRdt4zZizEPB40VMLgsrDXgnxX4/DyX+lzes+bE/XTYBz/0fazi4iCqQ5
         btlecF8rNvamnH81dqqtkkZr0GffR1m/brMXyubmW2hZj8ZX1SVT9xgyue8IfafhyyAT
         QGATVTXr8VK2zAAld7Ot3AV24aFnLEp2h07R4vTE5LWh/dsCMXPFKL+Yq5PgzMlkYr5o
         GNuoAnZqLxEnq3UB/MAC3tIR6LA+3oXsXcB9zCuYH1xx2O1RLrWPbAU4EHEpWYxujiTn
         Q/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004095; x=1798608895;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwmewLHidkiMA5dVuVqP5n0kKOPS7BM1Uf4HCSlfpmE=;
        b=rkzzpM71qVm5Rri1HQOE/S2nGcU/RyOjBTJXGFG8bgJTGkmLNy5RCyv9+WlTuYvEn7
         c004Qanp3KSiWvv2F8Q8bjKsWD23R6fCIckTphfv+6PGEp4yMSJZIrXTHkBXjCfuNOS5
         FNkuuJeR/wuZrkZLKyjx+XN7ANDufPggsOTONKP6RtZk7aM0EJwtoHBL64u4nNRzXQcK
         Sikn1DiWLe7GKJCY0QMUig/OL8vIJimlve/w3C2N2mrfaPphd+v0W4PCTzk6pFyUXXld
         xwqVUsLwc80kSUj1eQ+/B1azI9F61xOHKXgw81/XmPoHXcWxksenJ/mp9g749L6gJ/ej
         rJaQ==
X-Forwarded-Encrypted: i=1; AL+hErGlWXTUUpPD/EHRYvTISTfvgCYTxFE2NHaiDna4p7tXY0elsCGg5vjwVo6ZqwplmIASlKisgsx5MwFHvGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Actx+igbUprmTYfFCRddTvD5+WFHsVSbjs8TSk1y++BGyQZ6
	oUe5RFetOYCF5QZAK91nWrxUPRH+nEAeKdpNTCCy5gB1XkALD6wuBUqqB99902Gn8ofQQBZi75S
	GnXct6CDaJeR2hGn6VY5gqLCFtVODn1OI7cEkl0qALdDg2R9RUXhWpg8v114MXA+fyE8=
X-Gm-Gg: AZFdTZeB/6/dusr8PAYOoQG8GXQQL+0Epnh6w0gysJUwKnQz+rB1nDFvdKN/y6aRcnU
	DuKlxy0vVZczxBqKqGPuAJWPfNeyJw49G1dag3y/dxJFztC4UT/xqqLQqFxzS8893/KKbpct3JZ
	KQY9RQ71DE/edhSIZJFo+y6fOxaTNZ1fdF38ThE9Ckz3pm0C0H0G3pGm2m2o1aquAFSQ5QZTkZ0
	+Pr0xiL0B0o0Zj3g3vEZxv3+3AAPqf6GVkT3qNwivkfjYAnoHA9PR3IMTzmaW9YbsQI/3oCVhBr
	oTkNUMVeGukHrW7f5f46O1GfEjuxqdzehUj65hsrfOr+9854wCXXSjJ+4qSAKhPx48jtI0yBnME
	/ZtvEW5K+xVM9pz6CeTb/MlRmdu5RUt8GI5vetDdTSTp5k+TquQPLrbyV85zNqaA9Bw+W4Uews+
	t+x4n42n34Y+JIEBFlrnf08w==
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr42118375ad.38.1798004089702;
        Tue, 22 Dec 2026 21:34:49 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr42118165ad.38.1798004089127;
        Tue, 22 Dec 2026 21:34:49 -0800 (PST)
Received: from [192.168.1.102] ([205.254.168.123])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm80282695ad.1.2026.12.22.21.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 21:34:48 -0800 (PST)
Message-ID: <25e65d07-d927-45e5-9a10-e52bf5f75993@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:04:27 +0530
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
To: Yijie Yang <yijie.yang@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
 <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
 <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Content-Language: en-US
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
In-Reply-To: <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b5d7f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=sh643qFYmuX39vg6EUBpgg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=eighkfsdSUmKg6X997kA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: kaZ3N3N8I9F2jcRENfrDC_6mdIl1xLRJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfXw1QspkEadbgX
 AICeyVAtFEBh0XGuv8wFlgTrbRVaKzO0Cgv1GQtpTcdL0ifTJVFtHRkb5tDc9PwyqCewvuXZ3RH
 MWo7WGlyJdf4xBExjE00Q51x49DqGBA=
X-Proofpoint-ORIG-GUID: kaZ3N3N8I9F2jcRENfrDC_6mdIl1xLRJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfX9ViNaF2ggLL8
 zDnLTWhj0vCaI5Ts+o3RhXANtGK+oANY2aPdKAXfjRYQ8KUbnB4L7QdxYKT6njB/RI8fIgreFK+
 zOrIfMDyzATD56eN7bv7RT28wxrCIFaycToRLVd3z8iPXBgFQDMx49IHQX/pCjr9KWqQuSy6S1x
 WpReGyA3XNb4izxRq1gAGxhkDXc2OIciF74sEWHfWO9WY+gPCn1BacMThO1/9nXetLnKzxKwCZH
 yuj4jL/D7QqN2eDunvstN7bTVx4blnAdGCrjFf887nvCoNWldKSQq/XC+PBXQXQXFx/P9obZQvE
 M5uJuO2cWUz3EiIdrfC6hx7Gb/1gTa3Bz5uNpLUW/iw88onVy4HEA/gYCEcHjaZmqGJ5+5ycyUj
 AGrg8ocLT3nLIVUXid7isbDNhu3G5g9k/pmd9O07HdWiL6lC7PcDIi4b3SJLD7uGmp5O2Gi5d8X
 7Re21o55xab4URndgjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230019



On 12/18/2026 2:15 PM, Yijie Yang wrote:
> 
> 
> On 12/1/2026 5:37 PM, Vijayanand Jitta wrote:
>> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>
>> Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
>> tables. When a naturally aligned, contiguous range is mapped using a
>> supported effective CONT size, set CONT on every constituent descriptor so
>> the hardware can combine translations and improve TLB reach.
>>
>> Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
>> IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
>> can then select those sizes, while io-pgtable-arm expands each request into
>> its native leaf or block descriptors. This keeps unaudited consumers opted
>> out.
>>
>> Dirty tracking updates individual descriptors, but a CONT group requires
>> identical attributes. Therefore ARM_HD takes precedence and disables the
>> CONT opt-in.
>>
>> Suggested-by: Robin Murphy <robin.murphy@arm.com>
>> Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
>> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>> ---
>>   drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
>>   include/linux/io-pgtable.h     |   6 +++
>>   2 files changed, 119 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
>> index 476c0e25631af..333343084d70b 100644
>> --- a/drivers/iommu/io-pgtable-arm.c
>> +++ b/drivers/iommu/io-pgtable-arm.c
>> @@ -86,6 +86,9 @@
>>   /* Software bit for solving coherency races */
>>   #define ARM_LPAE_PTE_SW_SYNC        (((arm_lpae_iopte)1) << 55)
>>   +/* PTE Contiguous Bit */
>> +#define ARM_LPAE_PTE_CONT        (((arm_lpae_iopte)1) << 52)
>> +
>>   /* Stage-1 PTE */
>>   #define ARM_LPAE_PTE_AP_UNPRIV        (((arm_lpae_iopte)1) << 6)
>>   #define ARM_LPAE_PTE_AP_RDONLY_BIT    7
>> @@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
>>       return old;
>>   }
>>   +static int arm_lpae_num_cont(size_t size)
>> +{
>> +    switch (size) {
>> +    case SZ_4K:
>> +    case SZ_2M:
>> +        return 16;
>> +    case SZ_1G:
>> +        return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
>> +    case SZ_64K:
>> +    case SZ_32M:
>> +        return 32;
>> +    case SZ_512M:
>> +        return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
>> +    case SZ_16K:
>> +        return 128;
>> +    default:
>> +        return 1;
>> +    }
>> +}
>> +
>> +static bool arm_lpae_cont_size(size_t block_size, int num_cont,
>> +                   size_t *cont_size)
>> +{
>> +    if (num_cont <= 1)
>> +        return false;
>> +
>> +    *cont_size = block_size * num_cont;
>> +    return true;
>> +}
>> +
>> +static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
>> +{
>> +    return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
>> +}
>> +
>> +static bool arm_lpae_cont_size_supported(size_t cont_size,
>> +                     const struct io_pgtable_cfg *cfg)
>> +{
>> +    unsigned int shift = ilog2(cont_size);
>> +
>> +    return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
>> +}
>> +
>>   static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>>                 phys_addr_t paddr, size_t size, size_t pgcount,
>>                 arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
>> @@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>>       size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>>       size_t tblsz = ARM_LPAE_GRANULE(data);
>>       struct io_pgtable_cfg *cfg = &data->iop.cfg;
>> -    int ret = 0, num_entries, max_entries, map_idx_start;
>> +    int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
>> +
>> +    num_cont = arm_lpae_num_cont(block_size);
>> +    if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
>> +        size == block_size * num_cont) {
>> +        size = block_size;
>> +        pgcount *= num_cont;
>> +        prot |= ARM_LPAE_PTE_CONT;
>> +    }
>>         /* Find our entry at the current level */
>>       map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>> @@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>>   {
>>       arm_lpae_iopte pte;
>>       struct io_pgtable *iop = &data->iop;
>> +    size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>> +    int num_cont;
>>       int i = 0, num_entries, max_entries, unmap_idx_start;
>> +    bool cont;
>>         /* Something went horribly wrong and we ran out of page table */
>>       if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
>>           return 0;
>>   +    num_cont = arm_lpae_num_cont(block_size);
>> +    cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
>> +           size == block_size * num_cont;
>> +    if (cont) {
>> +        pgcount *= num_cont;
>> +        size = block_size;
>> +    }
>> +
>>       unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>>       ptep += unmap_idx_start;
>>       pte = READ_ONCE(*ptep);
>> @@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>>             /* Find and handle non-leaf entries */
>>           for (i = 0; i < num_entries; i++) {
>> +            int cont_start;
>> +
>>               pte = READ_ONCE(ptep[i]);
>>               if (!pte) {
>>                   WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
>>                   break;
>>               }
>>   +            cont_start = (unmap_idx_start + i) % num_cont;
>> +            if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
>> +                (cont_start || i + num_cont > num_entries)) {
>> +                WARN_ONCE(true,
>> +                      "Unmap of a partial CONT IOPTE group is not allowed");
>> +                break;
>> +            }
> This loop runs per PTE on every DMA unmap, so it would be nice to keep
> the non-CONT case as cheap as before. Could this be nested under a
> single check, so the alignment math is only done for CONT entries?
> Something like:
> 
>         if (unlikely(!cont && (pte & ARM_LPAE_PTE_CONT))) {
>                 if (!IS_ALIGNED(unmap_idx_start + i, num_cont) ||
>                     i + num_cont > num_entries) {
>                         WARN_ONCE(true,
>                                   "Unmap of a partial CONT IOPTE group is not allowed");
>                         break;
>                 }
>                 i += num_cont - 1;
>         }
> 
> IS_ALIGNED() also avoids the '%' since num_cont is a power of two.

Thanks, good point. I’ll fold the CONT-PTE test around the alignment validation and use IS_ALIGNED() so the normal unmap path stays unchanged.

Thanks,
Vijay

>> +
>> +            if (!cont && (pte & ARM_LPAE_PTE_CONT))
>> +                i += num_cont - 1;
>> +
>>               if (!iopte_leaf(pte, lvl, iop->fmt)) {
>>                   __arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
>>   @@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
>>       arm_lpae_iopte *ptep = data->pgd;
>>       long iaext = (s64)iova >> cfg->ias;
>>   -    if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
>> +    if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
>> +            !pgcount || (iova & (pgsize - 1))))
>>           return 0;
>>         if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
>> @@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
>>       return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
>>   }
>>   -static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>> +static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
>>   {
>>       unsigned long granule, page_sizes;
>>       unsigned int max_addr_bits = 48;
>> @@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>>        * translation regime for a particular granule. Aim to match
>>        * the CPU page size if possible, otherwise prefer smaller sizes.
>>        * While we're at it, restrict the block sizes to match the
>> -     * chosen granule.
>> +     * chosen granule. CONT sizes are added below as effective
>> +     * mapping sizes, not as additional translation granules.
>>        */
>>       if (cfg->pgsize_bitmap & PAGE_SIZE)
>>           granule = PAGE_SIZE;
>> @@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>>       }
>>         cfg->pgsize_bitmap &= page_sizes;
>> +
>>       cfg->ias = min(cfg->ias, max_addr_bits);
>>       cfg->oas = min(cfg->oas, max_addr_bits);
>> +
>> +    if (arm_lpae_cont_enabled(cfg)) {
>> +        unsigned long sizes = cfg->pgsize_bitmap;
>> +        unsigned int bit;
>> +
>> +        for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
>> +            size_t size = BIT(bit);
>> +            int num_cont = arm_lpae_num_cont(size);
>> +            size_t cont_size;
>> +
>> +            if (!arm_lpae_cont_size(size, num_cont, &cont_size))
>> +                continue;
>> +            if (arm_lpae_cont_size_supported(cont_size, cfg))
>> +                cfg->pgsize_bitmap |= cont_size;
>> +        }
>> +    }
>>   }
>>     static struct arm_lpae_io_pgtable *
>> @@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
>>       struct arm_lpae_io_pgtable *data;
>>       int levels, va_bits, pg_shift;
>>   -    arm_lpae_restrict_pgsizes(cfg);
>> +    arm_lpae_adjust_pgsizes(cfg);
>>         if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
>>           return NULL;
>> @@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
>>                   IO_PGTABLE_QUIRK_ARM_TTBR1 |
>>                   IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
>>                   IO_PGTABLE_QUIRK_ARM_HD |
>> -                IO_PGTABLE_QUIRK_NO_WARN))
>> +                IO_PGTABLE_QUIRK_NO_WARN |
>> +                IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>>           return NULL;
>>   +    /*
>> +     * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
>> +     * with the uniform attributes required by CONT groups.
>> +     */
>> +    if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
>> +        cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
>> +
>>       data = arm_lpae_alloc_pgtable(cfg);
>>       if (!data)
>>           return NULL;
>> @@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
>>       typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
>>         if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
>> -                IO_PGTABLE_QUIRK_NO_WARN))
>> +                IO_PGTABLE_QUIRK_NO_WARN |
>> +                IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>>           return NULL;
>>         data = arm_lpae_alloc_pgtable(cfg);
>> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
>> index e19872e37e067..016fc1cf1de9f 100644
>> --- a/include/linux/io-pgtable.h
>> +++ b/include/linux/io-pgtable.h
>> @@ -85,7 +85,12 @@ struct io_pgtable_cfg {
>>        *    attributes set in the TCR for a non-coherent page-table walker.
>>        *
>>        * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
>> +     *    Contiguous hints are disabled when this quirk is enabled, since dirty
>> +     *    tracking updates individual descriptors while CONT groups require
>> +     *    identical attributes.
>>        * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
>> +     * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
>> +     *    page-table consumers that have audited support for it.
>>        *
>>        * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
>>        *    mappings, but silently return -EEXISTS.  Normally an attempt
>> @@ -103,6 +108,7 @@ struct io_pgtable_cfg {
>>       #define IO_PGTABLE_QUIRK_ARM_HD            BIT(7)
>>       #define IO_PGTABLE_QUIRK_ARM_S2FWB        BIT(8)
>>       #define IO_PGTABLE_QUIRK_NO_WARN        BIT(9)
>> +    #define IO_PGTABLE_QUIRK_ARM_CONT_HINT        BIT(10)
>>       unsigned long            quirks;
>>       unsigned long            pgsize_bitmap;
>>       unsigned int            ias;
>>
> 

