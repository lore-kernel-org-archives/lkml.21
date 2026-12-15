Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324745;
	b=uZxYjFUGI2snLj11a5pOHjfYhzaEW1clEFDDmdzMvsGY4ea5m4DwKI91t6eB/m7Ama/p
	 H2Da7/AyiiHIPFnWQwM2xi0c6GwlbTNOpwvTFuRXpWQ26pJ6LWoOq3lhfQDp0S3ZdILS+
	 iwMO2uGEKonMby/atW1Ax4G9l9Nswg9yOgZgr6Ey/DW26Rp5m9CAyknzI2fEigHH/u8xd
	 4ftQzZS/TXFAHdgNmezaJOWFIKlfjBffjW7Gj5hze/iH/EfElhU8Pp8I8V81PMUU8j1pT
	 KQZ//+zLaDipCp4pNI/eH6m2qXo7+A83o4Q7RniZ/9Ey+0raQ1HXjQZLpjO/zKr0rpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
	b=A9qjBg0FNhkhytYe+CP2mqQ8gKrYPxXV+m594LyQyCJNuSpYfEgezUA9A5guZn3UO3sO
	 SLKy4TlH46d+mwVjomTA0kqQXjNBlc4186/u7TfMJy2FYWDWxIXvE0vfMx8ktVAruSasR
	 6etLGso/nrVDD1PgITVGIqNXboERZnWOYqYRN3gfOeak+X3yIWgeUqUBRoH8meyrdsQNJ
	 UHvX5mwVvYRlpMjE1738IAPDAuYd5nL4D6Ti0vLh1VqkgPcXmXI2AqyDMSY31OD2NO9Si
	 qahDNAJsGG2lZfME/VyGc8ldi/tRG7D9T4A3sgZKkb34VpVlNLax3+AvzLRi/nVwjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC58606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8nhF84125905
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=; b=DOT1rATc1S7js4NM
	UKuBAdQ9B1rrvMy5GVpQRY6a4830a3ISQsmyI2ybc38bTP85iVfUUfK5tk9cxRoc
	Ch2ax7qJBn1oBzz8+wyR7T8d+FUAIEHjlrdOpDRE+Cv1RWxB2Q81qvXTHfEvIqC1
	8m2nC48nqF3ujohDv11g7kWvtuT46qnpW9qKI5r2gf+PzH8hSizVdCTYo0nAGhoA
	vCRNEfC04plX+gXJjgCsUzqVb1hI9/7h61mNDhapPwDev/S6fpQ34/m8yBnm0hHS
	4wDNRrPWUhIrJHZZP700v7Fr1V59Rv7klu4bqB7FtKygR/wktKD2zKJ4UkFRKJUS
	GVZfEg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1r7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1129761cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324743; x=1797929543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=ihA08HwvAFAfTfxYKFKWcVUbeb79gHCsE1T+UXMwFKkL9EmmDhIEGlG1ueXzmSK4fa
         xQwD4XlN4V3UWHBLxvlP6mlp3Okb3JFEWhkjdi3KR6WuwTeJESK19QXlOXk6Qjs1UuDC
         bLRaOePdDMJRX8r3LKgnytB+ivq66GfsbR9UigXPWdaBXKi0IR53+buJjcG62RjXtNVc
         YKe44jhL1qLu9h/PUktoOdIukdQLH6mcby23+j6b8W0HqVlSZIAhL6dXm7cQnSug6/R+
         7OcRTuhm96leX8fJ5idVSSsaqZnvveHc2xyQoJVo7F4Vx6m2DA6YWsXmn6p30TLKSacD
         PmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324743; x=1797929543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=pKILA17Bc3lkh0K3CUybEifn7kyCmWoaEzIOM/5APwQSblCaoE4yh9SD/eMNBEwF7J
         vz2itwhfztuj848fS7j4nEojcsvdAzLmfwqviH8g27NZ90F6WOMKIY8fGXAGw3RP6+t1
         G9lDDrxvimez+43Bs+nZGhbtbE7AR1siAmc1B74Hm2VZLcIsgY19F6/oC44lTm60qxat
         PJsINFlqtsY3ew7EDljHTiUz8egz40J6vyv7E5R+oRRGHI57MlOOnFGaBNldizvkzTaT
         anPkpiumtSZFcz9RI5N2/y1FR8GMLQ9Pb+zxh9cfdLUKjxKc8LKMMaPjsDb03OGkfOqF
         jRPg==
