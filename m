Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634759;
	b=EmRUTRDix/cQvaKWsc3DrP9yCmmqLY/g+jtUUqIaxFgwDlBNH/Q7vIbNuRLtmZggu5oC
	 tpp9TzH3Nr2FOowti0inx+3XALPBBA7iUZrsHUiWviQBm0Cw5hwDLJaW/aDPjMlpSzXON
	 JzOG16CHnNZsPYLtGcF7uAz7Sw0LRlIsumM/ckSgibyxiITSCrDs1nFDcj1Oq8tKbKRBl
	 FB4yntHGF9LP/SuySz/n9zEdklhW9rFh/jK1ohr5x3e5jIKeZEbarWwxI3QC5Ce4UTeXm
	 ubvUoJFCWgfTf2EWtbgPYIOlt90o+x3/QR3uMza8w5z7rCpgv/VAu9QPhQ1hdBX5RKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
	b=nF8TzvZfXB+SQLma2x5/QEzw9+2pIA8+p8ksuiuq/NfFzudvY/cn2xhRXDRwRa9NXKo9
	 IeYNKLB9bD4LGf3/rYfWcMbr+DhSvBGFBuo1WYFIG6BpQf7WfFiTkTM5zM0OBQfl7TyPe
	 ThTE7Urzs1PY/ij9i28i88ecwJ3ZWRK0pdIOhy5R0muAaNtGzzeTpi9waOGc9DQnnR7DD
	 tUNPvrGuTX5rICvXylziLgf7PqjFh7FCwjWX4qDpFkY8GG8UORTiZ3kEIcp6xD/EyCljB
	 Ae7jMYJ3Ejv5ilVGqyoWr9NqtY8voG/pFhc/3xzjfJrS257vM0pdyBjWEaKD63HNtCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE06F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE06F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsfT3274700
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=; b=PP0CrEAS15bOW48c
	m5eoDE8o2UQvuRsu+amn4x5pzdttq7KGCC3mCk8IUjhzSH1HJB0lwBu4Z8bbNQjC
	9rNXxxtngwWEvF7b64mgsZfYX/D5UkDeqRA1zNdoPF8XgnkvkDsiq0NDvAew52N/
	WnUFPKwUxmIhtMNbj4a5CByOB2486fMlaKURFq9iCdINChwzEw7YY5iU9Vka3Ctq
	TjKTvnSVXonhXlfdgyWDDsDG2o5EkBiM937ur3B43MPq2oElMCTYJUpnvCOnhDTf
	yHdL0O22iQ8H1FrwmBPD3OIjhQtoY1zbMMdI1UmQJ/CC08Q2sbupA61KEpf67/fi
	ZiXv3Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xtmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:12:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso642884685a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634757; cv=none;
        d=google.com; s=arc-20260327;
        b=pc1ZiZE8p3WQDKhYOAm8xa5H+YlfiWYsVglKd5WVyoQBDr6Rnlppa5nY7pw61i3L1o
         1qCnMTb9DHA4CAsNYEP+W53kgJyMDrmNDK/Wx/q52vbO1xK5bIrne+djp3BpaRJ1V87V
         GKGEY0BjBZFNPzeb7QGbfDP6fbFvsGrp4Mvtg09U/VEv31N8Wd0fO8T/0WMsuFkQ0Jxu
         sdEZFWw1JJV4zWb7BEf7t7HjImUxejH8d9HQ6hdRcTXf5098lLMop+x8r1rUWs1KEDzX
         R1UaD0EKZbRnCp4m8+9pmP1hhDktOto5vbRKLrGaRBeij6pZmxLkLT7AVz6JlZ6ira/f
         XSQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        fh=ng+4lnUcBp7DRJQhAnSvxhxQ4gKZKD4jHIDvDh97Mgk=;
        b=m81YPcoJf3OA2abHivy7LXclSn40pKudsvtzyHw1Qwp18wu78DGmbhMPWcrlbn4PAf
         xLvWfUwVo6exAwMomZSLI3HaCik4coHNN9QYQNApJe7dVIuOA96oZlFn0EGrY11ux6dh
         jiS9ckWfhFNj3HGIce9eVQnjXs1aHJswifI+ABX+PVR1Hnxp62InECH7pSrAU98MxVbW
         RTWioeqQNIr67dIsNj3FIlIUJUSD95y7EGM8KZLVGgnzHME/NmO8D83C2ZrNs/nzuK6R
         nY4wbBxE9uxSd/iniNR6uXYXChD9imBS1xeS46714TDFMHi20cBr0XavSuzt8M9a4C7e
         XN1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634757; x=1797239557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=X3Is5L5q4fb+EIOMPoX81dzs8HZk/Vir81CIv51dl/PDkuJmbEkJMIVpjFy+9841Qt
         lDg/y/8M/Mk4sN1wcfQux44v+U09HxMWlgf/6HK6z1qFmWQUBim+btwzcXW+7qD8k9+C
         j1psigykaLCnWWsEdL2zYoM6YardBzbWH1jTUNczvfUvDg68p2BrkMWt+Byi70+ciAty
         CZZKmomEF0DOfQ84x/0JaR1esoPoG3yl/BU1KAfwtZ0WjrEApMTHTQ8aNmrD8XdSNTIA
         kf8uH4360DEMdsrTjj99UXAkh8dKU0KizJNfszlch9qlJL+0wXqtQcNgSDQVvMEytKyT
         wK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634757; x=1797239557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=2zSYODRXyJ9Dw4ZM+gzC9UKm6FQmLoY/q/Ji6+vV5wLhYKF7uJwejEXXxkkIV5ddDY
         E185XZHtL1fj1Ii6kxZ3+4Axigw+pLbpqOOG0oJ8N9dopH8FibfN9/AscvqO9dlBdZcG
         cmMAgU5pytUtsKE04yZI9By8SQFapA+o0PAS/W5d68dHv2ODie8mx1V7E5NdRxjNvz5I
         q1b1QbQ949j2vnZwJ/qaYWFQ+9chjIPAUcCc2KOxicMyQlK653b4RckHGaD6jGTXaiIX
         gf+2oSguwoFDRMF/WSjLoxsPxyAZt5I9AKbzQ+7LS2wy6tLYkMgycUi3lsstnRroHVN4
         MA7A==
