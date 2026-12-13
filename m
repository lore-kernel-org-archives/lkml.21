Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170706;
	b=biVN3MHWuvKnCcgbFXzV13l1193Uqir0E510I/s3Ay+bpawwXnEChHB8y+W6OLC+qNc+
	 v6v0ycaEdr92cIaU1KhRGNxSTG3Iaxaw9Umu9SjWIWGovSqJfGxzWxKJIn7eabqlCEGOi
	 U2/snvtluomBa2fT7US/JWSO9CdEHCIwP5pKzSQse2Bql//Fe4mZjc9/MTHUHQGFbqK+v
	 fAkL0DJ3teKhjt29MQSp39idfMI5JGCsNQT3yplNeNhRKqWYGD8vJNgewiowkLH7BHw+Y
	 d8V/5ovPELSm1bOiZiXqU01p+f5b78wMWDoz8m3V+1uTC4DL6xXDfJ6cZGksjHkH/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
	b=I9go3TadY/ZKtRd574SZOdFVbZSDskJVrOXc/5EB8o1Td11ccpeuCLx2OfdhIsZuMnJl
	 fvsCC1boCcNaGnBlNW8MaYSfA010d48lf+hs7MQ7P/cb7z3UBLNRhK2j4DGRwOaMGFAFH
	 qIjx3Vq2C9Zt6JTEd6EzB933zYlriLopPiAYQ59KCX9fwBhokpRCjHyfDI6qumH/6VciE
	 8/WbFwIf9KLPG/V2Dwbx+jOUfHP7lG4B/3B8k6+xcUqTuWxxus6tI6jTmmzKtU65YK0h3
	 0vlHrNm00kAT3JgaAozZscUlP1nYSzLOiALzG+PK4tuWHZ/Uem1LbtT5yv27aDUdjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D208606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D208606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNk1TU441579
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=OU5FrwkOyQIAkOSm
	VW3pawCePlpX3FuGj4ZLiM4RgYse5wOSHLexpH0Suz/i+xXuLN3lZX28vmRdEL+N
	NUPQ15LF8HgXsQ1J886chWQp+WtZTg5P2U6tmb3VU1v7jpEurk505ysvP3PdchKH
	sfVZEOwCo8DGBmkx97r0M7X+T/MGu265I51VPw8A+PHUzGDbJ2ZXUOZdZu4I7G0B
	CnGfvSVd6DAk2JtzCQt6q6cizXIJtj2gjrJEDjoZP1QB67OGsFV+zJVm3zWBVHzr
	du1ZwOvSbzLpn6iY1wHNifscyqbNvp4dvJuaGegSDsrOuvVjmdFvBAiibwAfYLC5
	UjE/zQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdarxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040056fd0so14748355ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797170703; x=1797775503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=WujZBGrgrOeE5tKGGMLl3c7NTui6aocwVIhbaji3N89xDeM8XoIriqovWfxCraOkMm
         v/BqnLuZGeMlVhjIJ5ZT5pTFewzEbGnvznnCBHGUJQQZQqOLVNAAopexsz1lehV/VFw7
         cLkiDAnDeNXdVaPSJgAHnfh0LYjeHq7y95n4FHIuBlHTEqCA6tOWaRqrKLPmyJ8OTHau
         /1DlRagRrSAuns1wLlvkveW7DPuI6/QUgNJKhNy83PSgOhp9wGHdxutQfX+hpSR55FLt
         zjgIrcBscAbinfrL5Rnc1BugtP5f/FnnIP7XqMLPFMYz4cv7hde848e613JxAvTzsJPx
         yEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170703; x=1797775503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=xOf238s8y9L7n1AwwGUUFKsB0dbB3QScEz8jYAFRWrDLhoUjbDhH4pw+eaLYG933FK
         /sQAZBatv3fMQDzThUX299TMPkc6GzqZZv/sjeFSgrEEVBndiIpZv40dNlvCiZJgknr3
         52yLMp4JOJsHcxvwaWsiybnVV1k8x91QnXLsSLNIDq+nTOflRzfOheF5vIz/iKgWZVo/
         UVFXYH3uO9ult1bOvNeIEOnxaRmrFn5BJpnQI9skkv2MTBH5x5IirqXdCejlp8JRhdSA
         WXoLVmEsV72UNlCUhljz2VRPjOOoeMSdjDMkLe//Ra186xlUGOh16WOM+3d2Dmbk7ysu
         UJ/A==
