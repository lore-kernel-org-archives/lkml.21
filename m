Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132021;
	b=FuxHSJNN35VCKUBsTLIEOAqummaH6zJgKLjQbsmMVZTTcvNf0SsosW/A3rf5zOoxwN+x
	 uWpDjm+x3PmivkB5ZdRvnnl+b2ShJ3NtMUq/7ZNisdqAiNLJiAaL6rrP4RxZnlasqB36/
	 J99skhyavwYVNAS6dvNdlekwpMfSclFmpKofE2+IO5AAGtggOJfp4u6tDXM7oeYLJWs8g
	 0VafGjnh5ogja0X9u7wS1t/uJGXnVmSxkbCVEKTvYDaACpyM+znQYGsxM+ZjhDek6nxud
	 RSVRmnjVQgYeAnB5cLVRN/PlUS6HvrEteqR/pqY8wlhfCwT9MuA7FcMT+5yLjTCoUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
	b=4m7gionK8RFKtwi5y0kcEQhCys9hNfLrP9pEhMNpXKC3ciZaRihokHkhCt+S3G85lW86
	 vSUmVUQK34v+AGcPBiPVmYQYtv6AYkCcBjN++vmyvozuh86NMZO8Il4o519MfsDQCFtPW
	 PvO+FJbiUfyiVKL9BvYVt3aR537yN3Z5bPdApi0MApCDgGZIdiXVEI26eVXcsF+r8TtEx
	 4LbTS7yWma3mYXE/7HcZjW9GOd7hktkk7xJ9wXjI9CZ6UQXnx2d2dTn/NCl/1P/uwm6+8
	 He9ygaUXUqh4LgPYW1zJJkhQvT9ILPGrAOg+RFBtbeGr5/nMiSZXlgLuRRK+SfDIRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iJO/71NN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C05606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJO/71NN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1VDo2072061
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:33:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=; b=WWIUtoRgYCWwZbpY
	tB3DcONv0fQr6DkmVKVXnknb69THqm6aA3OMsSYHYUUYAWMljMMY04sYXIX/Umr8
	HbbRYwA9n4emqBZHHr8RWkXFLQmuNs/0c4U4wy5yecoEp/NSTmRY9PfdYjhWpLvB
	Dpv00vQwxZ3Vi9+pTOKaa8LiQrpROnKF18658Z5iO2ysYl7H/mY4q06zPy3Zn9m+
	86c5C2DkpnEcjmS7kRRluWQ0VsiDbfOT4uZWwZ7q5XypvGNfFjB+RYgJ3daLFKjf
	ELvU6IjmhJYsifi0EPezGg3MVoIdFmX3Pm0KIfeWjOdTNcXZFfhQDGZsYgIQUQXq
	TWC5YA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhnhu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:33:40 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso430696137.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132019; x=1796736819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=iJO/71NN651lKydDOSOnwTdsBLpg/pX2Z+4M0ZpsF+0SfpBMmpSZTjOwe0teeInVBd
         TX/03p9VunZ85jhMFuP+n6L71bMXOnFgXoa39DO3AB5uqaXPh88oT+GTw0HamlOsIl9E
         K6uDaF8H14+B+HRzibAg00vrqnqgj0nEnxvGuQ7NYShFQ7UBXN16Nn4wTHaS+YBhntXl
         Ac5DvM7Y8IzhBDA/l73l5rq+FI0Dsdi7N/NCiRzMkjAcFUNeub3e7oC/jTHjfo9b9/Xr
         dZXLwt2cy1OUGXnBCBRhC25W/IE0xTJm2cuGI1+w2gWnf4VELuWrV0I+nUhR2y7mrfT4
         XZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132019; x=1796736819;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=M7G3k61JatK9V9Yyo6FixqwNlZtQZyKsjrncq9wVebPBD3tebUll5N3uDL3/towUct
         Y/Zf5381yW9RQrgJtOby5QD1PPfVXuuD4KAykzaue5mwWSEjsh+HjYqSyfCOZUHo4/8b
         RZXyM4wMROVvTHjNYeD2YGkgdZSvbSQWsekmxYxr5OichBFNv+erc49J1ItYIelKtOOD
         AtRGSwReUXbyg02XXq1Dan4FP8OXvyCwhTQjtRnI0UqyRfdXpHcHYMLTNtI4rEQkyQWV
         RYDvnjJZ49WtMSH3rjjVaYwFIvct8H3MixhTR4jBZe6LBghzMvlTTy53YD0xvbXrNuk9
         SReQ==
X-Gm-Message-State: APuU4Z/8y0h03xG9wrB2btiXrTRMNw6+84bMGUSmj9p/ZTR5ja18KLIE
	QL1JlO5ckWz8PM6Wsgwm0bZ0wogYB4VOTihcM7BIHT/Fy+0jyIZ/v4zdYf1RxOPjsX0GNbUJdEa
	dZuoIOs3D8/3+Z6OxwNo3H0QYLag7FGmHtkibQwL4MUjpu9eK/xsMvE9vDg/+2zTPDqVqus5RMg
	Q=
