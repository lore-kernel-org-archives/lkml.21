Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831453;
	b=u6gW8R6wPPxaJ7wH8sMVPxXbjh/beN38mlquwsIkVAofti6gejFUT2l0LSp1GXWbDMYQ
	 XHCCn94GsBrDB1nHBLM5jbPe5gy3gPk0oMDjuWwQiu863eG/6xXc7kL3I3s/zPVU59yOi
	 9bzOkBHXWh+pSGS3mOUa0Jj8cRF+JUELDgCXqOBUpyLUaSHcJTURBoIj6RmuYAC/dgB5G
	 ogflLIXCgZ0ACnFiJ3+RKENGIFx8eQF/NI3u4bTRYmwHFT5gqMkkAD0GQSSkIFwjqhxdM
	 ekc1H3J/b/XQ3ugDaLeOoVgHOVnotI1VUDy/SWQtbPIrZ0tHi9WtlAYezba+aEHY1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
	b=OCLrNQn+2G2TVADSsP6ZiJZd5+EV/GU8V+3niDWVOSd0mvCn/G1b02hZQe397KC3IBpZ
	 6tSJK61XV7fBvAu9Nt9ooJJ5mkfFkMZdfzS/ucvQFwGZbz+x7CleA+FPfaL6dxYmid1zV
	 nrezvNWTw1+8KbNk1A27WTHDTvDWsX3e1S/G0PLGiMoG7z8A9pPUmkS9vgnmaY+P81e6T
	 ptgad7SXzbylnNaJ8sPmhBOMm655OrAHzk4MpPIjSwXulDn7JS6hznzLY5PPq+8vecX25
	 moVxgdFyPT5SKZXVHii8SnCCzmTj5rOt/aELRZ1/WynJ36030DNLYqHsKt0BaMcYoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDE0uOaD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1EC606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1EC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZAicxbLN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDE0uOaD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGOo2019490
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=; b=ZAicxbLN8MnOWDS/
	QQoL33sxNtU3+hHfjaHfkbkLhbCvG3g7c+aJC1W7o1Lvz5I2nysPNTuaVl688XOM
	G9gqjcmzRW+aZdN6REURLhVzVZOCGRSq3K0CAcIvddCFp1GmPgYxTY4NVqIJgs40
	RTrXiFLmMJZUr1o3jemTdijBfbq6OSA7Y3r4HLhg9YTVL0S8Lr3AywmSOf768QJf
	SB4IBn89DBrP/1bHrmcb+55rvsQL2i3QxiHeEqD2+3PoE2KJVC1qvhP9ilBINkV9
	fC1VYrkyrZFPCHv7gNpsyn+vB1lp+tMJINIcrLvG2z5vJrNLbau3cvPO+SU/WcNI
	MKeE8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8gam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:50:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so2116011cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831451; x=1797436251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=TDE0uOaDAsDNfQ2NSGztsdkGHD1TsLAvR/VVPR7j6RVzezjhNh9K/IclKTYeJyc4E6
         obM7i0TwJd1hiaZ0A09kx9C6Jxr5iInGQGGZ87VzvgWdWSkgP9OyNLF1Iv313zpZ1ETM
         1XZXF4SvTMLrUqC6ifxWOjgvofTaJRWy+e/kVQJLoRC1AK97DFFD+9eoqcSEMFfuYX9p
         tUP81SScujFi3+YpIR6PwIk9Ln+txjGqsdgdknX89W4efWx6QPHLU6ZWbbKJ7vZy7Ie6
         mZnJvaBPGx4zybL+fYzI6a15LD8MXHzNlLV8LWfDWSond4Z4U7VVUuXeSwW9a2gZrk7T
         mdrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831451; x=1797436251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGxKWk24fAue+eMEgUM3DuRBCZb0OIkk3yX64KjgkgA=;
        b=bqwxaCnpbC9ploWAOOGPnB+cKPGBjIscZFojWc6+iMrZDm9bjzUh4qnXbk1g0xtHci
         38j3dGXA0usHmu5OVcudE4E3o3XqvS4qt48cNd3+4XmXEHzS/1kVxqlSO+hyQxs92oZT
         31Do4/gmyvtTWLNamlUYQ3uJ19gD5yf1IOYZ/svv9brmX40q3AXcsJOGkzZBBb+APDP/
         q7RwzTvAJJjmHSQLfr7xumxnQTqopxmNRVT//LUglvEFFutFoTGyWBjHtDLsrQM1vWQZ
         U74Ppd53VnRdm/LcCLWrLTzJ7hCv+2W84a1SRxWh9n7nIT3fU4/K6dfebGdSZnrfWvty
         u2Sw==
