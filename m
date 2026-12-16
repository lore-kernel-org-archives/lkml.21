Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426033;
	b=ge2BwhEuV0slTjcqagBzxkkJtYeh5T3bd/xe9cb23XCCdnnwkJGgRguDB/YHbMpmuZ6c
	 9zr1rH8+zfhTaZNdrdbhrDwhXlSCp5vHJjrXMsZcuokbTywjcCcvjGrrWN7W+0Fixl3UR
	 r9NOZLsaw1+Xv9nogGKeQnsr56ZgKOc+Qr6RATyU2ZomM0mYQKgwG/L+9n6Vzm9ysMKeE
	 OF8GtikcJok57VHh+97oo6rXOEhsy1BuYvTKpIfmZzjfKeF7PEngAoFHu2MofOubTAJgf
	 qKcPIYku0K4vYrEZgLbQlsws1okEgRF/Xfo4LmOw50NtLeQ3ZSNJ89BW4TYv+RhJVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
	b=KA63NNBx5uqPldNwbUhIEuBsSH8YNHvE4YgBqYHECxMoxwQuDb7/wnuHTR+FDDBAW6p9
	 6N4WR0OsDs9HDU9PiRphDgKbSd+kFrX8InfKXVP9vk01pk/0ofv7uJBrU60thAOGtt1Hm
	 t9Bbu9qEch127EQvYf97bJSJQHWcNdVS9ZhM3c8+7RVmKGGhiVsOR9FSuJ75QnFpXLyNt
	 17eHqYYZohkneTdIeeuuxeALYbsd++3q8pZ3qAZ/KGJaepMUN14lsNpPXnAyrDGou44Ef
	 K9bqpRuIYpoULiFm3sDGzF/20U5wlHU+BjfHABy1enw2MkxiLEPWaO5socEum3jvF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zcy0JIFY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC31606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC31606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zcy0JIFY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6cC3380530
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=; b=Z4iUd+gHTZHGBiku
	4UtbgGw406h8hKlkgTdeXdZkt7GzauirxWpq0H0Tly34YwZQBp9GAGOM7ctn9dSF
	GsUuasTQLwLeW529nWm7na61lKiAHGFVlyfrgOOytBE9bHwVF1ppqgjCQ6SWEFhx
	I9PLv7yI/XETKrjOiSnpOrG5G2ztNoJ0T3d6TkcN2WJYZ+tQGmR6baoR5btkGbhO
	68ulHGhArgTU2cNRIP+qOJkKexjR43sYRkheHFUBr+NSaWciwP6VVo0r24HG4lEn
	Xi1GQApYAbvXlYF06/3rc9budRvbTbcRu0//aVddVb5zi/ALhNvTU+qXvUACMm9Q
	he8XNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a960s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so2436591cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426031; x=1798030831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=Zcy0JIFYNkgV0aJiXZs7OI7R8VAj7WwXKnijCK13/jNWFfoHbDwZB87/AKTbdnaPdI
         9HyacE+LHPgGORw4W6Yh/4aHpqWYc2qD3yahD5ZKAlntSoW2GbLGUnIM1rtlNRmel61b
         4KLb3QXRifLL6bM6xLALjDzlN65/bAzzkQyUH4r94BD34fVup0jXW4+Btw+9IUkwbQ2A
         TXtA/VKCpqaiDIxz2chKefsGfEHFiRvPDaSvzCIyntKcIHHM+OmuCibPOPEAJviT19wI
         bnhTt4Bnrc2w3rsnWw5iFJd36DMYJIt7eAfU25EK/15ddyBGlRL9HrmYsMbasz+k3IUH
         3QUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426031; x=1798030831;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=uDOrWIfcaYFi9RgWol+M6wUCeMNgO6jC/pWvbCDgZxfwFCvjPNYgX/mg4mM2vGRiGp
         Ea9/FWVQfe0ih9nO9dGRiEShoyz/vftSVVuO0z9FWt/mk+xLURrmnm2q/ai6WKCizDoE
         Kcm1Jt8FLjaGaWkvhw0M+Tgcs9vFwZLjoJUjwwllIovfumXtqRJobOCKh0PPjQPG+8iC
         0rae/6pKWYEqnzSsC193Dg0MeA7TTIRKPQKtSu2ObWng38DQ/WB/KJ+knuBOWx//UTfC
         5lHzhg0Btl8tCgMNYCObqFIpvBI3gyXhwLI8fCRS1iHUCa3bbgqIL+FPss4lr2MLHNPJ
         EG7w==
X-Forwarded-Encrypted: i=1; AL+hErFXX/BhmOnhQ7+Wv/UKoDoLeuPf9TIwXU5TvI/JdwolAjkgaX9mI+/xL6QgY1LQlTSdQhXe+lYujsg3IMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ5Sar5JHAZoDicx4Ccy2EgCO9NvoN7ULVxQHoOsRVpr5YhnCK
	UzKi8RHre9J5dJniBKgZky+UM63Gk+r+t2NqEkXhuvL0T4zZF9LHkaE77cdeak0piKTgtTOsfEA
	gCoBUxtKvODbbmW5OKROP7VcmrN0/5o0RWYCzT/TqOwGb6Vd8x16NTu0K/8Rtw05+dQI=
