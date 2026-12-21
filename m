Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847462;
	b=uzJe8PqCgAoK7jXWU8FbPZQCbUkaSB7eBXVPnrS1XQFI6UJSIyYtxpcaEOIK5yqg/3Uh
	 gbgMQhbjarz+DckXU7iK/LN+t4FYAvJPYXFIP9ukoiD9X1PHoC+tChVRz82vHIYGJMvTh
	 VwEa+VFWwWIo2fbh/mEok2Fn/XDIgBGKN6qHXZnjZw86uE7/e//xQR+5Mj8X1KSi/rKf8
	 qyUrENLeFQouHU3eTz5hGjNP0w9BwSOR39jnfODGN9AM9QHX8Gm94YoCHgAdrl5w7kQck
	 ihAYlZeifIkB/cK8xpof9VbpjqQ0BzsKFYvkfGQZ+DsxzMtMJxIg/g7kgH3YSICwlZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
	b=sja74k3zC8EGIOeFrS4I6FUYIMbpScpKLRJ1TtvThD8e1ccyyr4svDR2dHL1rhvgbd5T
	 XDhxrIUeBhp0USKh3bRSSGUouU+I096FmJTMA9z0X/e/0lrup/L+0OMOUOlZND+537jg5
	 vL3YNkpqRkyA7tJ2LHHQkZjjo+T6uLjTsStzRhbhU80xb0uIPBII3DkPa7VAw6JbEb+au
	 yLuNHLDB1JnemXB0DDEQCuBzx5I9ONUcls3RO+4l6F+NY5hiQT6AURLOoxRrlt0FzKZeK
	 lbMIX7iyEo2fekgsqKvwJAz2tf2EJBciuxJRvypPCBISmiG1J5/6D/uFxvfFkhZuRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4CE606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZojWQfmK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCTqw0fA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9olVV118684
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=; b=ZojWQfmKQ1A4X4jf
	cbztiwJyy5j+b3IIvc07f8gdKvb4GN9DhUfi7StJirh+VcIR+8DWXMTTm5XvkK44
	gWqMQ5a+wGfv45SR1K4UuPhrsTUw2+60ePeSbx39fFQQ1H6zbrIQjIsTSCYYRvEE
	Z8JQewPxxZgvcsSmSI6rp4gy0jpc5ar8ukllO0dtIoW7L6iy46PDMYj7RM3pznhi
	jfQQt0s3jXe611EhJjKInPhZidR8MEJsZUxcSuMkzpUc+O3s4JS/JsrObRgqdGkl
	KPpVuT5QOlAvngimjFLgTj9097J26LrOGwx7Y1SGr1HfLVRZLsKtmg7EWm+pUueo
	NcDn6w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5jpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so2796328a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847445; x=1798452245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=NCTqw0fAfX5RHIzbJnWBITha8RF0vCvpVEZD8iPieiw4+HdsIDQHwalQARh6QFJWiK
         /OgzrJO0fnA1j6LghCEwFgej07XXESz9/bobOte9JInQvjbUT2zpF3Kxmb+y8VphWa1M
         wKdaLJNwTkwSbbj8XZL9ia72lxD5wlYgRl9+RRmi93MrocSCjKyGK0QwZhcbIO0NNtya
         JTZzMD6iYdmmy18gsXaARQiC1GnCNBX9W0kAIKgbPYthBvqEvOrslADCcniPCH0qIGcL
         L0RHnH4puP4P/rkUSYA1zMpcx3tupWdC2HrNvCcZqyxxiG/GqG9Wfe7+E3YnIwNQ+xE7
         3IdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847445; x=1798452245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jygXCESTgUKJaHmlEbkYcXn39N4ihf7eqN3z9BQ+YY=;
        b=LzHQ6qKw/0QWeANnXzT/ItxJXGNq0RJFEoyp3wEgM2WB7CpVifBi9dHn5vglMHhTVN
         ItRmgcW2x9eQdjAUIkmpeYyIIWyBa7zeW3jq4EfB+CQkqu+Fw30agbhrzC4IcKjVastu
         7iI7VQZZXC1FI8/gTQNjVsPCyLuYItlpnx0Oaldoss9AI3DPObgD+k7vL9d2vlT/yPZr
         pI9LCJBa3NlIzt6ggGa8MPW77Twpg8g/rt6z096vLDce1H4TqsY2DxAqvzvV4QrBJoGc
         r5qSZUQn+nfTZRT4c3Pg8VolqRPDsx6jUU8UyTXHocRAseRwAp2pCfNy2GM/16mpY1rC
         aKwg==
X-Forwarded-Encrypted: i=1; AL+hErFZjtnvs/bB448lxbzr1aetok0xkXa98RmCn9TmwqH0Z4EMOH5VquAzvcjXFXi3CANfOQKQhyoeuByHjz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8c0VT4R4H0uM/gDEspWcNdxClDDzihiRg5B7EUSh57+i0Bksg
	qEKVsJ2RHmInGm9kQHQxq3XeaTjFI0Nxn9/rHJeDky/lB/rRzff4tdebnG+xLyAs70CZtGXBHwF
	gFVTsyFoM41d2JgP29gKXXZumc2EvHxfR8gD3rATev2gcNaogJ7hlgH6/IIyeJAJ61rY=
