Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973209;
	b=OGJdu4ONTMc+ebnffSgJ5xA7vbeeaBT2VEbBY95TOG5N/d2auKcCSCsOCou5YPG0Bdwv
	 JdCtuiiKKQ2p5TGIbzEGbTOXG8rQ4tDqicsXXPZg+3CseH9A2tPHwXzuDhXDos4FOrKrK
	 pCbuxu+/STSAkjBMaB89szoLsQHeqozZQkvQSYV3Us0yJY9B0+iLPlrx/eRVc+sTuKgRy
	 iszWZK9mOlpfIzspabgmF7gxM5cR9K/NVDW2qo+tsPLNHZV/0SJNBzwLKtD+e7hP920XY
	 oEk4RfEZ+55H/J4L1gUlAqKRNNfFMSwk5CyJm8HkCOB8wBYX+8q3FBxa3XL+d0NxiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
	b=wphRAcDr9P6SoAwRDrkQXuqs9aViZ9lQZIFJjk0LZbCkKnLaJ8CIDWWx6fpGPEiEvBxc
	 UJMvave1nTNPdtPnKeHturhNcBIFNGZolnbpKnsL1JQrm6nDoyI0BFsCFeUzhCTw3G1zA
	 RpSBdrdnbH70/feEMtYTciDMIj3yixIG4kyUCaoqQ41jIDRGho/HK7RlsePVFqWNm2hge
	 I7rja/eYkTaKq4hLH1evCMVWsaCw03iVySTLW2XyTHZuk0xQ7atRUOfelCd0W4ceSAYEE
	 yFXqz+h5y6UokQ+tKOaAIC0C68rXYQEHJ9aZ3K2XDgIw80uAgd18dU723b0dNYdD/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXrRRZ2E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52E9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXrRRZ2E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uLUE368695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=; b=GQF9Xh9FvfcYTQc6
	WWbXB2AKpX3IhlAGZSY62PLJoEgWKQO9/fdg+XKr1zvP5hdbazkhffEyPzEzbEpM
	Ue/tjpypUr8t0R+QSwOhvJAUMZEh1TcuTlYn9ztO7NwOka0VwW7n1qmT1hcy8md4
	n5BRv09G8zXoxUMyM1flS4YrD8S/IdIMEcbW5JxvaS+O2oKGmBMVPOoFClNj6TGD
	7zHbnxvF1CcmPR73SSpGI2HqA41b9mPCCI5JoIjdisNixxqWN9Itv3wNz7pJ/PDL
	eg1VEehfiTEBh5k/V94daQoSuUdFyCAzosqddDY01VIdAKUt6Ebmoc75rJNQRKh9
	mT+aLg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9ay6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so404358b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796973206; x=1797578006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=JXrRRZ2EyezFwzfVZ6FvLRo4F2WLOfkjw7UvML93DARZfxPUu7L68VGvriPiagIGAS
         zdMpkAKWcIGFxph/drwSoTPitPQBx+A4GToGKd5dLXM+E2tl2cl+F3tmrqzN6KNQV/ZP
         r6acvK0M8KKhBM/cXkip5pEQctJgJzktfb8EDv3jjXSjUbUrdnMUih9fO09VOpH5l9Uu
         /2GKbxO6v4f4PYuzq2vkBtZmGvKnOSXEr4N7M3+L6p4F/xbYtRQfFBiKDHFNnaYwF/EB
         lTu+NzlUST9zL4Coj//PhtG0jA7Y+yFgC6ytGhMn66iUBfwPweN+H+CsqOB5lvuP/HKu
         EvRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973206; x=1797578006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=tSRyH+qhUcmjkLZrvjiqc06pRkAS85YZ6sbls0vdoiJVCBSZWmFmzdb5DDCKF1SneB
         d/ZKmkJoECNBMF3pthp80UmLvDoMXX34C+7bXBkmMWQbEMNYkuThxlPPRGJtr7AEagWC
         rEJWREIhK65lsCX2MlqtD/6VczBLhxYtXWBhq4olgvDWynJEd9nidD4F1e7/avEJSX/m
         kUSOriX0zQvW7f1koZw5R5Uc4HXQgzhY8WFpQt/IVpJ2F7kZ4UMKVDBfMyvonNFAfihu
         6kHnvq+heiBKfjeTvMN4+9RPbKZdbcp/zm8EAnJz0/vUfEjapRD6d0EROZqX+1YDHMHZ
         qThw==