X-Gm-Gg: AZFdTZf7UpasY+FsdSOVijnYKHQZ0hbtuWcE67lLJ8ncXwYvk0C0d9yt2daa/zx/4Zh
	rJptkzDvjZWSPuKAD6YDmM1ecOqAGqGn64i2NwK4BBnhH+4W1i1hOL217MoabKvdhHeIczCOnai
	GBIx3U0RVpbJTqO260shaNZrFRAMq92S2j61bnN+ADvcmVsH/EYyuI+77mWlvAp2PLI8ay77IlV
	Mfia9DiTHAlyJqyFc05h3t5iuXLGRMFm1sWOMoYUAc1gCGZRR0mc2QnXZEkYk8twfMmyA+wSZfd
	ddiCpIw0uOu1vMQ3LhxsHfdDUyJBDJO4Sb98XH59EiP80aHyyZEu8GbOTRqrkW9q5l+DBYXBwNx
	TRz7iG8UYxuwZ7o2Qw/RgyDW0ngvbztdXcM5Fhawfrt+Hsgx/B7cHVusQsU/Ib6aVS2g=
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48554621cf.0.1797426029485;
        Wed, 16 Dec 2026 05:00:29 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48548911cf.0.1797426025691;
        Wed, 16 Dec 2026 05:00:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm76678266b.71.2026.12.16.05.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:00:24 -0800 (PST)
Message-ID: <ca8e1fe0-b849-4301-8363-66d4b528f2c2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:00:22 +0100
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
Subject: Re: [PATCH v10 2/2] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
 Legion Y700 Gen4, a Qualcomm SM8750-based tablet
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: abelvesa@kernel.org, mitltlatltl@gmail.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126052057.1544590-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228b70 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Zmd0VXE0YId7WjPWGW4A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: -i3RGraeCqg_p_-Af8iHdAHRNub7M_rJ
X-Proofpoint-GUID: -i3RGraeCqg_p_-Af8iHdAHRNub7M_rJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX7ynBxwPIMuho
 NqdNMi5KDkSA3rusEJIOJoxt8E+PHKh4A6eM5Lyp+NL0Q0+8Wi9UjUqGoyGZwPkPBluWjaQ+HOz
 lsJkuchkJyTOQyupJdyKgEQPn1pLrtM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX8FzkIRHENyhQ
 DAinANNi8PK/rkSoK3D8sIIUDPW/3DbGcXrvkEBI9a0ntiQ7oIGxVz9VUWE1RR1hQ7x3gYbWRZU
 Hhpoxmu2x24VuP5eGNnicQDP3Nh6p+GMXyrOCUCpnwhXVfjAmDH0X5gGuBidemCobRA1PdGZSxn
 YGCCALJem+T6hYYD+/k19L0Rf+E9a6bLlvs50L4ROHWwFSq+5fu9ZrKcVxabnMziQED9uunp5Cv
 ooRvG2rv/fF6FxPoJ35MWG9Oo/6ldYWcGrAM36b90UbQudB1O5NJc85WDUlTtoCkBwvbj96OL0R
 OtpI+i0XWov7ZaXL6ivFOIOywPPTrgqaxnoV+PteVgPPPR1kEf5xtvUl9brNJJ6bl/ORS58s1fp
 aKujEvI7vPUXFUg1yvIes/6D8LKYM6NBrYAO2R33BajQ6+sDPKwHgWPkPdEof1ExWIfrXaqrYV+
 O0mk94xPnA6XP5V5DAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 11/26/26 6:20 AM, Qianhui Xu wrote:
> The Lenovo Legion Y700 Gen4 (TB322FC) is an SM8750 tablet.  Add its
> devicetree with the board compatible, the chassis type, the GPIOs the boot
> firmware reserves and the board clocks, which the SM8750 dtsi consumes: the
> XO and sleep clocks and the two divided CXO derivatives, as on the other
> SM8750 boards.
> 
> The camera devices are powered by a WL2868C camera PMIC on i2c10: LDO1
> feeds the rear sensor DVDD, LDO2 the front sensor DVDD, LDO3 the front
> sensor AVDD, LDO4 the rear sensor AVDD, LDO5 the VCM VDD, LDO7 the DOVDD of
> both sensors and the VCM VDDIO, all at fixed voltages including the offsets
> programmed by the stock firmware.  LDO6 is not wired out on this board.
> 
> The camera PMIC has five inputs on this board: VSYS, which powers its
> control logic and its I2C interface, and VIN12, VIN34, VIN5 and VIN7, which
> feed the LDOs in use.  The SPMI PMICs that generate those rails are not
> described yet, so all five are modelled as one always-on fixed regulator
> standing in for them; the board's actual input wiring is not documented in
> the sources this file was derived from.  VIN6 is left out together with
> LDO6.
> 
> This is one logical action - "add this new hardware" - so the board and the
> regulators it carries are described in a single commit.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---

This device tree seems a bit useless as-is - no USB, no serial,
no framebuffer


> +		regulators {
> +			/* Voltages include the offsets programmed by stock firmware. */

This comment is superfluous

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <39 1>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Konrad
