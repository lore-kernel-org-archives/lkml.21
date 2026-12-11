Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998046;
	b=1WD/7UhVjsFYj1BQvZ+TpHTMZRFk/KVt9k6T/S3545OVxxWkI7eH2HaMNVT1gppEX3JQ
	 qGG0VESDZSHGVf4sZkaTd4wC0Si4IjMSf5WYHGjBUzDL+J1UpkWBEi8+vtQ+4e68tsAW/
	 PieDBozgBnjiTRT+2t0tkddQLCHNTTqjLouHxe5WuMAUbOJ6GuRsEkimIGyfjQmdGp/6i
	 QdNxQ3PFQ60vWubGvWe641VoKe5mjEZeBI7g+lI9xZpFdMAaAQRnxhTVVpERTC0GmHtBd
	 RfSBxS5nyPEAvE24DNRxw3QKIdBX6K0L5+OYTgt5KNPIPy2YO09tyoxoFEn4HSeAHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
	b=aU1gZoetjwMblaHfZ/8U+beSsuK2DUEN/VlmRyOhgc9SG4N9YwuMMGN+NNIdIsmecDoU
	 5a8+VxW2uPrquMV7rRmned2HYr5fMONiGRVTt4t3bk1WTDo3pmK3zyHO6wzoSI9MgjSMe
	 gZF1QTiLIup3rSEame/aKbOPG9k6naQzPOe1PgiLhq9o4XiEo3paJuAAf4T9kVpyVCh6i
	 Nk1qPhSiRbJqpaRF31upVawGHfPBI6Z74Va2dWIGDGHbY7OVMjGDnU9hl5tzAdMU14pda
	 w3sQptNqa6dstPq6JnBTbgOGLeLtqMBNWjmtwTn0V7FMLftl6U0Cpv/k96EhJwZLp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A9B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A9B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZLn2019775
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
	+Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
	IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
	2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
	4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
	GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
	1mR/RQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ujs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01662579cso57799e0c.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=CkpGNGAmId3Ohb0h/DDhOiulzJxNtOIkQLCeh0Up0UcE3uIwNSX2ikIS1mfCVYnyjO
         ipZYgVJbEhqXM91+EdhUx4MYQ8vmHgQr8zbZ2SGwqcauD9hUunF24SDyEmTQzLA+Kw0L
         c0NrDN4CG1r0ZNZVKDa/O5OYrybPECOIhunHciuh2W4T72uUSvC8l8UdRRmzrXPL/+F/
         VtY/Sn9zyZze6of8Z/wW8CqeaWIzpxPt0gcRX+6A0ESaN7uiGASO8rjEHq/ElK7UT2I/
         dFjKcuCJ9BSUtVsvX8LDi8/tLC+6Q7ovlN7q3/HW9Nr7CUZN8fJnwJQ1K7/Oo56pg3OO
         S36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998044; x=1797602844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=yufgXwlqbt+Dqx1FMYHulTH0D4EGXAvRUAH7FVtYn/Ywn7DJs/Dm+HM5dZXFgvLXyD
         2JA36dWZTbNgA7IDxVBHR+K2kLugB6TwkwqFLiQ1crXkICTyYHbixEDezClnxSNwcU1h
         IIlTyXyhVrg38VTXOVRJqdfwCIR06AATld3373QBZXzu+0hKPG9ewh/UQawjr2rKdsDY
         NYsMDTP8Diz+cfy1ecm+20W4hPNd4CHod5k+a3haXdI6pSAWZkn+VIrT4AMM22dzqRyY
         /Fx6G+txvnw4UQXGjT+5kjhWQGDZBYtnz+bNL3Br1sCVz9IgNcLB3sBE/7V1VInLJJSM
         lNOw==
X-Forwarded-Encrypted: i=1; AL+hErGgo3gXOHNla1dPYL0UQDLjzsHCc37IRIEhE7ANO4OrZZbukbcDxwlqK15WvbErUkdHOjPEBHFYZNeoKBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpztu5yhJYIRbf5a2zQ2WaaSgi0oFcKia0FSCXHF4aBGR3QJud
	s8swVzSWR33JeLWRAlP8qneiaUWQISp13CnlNCiz3O6RH1zBTxvhqVgahz/mVnrgZIvua+/TlN+
	M7OJD73fZXb6wTV1Whvgch87p1NHTQfD27hvGY273PDwDc/Q/E56HEQyss45XQ7sIseE=
X-Gm-Gg: AZFdTZeRf2d4JxAVTEMJUgEC4ocsMmRimv/Isvfq17OIkSxq/df/DndH/XiFndagaN6
	3OES4pP/bTg29Hu42cVk/Q/Cz9zodLkzigwx55nkzJzI+BfTh63md6rD5Yeexo/k/qGtC1vxb20
	x7VPHG2jlfCAcjDv5HS8CjSIVrwv1G/qLgMnqLXyN7fbHoeJeLpZItZi8jTTyvhp6xntaydBPhD
	nWTkTRmcyyySf0sku2X+IYEF3qz8J34xSB5QMdSMWvrIUtPNCEVb2fY4m2NcXDZNQDisGUR6jKD
	R/kWFZ4gnkGFkMLQy0Fg3JCvynNrR5sfmvFVR8a+n/Gy9Kt7sYFL8BgYQBzmn0DJJrRx854b3pn
	6/hAKrLI7ZukUJtNeE+8aYqwbnCWyw9OuIUAamASQaItbKg2Ih/PVvv63+rcGoRbt2fC7hrU=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769350e0c.5.1796998044135;
        Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418;
        Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7K27ePjx9Mst
 ND0lvZh+4CrrZHfqzlTruOgFnCxvv0ociLnYgnzEUSVU5yAYmp/cOv/5CNU/swTjr4R4e7ezp83
 /QU5J1hdvXbzVJ4CQKBr3fW//KRUk08phhK4xjZAmtedsP5cavh3kXufzVJNegr05hANwLI6Xb7
 1NNB7EAGCAYY6Vzqle0synyRXAhpjC4Dt7+pre13yqUKiDVfpxgaxTDIutJ7Flcb0NVoYy3Se5H
 3si1s1UyQoH1EsWF8u2lVGBr3GUD4A0IgdO6T1RCFRV1U4FApVRwiV9PzlssIuUw3bRvH7l2Dzl
 ridLtvvQtuFE+gCO1uDsqOR3azV6vIfxT2zBUE2MVoZcqGf/hjWc1Vx2TQttp+dAfeYORSRvFTK
 Hyq2ONRbm3JjSliOaMRaU/EEB7Zh6myOZRN1KHI9EUilcr9+sNdOTO4ipI7qE2rkwZCK1d4HY3t
 iC5cTwdqdoPKNYbSOUA==
X-Proofpoint-GUID: ZGxw0ck7ATkKZBiygA8ELHAYTercmpP1
X-Proofpoint-ORIG-GUID: ZGxw0ck7ATkKZBiygA8ELHAYTercmpP1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2bxzVl7cuLzn
 wk27OJuh9ccjMkQBq9LISEifepjuz/G8nAYqojQncHon4+cqz4DmiDHS+9R+xCWob6g4Jh0+GM7
 +f7t9prYH4kt2RXhsaTdSKuzQIsm7XA=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c039d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
