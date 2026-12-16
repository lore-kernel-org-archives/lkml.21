Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429814;
	b=ltmtEWKqFbWT095SRGl0khDu5rs9CMeWPiTfobSXnQ+XHaFeCeCceiSq7v3QNCXpq/Ko
	 5mXVl42W3zY7/pgyAyblUTJGFbGb1Sk3QfStkk5x5NggZOm0mreIhdli/FD0BYmuCVXCS
	 mZKmfP//zYPIwZiA+SgXLsHye83OEb95G5eDt2F/b0XA7xqChS1i4+i96Tna4Oan2V7TV
	 rZu6SmLGtygehpDFYsiHWc3hsLSc/VWEJYe5XsoDGpRQzRGMS/I3NbArCJT8UCyieRtHS
	 dwdYLFXeh6FQJhSF2RfF5sFn2FjRUC2ez+RZdkgD2GYbtk4rnwbKpNfqsYlFzC/Tonw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
	b=GS3YBnLcsMV//Eo23A0wow+f87X7x1tPySuJViK/vCsNcxTwUapVzuEFA3Y0ufk1fG6W
	 l7NnZr/Hq9Wtq/UygIpxH9keXzUxG0iZdUjJiXvAEYolBZU3ib11hCzyGso9xmxg3PcfL
	 QvdQoIr2hGSLA3NqZy3ZEX+b3VygBqZkFlJfYeS6G6xSO7GK6zYNMLXCDP9uxvhgeGKIe
	 Lq2XLmQIIbiNUGpcX4qe94c3Iw8sfQZvf9wS4rqp6T8pe0vcwUkyWhTWW+wEVNlTnBqnn
	 nGQTWUIQr2ogH9W2Ctp4K07fZbHBaVanaU3z8DCR5ZVJ0AzlKGSmhNUU/bGoa9OZw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B87606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHeI089115
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:03:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=; b=m5qupazRtWAC7WbB
	AMCfdpmgTHR5cYL0Hb3Wn2fBWd9zLjegdJ4vaCAnqn4UukDDLOzaZ6/NiW+bOWNd
	ePi1xg8uHj8BrSWLj2GTGlJnGfeKAMnbJV1BEenFRWPrpw5oAjKE2OsS01L139/b
	TBziKi35b2X9DHzvrt/P9m4n1dXxLXfZDWkv+z+DSmqM/j15kjs/kHNrLAFk5iMt
	/nLrRF9mMP1bbuSysEIQSAlsgQNzkyfICZ7aS46CETos+D0cki3sJUWMlJx3y/O4
	i1K4OZPYsPdQoVVPE/ofHbd0DZXKp7bNcOkmr8ZFa7IRC5toPqwWDRXcgDIyPwMn
	j16AAA==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2ys3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:03:32 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8643fa203e8so256582a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429812; x=1798034612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=IrNO17ITuLsk1P+mgwFxkHiGxes4xO516cWhawR5DhF89GKYybIp7GkFxE5yiuKTg0
         aIAOS495dFWbgc6OwKj4gUHYLoAMOHiab500rgzZjQKphdCWyk6OUluAmCl8lWQW6UVO
         EjZ83R7PMKG3YHxaFXh+lRtPEBr2xbVd/UmVpcn2BOjpW5IhFBLFgSt32ryrtz64bqa2
         fEg8QtWlGZkvtP69uoYN3apVuUHfxhaBXWoynTZ5knBf3eaIdO4LQyBULzcw8eUKV9nb
         JY02ZZ6ao7KNsBe7dVOvCWonUJNlDM5P1NCYX60En3RNLV7bk1CmcXUZMY2FbOp4CsCn
         VtpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429812; x=1798034612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=mJoAxrMKriNJDbFcrmqkcPLISRdnp+cchXWCgj86AvF5lJrAYUjQO9Fz9leQMW/WaC
         HErC75Gx6t2W2AvsV1C9R3z8qnJSFQ0WSL/L8+DOM8mHqQBEZt4kiA5qjNa8RWkoYegS
         YGIXgEFNu4YQk7GispqU4uSrGJPwXNfUxi8ahxYK+5+zootqygSUWsWQJZ8X83ziJuek
         ZDMTITdcOMOk0faZeanV5q6cJhKZ425wNWZmWszMjPdX4cW7YaezPv4Qw85Ms0HUglmJ
         33IFI//gOkBNBmZvXXBv2yeJwoWyESDrlAhvKHsh0NPD08vxnRsh5PzqjeUo8GnzxHGc
         6+xA==