X-Gm-Gg: AZFdTZf08pctOK/CCX8bvNRP63EqKa0yv6AtnKPdeNGFRpKUYKpD6Kc/NDRrhYTlTaj
	8GraTNRo6j4Sy6dDrZqvNAKBYaQas3UJEhY7FuOkXCRvI2856ZADb9a6hxUl5iehKNcnwvb3/GD
	ls5JmqXSXoqkNMzpbLugWTS9Aw3YTaqF2hqyFUKHYs/yiPRi3IT42P2nvFUkjVU0OTNn0adZ13e
	SsKHmWU3AkTJLJjxaqROJ9hFQ6Ifh2EbwOUn6bFUN0lKw+fl15ErCaAZoddrBzwAL6V7vR09I6J
	KeBkxMmdmEYb6XcXoArDpICin4rcvGQGWuilelJpgQZql8MFyX/EMmb6lLIbQfozpwJqdQggw0b
	d+9lyzPIXLD1B0xSNfc9jCu/T5jBSLcjM+//qMT7vGEDRgCcUcZykMUeA3gZFybMBhUWrzHFCmt
	4KQDfV/3e975XPNQw=
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298100637.30.1797847444986;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:6a20:258a:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-42cb678a50bmr6298071637.30.1797847444493;
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm5472445a12.6.2026.12.21.02.04.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:04:04 -0800 (PST)
Message-ID: <bceb70fe-5ac8-4838-b493-5ac74e50b60e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:33:59 +0530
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
Subject: Re: [PATCH v5 2/3] tpm: Introduce Qualcomm TPM driver
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-2-3d9321ace107@oss.qualcomm.com>
 <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <179757825319.126338.2950667791858631824.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9XWP7YC2mto/
 GtAteSEDPE79UUSRT6/ErpX/deKIKei8AaUyOmcBPdZg4eZ4yKiuX3ZpUkwIqGJgJNLZMYPMC5W
 jFRirqdJ7gIa+XN8bOtn0xpv0lShptQ=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28f995 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=siBYS7QW6h_FrHcN3m8A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 1IcDiV5PhcC4N0SgTpQ9SK34DhAy_NFT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXziVdj1xSP7xK
 tsdCR+V9ExvdrcynID8cANMlGlr9+IVryF2L1Ux9bkisC4Xo/BrOesq0sDKPovf2vV03Cundl7S
 31LW7MRyZsbZLbLBX5L/yXClgoKA3NxH3YHm/lmxiJ1x2n3X+x+Z10sG9H9KSx0gDlJTYWqusaE
 Zr34HotU7QCQtf+wvRWxPgBGOqz3DULoVRG4oeDLtEn13vUl7KWvxJSL3AYeA7Bv2tQZexzrhpp
 TETn1qPjdhdDBM4wRU64JXr2jgUHqF8LEu9AtbmzyWEldAXlptjI7AM0UQqBBFKDif4+fxSXAfi
 KwX2PIU213OdbF2y37Z9xbO/XkoQ/UZr23Gry99ctCyNwh2xQ0pEAnl4Wq9C+j3sFYN8LqycRBX
 BFgnGbK8dbBq7ZnGC5jNkrV6Yl7sFP38KcWUGgbhOrwXqc7wsN3Whhp1m3srM6hfQ8qR/XVVLD6
 ghNlMCGyqCTQQ264Ifw==
X-Proofpoint-GUID: 1IcDiV5PhcC4N0SgTpQ9SK34DhAy_NFT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

>> +static int tpm_qcom_cmd_ready(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_START);
> 
> As per your reply to Amir on v2, TRANSFER_START is only an optimization hint
> for the dTPM SPI transfer. Do we really want to fail every TPM command if
> it fails? tpm_try_transmit() aborts the command on a cmd_ready() error,
> while the go_idle() return value is ignored anyway.

Yes, it's an optimization command and I wanted to understand why the
optimization fails so kept return value in recent revision.
To make overall feature work without optimzation, will drop return val.
For go_idle, even after returning value still TPM layer won't honor so
it's no-op.

>> +}
>> +
>> +static int tpm_qcom_go_idle(struct tpm_chip *chip)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +
>> +	if (!pvt_data->is_dtpm)
>> +		return 0;
>> +
>> +	return tpm_qcom_transfer(pvt_data, QCOMTEE_TPM_TRANSFER_END);
>> +}
>> +
>> +/*
>> + * The raw TPM2 command in @buf is sent directly as send_command's UBUF-in
>> + * param and the raw TPM2 response is read back from its UBUF-out param.
>> + */
>> +static int tpm_qcom_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz,
>> +			 size_t cmd_len)
>> +{
>> +	struct tpm_qcom_private *pvt_data = dev_get_drvdata(chip->dev.parent);
>> +	struct tpm_header *header = (struct tpm_header *)buf;
>> +	size_t resp_len = min_t(size_t, bufsiz, TPM_QCOM_REQ_RSP_SIZE);
>> +	int ret;
>> +
>> +	if (cmd_len > TPM_QCOM_REQ_RSP_SIZE)
>> +		return -EIO;
>> +
>> +	u8 *response __free(kfree) = kzalloc(resp_len, GFP_KERNEL);
> 
> This bounce buffer isn't needed. qcomtee copies the input UBUF into its message
> before the invocation and copies the output UBUF back only after it
> completes, so you can rather pass @buf directly for both:
> 
> 	ret = tpm_qcom_send_command(pvt_data, buf, cmd_len, buf, &resp_len);
> 
> and drop the kzalloc() and memcpy() below.
Sure.

-- 
Regards
Kuldeep