X-Forwarded-Encrypted: i=1; AL+hErEYN0eNrDdvXM0/RGd6RawCeT8k26KmB8DuTCq1RZ5VNjqWNY6ssOfqDvH2oH07rsJCXe72UTNvdByIxug=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnDrY8OWo3B2LW4x9waBERc5+zezp/w9VP4sh/9bfkFXC8Iefy
	7927Bo/7y/l7zNHLs0k5du0NieciphGLSaFJ/PshZk91qe3SZ0ZBpoekDCccMHRCrD/hKXzF+Kk
	BWoSiv7KDfp81Vn5asZ4kLNBcXauoq8K3rIBUtyuzQfPgfAsah7JvDbaUuc/BtG6gc0k=
X-Gm-Gg: AZFdTZc6PD45yBFf7D5jBzaKCO6vSr2rqpznfKQjR38qf4QWNWSWFlb/6lFtiiTk/CB
	lzn4LYJWoRoz/P4iMGNEF9+pMrsZJ+hltYUmJxTPyQ5ayiNW9yiRjSfF0FsDZSiIgQbvpAl8M01
	hTuhgq2G/pQ9y85bdM7QNv980BbZtbLsxuXdQzu5ukmh5quZ6ri5TIHaFJKof8bP2jVGD8LRVa+
	wGtPsKYDcYgUFRRGR4dunUhtYjerVqUZ/RCY4LY54rQVxC5P/XfuDeaow05/d23YeDHp9YIzL0z
	TfogS/ipxa4pOvwG4tvnDMLxRvg2GIEPnKKzFUIkNDvRyuGUMYgrlQgpqbFoDy8czWEr+AEffJf
	RzI5qtuk2dwcHcRhFBjiy52tFNivBS+fDKEQt1xzXm6S6iEbwRAWExbEQtvhTMObdMp57sL4OFE
	CuwryiPCYD4Hf64AKrSbuHPqMsw+HQlo15KQ0w2aR6KKwTE+pNoX45awzAYlfvGg==
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1457000a91.24.1796973206216;
        Thu, 10 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1456967a91.24.1796973205656;
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Received: from [10.149.107.227] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm1099033a91.2.2026.12.10.23.13.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Message-ID: <b5feaa62-4679-46ce-912a-c09bfba02d06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:43:19 +0530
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
Subject: Re: [PATCH v4 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfX7A0xH8wzrU09
 evTd2tXxQ1ZihbZQ6a/56+G692ysenMajFmKITpX9YW0zD5SGnapVhT8+SxZ8Qj6ud2Qp+z0+tk
 CbVuQesl5S5Hdk6CSwK2RW4raNJhtIQ=
X-Proofpoint-GUID: S5HMDBS9-sQV9REAHTgrnwINs3MkoakL
X-Proofpoint-ORIG-GUID: S5HMDBS9-sQV9REAHTgrnwINs3MkoakL
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1ba297 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pyIlvafRIhIPxStTWMYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfXyOJ2Pum5vl3P
 2Cpq5IDi+UhjWmVpFjkSvDvDwu+X5X15EdtKNFGwPcTOkT16GCruflNEQ4NDAuQ/5sNOiB8FAm6
 hub585WgzBsaV3O/FLfpJ7hFmLMSo3aZY+qg4MMaCtZxSrua53joQ9hg/CLhyuuHHBdsAjHwcQZ
 rkf/OFlJ2Z+cEyRKSfnnL5lz/Q8YlaEQixs85MVVTPMYQS1j1Bok7yrOXTPRmdJ/iDAbSVertPB
 E9nisa2Jaia/Za0fyJh67SvIFErQ6Mg2Oz9j+6eJMj+CsCU9z+CJzhQdzpXx6t73R9y7nw7J2hd
 rcR7IzsAQ/gl3N0RLzasn99TSCoaKr9dO/Bky8jsfjduHoxJvEC0GEns6Da1SbHiN5DbqwcZ1eh
 QfF7sqF28kQZo9k+5ZsXY5j9vBzfQCRx7lxBNbrQibMz6VmMIF9bRGpY546xpYyDAMjmitVYNo+
 /MkC+mdTWGETbM96cRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110028



On 12/10/2026 12:08 AM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:56PM +0530, Anvesh Jain P wrote:
>> Add coredump support for PAS remoteproc instances with a secondary
>> processor by registering dump segments for both PAS firmware images and
>> temporarily mapping their carveouts during collection. This is for debug
>> dump collection and does not provide operational device recovery.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 81 +++++++++++++++++++++++++++++++++++---
>>  1 file changed, 75 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index 1e51371e445f..1e55b00357c8 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -138,6 +138,7 @@ struct qcom_pas {
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>> +	void __iomem *secondary_mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
>>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>>  }
>>  
>> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
>> +{
>> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
>> +}
>> +
>>  static void qcom_pas_minidump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -611,21 +617,44 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> -	int offset;
>> +	phys_addr_t base;
>> +	void __iomem *region;
>> +
>> +	if (da >= pas->mem_reloc && len <= pas->mem_size &&
>> +	    da - pas->mem_reloc <= pas->mem_size - len) {
>> +		base = pas->mem_reloc;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->mem_phys && len <= pas->mem_size &&
>> +		   da - pas->mem_phys <= pas->mem_size - len) {
>> +		base = pas->mem_phys;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->secondary_mem_reloc &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_reloc <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_reloc;
>> +		region = pas->secondary_mem_region;
>> +	} else if (da >= pas->secondary_mem_phys &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_phys <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_phys;
>> +		region = pas->secondary_mem_region;
>> +	} else {
>> +		return NULL;
>> +	}
>>  
>> -	offset = da - pas->mem_reloc;
>> -	if (offset < 0 || offset + len > pas->mem_size)
> 
> 
> I would have preferred the older way of checking via offset.
> 
> You may need a secondary_pas_id check before doing the range check
> for secondary memory range check.
> 
> 
>

Ack, I will use offset-based range checks and check secondary_pas_id
before checking the secondary ranges.

>> +	if (!region)
>>  		return NULL;
>>  
>>  	if (is_iomem)
>>  		*is_iomem = true;
>>  
>> -	return (__force void *)pas->mem_region + offset;
>> +	return (__force void *)region + (da - base);
>>  }
>>  
>>  static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> +	const struct firmware *secondary_fw;
>>  	struct resource_table *table = NULL;
>>  	size_t output_rt_size;
>>  	void *output_rt;
>> @@ -635,7 +664,25 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = qcom_register_dump_segments(rproc, fw);
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in registering dump segments\n");
>> -		return ret;
>> +		goto cleanup_dump_segments;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&secondary_fw,
>> +				       pas->secondary_firmware_name, pas->dev);
>> +		if (ret) {
>> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
>> +				ret);
>> +			goto cleanup_dump_segments;
>> +		}
>> +
>> +		ret = qcom_register_dump_segments(rproc, secondary_fw);
>> +		release_firmware(secondary_fw);
>> +		if (ret) {
>> +			dev_err(pas->dev,
>> +				"failed to register secondary dump segments: %d\n", ret);
>> +			goto cleanup_dump_segments;
>> +		}
>>  	}
>>  
>>  	if (!rproc->has_iommu)
>> @@ -667,7 +714,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
>> -		return ret;
>> +		goto cleanup_dump_segments;
>>  	}
>>  
>>  	kfree(rproc->cached_table);
>> @@ -676,6 +723,11 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	rproc->table_sz = output_rt_size;
>>  
>>  	return ret;
>> +
>> +cleanup_dump_segments:
>> +	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
>> +	rproc_coredump_cleanup(rproc);
>> +	return ret;
>>  }
>>  
>>  static unsigned long qcom_pas_panic(struct rproc *rproc)
>> @@ -748,11 +800,27 @@ static void qcom_pas_coredump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>>  
>> +	if (list_empty(&rproc->dump_segments))
>> +		return;
>> +
>>  	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
>>  	if (!pas->mem_region)
>>  		return;
>>  
>> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region) {
>> +		pas->secondary_mem_region =
>> +			qcom_pas_ctx_map(pas->secondary_pas_ctx);
> 
> nit: wrap this in previous line..
> 
>> +		if (!pas->secondary_mem_region)
>> +			dev_err(pas->dev, "unable to map secondary memory for coredump\n");
> 
> this is redundant.
>

Ack,  will change this accordingly.

> 
>> +	}
>> +
>>  	rproc_coredump(rproc);
>> +
>> +	if (pas->secondary_mem_region) {
>> +		iounmap(pas->secondary_mem_region);
>> +		pas->secondary_mem_region = NULL;
>> +	}
>> +
>>  	iounmap(pas->mem_region);
>>  	pas->mem_region = NULL;
>>  }
>> @@ -1276,6 +1344,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
>>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
>>  
>>  	rproc_del(pas->rproc);
>> +	rproc_coredump_cleanup(pas->rproc);
>>  
>>  	if (pas->tmd_inst)
>>  		qmi_tmd_exit(pas->tmd_inst);
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

