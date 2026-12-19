Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642978;
	b=1KmIA0AKI5x7M5O4oxuXbIfonTbUcKmp/DPhXeeuSqNLd4AM3+hT3F89pSrIpnnCX04c
	 J+ZbEi9S3aFqzYNG25VaBg6y35aN8ob5QuzStKxSCW/n/KaszCQzr6S5xqqWdh4A5ru8e
	 VwtOlINi1XrN3mVkBoriPqpL/qAsithvnJqxbnZzXH8STBXl9rv68ldT928WrkxPLKoex
	 NruN4AKMtLWGckGUVUfyg0Rk3DumD/jDBgcMjDyHtoNJL2CEHMwyHVi9iPex6kt5/qf07
	 36GGpzwYhyJNHlkunekm36iqrliA92hdr4Liu2DzO9Kj/F3/1yXDyfaAUjdPiZIwV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
	b=2CY1DU0OJnP3SvscqFgl4+/ODa5nXpUxcDtLnliB2cYwaMebfQRX74XukkZSeKRX5f/q
	 ZO1X0P9GJsajp13B9ZY13ob9VCCIiWvAdMmjHXcrZ0m9DM/ugvXZ6mJTZFX6YDLWmsalJ
	 3CFR0C9/7MOIeWYRMXulqUiywA6g0wlKJZWX60Lo1/KnSCHjzjcaeJg9mj+3i2PkaNpz6
	 EhGkYUpanfa9+Cte+Aj0l0K5TLovIvXNWYQSwYtr7BA1mXyGGm6KwEW7xKgcIXvWLy82p
	 tKVlMv/T7/SSzcsU1y/Asd6HRfdmPqCCKsHUGsQORJ8wTF7IVR1la4lkp2vvLgpRgaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A32606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A32606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l73JsMmn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJH3LL1N
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0gdMF4193827
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9mISpGUNUY1
	q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=; b=l73JsMmnH0idBuw+MNWTSIMlaw+
	6pFWoG16S3scODYPWUbgZsu8EkW3gA99oI7WEAgF3Eg2rsBt/rJS1F5Hi9W4EcXa
	+3/ANmiaEIuJqeYpiMOPFFwXlLLXh8gHXOAsez6jCcV3hWF0uhBdl2AgGbuHLdp/
	rITI2IU43HNGbuzE2pOu/eJlDAAfGcDcatsfJ8S3WwI+jtbMTqGKZA0YilFv8Vgy
	AbZfuC8x2l2ZKBWC0KkXkLUQgF7N9MEfGe92XS9jF+2uziCmREAmfW9737ujew1m
	Cy8BNooepTFB1lOLmPkHq+69u2sJbfeaUfVnx3c32GsUydAOVWWP7uE9f6g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer2gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:17 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74e885da7so42335857b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642976; x=1798247776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=IJH3LL1NBvHnS8LUDUA+jdYDaljrVMw/iEE/Tj00HA8tM+LqVdK076ewomS2EBtt9i
         JaA33MzLLb+qOFder6X2vIyJCyNt7KW2hUh7ESfOwPmayoH4nDeBNzDoWeb12noHFvYV
         iwCmsXc9XkDU8UQ2xTWyxaiXBGTjDrNEHiww32PVWEblq6JHTuSY1ZHNccBsHVIxKVAi
         wrtzmQfVT01iDRVeMzEOk4wWBjutwQkHaAnddzkk1g41m/o7N+yhYoLJEmyqi30axcLM
         XZurJ95OnVcXyK93p29aCUq6eHArzGo7gko0wuONfIiYzBN6c3y4461FSRoIMJ1jzM/q
         ZD1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642976; x=1798247776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mISpGUNUY1q+qWpv6HnxCuOr8sjHeA5Oxh/3OsU29c=;
        b=mh3jeWC3Tyi5LESExt5d+FE/sgbzHuRLMxOGcjav3GYaz6kZPhQ8UkUyAQj6av7cSJ
         r+4OWlTByMJ0dHyPLQ60merUC2od/44CKeipCQeHP/hMzLyoQpIl0V2U1ymyBC4IQrsu
         ZUCZR7gsnJufwKftC6K6QHEQW2ykEqN+k3yUWjanr9nx0xl9IgR/+zr8nzIVS8BVeXU+
         BqRyZeXX0tZxUf0i3qVyR2D/9r9BcXzAGqnFD7V9m7QMImua43VbUEMvIb1PasW01ubM
         jNEcibmFkjUsKGtf6arkYRUHbXUBkbh6C2B9SNZ6AjnLaONjcsSbxT5NG1k6ZEywb1fm
         Dy4Q==
