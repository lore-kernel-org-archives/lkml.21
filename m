Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=IdKcvu8qq2AskP/nM2bMNtrZVJ6BdRAjgSfYVqi3JV1vzliPP40b5l5ZaiZoJRkoj5oD
	 9942VBlfy6i8deKFuiZqRhkX+c5XuJ4wSwL+IoekFk/Gw1nwjTBkbONR9aJ7GWPvdq8cO
	 pBTkfbVZ7Tx3WsEnldjwxXNSggjnbT3b7gEZSZHJ2yGBNrKGbwN81lFlDHS6vzlPXdiJS
	 Gre31R6tIiZxa65DQbnwSY/d4S9ClGPZotA7dupD+YKcizaa+Tb18cC3hcVzWCblkqOvu
	 8PclEhj4dJnKvmeqVoHjpgtg5/SHURm00D8LqWpjqoT7yWh6+g8EeHNm9rKlTL0bmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=kwSiPYuz2+Zh6c1xapkoCtn9F0sjnXAbpUgAUDHIA2QjPGjikgd+hXNOUWcGo3EL5BPn
	 EI0QrxzX5mBCXGxHQWv8JMi8ioVzlYHq6avFLT+4kdxRI1B41NeBetI/4USpaJOqaEJL8
	 Hry0RJu8wR6hz9HHp7faCz+S93dbWakr4eNvVKxpDVXQ4y60B0wJfox4FXl/YvGoq1wdf
	 yZQY+UMok7nhzMxeoMBIPFQ/Uv+u6Sr2vA3q+Iffz2FkZ9rDkqMWxCh91E3BEtL0ZZ/zA
	 lWeF79sobXvpUEaIEpL2wtaoTgXFhIppbjWAVHaOTm7ewyaDWYl3x4t4hXypt5WtzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C0606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29C0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y2vs4029563
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0918x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b036d5778so17388685a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=FWfnzVwzRqAbb8rofKmsuVezOz9g4/5AuNzBH6m51NikNuBGUNd0HL3Q3tWphjx3WW
         lV6Vm7qFlz8Ozm6D4g7knrRJ6KrkSThItb/TPfRQ1nmHWru/rQZLF7f4439WiJftDN1t
         5Rx5HYQslPA+Dj+X8RqHPTKha63oPC1mKzO0BaDM2KfCHKV0G2aDRaFDDwiS7J300tow
         o8OcXU87UnCWc53oSofPIgeap4l0F7UniXc+X6/saQ9CuSytzGjrK66vO9/7u/BrmAQx
         WodC+kUM2Q7Ouj8kHHlmhn8jSKA3IZkc/EaUPafhz0iZTjZAyaumdHoRSdmrjsCbx0Aj
         C56g==
X-Forwarded-Encrypted: i=1; AL+hErGB9qRqoim4YoiIC385RgcEU6b2zQPePbjhedTGu8eVO7XfS5y6xgVnoNNs/zZp777rYtrivWS6RkDxagc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sNg9SgF2JH1uEV+nMjtmSt3Am49NmgWBu2lFJhGTmsqp7efQH
	Sv9kfKRQdfnoCcR/kBYwGTZT8Y2sjrUG0qYNuarb9RDTDTpshPt2t77bHh/hbpuWsjSxKFk4PBH
	6rtarta9vc5VW5waYBRVW/NmpqzQyr1gFSMaegvaaB3mfY2bR1r7rS6/9YlcdYAEt+JU=
X-Gm-Gg: AZFdTZdK9OQTwfWYFCgUwy42/ip3G5K4HMceb6p8fu0v95f1YALisMaipVLRtaxVeBa
	h+B15XTdhjjrF4Aol1ofjAmP+jts5IZCr1SaC5kj7f6xkSOT4hjWGe+icm5AsO42GpywgOdWgtE
	aig+bTIKAJVUdOMMa9RuoAlqZLoXldLrCs7OZZUagbS+9Z8YZ5rAD+XrX1EvPR2bY5aebSGCiom
	vmh3MFJOF/beA39xATmmj1AjD8h7sSHWqW62k/LKqDOQ2n2d2qyh4oCZCAKb7CLdv2JMb+2Ew0P
	2gme91YL+TSNlUPCc/e0r3BBrgphtS1kgbcEcLyu8rsJMEkrG3srqI+hEZqhcSIIFx64wWTbOch
	YJu7CZrTMX9Fv7ney5QmNPYwfN5oAubXiq2nqw756R5/n9GgLfGLhrYgVyCzI37jo5/wv1b4=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247871385a.1.1797327980874;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX4dodYibyxaCX
 f3n3nsNvIe7BPJDRS3vgoFVTCwjtuLfMGoKZJGEMAWpn6ALeBhC/8HbQO0KhJ2a9P3G9UNygZDI
 KkW4puj9UthG3TBcNrTVmBIxpJZZCuPiSV6av6Ai1L0VXUfOfEIuOxBT44xqRgAivB6McuHbxgE
 xxox6Wq8SFpQIvOX1eZJOubnmSBnChqwaEyyqcsayT+hQWdMxoyqK7konDjHtmhmx7Y7RrmZqfd
 5xBbMTui04z1uLBcH8KMOyotqaru7OG/Yj2iC7oSIU9yVkr9FvYknPDk7b1c7pY/dDsq7m4gSOU
 FfkhP0AbR5PEmIlkQeQn/stHJqmnzVTDpJ1gw0GIjeP027twVfie0so/Za1mFhDvhEPI511OqaD
 8I2cyiT5oLl90XnLNQ+MCNi2JDYMTrlPmIToHsKobSMD27u5wa8SM5YYF8IryWSP8qP35/eSnb6
 SaKPA3UGSee4HT4347g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210c6e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzqjT8Un6A+Gb
 ZyApTVDamxoxYzSByJE843PvPQOb5aXahIJTAD8aaWWpsUA0jkVrjPWPSlBU9OhFKXbLqgagpRl
 zi+c5+B9R2hz9wLQlvRu45axn9MMlD8=
X-Proofpoint-ORIG-GUID: geLr1CQ2KyxCkVUhNuM4If8GFYlyD-ea
X-Proofpoint-GUID: geLr1CQ2KyxCkVUhNuM4If8GFYlyD-ea
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
