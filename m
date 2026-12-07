Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642632;
	b=imWoVMZbfAdMy61SYAbBu09UOHVoTioUXv5LfTyZ/J8hKjZOkQ4UnvyHsWuXEetHxils
	 YKpT5LDfDyOH6Yysaywuz8v+7CgU46xH0INvHYIGn1+P0CkuRv5FvNeu5tlqI8WV3J3dW
	 dFRRiBz1lPdm7wSVb2svor1ZNy1yRPwJRXkxOJWLwGrujQScZYpxirn3hOrvGtUDT0RAP
	 5CJsr+qbs5hhoiNA6sbLx5TIlAaeXIsHtLNdKxaZzb493fsMs66sT+Lw6LrxYSgdAqJbw
	 FMSUq921UCXCkH2nx0Ii457UaoqgHczVuqdjdlcgK0NyX3liKkBnDmdWpxLlchNcu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
	b=sYZqtGvTXVn9g9uh3Pwz7LT9aWvFajOntyH7y5FYoPOBfMQopfqAlLaAkXAvOq27t7gZ
	 TyTiV5QuKkABFTLY6LYOFDAvAPlKRICOkFk5Fgfo7r8JqNR7QeUPLSCVd2hVFnItRdIXD
	 MTxHpGz6JTNnr+2XRt/9hyHhj6tgjTAWZSUOCwZo+/MCLCTeR7bz4UWH55/cFz4VSnPG1
	 pBcd8wq1pwy4deLBvieU19ZoKha3i8xexzHgXChD6B/fxYcYt/nLGNAsw5jlH8mj8GQm8
	 i6sbUOqLe942GuVLf1wF3RmK70lXvXnCT2HOzOJzkwZkdcSnstG9MppCRxRBCJvrY9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BJWs/bi1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A36606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A36606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJWs/bi1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFia3347555
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=; b=LdnpZlP8Km/5kHtl
	wRjxlV6oAgs5Tq4O+vdKMMjwRUr/GFR98JI4XBG/QulBrOJdW1fe7mm4J5YHgo3K
	/F0673yD+lCLuVvy0t7SkQhOs59IHll68oaohNMt/R9AT9GsFhSdsID4DQIIMOIx
	3H21ymD8aAIpzC/HH546CHcAV/r1PqjYmOY6SrdMv9cgn2jXwWiMtpAPCezN6dKd
	liFNYuXn+nfWKyih3hf7n/Dz8mk1v8zyMqh2gM0xHB6zf4U4uUkWPju779/Y52AL
	Sh0az2Mcz4tKU83ijWG/H5+e28j0rPENwC2AfbRaIdQsr78VGyRIHIMUSyKSNfLG
	3muYEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk573g1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:23:51 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so30941905ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796642631; x=1797247431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=BJWs/bi1cqJsCsDY1726OFJycILdSL5YEMRrfQ5ZBHLKGzucQH0GuRUM4Db67Rw1rU
         oIc0OEVUfUa5BYkKub+ON3/xKr9gDjhGXIXXbuURx0kwftIqezx92AgumXy91m+I47mr
         NbaDG1glElzcgBvuXhyo1WKVquHDL5jgzmP/X0Uon1GiwoYvx7JFQs77PWRHVcWX6TbH
         WImSc3p+6+fe7QXKWkXgzKgALkjEeGr7pYGZqNL9oAXybrkT0z6YgcekVf0uVWztJEu1
         TcDLclnO+j4DE1I7AZCf6jxF1qzSzy4X9Wc5IftkUDoA2z2/a95tGiD61PaJqdufqIPQ
         /nbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642631; x=1797247431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=i6nOE5PIoZfegrYUPtjCxL2WllbR+x1IYutYPgdse4E9wnpzplMSHRNM1Z8yO6JUfj
         0kWl3paHs4rNFGjr8sJrmLIz6uZumai4tPCm+0hKt1r5wUNj5e/UvMUBMaZQnRNvxoq2
         kLQUjqMYayCUq/Z1GZ8H0lMjJ9uylo7taVOXNZjkYUmgfxinL2QCBUXrYv4Srj6Fi36O
         CID+viAGXVQ6AuVMDnUb5xnbqmKiTL5cJpi+vfGeFDnj44GM/dQi+lNAlyDP0xvkyqte
         HFzZpmJz+uF2+edouOeYko95eaiSIzbIl+DrwErS9BfjMP21YtXW0ixiZgeU1WvTDUQT
         s6aA==
X-Forwarded-Encrypted: i=1; AL+hErFS63rFMUpJFNV8meCBFvbq9zalruziDPWKZyck9mzsSNPkIVMmPp0jE1skMFrmu7YcvEsZgHfuulOteAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSNvIF6YP6sfKxesELCwPhlumFq4/Ku2Xv3CTu4yW8BmJgFCnt
	+nfZKZJSTgG416VXsH11+xV5LwtQV9F5eyKq32I0ERPVUnhPBfiaY/O3Lt/GNIb5mh3VFaymTJp
	ntZM91ZHlfI0V2wpRNeL9zN48nJ4Wrq/SbiupDAXokdzsX92dK7C2F6Ps4dguJXsBOzE=
