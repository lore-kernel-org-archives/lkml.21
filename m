Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115360;
	b=jTxxmbZuis+uNiB5lxeav96iD1ZrWudIF08hsQzRtMHxEnQVIlfHTVzgSJmSogR26LRX
	 Taq2Y43jMoZ+JlQHlzeEUrtOCsQ23sNxzvDTnG7LzgvFbOOGb35Cwp9FvY2npsm6N4cB1
	 pdsKh9GHDl+w1/3tkgoW74MGgaHWlP68E9zrfc9rREonvvz5n8hV93fhMxIWaPnlhrri0
	 8jHYIFKl3XudjycaDF67V496qXvzQwkGhAyrjdD+J3V/1HRd4glg6fRlumnLz7KMpRzIj
	 Rf6j6J1hIzpOEfh42CaEwjQuCKhb4j1D6BoSyYSm4nW4JpfTuF6bCQdhu5J2raDLgGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
	b=yhYAHDthSuzSHssWy868br50c3MqGyEwc9comhxxcJkucqQRA94cmxdPmUco2QACRXjH
	 26uhI8iJhGXRdcnnSMcfW5lZd/MAlpeEmybgz0sv2sxGRWaNzSEMrkB3n6A/O8uBa9xr5
	 z0zy8GNyaf4V2mR59/cUpdGmKSzZm/tarBPp1imPsM/3s2VZSfSpumvE7u5GrpQZOAswW
	 daLFXcOad6is30QFOryJpl+CEwZAKw94+2kZ5MgoHW+fprQg3MCmgNzOIS0v8b76AYCaW
	 153DY0E76OfEAmAgZqWyG+HmWFlb41WfbRKJACxdR1vSpndpiDKjH4FKT6NJ41WzpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akplaa5c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE759606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akplaa5c
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157XCM3936135
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:55:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=; b=iSRNYLxs2gieL55x
	hOlGY3QvyyHbpUM65v+e7JtTf7ul64S8ngye6ZWBH1BcrFS3Nh42mL+np3A8XQq8
	pepPBdrCOSPDypsKX3HOsMbvp50nzg1burv5FrEoF7oXsDetTYhJExSzIkF+2rCx
	p2z0QiMX9rCRoyZBqS1oZph7eemHw9ysftIUTraV3z/5NjOoSK+yfgvWREyn4p9L
	6ljMoUT7nAe7edgxulbzXJUDdBECf1Uv1aiaryoiR+REHAKkW7Fhy/NAcfzBou8X
	X80tmNF3wP87+Te6jFEBpAbZU2jI5NiTljEoLUmRHPt252bteYYC/Cm6I4qnP2RR
	IqJvfg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0vn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:55:59 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so12954296eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115358; x=1796720158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=akplaa5crWhCw+Yc2mzsPpTygJek1U2Df03fXehob9Y7tECwiChqGqnPtmk/PiZw34
         vY/lBnmeR/P8H2b7Ke7dWlOnbgAhLSTYSet079Tp26yBXMhRuc+ZgNb2zSa9In9xls3p
         8A04B2Fg6teDj29aYAZZ/eGlDXxDNP92xQIAn8Y8E4Wy0Gw7mhcLgk9QWQS/Dji1Z1WI
         aGiT3uEXUxpCMjeGXCWlR3M1/VSu/zEHVvgmnjEgf8OJWfgInUT0BXjkZZ0mzOM78i7k
         y+4HoLh6iv44hPMxMP0Qjrb3/RnrqsNEKzUSt70glNy5ULZ7mkg/XKZ3TuYbFWak6U5w
         eFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115358; x=1796720158;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=rEK5nCVgk0EiHwOA8Wq15mUpuCxvhQ951PU4aHLWSHww/E0fp6c1gtecpTMl5bQ4/F
         IrJG9EwT+vOScn9b5k7UfjRrMUsYsmPDPA3pFVCYKXQprElWd0Cdm56UjPPJ4GiVTMyh
         JLxjwDUgsPucmRtSPqNHSD+rBq2ccQYq8IsGVvSlPz+yCj4lmnXTI6vI9aRVuQyWYoQ1
         f4lWVI65JR+1Agr79yJIi2mgw142sZLVE+X6FMSww7UMftFODEwj5Wtkr1grNhiOIb+S
         BB6vDQScUC9aplFe3wznYkZM56xXDwxaeK8IGLzYvfNlTfY3htsbcxkWmmv6E0ddh8Bn
         OnrA==
X-Forwarded-Encrypted: i=1; AL+hErEmQfuWwS84o6ljlk66+h/kUSp8fPpiNy9kAYMQI58gKI0vKRuhv3WyS+/Oad3vjyeC8loc/wGAQrckJCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XSlEq3lhZzi+cb7/RQXGaIIjIe8xXbJPSo2YBHyIbYdC5qxXK
	WHi+NWH3PyZjpLrHN2B0kTpel+RU2lLMOA7jtc7ZkIuPsN6rVucIwJpWD2FDXafsG+7i53eoRmA
	gpUXb7hOFcIHcjEkdSQ/ULpq4PWWhVSjWUN7JCp0CtqbebT1Q/sflxcGdHVE0FpIRMgg=
