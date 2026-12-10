Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886966;
	b=DDFRJ3ZxJDo+7AtLpm5iHXPqOaxDguxts3zoruu6kygd1Uv2WW+qKUt4bTl4hLcN4GKp
	 QMFS3fFV+7/RT0BRmXIXxs4q7gJPGvTYqCshQLudcgqv9FUU/kgHCpPBzESSvbjITU3VI
	 +CvmVuAufxo7oH3MHpJb0gwlujfKIbyRQo+BDxT4xqrAzqa4IYnDz8BvuFODoHwJYZCLq
	 15Q4tdVqDLcTp9gm6Qllk8gcicWKY90eOZXQiwvqomVRx8gdwL7sf+aUiQqKqhGOyHuT7
	 gv1zRd4KGQMn81hUSrhrTa2SxEuwAdxIYOej/thiepRn5lCHh4d+5xxpus/EEKhbgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
	b=uIuqfY7qqQBNZZjP3vlkCebo6+ColB9FYqWwNBWrQNG72HnF8oznZO8VYH2xli5M/HKa
	 d5evt+5CD9Sy/YNty0zCEVV4zi8hBwP3fMafGBBNcGaUWXbMOT3kwU6bYvonvUGAmEnRp
	 6JZsrHmUzHW61xEDXw0FOmiSB01PPemzaBmzec8CWxDEgqwLT7Mzp+PtWfvUvMDiay/HU
	 NyiFpJYW33i/TLt16IEzmVI7t1M8vJabjHwsgU+18O+gEsGK2nh63B9XkNaZDOlV/27h4
	 7+y0eUl0oBlgB+EtPRh9xF173wPK6f/TujUn2gRrJUbBTq7Cs58tMOKaAEgqPkt1owA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C0ozWG/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE17606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0ozWG/M
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4R5X52396931
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=; b=IbxQg3juyP19h2W7
	4/8TNkj3bKplvmdm4dIMQ5FShwTVIHTc4nBWDnLpkYmjZmeOSAL8501oZDuLvdzo
	Jh+BNx3uaRsRiDzk7QwodCD5sTplZH9ogn5VXnxmoXeWBdOUtAzfYlI/rpKAsRJS
	9ddrWLa5zizbsnwrutIetVy1QESuTIRAYsFKW13w7j1yQfVlVOrFpcUfAW5espaR
	Ul7nhFpQltUI42IZH0Y5PNfjuppOzDZFu1VOnLqPDOxyUbyguRupHNP0KAtnotMY
	ulxaU+5tCZkb+kd/3Q2O+DQ7CpHlpg6EULmaseCTRHAauw45RaXsKn2QdTSFzF5f
	aAqq6Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8hc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:16:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso1821846a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886964; x=1797491764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=C0ozWG/MN+/Pw0QZFR+Og+glpfhQKC9/bLWA/AQXIHn7ZjQqP4o+WK/6USynLB9e9r
         GCI+T4m/6J8EyVxOpWD4Me1H2W2porcQutiUpgsMB79ZYXv4i882jT1yj/ScAXq+p9fW
         R4Jr3O3VJv1XgWMyMgDbS3Acw9P1NntmkYtL1dORICYxYjr/Pn7b29ayQAeS7QveHEpq
         QjN3eJEnp4F2UGWMKzmuFQ5Lbu1kECODz/F4ZALtWlHPDekm+mJY2rVdMKJbcCzmkBcU
         11/fYVUpRV90Q7sgRFClobuOYx7gJU5+Lw1XYhuu70iFaSo0fJDmR+ReVdqafOOnmvcm
         nXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886964; x=1797491764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=24GMfEgCsBRFV+44VY0EPBlLLw0H1WAzNP/TvenClOTYTFnTJ40p5/gP7uZ4wyQ5y7
         nUJhp8H3x/OfVelI0MN/6jUgmE0G3w7Rs+i7lqHctL9NtgYSIqqE/ZcUmOMOm8TOXRDi
         PsjQW0J7d+OhVtoGdruK2gUPVEXvTjw7O9v81JRjc6VA2rX9K2rlSp/841UO0zv9AXTz
         hYA5z8dRaZ8ZMI8/zZZd5A+uI8iuerwuYg4QHUA7olBMz+xhAHQMMkU9mBRHcJml7qBr
         /myUytFCG7/ozuKdHzjXeUNwDB2MAMp2i/WJBQjW6W90BWCmn17WBDj4ubthn8o9Y3zP
         50VQ==
