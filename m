Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066939;
	b=qIlq/QmFXKJXLIKZsxIfg9CcRVec597+Q/NX6ccd7WLg2KF06vFth7XnLYEfwiVKGRUU
	 baVSuo3IMx7/z5WBHgNuQ/qfOGXZKo04ytl1ViWdd5UDh0BVHKeGiwP8E17szxBYmCTCy
	 SThG03lK0MKveX0oiDIQywP6nZf2aG7jvaDn6cKfLykVdhWFnJXXrDDPn5A2vGVSEsqko
	 WA4VsDDi05W8Mou/TwK+bt76ptx3ODA5Mxz8wwHSx43pHXwuDw0/1euMs6U9BJzNszVs1
	 5W/504sL1ZMsR/3ENoRLV+5+P+nbFjlPmXp8MAdJn4lCvnTg21dCuJqbDFCn4Qwv6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
	b=ahq7T/THMUvk0R/TQ/MvGMeCjJ7T3dU4+uTVR33EVWsV3yD2vJ0oV8wKBj1OUQqNkRxE
	 1cGbLjkOQbwJGUNBoHnUaZYV7IjJPjv4QtalEq/DNpiEYlnJ4QziT+yijE4T+vfabGL3p
	 7iMlalxwF6NhvtkrCfMZTnsdDVmKE7EF+P1lkwjoG+oTA5ZMbRef3gbgjmoEydCa4T/fI
	 4PCQcsd20tXy31uaxsS+EDQO2z7SbVtuxp8V8sBiHdCJL0a3W2CtCV/MGvBqDMis8ZsxW
	 4btebLVteF9mzxLEaf53KcJqXBEC1ShtcdVrPpaJwNWsdiMokISwzq0cOb5dMF6SVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YByx4nMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E29606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E29606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YByx4nMr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUIhClZ1801792
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=; b=BAq+r1NSyHigAUg+
	O0ArNRHcFsYejT27TE8CdjZjfgjilwihCDSZo30TiYC5dIX1j7mq1yQlDdg00kXp
	MUrD+v0YB4b+NuL5V2l6STI7JLcuLg5sj/ZXZB2v5TPN7r+QA2ZV9SJ0Nr/k9lpD
	k+s7Sch0GiPC5HHy6IXFpHUKKvnDA7Lfj6tIkAFlJPEnVjMgHmYwT7WdwSNVgmUz
	gAv8TFwBUbGXh66w1RSPtvRisU4W/3kC+94r/XflQ1rUfb5LajFNfynm0EbEWrSF
	O0vwHHySKucLc7TItwsJTD+yDMGZJduWFpvUZSkMUCovnUcIQE9bXbKtMRKz2cRC
	FQjdrQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0554-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:57 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbce6a34so68452c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796066937; x=1796671737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=YByx4nMrHl0lKyGmVFWM/TGKCirbdzAluZBAp/G8jkIvMTI8NPaSaGYLuBpQd61HVn
         vmpd47Cj/TQXQYn5do3iZzl55tYtI2sNJkp2X7QivJjkjUhDecOyduz9IL2sNu1exVdQ
         NCE97L4JfCkIMMcxixgIlkazUj2WQ2UdBWbsR73uZuvm7TXDvwdJYs2HSDc0niAfu8vh
         RVilSk/uTwQMepD+GYdM3POjdxuGCnmE+TO5Unl7miu5JemRUW/IWljvy3BhTEs7XgPO
         rGV8JHN9Gi81xUEX65ANzW1KcEUxmUy7k5q5CJ5JaN9zrVub2sP8li+JflNGiN8v69Yi
         tbZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066937; x=1796671737;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=A8+5IVjwAz3hiHyHFi+KO9D1PE1Hr0Eva2QOHXTVG8O2TTAmSSf/QZLBsDzvZOMh07
         Qgvso/TJ6OuD1Npl8Jo1SK9uXxsg/W3iDWv5adIvx2b5iwAvYOP2DU98ujVu5sIoSJfG
         PoJcvzf6AN+vhP3PK+GsT79kKvKHmnr1BsV4uxgEdIzME/IgG5IwWCEy7MVEAvpbBIdy
         sFmqD4K4cMhhunHz7fBzV9ZllMiS8WIkgd/sJVlfILBVAv3y8xYAGWsMmEFzGd3mimcm
         z8YAs+X++90L+q0Ty/P3JE8A4PctfEvcICtdOslEvMaAjFaMgSKI6l5j06tJY+23lE/A
         SuBg==