X-Gm-Gg: AZFdTZcn5bLYTqZslk2pW459uA6/6iBejJrwADOG8T8INTInj/vyH/lukEslSjuP75C
	at79V4/6+/Pd4nHFMO6GhukYVQy/Lfi60i95Nq4FqAAcUeOuZyPZHmP3rgebEauZj4uvjYyLplr
	ovwX1x1gH5i6CHTXcrZ51Vm0iyR+MGwqxiTPStPIW10iofclAiy+kPoYKgik9kYEXkpdG5B0fmm
	WBOClCOXGcVKSPa2mAxPZhFgaUxkGT9ZY+zJtqwuLhYSjbEYb4g80aHJtqsrRfTWjMAyeUjzmUE
	E0O14Hbs2C75N0oqGCEPoCxGRwIO1bBRmuQ1KEC/t0MifHYwJg/jlCuhpKa2USRzfhQS5Fu+ogt
	3ONVbH1OlxJ452KgcqCn4Ujl3l1ruHKs2ULA0VUcbEcdsfsqipzPuEa5nU/edFFydMamIOF8b+m
	eRFio=
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167360eec.7.1796115358533;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167345eec.7.1796115358040;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
Received: from [10.204.100.41] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm101101329eec.16.2026.12.01.00.55.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:55:57 -0800 (PST)
Message-ID: <ae6f35d3-03e3-82d9-3645-6bfe4cdd065b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:25:51 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v5 1/2] media: venus: hfi: disable IRQ before freeing HFI
 device
Content-Language: en-US
To: Myeonghun Pak <mhun512@gmail.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261023223635.3c895c4752c4-1-mhun512@gmail.com>
 <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: M6QlOMDOVhswWKsdue4NQMrqphgg4VOu
X-Proofpoint-GUID: M6QlOMDOVhswWKsdue4NQMrqphgg4VOu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfXwkaAIZNm1PUT
 y/wENe1tt0DdbtBpxp5OQAXFlJtW8H55JqpGDp8M7P2FoczXMX3bS/yv5jKDTlphi0z2ad2ctgv
 o6ci41nU7zIWOU76JYWSfRk8xEs3s9M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX8vXMTT4+ABvs
 7fCDgCzWXr/sZRujJqcNCUhlN4/3oUJHDYPHUR7bUl/7lvduq0za6VZqvUAgh3hAUnSYZXE7B7Z
 3SW+nGVcqY/Oa5zdR4bclWcvDSV1igtTMFlc8ymuiolic1CqezOEfHEQKPzmiVakepSMuAUATlY
 61yfHyZ24SUN8jDSfMfX5WGUgc9CqxcoxJc0VrfVF+dR3TrH7VhSeHH2Ia2+w1/aofbZX3TNlGE
 wmjUTdFmNcLrAw2txwpTSS2pC0CagT6KG06YEmILQl+NS7IWVUsOYujol9dWCeb4k8j4/AWyf8f
 1hOkcvCp0gGlyJ0AQTIT+0wp6gEGmhbuDNJjlSITnBHq3JmaiiI3KXa6aIW/vM3bslZizOzOHI9
 qIrhuF/8VoygkxOIctRmSMkDQ/3/PunrP82pbQLZWICVAtw+enJRLRJ4gGAIW+fyuX8EFWFe3YE
 m0JbWqsH/wyqtNc7S9g==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e8b9f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=oHauYeV7cRVRJoA7zsUA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010035


On 10/24/2026 8:10 AM, Myeonghun Pak wrote:
> venus_hfi_destroy() frees hdev and its interface queues before disabling
> the IRQ. A handler that already loaded core->priv can therefore access
> freed state even after core->priv is cleared.
>
> Move disable_irq() before clearing core->priv and releasing HFI state so
> both the hard and threaded handlers have completed before teardown.
>
> Fixes: d96d3f30c0f2 ("[media] media: venus: hfi: add Venus HFI files")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260612103333.5585D1F000E9@smtp.kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: LLM

Checkpatch reports an error for the Assisted-by: LLM tag:

WARNING: Non-standard signature: Assisted-by:
#18:
Assisted-by: LLM
ERROR: Unrecognized email address: 'LLM'
#18:
Assisted-by: LLM
total: 1 errors, 1 warnings, 0 checks, 12 lines checked

> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/venus/hfi_venus.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/venus/hfi_venus.c b/drivers/media/platform/qcom/venus/hfi_venus.c
> index bd82066bb6e77f68ac3fe1440a8b5429ad62a192..e7e4e78a186adaa7fd80deeb094ed53d54f27ba6 100644
> --- a/drivers/media/platform/qcom/venus/hfi_venus.c
> +++ b/drivers/media/platform/qcom/venus/hfi_venus.c
> @@ -1689,11 +1689,11 @@ void venus_hfi_destroy(struct venus_core *core)
>  {
>  	struct venus_hfi_device *hdev = to_hfi_priv(core);
>  
> +	disable_irq(core->irq);
>  	core->priv = NULL;
>  	venus_interface_queues_release(hdev);
>  	mutex_destroy(&hdev->lock);
>  	kfree(hdev);
> -	disable_irq(core->irq);
>  	core->ops = NULL;
>  }
>  