X-Forwarded-Encrypted: i=1; AL+hErHNTSqz5AR4v+/KU+Rukqsw0wj5xBbKRc/sQgLdmlV3utsUZsP7JP5UhLIB0J7TWUgDPiRDZqEszzlXJJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9JKj1k8ICWMwNPJXWv8cnfYta7XsmBcWi73FUjbtJ+QUEkf2i
	uIjRMeGAmwJzXThELBLoy9xF+3ZS3pdE8HS5kIaVMetze54etmepRFRVi+N9QcG6xQDOUNj/oH5
	e4lCCbM7s5v08UYMlTeYBJqZ5w2fkzju4hVUbmsfmyEAY5h3GvhiZfcwlmhaD4YiXSVI=
X-Gm-Gg: AZFdTZf0V5zkexVBqlCaZQ43JoegQIn3BMe9hykCcT3X43XS28+DSQFsbClaQK4nz+t
	TM7rzJXRagRphmnIm4Gk0YRycqKIL1Odlp2VAKoUpiGWt0lvLdkCZZWWdxfFLqOyYqtX9PB6evu
	wAmBGOQtyV8WbWix0whr5hREhfpEgVLe4WmLCYrAWEseIPqI/gXQtj1FShBqfEQNcAs/X7mkTep
	Ey0sEtj1HmvzDL9gaMJfKQ0BDxsR0gBmZfENU75BtZEJMU+REBL56bSCk+hlkRDQ8mr9Z+bHsSP
	HROCQOps+JCNd6gse93WxacpmqaIjRIz7CuFMbTvb2fB95i5+zBlFAP8h6B0cq5YyPLiF+0IdN8
	4I8EhtCGg6+bVKRH47dn33kH4JE74EsfQb1Su4MvB/AahpgIP97XQxDAZUUSMYgBqm1yGOShd0A
	2ewaJ00ClCxCo/MGjVgBwsU/Yo6oUiR3h8utPACt7SJJj1JcTBYBc5mWYc/7gBOA==
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918828a91.30.1796886963800;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918809a91.30.1796886963251;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
Received: from [10.149.122.146] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f91e126sm1183998a91.3.2026.12.09.23.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:16:02 -0800 (PST)
Message-ID: <857a0f5d-8df8-43a6-b9aa-9103cc0aea66@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:45:57 +0530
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
Subject: Re: [PATCH v4 2/4] remoteproc: qcom: pas: Support secondary images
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
 <20261126-oob-support-glymur-v4-2-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX2ZLJEM6pxQ0X
 7Vv6yUcoBeKa9JGQI0HPSSd3fSyDXJD2QIZbClW00WyXYVMC0A3NfJwRdF6+KrJADKg5zlekzST
 JEikwblGWFrPAPbpmezWgZUG7V9IsNR8smSddVb6bJ4qcZreZWTxPrdL1uMa1XEH1UzG4CDqn7M
 N4cg/y9WEq2z9AWLV6i5G3QvxArr52BmC3NnOVKtNrOLM/z2jvQh9FE3rLlXTDoiZcFGjeuK6sx
 aFOXqvaBidwX5qNxSmgEh/fatYRIq9gC782IXJYn529a36zlMEPDkFxuU/DSC2QDOXdS+5QDC1C
 rRL4U/tB6AkihltWx4n2k2gVPBUr2v+CnhGtWfubpB9G5fsKF6FW/fOmREYgKfoi2jf9yy6Y8zk
 fvUjTrdRFq243TmORqqesPBRKefn3S+Kg+EGRi63tS9uqG64C5t6lqH89llH22HnhR+7pOL8Eh2
 GcHSpMNtUkK0XwQikTQ==
X-Proofpoint-ORIG-GUID: ti_x4cAcG9Y1tm8Eg_z8l7jh1voEyQtF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX9OYGvSoHikP2
 ot8wrnyC3fsNbD9UDcmpXrkHMiQsmMmzczs4Mvslgk7SQXxbkykvGQy54mNgGUXw8x65nvnw1km
 EXyXGhEdqATv8Qy/XqQUKEBdR8yL1xw=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a51b4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2MLY1pMsTCD8lrIXf04A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: ti_x4cAcG9Y1tm8Eg_z8l7jh1voEyQtF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028