X-Forwarded-Encrypted: i=1; AL+hErGpYp1B5tkA/dKMC8+bDc4dwdP//CZzv2YKwyhMki+iAYhVZCr+xjK27Ac8lCLkoTbAONv5atgfRii4GfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RtCya+ze8O7pvMeSXUW8/O3Qz3W4pmwBSm16BniruJK16jDYg
	cty9ISpie0i9O9NPoDOiTksHNsLXxeJJxy8dwb5rwSGVLHdwBTonQPtu+SGrxS2McELN/xUhZY0
	6ObvyHr+OJIuoT0RDatwc/OnQ5S/Tu0JHxolLOHjfiRbQIL9PRnB2s3c/aR6hwVl5WQW3C0PS7G
	aM2zmFBN5jkhLz2J5Sg7XmEwivzFX02w3UPpceKeBKnQ==
X-Gm-Gg: AZFdTZcZF16HvI90eYWcOw29hFhR/W2xk3bPYMK5END9lY0P9gTyuVL5OARUYq+4UqB
	v6eW3Eld7XPkUeY5WDvB/TT/e3RKJYawtNgss/XNx2QSB8c8U6rRZNUnCb/OIk72jcYYCQlju57
	N1JdPQ1UQTv3h/2g+2ZHPs7UiG5EJkJO63bJaZ23demuMGX5NOuFeYO4xMWi8dbXLgBiRAe3tTK
	5ZQcysggPs5WbYGumYpyX+/lUhpRdiVLav1lHxEAKExTCZsqX4hVm+uylhntp7vHcGErX/Aa8jF
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr1429859585a.79.1796634756965;
        Mon, 07 Dec 2026 01:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id
 af79cd13be357-94a82f410a2mr1429856485a.79.1796634756348; Mon, 07 Dec 2026
 01:12:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:12:25 +0100
X-Gm-Features: Aa3M54p3BeQshoejIkNPyquQ4sFpFKbWsmdvPVEV3U9qJ4LlJnDiudh5IfjZKZU
Message-ID: <CAFEp6-1z4Tk5vQKvVepEVMH0Cs=PR2Duq67fGXq=o_e8JDKFCw@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: wTgsdEwXFoGvtVb1Il9XDwI4L-CkdOFC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX/lb+2vBjKtUf
 DPOU1NbuHwyCOlLvYSi00Rj3uCOO2mMYDI2hvqJNwGZ7vHCgQ8jaqYCsimcW4iE3gCcv7Rf5f6y
 HClFDisAiaWxZmfr+FeylTZ/eqvz28E=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167886 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=CmquAPIWwwBKMWkGWwgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: wTgsdEwXFoGvtVb1Il9XDwI4L-CkdOFC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6o56C1we/3y6
 3/r1cNOYmhjCCfFz+/rX0WiyRDon8voZKtExiZhDdTeqXq0pZyffzz4UtgZqPcu8v13ejFAycnr
 Sl31S1xAMmK7QaKq/HjRIEnG1eYxRU4Yd3ujtLfWdV6Aq/obDt6egY4ux77CbUAPbCi2cg1Q/I9
 Vrc4dgJwUV4n6w+/ukHwzbujr3R2adEofn0pHuboUJUB16HLGMZ2DNrFaqDEyOuIFrAKwC5gPHn
 c6hJb2IWt256wJTt4gvDcYWtDx6gKW6/8rb21KzO2YBheJh5rRGpv7o1pXpJdNyF6/HtBEZMQiK
 ZRqmfoNHXBKvYYWZIqcJmmgzAJ0D24uqe0dnWnYPm1/AsD07sdQ06fWR1F1hv7a7uExC3S6iiWr
 8FzyTbZP/Bn20uGO7s+mKHK58cU/klifvEDw2cFYcS31al+/pQ/emzyruSOIBhs3fkSXBhWgjgA
 mE7viemkSPNiVvP9fGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..401b4db6a4d5 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;

No Pull for default state please, use bias-disable.

> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
