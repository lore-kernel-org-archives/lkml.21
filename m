Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504325;
	b=L0mrODSU85FgAuBLt64G1VZSaFBGPDbFvmHx/yH5Zc+PdhHGFZkYwbuDfkbiVGlaXhWf
	 vNFq5UX81b85YPz5rJLK8Zcwj5mOrHDDzAmfydNkmKkSSL10AQhx0cgOZ3CoGknglpBTk
	 2B1QFcud/7qAoInzkrVjY8rdHlTxH940mkYIFbhGUaTMy0Hq6wVDiH1WUQsjIBhrCxnHJ
	 crMdl+T4rBMuyT/kJI4zWHDba/eqI2gERDZoA04fZ0OHRdskAfqufr8Y7QH171vC6flrh
	 /MMKEC7rRPyMN/o0ZaP3Xbgcw2bdy35xP5j87DgOe4RznJpEVGCcLbKfwiPC69mVxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
	b=AepAsSE4781MduCS5vKTgc5wh8t7W/MRsJOz2v8SuRoNMPs1FcL2cd1Uy+C5CxxmPsWo
	 gjrZyvCFMRD7emcXzmtmOI8IZm89WBF42cwV/nEASo0vHS7zQZHjw0NCnLHPJZy+6vx5V
	 2I0yAQOOiG0ZUsD/D0N3FiVSabsgIOS1Y+Q7OPUv9/dMDWqgW97882iP+nI/Qm8kfQSBF
	 HHBTFBj6LBxpRhejac4g2XG1szaHEy8g7fvC7A7LMT8BtfdfDZuLvRK7zF3msqLR0KlF0
	 kfEduUI64z6aR1BKpizgkymmm8qtnVwPQiVTR7OhnTzP61s0V5tx+AshErkNAUPHCOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53192606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53192606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSeg3859883
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=; b=ciwz+25P+89suH6n
	D5e8JUygSfRGDSvY2Sb1+58El+q4luOykdBAnbdXsGRj3WCqXCXyvD3U86hc9xnm
	cGdCgOLAeJg9VM/sMDeLlXtIby4PLmBw1slx0NTahPMnl4Q3yMZuVbFZfoltxkAC
	f93ytAX1hJ2CKufEv2dY+kqP4ds/9OqRnvx6XCmxmuHwsbIqrsorxr+vMo/iXc1T
	rNL1boEilCbUsLAiFpI1taWjbDeYB7IGCOREw1DfbyLghdU5sRGiYKcTx0f0eW8l
	vN3JxMG2tXuzimUpWrNVQBdx1MznrGqfgfxv1MEnolgR153DT5tn5deiBnkMwivd
	ANM2Sg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce88jp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so969171cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504323; x=1798109123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=MqdNO64uE86vDcLXK9cMJ7IdZeWGtWl7qgDODcglwikQ4GqaaepnQEWI55l9570yuA
         cHRd70rvBH6xqDvcAi0imHGmqvq3KCdDdOgzdTUiprAzsH+oWMqOrlO8HGOCaEpkupAg
         1VE4DGGH2XsIWp8uLH29s/kmf0uJ4EuDvep7de99WxfZpD+fASDCZpvhv5gErp9k2882
         2W+hRT9NqUSG6kKpxjelO7sE5HCA9QeJb03mJ7OspJt7yaDQx05F/AMDmZgJBtqUvwB2
         NtTLRb5r/0Ca0GtczTHtFq9HV8qCqlZg5akLInSfKj1IsK+Ad79GvKuEdX/EITb8NxjA
         NhAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504323; x=1798109123;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=O1E5zqAq+3MfzLR4UvI5oK0b718FSB+d3httasmLqRbXilC0UmtRNZqtmeh6mK88sU
         ETT0HbcLfQgpqzOeWdHWtK52cZtNtNwLrKhczQa5eGA6TV3KYOq6twitph6SAQsAIjE1
         r4yr+VSt4jA84bQ6lvCI7Qx5HwfUjRDJlNKQFwo4v++T3OT+Qm/f0nz6tN8mTdO0kdNp
         7ezT/nBcwRqNReyD5PHDha/6xVQCWaRzAxAuLtITy4sOQSNpQsxgkeENOJUdgpLs8Za+
         FoHebNqH4vKvlQrNcgd9NvMTWD4NadnzfG5tMGZ9nAy0s4pWIxWxJ6UFtECN1cZw5fhv
         Z4kw==
