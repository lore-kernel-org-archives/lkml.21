Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840403;
	b=QNo9CnSOavIFnS7hQEvA0ydDZawn1BZdMVg/aTHc3mwUoGmAItQJChWDMXmHn9Bq9PoT
	 C/woBlV7QbCiDgdTozEIR/82bXKg7zjtjP3Rma5nNh4uHRUpmpzZ89FeuBB2Y32c5aYr+
	 sRkFB2Bhjzxapg8KHLLps8AWu3ACbc1JamPNdPThtTho3dbm8EAlbh6dO0Z+N2lzS8JoX
	 PZhaTKwEt5dS8OtnZ1GALPp8Dl4b2bS5aekGOYQTWnV1Toc4cBXbwXKXL3EhdXSpnKTFy
	 /WCoC9DO70ea1dCd2h/qQ7sCx/E8tFaL/fiHVKNvL9XT2EX6hEFTbHNCBjlGai13yOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LZ5syMua4LrLl4r5CkrnVSIAAGlSM9ArSgp575AC2pI=;
	b=b9h0xNnWWpzQARME1i5FzathsI0FxindbzRHftmpXIUGL8NEJZnAl8x2uGpEiMXgFfYA
	 J/io+vmEWJSE/jxIFxUCJUT8jbhySX6OTA6TuLRT2zxnm4KKHIvWkHJ+KFPN08tB6JXni
	 9ydWYD5OUmuWHE/NFsoWzGErBbHuLWFplxd6PHv8J108/JxRvXEtSwQkKg+3lQAqXOYVp
	 dh1z+SxnhuOChpRNR0O/JnQvlZIiQLxn/rxwPaOZ3EkQrhBz+an9zeS0ddM1q9EtSwDI5
	 uWdNBOUTJQsU3DW4GA1aWxNl9Q+SsPsjP0JvnD8NwVyuwt+KUX8/XqUv9lO90Fv1rLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NVX88G/k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hVjIE+N+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BD7606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BD7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVX88G/k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hVjIE+N+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9Y9L3135625
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 18:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LZ5syMua4LrLl4r5CkrnVSIA
	AGlSM9ArSgp575AC2pI=; b=NVX88G/kh27iObGTaqkbJttObn/84aPc1sQ2tpkP
	X0tRROhUl6PqAJpJ7lt7Y/ibSyK9H+6w9yWoALVgEvgJrmg+X7u7GrzsIFEGABUy
	suS420rLcJ9pZFYdETHVkjkThZdp+jfGTkyq2TGGcj3CzCHifow1kMu8F2YIY0H3
	yGIXS2u5MNxiNRggNS92veN8rBqG7jnWw0F6ZweCTjf+EfuvFHr8VJ8EmAdMa5zH
	nE705Lkd0fbGxwI721YPUJq6BgV/lx9X2pkk3V99mQiOPDDKPfK46v7qL4fPTgI8
	wCfljUvGiNl0k0hmQk3iO/wV3nMHXhhIUP2IYlBrpzwY+g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520e4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:20:01 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so1246185eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840400; x=1797445200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LZ5syMua4LrLl4r5CkrnVSIAAGlSM9ArSgp575AC2pI=;
        b=hVjIE+N+ne2lkOITIPzJFu9ojLQ9ZdLZHVfjfl+W56vkHeLkttjaFaS6kwBiCrECjt
         N8rHzyxA7fsuYycHo2K7iWS+yVLZ+XPX77phDceDnHsxIP7uJ+diZOuiq5W9hyukwgIp
         LnfR8UApihN3PFT8GZAL7MTVG7/fCcFthrNFOlHAO4rHg9kZORe2RP7rOQRI/U8Ypno0
         fk05Qu0cFo73N7frBwUgLJfiScTeGZCt70ByHJkF71eO8Lk0itX9Mom4FmGiat1uPMrA
         a7ZboKzLtgYiLdU8IVcbmQF+yGUSecqypoJ2Xg+1rRfOxrUJ8tAHmnZxod4S0QuR0mrI
         YCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840400; x=1797445200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZ5syMua4LrLl4r5CkrnVSIAAGlSM9ArSgp575AC2pI=;
        b=M2vAe6BucbR1HOrAYy5fLKP3aMFhrkn6QdLA0leNtI7CwFbBKuPrGNXI7JBweyo0MD
         1qXQJHBewdqlWkXEitipkkkCz1PvN7w9uM61amr1qXOSBIo3ulB/EhReWcW7y4q34t2B
         K2wRv247cnbpfpyGTXaCWwyyyOcE5rxs5r5UOWNUJXygHChDGEf7pHCSCaErkVGwrZ39
         oPGE8qaIY3zNvdDKQ68GQjb/cUflocvZmRRgeh3tVZPnWSE5G+uA0DWMfuSAm+eABXOy
         5nRu/3VNb9D89SUIra/esek0BSnSKMGIwgNl9wKQVXt/3vJQEBVhcsmFyje3gTseqiaz
         d41w==