On 12/9/2026 11:49 PM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:55PM +0530, Anvesh Jain P wrote:
>> The Out-of-Band Management Subsystem (OOBMSS) is managed by a common
>> remote processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
>>
>> The primary processor is the Out-of-Band Trusted Execution Environment
>> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
>> that depends on the primary processor and cannot function independently.
>>
>> The PAS remoteproc driver currently supports one primary image and its
>> optional DTB. OOBMSS additionally requires the secondary image and DTB
>> to be loaded, authenticated, mapped, shut down, and released through
>> their own PAS identifiers and carveouts.
>>
>> Add generic PAS support for loading, authenticating, and mapping a
>> secondary image and its DTB, then shutting down and releasing both while
>> keeping the existing primary-image lifecycle unchanged.
>>
>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 264 +++++++++++++++++++++++++++++++++----
>>  1 file changed, 235 insertions(+), 29 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index e7dfad27e526..1e51371e445f 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -56,8 +56,12 @@ struct qcom_pas_data {
>>  	int crash_reason_smem;
>>  	const char *firmware_name;
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -104,8 +108,12 @@ struct qcom_pas {
>>  	int proxy_pd_count;
>>  
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -116,17 +124,25 @@ struct qcom_pas {
>>  
>>  	const struct firmware *firmware;
>>  	const struct firmware *dtb_firmware;
>> +	const struct firmware *secondary_firmware;
>> +	const struct firmware *secondary_dtb_firmware;
>>  
>>  	phys_addr_t mem_phys;
>>  	phys_addr_t dtb_mem_phys;
>> +	phys_addr_t secondary_mem_phys;
>> +	phys_addr_t secondary_dtb_mem_phys;
>>  	phys_addr_t mem_reloc;
>>  	phys_addr_t dtb_mem_reloc;
>> +	phys_addr_t secondary_mem_reloc;
>> +	phys_addr_t secondary_dtb_mem_reloc;
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> +	size_t secondary_mem_size;
>> +	size_t secondary_dtb_mem_size;
>>  	size_t region_assign_size[MAX_ASSIGN_COUNT];
>>  
>>  	int region_assign_idx;
>> @@ -144,6 +160,8 @@ struct qcom_pas {
>>  
>>  	struct qcom_pas_context *pas_ctx;
>>  	struct qcom_pas_context *dtb_pas_ctx;
>> +	struct qcom_pas_context *secondary_pas_ctx;
>> +	struct qcom_pas_context *secondary_dtb_pas_ctx;
>>  
>>  	struct qmi_tmd_client *tmd_inst;
>>  };
>> @@ -226,19 +244,37 @@ static void qcom_pas_pds_disable(struct qcom_pas *pas, struct device **pds,
>>  	}
>>  }
>>  
>> -static int qcom_pas_shutdown_poll_decrypt(struct qcom_pas *pas)
>> +static int qcom_pas_shutdown_poll_decrypt(int pas_id)
>>  {
>>  	unsigned int retry_num = 50;
>>  	int ret;
>>  
>>  	do {
>>  		msleep(QCOM_PAS_DECRYPT_SHUTDOWN_DELAY_MS);
>> -		ret = qcom_pas_shutdown(pas->pas_id);
>> +		ret = qcom_pas_shutdown(pas_id);
>>  	} while (ret == -EINVAL && --retry_num);
>>  
>>  	return ret;
>>  }
>>  
>> +static void qcom_pas_release_firmware(struct qcom_pas *pas)
>> +{
>> +	if (pas->dtb_firmware) {
>> +		release_firmware(pas->dtb_firmware);
>> +		pas->dtb_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_firmware) {
>> +		release_firmware(pas->secondary_firmware);
>> +		pas->secondary_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_dtb_firmware) {
>> +		release_firmware(pas->secondary_dtb_firmware);
>> +		pas->secondary_dtb_firmware = NULL;
>> +	}
>> +}
>> +
>>  static int qcom_pas_unprepare(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -252,6 +288,10 @@ static int qcom_pas_unprepare(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  
>>  	return 0;
>>  }
>> @@ -269,19 +309,29 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
>>  	if (pas->lite_dtb_pas_id)
>>  		qcom_pas_shutdown(pas->lite_dtb_pas_id);
>>  
>> -	if (pas->dtb_pas_id) {
>> -		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, pas->dev);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = request_firmware(&pas->secondary_dtb_firmware,
>> +				       pas->secondary_dtb_firmware_name, pas->dev);
>> +		if (ret) {
>> +			qcom_pas_release_firmware(pas);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&pas->secondary_firmware,
>> +				       pas->secondary_firmware_name, pas->dev);
>>  		if (ret) {
>> -			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
>> -				pas->dtb_firmware_name, ret);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>> +	}
>>  
>> -		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> -					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +	if (pas->dtb_pas_id) {
>> +		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
>> +				       pas->dev);
>>  		if (ret) {
>> -			qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -			release_firmware(pas->dtb_firmware);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>>  	}
>> @@ -338,10 +388,51 @@ static int qcom_pas_start(struct rproc *rproc)
>>  			goto disable_cx_supply;
>>  	}
>>  
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_dtb_pas_ctx,
>> +					pas->secondary_dtb_firmware,
>> +					pas->secondary_dtb_firmware_name,
>> +					&pas->secondary_dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					    pas->secondary_dtb_mem_size);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_dtb_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_dtb_carveout;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_pas_ctx,
>> +					pas->secondary_firmware,
>> +					pas->secondary_firmware_name,
>> +					&pas->secondary_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_mem_phys,
>> +					    pas->secondary_mem_size);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_carveout;
>> +	}
>> +
>>  	if (pas->dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> +					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_dtb_metadata;
>> +
>>  		ret = qcom_pas_map_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>>  		if (ret)
>> -			goto disable_px_supply;
>> +			goto release_dtb_metadata;
>>  
>>  		ret = qcom_pas_prepare_and_auth_reset(pas->dtb_pas_ctx);
>>  		if (ret) {
>> @@ -379,6 +470,11 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -390,12 +486,32 @@ static int qcom_pas_start(struct rproc *rproc)
>>  release_pas_metadata:
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -
>> +		qcom_pas_shutdown(pas->dtb_pas_id);
>>  unmap_dtb_carveout:
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>> -disable_px_supply:
>> +		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
>> +					pas->dtb_mem_size);
>> +release_dtb_metadata:
>> +	if (pas->dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_pas_id);
>> +unmap_secondary_carveout:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +release_secondary_metadata:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_dtb_pas_id);
>> +unmap_secondary_dtb_carveout:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +release_secondary_dtb_metadata:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  	if (pas->px_supply)
>>  		regulator_disable(pas->px_supply);
>>  disable_cx_supply:
>> @@ -409,6 +525,7 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
>>  disable_irqs:
>>  	qcom_q6v5_unprepare(&pas->q6v5);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -440,9 +557,30 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  	if (ret == -ETIMEDOUT)
>>  		dev_err(pas->dev, "timed out on wait\n");
>>  
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_pas_id);
>> +		if (ret && pas->decrypt_shutdown)
>> +			ret = qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_id);
>> +		if (ret)
>> +			dev_err(pas->dev, "failed to shutdown secondary: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +	}
>> +
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_dtb_pas_id);
> 
> The return value is overridden here. Check how it is done in `pas_id` and
> `dtb_pas_id`.
> 
> It was also reported in Sasiko.
> 
> The other Sasiko error partly solved with [1].  Base your changes on
> it and mention that your change depends on it and do the change
> for secondary dtb firmware accordingly.
> 
> [1]
> https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/
> 
>