X-Gm-Message-State: APuU4Z+qwIAvzyAozhy3JUoQ2xJjDLmJFpgoFbPTGCzbVTUaNevvFvdN
	PcBSnpoUu2uTunMD6hSoZ5k2920ffR1WiWx4SAQB45JSAa3mdaVBIC4G2539o7oLuD0SEl1/Mou
	ROVbbIP/e2f9aNNZjBoSX3JQVhVwRo/MCJis6kxF/4nv/AmV8iHYRxx06fUVB/Dpqbpc=
X-Gm-Gg: AZFdTZeHCHNGPZ9uDdDmr0S4fXP9dDOEEfGYpoTO16hDmac4rlYj2FIrwDzjcDWR86v
	yMRa7/f2SOlNykrwKFtO+cSvvxweuIBUFQfLvb4QRM3Z8t9VOWcRulV4c/xJjzYUe9+RXJ7POMv
	Tx/+s6uIlDDpLWyb9/whKISOrGfcWGw44x9DTuCTEv7tBnhzVhVFWgjsPv+ohqoTJGfYPluSuA4
	w3/I4vL5MctymHi5Ri7fLhFVwSEajDunjUBKXMt7e91zzS7Bj8POLF06ypZO/HH8wa3ml+2rOqu
	FTrz09UA6YYrN8kwdKCSwKPlUdO9WvP6u5+QsECGWIQsawctRYhP803FdDn5z+LbmqQv34xdGYk
	fd7GqjpzHLwXLZkAmOzeaDkUVTmDzcgNY93eYikFG8b1y/7NlVGm0rFDwZxZxoztN249/tNDisE
	X5xKoWcPyivaD+NFNiFOkcHb0/hTpw
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612936c88.19.1796066937050;
        Mon, 30 Nov 2026 11:28:57 -0800 (PST)
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612910c88.19.1796066936475;
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm77230392c88.3.2026.11.30.11.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Date: Mon, 30 Nov 2026 11:28:48 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Pierre Gondois <pierre.gondois@arm.com>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
        Len Brown <lenb@kernel.org>, Tony Luck <tony.luck@intel.com>,
        Borislav
 Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
        Mauro Carvalho
 Chehab <mchehab@kernel.org>,
        Shuai Xue <xueshuai@linux.alibaba.com>,
        Maciej
 Wieczor-Retman <maciej.wieczor-retman@intel.com>,
        Pawel Chmielewski
 <pawel.chmielewski@intel.com>,
        Dave Jiang <dave.jiang@intel.com>, Breno
 Leitao <leitao@debian.org>,
        "Fabio M. De Francesco"
 <fabio.m.de.francesco@linux.intel.com>,
        Terry Bowman
 <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
        Kuppuswamy
 Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
        linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