X-Forwarded-Encrypted: i=1; AL+hErETgyvw2qhoTGlmaWpBRGNa/up8oWx03WBkrwioHjc9wctoblDHhfzpooXKmPX9tiM4W0c2q1IrmDNTo4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvoHpoN5fPvC9/uCt4+slsWiRcZSacgF6DQvKZ6tHX0+SUuHeU
	tdflLJFA5bkHwhEH4D/Y15xof5xclUYP4M/6TZgZL7U+05VI4T/w88U41di7nAoaiqNhGYserE1
	DDdg1GkwaGWh2pazIJ2/uSiJi5gsMyz8K5lALSowqj7IoS5Dv2vluHrpnrzGfL4nsdDyN5cTeky
	A=
X-Gm-Gg: AZFdTZe2qa1elS3ytoX6D6OUXaGt6cUA5D6n6lYjvH0uFa/sgtdIyNZYj5NKht5OElS
	7IO4A/NfnzrY01VqJetEgLkkIWyi9820vli9AxFzu+yl0YJpPTensjJ8aIPaHJlUFLP9WyyhCjh
	ovIb2DmBaZmb5EApRQ6OgsJWs6cWZsl0HhoDJ0HLJfjxMUDNyeXQrQxKuhmzsuh1lBTtvFq3jbo
	9w0ykcUIU94lc0U1ssZubMhIQxhNOk/NI8fPCwi2rJycnl2Fz8tllm7qgj9rDZGMnUfchf7jWdF
	8oETGMr35jdN9jE2RBZJXDTnK2/WF1rlKejzhxjY1a34v7A+aDCaJqxD+9Sy/MPwE9PiK1eiFKq
	R61WVmRejpmjzLd3Y6NSqYme8q6hxBLISS8e1re1TAd1gmLQXtb32qgWT6Is54S3w7T/ev89HQe
	xhNxJGZA==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837431cf.2.1797504323346;
        Thu, 17 Dec 2026 02:45:23 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837101cf.2.1797504322796;
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5677578c04sm138487666b.79.2026.12.17.02.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Message-ID: <5a72b47d-8bbb-4845-88ec-7095efb9b8a6@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:45:19 +0100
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23bd44 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: DKhcYtXiN2Wcj9fHFAMa5TASUUsRoFH4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1hVP77C3WJUQ
 h1FXFDhVqF47iW8FczT9GPUhY3roX8MGgBUStK/zFb20FPTyOALyl5FSwdAH2978/sn2ScjPfVT
 fEKD+PEpXgpvouOpxBVWOuysEvAyyhI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX0FkAzdcj02lt
 Bjxcu2294OABBCv5puAf6iRx6LYN7/jGeqDWWE8m9Kq9uRo72VHwH7FnWVZhRQJSbpzN7dSa/Sk
 RAI6kaO8N9sLkDSpQKsT7UBGrnUGMMl5k4zj/5vyc8rKv9AYKFbgbfOXsdIlmVkVyPrLv0L+qQ6
 mUFey0GkUkjBHHf0pBS0jDQFyY9eKdqonCOlecE7YILBr+VT/9wd6OQlQ3ITAndPv8tF2z6H3Bc
 kLXVmq6L56kPjF1MThgpuXc9O1LSwBWWM1n+wifN9hHQ9eD6c1gxUze2rwcjQR9k8EvKXQ2jwEx
 qOlynkaoWQBPhzjuwumoSlpZnX9d1JxgTEaXqfE3tAHFhsZEUnaydAqcTsReT5KizmSM4U/wrMJ
 6TCXqfoQpY3sjx29e/0NDnjNPc2bHNBfHJLb7MFjGAFIfzWYBOHTtpNPPx0Nus8Vd2sNqrCC9Yq
 xoS8uje4UB0jSYbEH4Q==
X-Proofpoint-GUID: DKhcYtXiN2Wcj9fHFAMa5TASUUsRoFH4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Please keep these entries sorted

Konrad