X-Forwarded-Encrypted: i=1; AL+hErHWe90EQBCIx8jhT9RuRVbsvWLQ/C46CSHPb/WzOOAonvCJS05h1cVB9qBrd8EGoHRo0NEbg4F/+Zho+B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWi9yEi9TnT5P6v2T+MFC+wlT1mlwb9QZdWq/yXdhI6dfnG2co
	3LW2LrbE67jM8RUC8+hTtgcQRP2356rErJ8z32LGhmQ9NE9PfN2GznTrFqdixYbxnnXbeMWsfPE
	XeFaq5Tyew/fpGFh5BikOnq6shonM4pr9gDyBlcu5srZUsRRFhV5jFUq54aCZfYOvsekV4ieapb
	g=
X-Gm-Gg: AZFdTZcMSoKlG4lUus7K79lOy6FASFLdFlaKCZpR9+AOr0cxUfXRCpT5Dfrv7c4PTyZ
	3nxosJ5njyWVdfRP2Be7DGd/VSofq30q7y+C5mmMQwGqPc5uTd4CrVBXWdXjCpyXA6oIawPlWhl
	deHpm7F0ykEll/kVAb6c8zWg0RctQBYgLGVhcyrWJhky/o25vAuQEvfGow/5GTXYzkeQHPcYjXi
	whDNG8zIsPIWilUTmy8bHpJowzOgOSnFX6NxedcFrGK1GSOJivOTplDqUm6uop81UFsweYYwN48
	ROsKOz6uMOqie+p81Vs1AKBnvPUW1Jkv71LLSAuOrkCVB4gUY+cWy4nwQDasvIw1X0j4vYu2o16
	dc5NGXNyIZ9LxOeQNsm/GKgfovC1Tee75kMjdhHz1/lftB9W3KZjPVRzbMJB43oUOlum6HH25qz
	li06gpEw==
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117274a34.3.1797429811976;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117204a34.3.1797429811492;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1228363e87.72.2026.12.16.06.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:03:29 -0800 (PST)
Message-ID: <52913a5b-7cdd-4b1c-9483-eeb5bacf8ad1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:03:24 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: nord-ride-embedded: Add PMIC ADC
 thermistor channels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111040021.3636059-1-shengchao.guo@oss.qualcomm.com>
 <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b229a34 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=fKwmaL3FaiHol4-xMRIA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: ZAmcewIN5laGMtDHq9x-2BHCYdb50jHt
X-Proofpoint-GUID: ZAmcewIN5laGMtDHq9x-2BHCYdb50jHt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX51sgeG3M0JC7
 ZcSbW6QiHJPr3scjfoEqKrXj15y5R58tnK1XUBqAa5qpm+nMjK5ygA/rx7q3dNJpYkOdVIbPc7u
 TH/8LBbwfx5ww4FWuZN25ekktARMyT0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX6XkMh4tndL0D
 lxhEHfSj2Y8OEHMKpivoV5gvKgMdNwwHEIgwAono6NqqER8seGAqvdYF8MHbbXNW2FpUmbEKXzs
 B27GxDV9TvwZDWnu3ktqKB6sRcyUA1+TrbgzIinZDYc+z2Z7rc828cmSpiDMaI8ewLbJLwJYfJW
 5BxbK64VXgld3i9VvSiE7CXK0nYHsvMfMuGePgYnXZmT5dhyrW3Uzz24ppFbjchgfCNe2Tw4PPL
 Yvn1aYy/C3jGF8g+g/O28AjHb/6aH3ouWWQdDj7p5TSEYbiP1ksSpd1MGZVBsY2daLdNwmSk/kc
 qnSK1ymXELgXbSv2GFA2CwHv+jgj5dNceAD8rNFhXpXXmpQ6/Xu512afBI50PUmyegbyOfw0J0R
 Ly9ldNKLvb2V6V5z3vHPGcw5eZ0GeLf/FcQDz92K802V2wPkxzBXZNOoRoTmjQC45RexskEzr42
 WOBzhLO0v3xOjWT+kiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/11/26 5:00 AM, Shawn Guo wrote:
> From: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> 
> The PMAU0102 (Kai_MV) ADC5 Gen3 controllers only expose the
> REF_GND/1P25VREF/DIE_TEMP calibration channels, so no board thermistor
> feeds the thermal framework.
> 
> On Nord Ride, three Kai AMUX pins are wired to thermistors: Kai
> instance E's AMUX1 (SDRAM3 THERM) and Kai instance I's AMUX1/AMUX2
> (SDRAM1 THERM, UFS THERM). The remaining Kai AMUX pins monitor voltage
> rails.
> 
> Mark all Kai ADCs as thermal sensor providers in the PMIC dtsi, as it
> is a PMIC capability, and describe the thermistor channels with
> qcom,adc-tm and their thermal zones in the board DT, since the wiring
> is board specific.
> 
> Signed-off-by: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