X-Forwarded-Encrypted: i=1; AL+hErHvlxw/x8fleyilyhXMI2TQe2i/zDCPT5GoR3/Pul4I4Ea6ITnKL9wut7++lCVVj8DN6TshzUQmFrC60tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuTUk/czOMj1G2LbN2gPCucXvD7RyaJHlnTfFXTJ5P3Kx5jf3D
	VU6uP0RlSvdBTHkfZ92wvuovuN/hlhoapiQe9EdHzkg9a8zGwG1VAT8nrW1dOp8sHTc2TgEwARh
	krlbkv3KFq6K9SwSsTJ6iN+4R1+AEqrAMHsD2j0GLHymrGrGR/cxudiS/WrABRmX7Rd8=
X-Gm-Gg: AZFdTZfNIhO4wa/twgFuxxHeJGrad+OQLEL2CVQ+X87cnaVbPdb15Cw41XH+S026EHV
	PxjJExCeXLZMAlIcZ05xhEEvfYdZjSF3cFoPSB46GK1emD/cenYbRCvkC/fmnmvMWjqMf6+KMls
	3FVtkS5Ij3pz/+h3acodv2xs1UujooONZlTtGfgbPe/+xNA6G0Icbf5BuQmVTwoagqM1zrBQ8i1
	/shF76rj5zndNLh98n7w/yROvU7pRNX0WCzlHWWejQsJpggfX9jgkdi/L70oVfQ/4UhCAA1y9Ko
	3PjE0OJIIywROlzvnGQYEiIZSC8M+Fhgn9gnEwn2tgtJRoJO24vfLRjkQkyQp5Rq4UxIz34ODhb
	3zm7letIvr55NEzFvHSMLVtJZbpxGTmemIA3PsZUs9ZSlr4/u0rIkO3WLWBLrUVKH+d3xcNKRCZ
	I=
X-Received: by 2002:a05:693c:88d1:20b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389bc5c9809mr2876325eec.32.1796840400285;
        Wed, 09 Dec 2026 10:20:00 -0800 (PST)
X-Received: by 2002:a05:693c:88d1:20b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389bc5c9809mr2876285eec.32.1796840399469;
        Wed, 09 Dec 2026 10:19:59 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm9282348eec.26.2026.12.09.10.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:19:59 -0800 (PST)