X-Forwarded-Encrypted: i=1; AL+hErHj6BrFQhIggg5L21PyWbKnoLV+Fpk2SD3dt5X14wJPlizlGGnRefKfpVRlSYBIhY13Y6Yfaf2T4pQZ4lk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8UgbCGa/NgIHhjn+8ZHSDah5UNtVgRSaAKugjRKYgOcv8OMOm
	fU9q4dZyNgARfH5rss3GRHibosBF6cp9qG3/IOw39JCIHIGXZE1HgnysePTUBWzNrtMbdvnV4Yn
	ENPLX+E/u4gRWO7u2vuCcFdMUBZjeFmstToh9YG3bd2y1klum9h5NoqjiW/nRfliQAMw=
X-Gm-Gg: AZFdTZfY1TXaQih0lbDTqUL/nG0MD7X0pKY9XlPKMwGLidYy72IjCR3xVzYq+7RE0Yg
	gfi5v2Okg6S4A0rqnLN4COBnAfwsIEJcorK53nsWR6EZinHy2PsA31VOYC+/IrR5iqasOnRMk8v
	Iv3aHoT9U8VHLVrLDCK7CPNhXsKk1Ed/cUk4gnHP8goJU1FmRwZJE/1jz5MZ4lQRhHUIzoNcsS/
	dMMJQGGPWZ3E2mGPzEIkzWDqNYEvxUWcl4DQMjJPBumuxSDTm69hG44F/TTxtP3N1gsc27UcE2T
	UOMyNsECNde7UwdlsTghzWLe8JkHfbxSm4ZgAwEq6sFbFi9O0tBxFYnYdUiiz1JvIpKS/QET8/S
	jGh8M+dceX8CnMnrb0FgsnS0y68j6uR9vIdGcL/NcwcPheSDF7gzAQlXUVANClgRB/0XkUrCkW9
	+00CzZFNUDUEsjCaM3llTTC6yJitZsF/0=
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639328a91.28.1797170703358;
        Sun, 13 Dec 2026 06:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639293a91.28.1797170702723;
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm7225011a91.3.2026.12.13.06.04.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Message-ID: <0b7991b8-cfb0-4c90-8cb1-65c4b379bcb5@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:04:56 +0800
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
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
To: venkat.yadlapati@yahoo.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX5nzNSvS/HMi4
 knGunp2VY0y7YmT7HoQQqbF0FYvlt+mrvrYDqHA75k7twr5QFkwNAhkHHQGRpRzy9s/68WOdr6x
 vdbamHo+6HbdmDyJNqbW0lYIRPkI6DsPRB0FaiAlyFIpoftfExDQq4tcRq9F6h8LGdmgpsKNdzx
 aczWewY1GJ60Z31kubHVR5Spf7J20ACyDbvXtGaA9B0vJz8EejrJTPN6X59cMhNrUEhn9fiRPtm
 HcMTzvvgyITE11L/jVNSZnQCIWFkgs36lHR+yQsGAG0H/nQs35cBq2jVa05eONW1DPL3lntPvZD
 QMOdahvzbuNRQSb4l9FNH0YxMoMAB5XAdnVZ72JzLkiiNluzM43PffeS2gvcORCUJppxE9R35v6
 5zrB9Xy4O6na8dkDJgyRdTkXOPRy8e9+Dt8YBBG5NjkudAReD0Vvz0OqBWT+jr2Uhdp7ahidH3m
 yAukPFlmJsditqQSVjw==
X-Proofpoint-ORIG-GUID: hd-8BruDoyuac7dPeh1iSyAw47yrIjp0
X-Proofpoint-GUID: hd-8BruDoyuac7dPeh1iSyAw47yrIjp0
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1ea610 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=CjxXgO3LAAAA:8 a=z_KsGiDwOmaPx3t-o38A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX3NqTtySc2Cpg
 LU4RPqzqNs1CGSWZ5rRa3FKo+k+ijAMLLlKRJnJW8wHoxK0JB6bZJyd3r5Ojkvs0GI2SJuWW3aw
 RMSucuMAwvCGCPti/yIGL07BQJjCGDg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130054

On 12/13/2026 4:33 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Raise the maximum number of register ranges to three.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b..3cb32c1a84b8 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
>   
>     reg:
>       minItems: 1
> -    maxItems: 2
> +    maxItems: 3

Sashiko's comment on the compatible makes sense to me; could you
please take a look?

https://sashiko.dev/#/patchset/20261213-aries-cpufreq-v1-1-301f6418863a%40yahoo.com


>       description:
>         Addresses and sizes for the memory of the HW bases in
>         each frequency domain. Each entry corresponds to
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-cpufreq-f682ba45381c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