X-Gm-Gg: AZFdTZfQJyrVXK8Ri1M8sH7mOCsA/+F2f4lOlxPqnaqOCMOnpbBVcyMB5f4dOvip9aM
	G/EGSQKWveXubF45slgKo7ZSza5J4gvxtxSVUh9VBpaIpb13vR8H2JDLoTHegj7w0YPF9mr2LJe
	F67axIUhQ3CyaUn8BZILFGtKIHQgNgS6lbg6e08GglJ8/l/NoObogLRDYx6oswKZKAfdJcTNc/o
	Uy98GRSWzWKK4SpTkuBGX/Utfk7SnSxytfNUjj3VtwV26akFyo+zc8sxFkUxNQaKJerbpoKoK2D
	Fi7NP8atcJQu6pfdbECjSahfZZ7UatZSBiHsiBv1v/yKGGL89jInAFMhi0NdrUZP3m1qJSWfzRM
	florDmy3DQ6+4QqdUZX+DJlZdY7tZr5ILTc6VzzM6ZquWKmE56JZ2LUAKCZbYSSaSICEpBQ==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755124e0c.5.1796132019123;
        Tue, 01 Dec 2026 05:33:39 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755072e0c.5.1796132018619;
        Tue, 01 Dec 2026 05:33:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1285517766b.75.2026.12.01.05.33.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:33:37 -0800 (PST)
Message-ID: <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:33:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZWg2QXoZDrRtZECOYq2jpfd1mRo6g_V5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8e5m3amnu9DT
 ZdE4jGBKS5GoSkvfNnDAdCsYeqJuSJfvUR1s0DrSzMxn+Wer2PRWpi2on7Puua3Bfl63RrJWiu8
 6TRPqMPLIaWZqI8osTDFJJp6M4vq52mHp2JCFMlZPSPLDy2ssfpUnnMhZVrb2zNva+n6jvYBkPQ
 8liI5zsKebYzv6TA3N3iW6gROOlRbPbUoY66yQTqJQw43jAYsGdvydNIA2Gz0p5HMoYpe0Q01Ok
 ByMlO5XEoc3LiwP7aRf8+lG0uxoiWNy4cI6UirwtEnSN9a+ELN39r8QFVFXsqtWpgnbJA86wInE
 Vq8GzL3p3Rjtl5dkS860j825pkSReVoaNU6+tdEypOJGoeK8QHhhYOUgnCCU3pfzLHDq90kdxg+
 8cO6pAKay1FopCZF+pzgMIMnfqSzT4JjReqdks/XtGFdejmp8dXpady3wYPv/lGm3EHPNWK1p9L
 7ENsyzUcyg7FuJkcEVA==
X-Proofpoint-ORIG-GUID: ZWg2QXoZDrRtZECOYq2jpfd1mRo6g_V5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8KrdiNpus/Ko
 cFKjDLwOiUbhUE2fNbSXeKBDJ4tBmcPPH2JoB/KbndV3GC5CgkqVrTDDL/0tIBg1gEf5CLavkzv
 ka6SIP0UW/nyZaz/C+X4G278fXOvqqE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eccb4 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=SeqAWCqKOSoz4xF_05oA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 9:19 AM, Krzysztof Kozlowski wrote:
> Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
> DSI2HDMI is an hat, which could be missing in some setups, and it also
> requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
> mode.

Should this be a mezzanine dtbo?

> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---

[...]


> +	hdmi-0-connector {

Is there more than one?

[...]

> +&mdss_dsi0_phy {
> +	vdds-supply = <&vreg_l2b>;
> +
> +	status = "okay";
> +};
> +
> +
>  &lpass_vamacro {

Stray \n


>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
>  		    <&dmic45_default>, <&dmic67_default>;
> @@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	lt9611_default: lt9611-state {
> +		irq-pins {
> +			pins = "gpio13";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		rst-pins {
> +			pins = "gpio16";
> +			function = "gpio";
> +
> +			output-high;

Stray \n above, but I'd rather you drop output-high since it's probably
unnecessary anyway


> +		};
> +	};
> +
>  	sd_cd: sd-cd-state {
>  		pins = "gpio58";
>  		function = "gpio";
> @@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
>  		drive-strength = <16>;
>  		bias-disable;
>  	};
> +
> +	usb_dp_sw_active: usb-dp-sw-active-state {
> +		pins = "gpio177", "gpio178";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-disable;
> +		output-high;

And likewise this this and the below hardcoded outputs

Konrad

> +	};
> +
> +	usb_dp_sw_sleep: usb-dp-sw-sleep-state {
> +		usb-dp-sw-en-pins {
> +			pins = "gpio177";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-high;
> +		};
> +
> +		usb-dp-sw-sel-pins {
> +			pins = "gpio178";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-low;
> +		};
> +	};
>  };
>  
>  &pcie1 {