Date: Wed, 9 Dec 2026 23:49:52 +0530
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] remoteproc: qcom: pas: Support secondary images
Message-ID: <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-2-ad4ec5dd4b0a@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-oob-support-glymur-v4-2-ad4ec5dd4b0a@oss.qualcomm.com>
X-Proofpoint-GUID: wT1Q3_9B8bJadp5q58MLLFqJ6hrQC5hm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX7b3j4G9UsVDj
 5KRYqk995nRoV0+KK9sv5QdG+2TR4361IzUCCDjszrEC9cWcsBshjR/rLubAEJzMg6mti6duICy
 NgLbCgjfIViGXx81EQSoCDyf2GtSlSJeEo5UruSCCEDgdlr+7cpQ0Z6ylxXPG3fLRtrAOXSOi8z
 m+dLFv0D2VlctQhWy3oh3zI8Idp0bMxlkZDmGL+bPyD5w8HTWmOGUEHEdsrtRay8HFyuvXLCNSF
 o2x/KRUHqPDKrfIQnkGMolz6ZGz3WtMPdXZh2QvkJ6+sVRkyo2UiJ7czjQvFqbaViVkN4wvmxQL
 WbCA1Spyrj1La2go3LtaU3l2PANKHz/+wsSePwfNMyBrYFRac2ehLHeAL99lbkQYqDPBkQVnDEd
 ARhQYAXwfaIaiiwlklhhCvRpw1iK5bt8nPsDvqnnmKqZt4gFMJaMoISTy++q/clX6bCv6b4BIK8
 AFva4+3AKFlytn5jQOw==
X-Proofpoint-ORIG-GUID: wT1Q3_9B8bJadp5q58MLLFqJ6hrQC5hm
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b199bd1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FLgzbQXEGi_VD7aaRxoA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfXx+nn7UJZvL2K
 eBp0SB3LxgP1dhlQdYMx61I/yH1O+OL4uiTRFd/Ot58oZXiluPOXn1oQoN+ARIQEuvUjPLzDWht
 rf9IJ9v96rrgncoNBlZayEANzOxnH3w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090068