X-Forwarded-Encrypted: i=1; AL+hErHrOb/m0vlyvVcbq32W6awYtIDrZQszhXLgoxeQn2m1DOvtPUx26h/u3V1Q1h3yqeLtjfQSj3G6yGyqOBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z88fIMly94qXOeR25sEQUxeM1hh5fw9RAU4r8hdDO5pLeT4Q1YC
	fWvVbHKUEg2X9KUH3NWw5bcscDAcbgDHYtwmhJdiBTGY9uRbGiU3HHDn0flsp69O92GglDLZPQ8
	FvUCBmgFq7AwHeQJA4ALVD9V3PH0bQUc9NsCfL/R11Rg7JIlOQlzZXeckwyuZeOP6s/M=
X-Gm-Gg: AZFdTZcVP9lN5fbaO83TryYkpP9JTE5nHlZ/fDmkfygZWsOz2/Pjr0rXjs6r3n5Ened
	Csbr5/8TeGoZoRRNNFfaQS3YYWsKI8JuQdaE492XsrpTChKHhNilBaKCoEEA2/v5+icXzdUOsWP
	WSnFxXMgAFqYQYW/Go+6KFPjmGPrNCWzmgDH094PG6t+gzMNOs2095ibKaLxG5XAnTwe5hmmvf1
	m744WqCCa1yJ/E9dJu+/WJgreIyzqqRamY1rJWCUX4sSUirbCnTlNcdbMnsjhk/nIed7QJNIh6H
	NjRRHwR2bCXSlYjDUxEjmQmVeXZnLeVRt2b5ZXpU6ByqT22vWh5SHloULBQMlZA6TuI/P7xOg7r
	mN9FcMKzMeJEqLsHNwcejaFXrAWvTPmuMoFvpF5d7HhCz2o7awrJsoe0vfgIFApD0M4rMrC8=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22819131cf.2.1797324743037;
        Tue, 15 Dec 2026 00:52:23 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818551cf.2.1797324742385;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm34892066b.7.2026.12.15.00.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:52:21 -0800 (PST)
Message-ID: <59c806da-2dfc-4aba-832d-baa455a7b95b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:52:18 +0100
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
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing software
 control select
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20ffc8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=AfndTa7sbLGRw6YUi0cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: JL5JBYWLwtF3xj6wv2QOw25f9O0dIRg3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX685w1xsQiM3H
 q6rC4d54IG0rrDS0ZLx85/PegcsKCezv0n/Ouf6x0gN2NtvO8VCmGkHUIdfMTdJYE+wzuyiQmpA
 M+Ku+NoAf22fsZ8BDBxFZSUYA3Kwo9DR01bA3n1dhR29kJdRtFr+6acf/4vM92C7t4y4CIj5JGo
 DOH8Co/MIGWouRIjxG75itQdgUTdri5xRER1plyD8filjLUZOYPdMAqya9EcSmXwYimyCBxPBRi
 sBQxKL8kiQeJrdrXyQKUweonfFAZ+FBIiBKlX0lmynP99hjll41PLb6JufWPFiSoRa6LfkEBU8P
 XEfvIoYssqZxA3X3rnqwQNls+Wbr8BoSSUenpgO3W8513+z+WVuMWO0Cs82WnGh4aXyczaoQ16s
 T5kAwlmUVbZzaD8RuqMd5x7QwRI+Y+nx86po2JLD78rZ6pqDN/M1rcLV1PzrpePu99hJbQV5sNx
 ajZ54EfQ+vYSX3dlPUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX8Zh9aToCM12o
 FXWgC6dCLFjpxXUQKjoZzu+wbPOiWK3gRi6EDN1oTIMjzYI6ozDAgRKL1GGuGLG+Q6DtVLAJgjh
 4dZqbmkJv1Cw1D4ts6FwJRFniAEtSSk=
X-Proofpoint-ORIG-GUID: JL5JBYWLwtF3xj6wv2QOw25f9O0dIRg3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Charger should not touch OTG block registers now handled by the vbus
> driver. This change stops clearing OTG_EN_SRC_CFG_BIT (software control
> select).
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