X-Forwarded-Encrypted: i=1; AL+hErHpdLH3zTi7O8zIAofWLetx11lyS2UPkfBHh2cGwNY5a2imvVojvkoEoiMKhDtHmHnGvPX5uj3LgerNfAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7U3pU007MwvkjBEZux8wLSL4xmwPBHJxq7puEh8Zfovs872Ls
	/unnjYqVz2EpdDcIcxUCVHrcAc64f+TXc4OQlUohv+Lzw5ot2rkba+feS6jkyLn2ir+YKp65j7P
	NUkh/JVkNR2sFbS/04ljsf30A4YGrSJPFgN8bTuI2VEUdI1LAX8t6mHItwQajj7B44DHE4zGnTY
	U=
X-Gm-Gg: AZFdTZcNXEhvFyRX75gH2QlSOcspQeSeVEGEO6nHK4I6fJPJRqFMqFgawZkhVzU3XmF
	xppb4Rr3ONCaafritje0/99StTUnXOGwwP/e1hhAzccessm/PDpIwT96rDCe6rM7IFYcFOqoa+s
	p3apJjpcmUJgd5/7R1KBWlXy9tTYNlzeZdT1kT2f2PZMQIBLPtPAdP9ZVINrzGW1kHSmo75fmB3
	5ymmOqHFA9ZGRoT3AG0hR675O0b71qDNKXp7nDcY4IviSNUBMTUta7VPjV5YdAMcKaWMWNX3KFj
	takNx7rhSorbZ3zgePfz2lA0zhkjIVhvuNDyZrQU6iJMv8xIO1WFtKAolwacYlvUZapn9tQy/+P
	ZDUj+ZUcZY9du9fjKI+xX1G9eVi9Bw2tt52qHcTrkdazUVj0mX165yzkItGPVbSQuik/maA==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990821cf.1.1796831451423;
        Wed, 09 Dec 2026 07:50:51 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr40990381cf.1.1796831450914;
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c25sm90932866b.33.2026.12.09.07.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:50:50 -0800 (PST)
Message-ID: <f6e937f7-89f6-42c3-917b-eea5bf989936@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:50:47 +0100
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
Subject: Re: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup
 failure
To: Elkin Cruz <elkin@google.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261208234604.1914264-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208234604.1914264-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX7EJLG9jrtxZE
 EFZ/PSa1bJpu2lWAcXvrKTGMzzkk5Gp39ByJd1ukfPcbi+6hI7738MlIthcp8ILiOsdYiIt0TZn
 ee26/XYJISmHWN1Ya6790aPTa6KaA9Q=
X-Proofpoint-GUID: Z7bbG1x8foWppGHIS8-zRoGGMCh2Y6LL
X-Proofpoint-ORIG-GUID: Z7bbG1x8foWppGHIS8-zRoGGMCh2Y6LL
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1978dc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=kGLJNCJRpUMKqb5lr-sA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX6h4i1SZE+0jn
 xQAxVSXFgs4zu8LqoM6j7USbPh4SPYAsQzpEJyyqTf+BNTIAwIpzgnLB6gBZ6aKuK6z3Wi5Bag8
 WYL65mrlvys6o8xRDzpbU893e1i961uClbybkFZ7G2RTMRId+f6/iloi4rzwBO3kFxoGacpAkCk
 OC1djpTlQqSgpNc7A9hK+nIw0nPHHpDh95hKHw9S7Sj59ZtEDR83anywLO9Pnj8VqOdkgoLCNTb
 B7RJd5JN4pbGsUDA43fFPugONRk1kjyJksfyJMSsruy40i4EeJcC+lAE7lca3T73TCt9QD0LMHN
 O65SH5solyHGgunMqIWDvt5azGYobl54K7amXLZ+kQ68eF1PkqqM7J7kj/UH94AhKEODp3l8Is7
 8p4pSKiYFQx64ynEcQZ0Xh0+sZZclw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090058

On 12/9/26 12:46 AM, Elkin Cruz wrote:
> In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
> other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
> instead of jumping to the err label. Because devres frees the allocated
> llcc_drv_data on probe failure, the global drv_data pointer is left
> dangling at freed memory: subsequent llcc_slice_getd() calls hit a
> use-after-free, and deferred probe retries fail immediately with -EBUSY
> at the if (!IS_ERR(drv_data)) guard.
> 
> Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
> the err label turns a deferred probe into a permanent -ENODEV error for
> concurrent consumers calling llcc_slice_getd() before probe retries.
> 
> Jump to err on platform_get_irq_optional() failure and restore drv_data
> to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.
> 
> Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
> Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
> index d0d83a317adf..74ff016e9cd0 100644
> --- a/drivers/soc/qcom/llcc-qcom.c
> +++ b/drivers/soc/qcom/llcc-qcom.c
> @@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  	}
>  
>  	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
> -	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
> -		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> -				     "failed to get IRQ resource\n");
> +	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
> +		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
> +				    "failed to get IRQ resource\n");
> +		goto err;
> +	}
>  
>  	drv_data->edac_reg_offset = cfg->edac_reg_offset;
>  	drv_data->ecc_irq_configured = cfg->irq_configured;
> @@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
>  
>  	return 0;
>  err:
> -	drv_data = ERR_PTR(-ENODEV);
> +	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);

nit:

foo ? foo : bar

can be written as

foo ?: bar

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