On Thu, Nov 26, 2026 at 12:43:55PM +0530, Anvesh Jain P wrote:
> The Out-of-Band Management Subsystem (OOBMSS) is managed by a common
> remote processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+
> 
> The primary processor is the Out-of-Band Trusted Execution Environment
> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
> that depends on the primary processor and cannot function independently.
> 
> The PAS remoteproc driver currently supports one primary image and its
> optional DTB. OOBMSS additionally requires the secondary image and DTB
> to be loaded, authenticated, mapped, shut down, and released through
> their own PAS identifiers and carveouts.
> 
> Add generic PAS support for loading, authenticating, and mapping a
> secondary image and its DTB, then shutting down and releasing both while
> keeping the existing primary-image lifecycle unchanged.
> 
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_q6v5_pas.c | 264 +++++++++++++++++++++++++++++++++----
>  1 file changed, 235 insertions(+), 29 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index e7dfad27e526..1e51371e445f 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -56,8 +56,12 @@ struct qcom_pas_data {
>  	int crash_reason_smem;
>  	const char *firmware_name;
>  	const char *dtb_firmware_name;
> +	const char *secondary_firmware_name;
> +	const char *secondary_dtb_firmware_name;
>  	int pas_id;
>  	int dtb_pas_id;
> +	int secondary_pas_id;
> +	int secondary_dtb_pas_id;
>  	int lite_pas_id;
>  	int lite_dtb_pas_id;
>  	unsigned int minidump_id;
> @@ -104,8 +108,12 @@ struct qcom_pas {
>  	int proxy_pd_count;
>  
>  	const char *dtb_firmware_name;
> +	const char *secondary_firmware_name;
> +	const char *secondary_dtb_firmware_name;
>  	int pas_id;
>  	int dtb_pas_id;
> +	int secondary_pas_id;
> +	int secondary_dtb_pas_id;
>  	int lite_pas_id;
>  	int lite_dtb_pas_id;
>  	unsigned int minidump_id;
> @@ -116,17 +124,25 @@ struct qcom_pas {
>  
>  	const struct firmware *firmware;
>  	const struct firmware *dtb_firmware;
> +	const struct firmware *secondary_firmware;
> +	const struct firmware *secondary_dtb_firmware;
>  
>  	phys_addr_t mem_phys;
>  	phys_addr_t dtb_mem_phys;
> +	phys_addr_t secondary_mem_phys;
> +	phys_addr_t secondary_dtb_mem_phys;
>  	phys_addr_t mem_reloc;
>  	phys_addr_t dtb_mem_reloc;
> +	phys_addr_t secondary_mem_reloc;
> +	phys_addr_t secondary_dtb_mem_reloc;
>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>  
>  	void __iomem *mem_region;
>  
>  	size_t mem_size;
>  	size_t dtb_mem_size;
> +	size_t secondary_mem_size;
> +	size_t secondary_dtb_mem_size;
>  	size_t region_assign_size[MAX_ASSIGN_COUNT];
>  
>  	int region_assign_idx;
> @@ -144,6 +160,8 @@ struct qcom_pas {
>  
>  	struct qcom_pas_context *pas_ctx;
>  	struct qcom_pas_context *dtb_pas_ctx;
> +	struct qcom_pas_context *secondary_pas_ctx;
> +	struct qcom_pas_context *secondary_dtb_pas_ctx;
>  
>  	struct qmi_tmd_client *tmd_inst;
>  };
> @@ -226,19 +244,37 @@ static void qcom_pas_pds_disable(struct qcom_pas *pas, struct device **pds,
>  	}
>  }
>  
> -static int qcom_pas_shutdown_poll_decrypt(struct qcom_pas *pas)
> +static int qcom_pas_shutdown_poll_decrypt(int pas_id)
>  {
>  	unsigned int retry_num = 50;
>  	int ret;
>  
>  	do {
>  		msleep(QCOM_PAS_DECRYPT_SHUTDOWN_DELAY_MS);
> -		ret = qcom_pas_shutdown(pas->pas_id);
> +		ret = qcom_pas_shutdown(pas_id);
>  	} while (ret == -EINVAL && --retry_num);
>  
>  	return ret;
>  }
>  
> +static void qcom_pas_release_firmware(struct qcom_pas *pas)
> +{
> +	if (pas->dtb_firmware) {
> +		release_firmware(pas->dtb_firmware);
> +		pas->dtb_firmware = NULL;
> +	}
> +
> +	if (pas->secondary_firmware) {
> +		release_firmware(pas->secondary_firmware);
> +		pas->secondary_firmware = NULL;
> +	}
> +
> +	if (pas->secondary_dtb_firmware) {
> +		release_firmware(pas->secondary_dtb_firmware);
> +		pas->secondary_dtb_firmware = NULL;
> +	}
> +}
> +
>  static int qcom_pas_unprepare(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> @@ -252,6 +288,10 @@ static int qcom_pas_unprepare(struct rproc *rproc)
>  	qcom_pas_metadata_release(pas->pas_ctx);
>  	if (pas->dtb_pas_id)
>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> +	if (pas->secondary_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
> +	if (pas->secondary_dtb_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>  
>  	return 0;
>  }
> @@ -269,19 +309,29 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
>  	if (pas->lite_dtb_pas_id)
>  		qcom_pas_shutdown(pas->lite_dtb_pas_id);
>  
> -	if (pas->dtb_pas_id) {
> -		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, pas->dev);
> +	if (pas->secondary_dtb_pas_id) {
> +		ret = request_firmware(&pas->secondary_dtb_firmware,
> +				       pas->secondary_dtb_firmware_name, pas->dev);
> +		if (ret) {
> +			qcom_pas_release_firmware(pas);
> +			return ret;
> +		}
> +	}
> +
> +	if (pas->secondary_pas_id) {
> +		ret = request_firmware(&pas->secondary_firmware,
> +				       pas->secondary_firmware_name, pas->dev);
>  		if (ret) {
> -			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
> -				pas->dtb_firmware_name, ret);
> +			qcom_pas_release_firmware(pas);
>  			return ret;
>  		}
> +	}
>  
> -		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
> -					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
> +	if (pas->dtb_pas_id) {
> +		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
> +				       pas->dev);
>  		if (ret) {
> -			qcom_pas_metadata_release(pas->dtb_pas_ctx);
> -			release_firmware(pas->dtb_firmware);
> +			qcom_pas_release_firmware(pas);
>  			return ret;
>  		}
>  	}
> @@ -338,10 +388,51 @@ static int qcom_pas_start(struct rproc *rproc)
>  			goto disable_cx_supply;
>  	}
>  
> +	if (pas->secondary_dtb_pas_id) {
> +		ret = qcom_mdt_pas_load(pas->secondary_dtb_pas_ctx,
> +					pas->secondary_dtb_firmware,
> +					pas->secondary_dtb_firmware_name,
> +					&pas->secondary_dtb_mem_reloc);
> +		if (ret)
> +			goto release_secondary_dtb_metadata;
> +
> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_dtb_mem_phys,
> +					    pas->secondary_dtb_mem_size);
> +		if (ret)
> +			goto release_secondary_dtb_metadata;
> +
> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_dtb_pas_ctx);
> +		if (ret)
> +			goto unmap_secondary_dtb_carveout;
> +	}
> +
> +	if (pas->secondary_pas_id) {
> +		ret = qcom_mdt_pas_load(pas->secondary_pas_ctx,
> +					pas->secondary_firmware,
> +					pas->secondary_firmware_name,
> +					&pas->secondary_mem_reloc);
> +		if (ret)
> +			goto release_secondary_metadata;
> +
> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_mem_phys,
> +					    pas->secondary_mem_size);
> +		if (ret)
> +			goto release_secondary_metadata;
> +
> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_pas_ctx);
> +		if (ret)
> +			goto unmap_secondary_carveout;
> +	}
> +
>  	if (pas->dtb_pas_id) {
> +		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
> +					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
> +		if (ret)
> +			goto release_dtb_metadata;
> +
>  		ret = qcom_pas_map_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>  		if (ret)
> -			goto disable_px_supply;
> +			goto release_dtb_metadata;
>  
>  		ret = qcom_pas_prepare_and_auth_reset(pas->dtb_pas_ctx);
>  		if (ret) {
> @@ -379,6 +470,11 @@ static int qcom_pas_start(struct rproc *rproc)
>  	qcom_pas_metadata_release(pas->pas_ctx);
>  	if (pas->dtb_pas_id)
>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> +	if (pas->secondary_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
> +	if (pas->secondary_dtb_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
> +	qcom_pas_release_firmware(pas);
>  
>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>  	pas->firmware = NULL;
> @@ -390,12 +486,32 @@ static int qcom_pas_start(struct rproc *rproc)
>  release_pas_metadata:
>  	qcom_pas_metadata_release(pas->pas_ctx);
>  	if (pas->dtb_pas_id)
> -		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> -
> +		qcom_pas_shutdown(pas->dtb_pas_id);
>  unmap_dtb_carveout:
>  	if (pas->dtb_pas_id)
> -		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
> -disable_px_supply:
> +		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
> +					pas->dtb_mem_size);
> +release_dtb_metadata:
> +	if (pas->dtb_pas_id)
> +		qcom_pas_metadata_release(pas->dtb_pas_ctx);
> +	if (pas->secondary_pas_id)
> +		qcom_pas_shutdown(pas->secondary_pas_id);
> +unmap_secondary_carveout:
> +	if (pas->secondary_pas_id)
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
> +					pas->secondary_mem_size);
> +release_secondary_metadata:
> +	if (pas->secondary_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
> +	if (pas->secondary_dtb_pas_id)
> +		qcom_pas_shutdown(pas->secondary_dtb_pas_id);
> +unmap_secondary_dtb_carveout:
> +	if (pas->secondary_dtb_pas_id)
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
> +					pas->secondary_dtb_mem_size);
> +release_secondary_dtb_metadata:
> +	if (pas->secondary_dtb_pas_id)
> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>  	if (pas->px_supply)
>  		regulator_disable(pas->px_supply);
>  disable_cx_supply:
> @@ -409,6 +525,7 @@ static int qcom_pas_start(struct rproc *rproc)
>  	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
>  disable_irqs:
>  	qcom_q6v5_unprepare(&pas->q6v5);
> +	qcom_pas_release_firmware(pas);
>  
>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>  	pas->firmware = NULL;
> @@ -440,9 +557,30 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	if (ret == -ETIMEDOUT)
>  		dev_err(pas->dev, "timed out on wait\n");
>  
> +	if (pas->secondary_pas_id) {
> +		ret = qcom_pas_shutdown(pas->secondary_pas_id);
> +		if (ret && pas->decrypt_shutdown)
> +			ret = qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_id);
> +		if (ret)
> +			dev_err(pas->dev, "failed to shutdown secondary: %d\n", ret);
> +
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
> +					pas->secondary_mem_size);
> +	}
> +
> +	if (pas->secondary_dtb_pas_id) {
> +		ret = qcom_pas_shutdown(pas->secondary_dtb_pas_id);

The return value is overridden here. Check how it is done in `pas_id` and
`dtb_pas_id`.

It was also reported in Sasiko.

The other Sasiko error partly solved with [1].  Base your changes on
it and mention that your change depends on it and do the change
for secondary dtb firmware accordingly.

[1]
https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/


> +		if (ret)
> +			dev_err(pas->dev,
> +				"failed to shutdown secondary dtb: %d\n", ret);
> +
> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
> +					pas->secondary_dtb_mem_size);
> +	}
> +
>  	ret = qcom_pas_shutdown(pas->pas_id);
>  	if (ret && pas->decrypt_shutdown)
> -		ret = qcom_pas_shutdown_poll_decrypt(pas);
> +		ret = qcom_pas_shutdown_poll_decrypt(pas->pas_id);
>  
>  	if (ret)
>  		dev_err(pas->dev, "failed to shutdown: %d\n", ret);
> @@ -752,23 +890,59 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
>  	if (IS_ERR(pas->pas_ctx))
>  		return PTR_ERR(pas->pas_ctx);
>  
> -	if (!pas->dtb_pas_id)
> -		return 0;
> +	if (pas->dtb_pas_id) {
> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
> +		if (ret) {
> +			dev_err(pas->dev, "unable to resolve dtb memory-region\n");
> +			return ret;
> +		}
>  
> -	ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
> -	if (ret) {
> -		dev_err(pas->dev, "unable to resolve dtb memory-region\n");
> -		return ret;
> +		pas->dtb_mem_phys = res.start;
> +		pas->dtb_mem_reloc = res.start;
> +		pas->dtb_mem_size = resource_size(&res);
> +
> +		pas->dtb_pas_ctx =
> +			devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
> +						    pas->dtb_mem_phys,
> +						    pas->dtb_mem_size);
> +		if (IS_ERR(pas->dtb_pas_ctx))
> +			return PTR_ERR(pas->dtb_pas_ctx);
>  	}
>  
> -	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
> -	pas->dtb_mem_size = resource_size(&res);
> +	if (pas->secondary_pas_id) {
> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 2, &res);
> +		if (ret)
> +			return ret;
> +
> +		pas->secondary_mem_phys = res.start;
> +		pas->secondary_mem_reloc = res.start;
> +		pas->secondary_mem_size = resource_size(&res);
> +
> +		pas->secondary_pas_ctx =
> +			devm_qcom_pas_context_alloc(pas->dev, pas->secondary_pas_id,
> +						    pas->secondary_mem_phys,
> +						    pas->secondary_mem_size);
> +		if (IS_ERR(pas->secondary_pas_ctx))
> +			return PTR_ERR(pas->secondary_pas_ctx);
> +	}
>  
> -	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
> -						       pas->dtb_mem_phys,
> -						       pas->dtb_mem_size);
> -	if (IS_ERR(pas->dtb_pas_ctx))
> -		return PTR_ERR(pas->dtb_pas_ctx);
> +	if (pas->secondary_dtb_pas_id) {
> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 3, &res);
> +		if (ret)
> +			return ret;
> +
> +		pas->secondary_dtb_mem_phys = res.start;
> +		pas->secondary_dtb_mem_reloc = res.start;
> +		pas->secondary_dtb_mem_size = resource_size(&res);
> +
> +		pas->secondary_dtb_pas_ctx =
> +			devm_qcom_pas_context_alloc(pas->dev,
> +						    pas->secondary_dtb_pas_id,
> +						    pas->secondary_dtb_mem_phys,
> +						    pas->secondary_dtb_mem_size);
> +		if (IS_ERR(pas->secondary_dtb_pas_ctx))
> +			return PTR_ERR(pas->secondary_dtb_pas_ctx);
> +	}
>  
>  	return 0;
>  }
> @@ -910,6 +1084,8 @@ static int qcom_pas_probe(struct platform_device *pdev)
>  	struct rproc *rproc;
>  	struct device_node *node;
>  	const char *fw_name, *dtb_fw_name = NULL;
> +	const char *secondary_fw_name = NULL;
> +	const char *secondary_dtb_fw_name = NULL;
>  	const struct rproc_ops *ops = &qcom_pas_ops;
>  	int ret;
>  
> @@ -934,6 +1110,24 @@ static int qcom_pas_probe(struct platform_device *pdev)
>  			return ret;
>  	}
>  
> +	if (desc->secondary_firmware_name) {
> +		secondary_fw_name = desc->secondary_firmware_name;
> +		ret = of_property_read_string_index(pdev->dev.of_node,
> +						    "firmware-name", 2,
> +						    &secondary_fw_name);
> +		if (ret < 0 && ret != -EINVAL)
> +			return ret;
> +	}
> +
> +	if (desc->secondary_dtb_firmware_name) {
> +		secondary_dtb_fw_name = desc->secondary_dtb_firmware_name;
> +		ret = of_property_read_string_index(pdev->dev.of_node,
> +						    "firmware-name", 3,
> +						    &secondary_dtb_fw_name);
> +		if (ret < 0 && ret != -EINVAL)
> +			return ret;
> +	}
> +
>  	if (desc->minidump_id)
>  		ops = &qcom_pas_minidump_ops;
>  
> @@ -967,6 +1161,14 @@ static int qcom_pas_probe(struct platform_device *pdev)
>  		pas->dtb_firmware_name = dtb_fw_name;
>  		pas->dtb_pas_id = desc->dtb_pas_id;
>  	}
> +	if (secondary_fw_name) {
> +		pas->secondary_firmware_name = secondary_fw_name;
> +		pas->secondary_pas_id = desc->secondary_pas_id;
> +	}
> +	if (secondary_dtb_fw_name) {
> +		pas->secondary_dtb_firmware_name = secondary_dtb_fw_name;
> +		pas->secondary_dtb_pas_id = desc->secondary_dtb_pas_id;
> +	}
>  	platform_set_drvdata(pdev, pas);
>  
>  	ret = device_init_wakeup(pas->dev, true);
> @@ -1022,6 +1224,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
>  	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>  	if (pas->dtb_pas_id)
>  		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
> +	if (pas->secondary_pas_id)
> +		pas->secondary_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
> +	if (pas->secondary_dtb_pas_id)
> +		pas->secondary_dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>  
>  	if (desc->early_boot)
>  		pas->rproc->state = RPROC_DETACHED;
> 
> -- 
> 2.34.1
> 

-- 
-Mukesh Ojha