Thanks, I was planning to fix it in a separate series. Since the partial
fix for this is already present, I will also include the fix for
secondary images in the next series, along with the shutdown
error-propagation fix. I will base the secondary-DTB firmware fix on [1]
and note the dependency.

>> +		if (ret)
>> +			dev_err(pas->dev,
>> +				"failed to shutdown secondary dtb: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +	}
>> +
>>  	ret = qcom_pas_shutdown(pas->pas_id);
>>  	if (ret && pas->decrypt_shutdown)
>> -		ret = qcom_pas_shutdown_poll_decrypt(pas);
>> +		ret = qcom_pas_shutdown_poll_decrypt(pas->pas_id);
>>  
>>  	if (ret)
>>  		dev_err(pas->dev, "failed to shutdown: %d\n", ret);
>> @@ -752,23 +890,59 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
>>  	if (IS_ERR(pas->pas_ctx))
>>  		return PTR_ERR(pas->pas_ctx);
>>  
>> -	if (!pas->dtb_pas_id)
>> -		return 0;
>> +	if (pas->dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> +		if (ret) {
>> +			dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> +			return ret;
>> +		}
>>  
>> -	ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> -	if (ret) {
>> -		dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> -		return ret;
>> +		pas->dtb_mem_phys = res.start;
>> +		pas->dtb_mem_reloc = res.start;
>> +		pas->dtb_mem_size = resource_size(&res);
>> +
>> +		pas->dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> +						    pas->dtb_mem_phys,
>> +						    pas->dtb_mem_size);
>> +		if (IS_ERR(pas->dtb_pas_ctx))
>> +			return PTR_ERR(pas->dtb_pas_ctx);
>>  	}
>>  
>> -	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
>> -	pas->dtb_mem_size = resource_size(&res);
>> +	if (pas->secondary_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 2, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_mem_phys = res.start;
>> +		pas->secondary_mem_reloc = res.start;
>> +		pas->secondary_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->secondary_pas_id,
>> +						    pas->secondary_mem_phys,
>> +						    pas->secondary_mem_size);
>> +		if (IS_ERR(pas->secondary_pas_ctx))
>> +			return PTR_ERR(pas->secondary_pas_ctx);
>> +	}
>>  
>> -	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> -						       pas->dtb_mem_phys,
>> -						       pas->dtb_mem_size);
>> -	if (IS_ERR(pas->dtb_pas_ctx))
>> -		return PTR_ERR(pas->dtb_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 3, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_dtb_mem_phys = res.start;
>> +		pas->secondary_dtb_mem_reloc = res.start;
>> +		pas->secondary_dtb_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev,
>> +						    pas->secondary_dtb_pas_id,
>> +						    pas->secondary_dtb_mem_phys,
>> +						    pas->secondary_dtb_mem_size);
>> +		if (IS_ERR(pas->secondary_dtb_pas_ctx))
>> +			return PTR_ERR(pas->secondary_dtb_pas_ctx);
>> +	}
>>  
>>  	return 0;
>>  }
>> @@ -910,6 +1084,8 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	struct rproc *rproc;
>>  	struct device_node *node;
>>  	const char *fw_name, *dtb_fw_name = NULL;
>> +	const char *secondary_fw_name = NULL;
>> +	const char *secondary_dtb_fw_name = NULL;
>>  	const struct rproc_ops *ops = &qcom_pas_ops;
>>  	int ret;
>>  
>> @@ -934,6 +1110,24 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  			return ret;
>>  	}
>>  
>> +	if (desc->secondary_firmware_name) {
>> +		secondary_fw_name = desc->secondary_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 2,
>> +						    &secondary_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>> +	if (desc->secondary_dtb_firmware_name) {
>> +		secondary_dtb_fw_name = desc->secondary_dtb_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 3,
>> +						    &secondary_dtb_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>>  	if (desc->minidump_id)
>>  		ops = &qcom_pas_minidump_ops;
>>  
>> @@ -967,6 +1161,14 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  		pas->dtb_firmware_name = dtb_fw_name;
>>  		pas->dtb_pas_id = desc->dtb_pas_id;
>>  	}
>> +	if (secondary_fw_name) {
>> +		pas->secondary_firmware_name = secondary_fw_name;
>> +		pas->secondary_pas_id = desc->secondary_pas_id;
>> +	}
>> +	if (secondary_dtb_fw_name) {
>> +		pas->secondary_dtb_firmware_name = secondary_dtb_fw_name;
>> +		pas->secondary_dtb_pas_id = desc->secondary_dtb_pas_id;
>> +	}
>>  	platform_set_drvdata(pdev, pas);
>>  
>>  	ret = device_init_wakeup(pas->dev, true);
>> @@ -1022,6 +1224,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  	if (pas->dtb_pas_id)
>>  		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_pas_id)
>> +		pas->secondary_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_dtb_pas_id)
>> +		pas->secondary_dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  
>>  	if (desc->early_boot)
>>  		pas->rproc->state = RPROC_DETACHED;
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