X-Forwarded-Encrypted: i=1; AL+hErFICbmoqQ9Spwgna0WIMpZhCZwe7rL1VTdoxRmZ1BtFX81OfL4NwuyQ4IaPYu7or5NWlWhWsZeA/RXqHLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKfE3BHbAe8b++bhp04EKCPcsoruRwVxvBEikhHLXxEkNFhN1A
	BW2QjngEpsInWVvr395idpwufN+5UJK+fT6MvjO7ql5GEwWn2dr5BR92g9KtALSQhtTYS+Puwig
	7FLwBNuAP9hgKM+qkf0KHtTIZAJMImkXijeiPmHnI3Q5eeuQn8BoMrslTB7NQBTGyxeQ=
X-Gm-Gg: AZFdTZfxMaIscDcLv4xrdaGdiCMpM8hkPETeKEwXJIYp5pj/VpS4RnOtg2PuEV/uoYR
	gMdDdPjRh/ajoUYBw6a+/O5vLhG5xIwA70g30UrziVsUi5c8fGlguzc5jt/t6hu8+lrJKD+J517
	z16vTCbdCOIQk9Kpbvk6fQlsmPiKVDLH+c4tsFDsBeHiMbl4jIpQ3inStmaCQeUNmDmyuHncW0s
	FmZ49hxKBxnTMHIgiO8T5oYSxeEGYdwULmpsvRxctrxmz196HkkzWYJThSRi1r/OK4/uHkuZX6k
	WyvLDqV2WeKPjNmFBn+j0FtEGq4exR0xCtCd3PNl/rKnp6b9qcN1wxTutVvOVimPscis/oGWSl3
	CW2LgcABSA1ght5+U42B+Dl6KkKPDDCvJZBkznJrK49nqqFeomfLkagFVRBhirJpeH/ppeaq54U
	U+c9l7i1E2V1yJ+iof7Exrda7wAs8Pe65bMEavFXxsDU/j
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639187b3.45.1797642976225;
        Fri, 18 Dec 2026 17:16:16 -0800 (PST)
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id 00721157ae682-8b8e4e3a5c7mr639057b3.45.1797642975675;
        Fri, 18 Dec 2026 17:16:15 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5cafasm2581447b3.13.2026.12.18.17.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:16:14 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP
Date: Fri, 18 Dec 2026 20:16:11 -0500
Message-ID: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com> <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: LP_MKM_Rrl8TMIH-jsE_SJGWhvYHS_1v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfXyYwk09zTZdaO
 pq5751OTVmaGtwRnO0SLp8BprxSceQpVgZyL62b0aA3VTmhs8LU74yzCR41Ht1w9fR7D8AfBAeo
 20HmYLSVl8jNZQ2ZNOvViv7iOg9/1oyjlTQ99vrTdV/s3uptnHv+WHcDS3eIUtV6C1i81dX+Cu9
 T2rk57nPMzgqCVKnmIFu4QGViwDHfMxbGTXzt+YpFY1OxIuSI6WSzqzCI7mS/1X4+dF9HP6YCWN
 FR9UWKTtFfSRot2tWjy41cvf/UScJMTMaslt20sbgm1dtPXDfMcVEHtp/dRl1pOac226S18ZkPh
 H9H8czVqewOk1TfT6L6YRqfkS/Ix+5r4nU+YHrZvpFxjk+RJrxGCTZkWE3BGwT0D1p9ZkKrvimx
 732fmi3rsAkbYztI4qE3oF9oW+4gpx5HgpeKoKyquN2U20N3sl4izsElASGPS4DdCoXyVwgmYoU
 gmLHjb56AO0eWisW4+g==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25dae1 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=PvqVm28KONnbIEspb78A:9 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: LP_MKM_Rrl8TMIH-jsE_SJGWhvYHS_1v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfXwIFJQVSyE5OX
 OOg8XxGerKEB12i3zPvl7Qgv5qd0N/iCmQRCzB3BZhvzcjTE8uKy8/bZfw4A/lUv2PXYaxirImB
 eLvR8YgLN4/Ghsaks7CDmvju7GIvJmw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and

The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
It sits on QUP i2c9 (gpio4/gpio5).

> +&cci0_i2c1 {
> +	camera@10 {

This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
pinctrl-hawi does not describe yet:

https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com

With both, the sensor probes and streams RAW10 4096x3072 on
next-20261218.

> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;

Outside streaming, runtime resume of the sensor fails with MCLK2
stuck off. The MCLK branches need TITAN_TOP powered, but the
cambistmclkcc node only votes for MMCX and MX. Should it also take
the camcc TITAN_TOP GDSC as a power domain?