X-Gm-Gg: AZFdTZd4QqSlp8cjWOCfUT3C78ziOVmN+BSs46RUHPYSDz+aty2pnfX3u2HLzQ12NVw
	vDQ/RsAnhK8qdSqV0FbWb94O3uk8Fs3sIZDweB8TR6vssts+baoQ2jCWYUr0p0G8wx0l9tmjVKV
	luOawZlbrEfO1Y5qcQNE9NE17jrHnMMnf8CGMaol0/qKh/4eLb80rEb8/FhZsgqRugDo3BXVItr
	NreU/SgbpoBo2FAhNaWbUw2484v0FI55ILMydfYFmSlF3BwUlubX8f7a9QWR9ON4mq8KBVz1osX
	nIwitj02kw1gvc0ie/UulBIzEXKVw0Fx+qWS6XoVwj9JlsR7dgW3Lmcz80XJZHH5iMCT9DxIJEd
	qcHHBh8ChdqWUNgXEiEww7+tjNZlvcqftmb/c7T949gffq+q9TwnlrqrzJCXXm81Iu6q6h0Ucl+
	lJLfu9/fzrSA==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107714085ad.56.1796642630742;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107713865ad.56.1796642630262;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm48351645ad.14.2026.12.07.03.23.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <388c086f-4d92-4300-95ef-a2db4b65f284@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:53:43 +0530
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
Subject: Re: [PATCH v8 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
 <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
 <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX6gi/DNh5elfW
 EeJatg2hEy97Z0UzsOmf4oPWXq8hFb2jmCtm7X6qUCfPQq1etUtX63vbloK3tH6UbyOs8c8GbWF
 bR67mI0i8tFP+G7F9DpvPcObAxfHKLk=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b169747 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=DXxPkaFuUzSoxxUtQIkA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: qW8yVWkyKKs8Mb9RLzgmhe3vrEZFm0fM
X-Proofpoint-ORIG-GUID: qW8yVWkyKKs8Mb9RLzgmhe3vrEZFm0fM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX1XygTVnvztau
 bavxLLOqtp+5fvh3tBPnSbLm0aRmTc9M1Iy96WQwE8b4Hgsb9HzDAi1pW93TR6BTMNY4w0dli5f
 PzAYzhZi65/44glVlqcJDoIzLMrripGIU+z2+V7JsJfO6xWBQKGO85f3WZHttvFFMPc+J7paZ5x
 o9RppfLwJ8GMQ0U9B01CgI/Lu2/94Rpgbrgyr5ADYVVeG5t1z+O4GC04q1bg5pFD+xyXw0rvSDP
 27u9XRB246rlMxR2cLxtLLv/4IFBidkAwuoA69e4uI45h+RNbbo0jhj3rPqtfeDDa4cA+DyeZ/Z
 Kw6yUP0yzrihg4Nud/I84Gucc70mQk+GkFWXpSJOOTydUQnJVk2Q1TEsrSmqk2VBDHu/dhlaOq6
 6Qr0VyhVdqV51PmNjIb6v7zLywqO36KCbMVBtp/BN2W8HhFHADaDfJ8oGSvO2kSbtnbc0R/qE9j
 HrkmTrbeWU11x3pbSvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035



On 12/4/2026 11:35 PM, Mark Brown wrote:
>> The VA decimators can currently capture audio only from DMIC inputs.
>> Add support for routing audio from SoundWire microphone (SMIC) inputs
>> as well.
> 
>> +static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
>> +				struct snd_ctl_elem_value *ucontrol)
>> +{
>> +	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
>> +	struct snd_soc_component *component =
>> +		snd_soc_dapm_to_component(widget->dapm);
>> +	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
>> +	unsigned int val;
>> +	u16 mic_sel_reg;
>> +
>> +	val = ucontrol->value.enumerated.item[0];
> 
> ...
> 
>> +	/*
>> +	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
>> +	 * has to follow it. When both sub muxes have an input selected the
>> +	 * decimator stays powered across the switch, so va_macro_enable_dec()
>> +	 * does not run and would leave ADC_DMIC_SEL on the previous domain.
>> +	 */
>> +	snd_soc_component_update_bits(component, mic_sel_reg,
>> +				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
>> +				      val ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
>> +					    CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
> 
> The value ends up being constrained by this ternery but we should really
> validate the enum passed in from userspace.  Should we also have some
> sync with DAPM here - I think these get read during power up?


Agreed on both, will fix in v9.

will add the "if (val >= e->items) return -EINVAL;" check that
tx_macro_put_dec_enum() does, and yes, these are read during power up 
va_macro_enable_dec() resolves ADC_DMIC_SEL at PRE_PMU from 
is_amic_enabled().

So in v9 the put callback calls snd_soc_dapm_put_enum_double() first and 
only programs ADC_DMIC_SELonce it succeeds, using the same 
is_amic_enabled() read instead of the raw ucontrol value.

Thanks,
Rafi

> 