Message-ID: <20261130112848.000035fa@oss.qualcomm.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
References: <20261130172112.348520-1-pierre.gondois@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0dce79 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=o1xrJUgRQe7ZY1vRkZgA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: kKOjZxe4XTj96D8N4mGPm1SzjNG6jgQE
X-Proofpoint-GUID: kKOjZxe4XTj96D8N4mGPm1SzjNG6jgQE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfXz5Fyvga13mq6
 qHp+nj9b1pHfqV6feeUowJnz+OkzDUQ1QAHLTz2yddFeuAM+bzFMIghXTCEfC24x5w/q/Yl6ji8
 3b8uz8GXl4utca7w4q9iHQg5NbcOGiw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfX2sZ+CJJvG+wU
 Oa0NSp72FE9L9KPUyNzRm2M23hsv6EW0x2yAE89p9AqO211Ii9M544oviZjkrLItXS7VpfoQNNd
 e325K/T8vtc+D1zhEsbuOw2apaChhVp6917U65JO+JAtPyrn9e0TTG2OQhajht4Ov4UmIGaOXyh
 AoIwVYlTjVMxuxo+NcBnmsJxc/C003CnR+yzULdVrSGtN3bnknUDVXeZqLxryGz5LT/XSy005Xo
 TLwXnJB5UC663QYGJyEf6z4WzBF6heM1cuvIm6crGCEjCTHj7Czem5GuUQbVU3snB02gXPR/VQS
 9mQEGEWbIIRvLA+hlaJYgWbuyFHSlF9uAJcR4DN4/KUWAD1I6Qd6RYnZsYWsXfcFDX/5sDnSIn4
 P5UkofepKc56P43scn9k5VAgbAChupTFV8h+ZVC38zyg8rqWH4dNA35l1zcMnrxmLkD8aRiqhHm
 oWAllLzVpzgur+EGqGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300077

On Mon, 30 Nov 2026 18:21:09 +0100
Pierre Gondois <pierre.gondois@arm.com> wrote:

> MCE extended logs report raw CPER severity values to
> log_non_standard_event(). GHES relies on the GHES bindings in
> ghes_do_proc(). The rasdaemon interprets the severity
> as a GHES_SEV_* value.
> 
> Translate the CPER severity with ghes_severity() before reporting
> the event.
> 
> Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
> Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/acpi/acpi_extlog.c |  2 +-
>  drivers/acpi/apei/ghes.c   | 17 -----------------
>  include/acpi/ghes.h        | 17 +++++++++++++++++
>  3 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>  			void *err = acpi_hest_get_payload(gdata);
>  
>  			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>  					       gdata->error_data_length);
>  		}
>  	}
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..1d98368d9f78 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -321,23 +321,6 @@ static void ghes_fini(struct ghes *ghes)
>  		unmap_gen_v2(ghes);
>  }
>  
> -static inline int ghes_severity(int severity)
> -{
> -	switch (severity) {
> -	case CPER_SEV_INFORMATIONAL:
> -		return GHES_SEV_NO;
> -	case CPER_SEV_CORRECTED:
> -		return GHES_SEV_CORRECTED;
> -	case CPER_SEV_RECOVERABLE:
> -		return GHES_SEV_RECOVERABLE;
> -	case CPER_SEV_FATAL:
> -		return GHES_SEV_PANIC;
> -	default:
> -		/* Unknown, go panic */
> -		return GHES_SEV_PANIC;
> -	}
> -}
> -
>  static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
>  				  int from_phys,
>  				  enum fixed_addresses fixmap_idx)
> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
> index 7acf209061ea..dec7eaf9f651 100644
> --- a/include/acpi/ghes.h
> +++ b/include/acpi/ghes.h
> @@ -54,6 +54,23 @@ enum {
>  	GHES_SEV_PANIC = 0x3,
>  };
>  
> +static inline int ghes_severity(int severity)
> +{
> +	switch (severity) {
> +	case CPER_SEV_INFORMATIONAL:
> +		return GHES_SEV_NO;
> +	case CPER_SEV_CORRECTED:
> +		return GHES_SEV_CORRECTED;
> +	case CPER_SEV_RECOVERABLE:
> +		return GHES_SEV_RECOVERABLE;
> +	case CPER_SEV_FATAL:
> +		return GHES_SEV_PANIC;
> +	default:
> +		/* Unknown, go panic */
> +		return GHES_SEV_PANIC;
> +	}
> +}
> +
>  #ifdef CONFIG_ACPI_APEI_GHES
>  /**
>   * ghes_register_vendor_record_notifier - register a notifier for vendor

