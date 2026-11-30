Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041082;
	b=MNXY6o919mwel77LgTgNAb8QQFinyHs11M8TfWT6a4eyMdgSIoMCzS4icetyGTpgbLPD
	 PABOywSysWWghLMQVSqIKZk/SHxpWjI4u2jHpaqPqaQTVhYRtOWhevOhw4YLwgArB5vjG
	 0paTv0Y/GjwQ+eCclM2Oy2xvXmdMkkyNOKmUP+CuJBILyfi0glsO6ZxTdRqa3m5XR5sFF
	 4+aDHzJjw+I6zWIttej7yfCtB9u1M0qoDznM+zSP3EWsJ0bMPbaaE+z/i3rE5wLH3WJAY
	 lfnTqT5BmrXcyNwSx15n2I68aOgo0v5tdmLGIZ5F/Dijvpq7UYc05gbyPlD38bE7h7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
	b=DjyUNRPcetkLVYCT65NHSplEqtCoqV4GzCG4TENQXln6oZ2Q3rbQf6ubF0VL9sHCiGx8
	 9I+MnlK+y2Lpfce1pzJuhhCoDFB7V2R/T6NVMXyqP8jP0mEqxEtQzgF6aDVyYmPsZiyUw
	 Qrubm8mmU1Ve1n+xJCqKgv9l672j7P4QMPoZj17S1dJkGH/7kdy8M+7M5wjbRM/HEJDQ0
	 HwlATwekyPJ3klO+ydbqG6XmZNQAsGjPwR2xDbdZqEzMeqRRZSgOvNXtPZDtSvLlO88/a
	 bgO+ppAIfTnbUz0SpTWtVYV/DQLawsyiTM4/9HyWp8QB5biZX7cfMqBPNk4kR9tEzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="koGPph/o";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF3F606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF3F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koGPph/o
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAdf367301
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=; b=eM2s4u7tj5BIH5/B
	jfXA+WE2LHsv6ANlmQC2pPqQBM69C2YG0XCwS9q8BPZ8DuhskvJ8uABUucF44yUa
	d+rr+qDf8Ysrq1gMNOsWa08SuT2SQ7+KjT3J4Uuxk601op79VI7tXvpsFDraLWtf
	/gsZqBHdYVXt/NZJq/1/kfIGyVvDi3/M16DIrpJTz1BHn0N4LDZp9/P0mdvnODSt
	kSblnLs4f+UJzX5T5ejQ4oTohgboez+e0mCqowj5yM3muIomxBlG6wgFIj+lV9ze
	kvs7IV6VC2/xwfgXECm8ZdgxVRd76biOjxIWnY52Ync6Mio6zq1bKRB5a7Z/5N8R
	2oZFLQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t2e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso31940241.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041081; x=1796645881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=koGPph/oLpfHkB+wtweWwkaxI74VVM4fo1zkvptpGbVLtwKuK5oCaTLmA6Lbq5XXfI
         b8HMasWKMS3JlSfbAR3gova0dSLIaBhKvFJ5Ea7SRyjAJ9n6vrQ5u3x/EW0zOXzEN1F1
         OsXvhA0Ve+LfR4LZXe+c19vARNMYxsOuhnBS3D8fDF/y1xDw5tN/nnS7mfrYCUMC0Ynu
         QGkfYY9kYzn9fCUEjXKFkhr51TWb7yuSfacqpPN5wTRp9Xjhv6BDI5fvwgudZWBU5wSF
         O2ZwiSE80nPE/TORsilKnlX25nHw/0L846jXxe1h8odS7FoSC/ibFYbppq1V1kNfgs/c
         grHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041081; x=1796645881;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=K2jrGOnykfu4Mhew5vfsCEbXzq/GvnyVf1e0eISB06km5M4GvBajZLCBXRH2V7nnIV
         zrUkyXUPH3CqfYRO0YoKuvqtWIzDizdPKaNikZ2BmLViubjktW8we5AT0UWz20diaRpn
         7mQ/I+Pygn5JAtGLbU3t/j/lHvEHy0kqC1wR4w4uRyyGCyTJQrKInxFfVJctDioe1Axe
         3A1r3Jl5c5oyYb90S1YA9J53pLNF6k+dqwxeFnwDI8snbKrvHFFiMgkc+nwalhE7znrT
         tVn3dAnWUR0qG0Do8ONG68S7puUlRMUa0Kkf0OOs28uCmXWZYTWhlcgClkq6A4FXNvw9
         ya/w==
X-Forwarded-Encrypted: i=1; AL+hErGIDOv+5TQRlI5B40Zq9f8/s13f9SgETFB5d073H+MLAyxk3dv6WNFneesn0x3uuZOIdWKcTt/e/eSC1bU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/701nZlte9gmBD5oNalxXYusX91v94UiK+Gji9t0xs0sqGtcgH
	Rb+z/Y23neVYnD6SLrnBAR7ueenpSzPHkD68OBRXc4/e6KLdppiUAk8C3Q7mE4NV+sx3QSJycPV
	adhyjUAGxWB/ROWn70zpVt3DlHtcVkv0OCol6U1Ogg5l5ifEc92LNVYOH55HEPl0pJ88=
X-Gm-Gg: AZFdTZedayd0RP7miEGzi2dRTtGC+uCtgt0rmHCtG5D18E7RD2t0E8E4JMy6I7W9m1b
	VUhxmMgbd6jpCHIueVShCim5WvZtCeUF1wMSkHujMakmQF4BHorVIJW1PiC1ZeS5M7JvvcFWmjD
	pV9u0kTaKkhik4AQ9gBEPIxWvZzdigQ9N4WfTK7Er74OckpH9b8C5SpBDWYqimg8B/T/7/zczJW
	wEGL8K0Mo7cvnh4G2r78A1pPYK4h3baM5qSuu6ipk3QxpWLYAnFU6XCZxy/xfXqvMqrPfg9GH81
	ZRLmS9skoAcpNz1Drz7D+LktYtIHxZX8jEY1aapx7SpfdFO1Ox3EyTfqAEOCnJAb/PkZNNrUenW
	TYbUzO7AmgRbqN3fjiKyTrOsDqIDWc6SpLdlklfvnMu5OfjhT+LROVLJGAAjkEHk+ChPVvaU=
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568312e0c.3.1796041080417;
        Mon, 30 Nov 2026 04:18:00 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568184e0c.3.1796041079071;
        Mon, 30 Nov 2026 04:17:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm800220a12.12.2026.11.30.04.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:17:57 -0800 (PST)
Message-ID: <31e7cf32-3710-41f3-86a8-f3a002dff677@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:17:54 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Disable PCIe ASPM L1ss
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d6979 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rI7MzuvFdzHe_VVINmYA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: y10tu4aZhBMvtlFxOs0-kmGwg7o6AjtW
X-Proofpoint-GUID: y10tu4aZhBMvtlFxOs0-kmGwg7o6AjtW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8g7J4zM1Jg7u
 5664WQNcB1G1NHsIXBlOqOroyexBLEJxULL2WAuqAVb/U6YyjHLtUOx/T9jTzcp8tOOS335E2hO
 13vW1EdupVpsg5n+V+HsKacnolEUt5tOZUshWEaeiJtiVYfOgV+3A1YlUB/pngR6DJA0KUxHMj4
 iBsEgO+CZqi2oqSdn9nUfXvLQk9HVwDjluyIcHLOW6nWghzJbaVhLFtL7AxgbI9wrFVGDrWrV27
 bt9JYR3zNB9BcNsIB0WBpJPIN02a3beIXk0u4uqO2pQqx+k57edOMnb1aPT0lgu8s3p9oLSr2x9
 8YzwgHEWfroSukNwzKLpLvZFXrMSmoBziSGAfUXswwd1qTnvPIQX1QQkemIuIKaxmkTXFHHvFLF
 uUs7eaWau/jLXOZJVX2Hh6uyZFZzEETshhZLjbuBKzDkdjg+J6JZIO5k5sIGLBtz5GkEqkQMoE6
 BhaPLZ6hS422NqFvjGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXwkuMc6pdsIwD
 spJH/Y9b9ZSFbVDg+PoF5mwjLCHNOTKl67mtjJ2fdTGXp88lh+Uliao3qtQBTvZII9KNBlE+buS
 SJjtjl0cVrD2TmAh6WBqyT5R1HrpFac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 5:40 PM, Sushrut Shree Trivedi wrote:
> On the QCS6490 RB3gen2 platform, there is no mechanism for the
> PCIe endpoints connected to TC9563 switch to assert #CLKREQ and
> initiate a L1ss exit on the upstream link between the PCIe1 RC and
> TC9563 upstream port.

Is that an issue with the switch, or is that a very flowery way
to say "the CLKREQ# pin is not connected"?

Konrad

> Hence, once the upstream link enters L1ss
> and the Renesas uPD720201 endpoint connected to the switch downstream
> port tries to initiate an L1 exit, a link down is seen. This is
> expected because the upstream link is still in L1ss and PCIe refclk
> is cut-off.
> 
> To avoid this issue, disable ASPM L1ss on the upstream link of TC9563
> switch to keep the PCIe refclk always on.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> index 909039816a21..df26c78e8a8a 100644
> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> @@ -891,6 +891,8 @@ pcie@0,0 {
>  		pinctrl-0 = <&tc9563_resx_n>;
>  		pinctrl-names = "default";
>  
> +		aspm-no-l1ss;
> +
>  		pcie1_switch0_dsp1: pcie@1,0 {
>  			reg = <0x20800 0x0 0x0 0x0 0x0>;
>  			#address-cells = <3>;
> 
> ---
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> change-id: 20261112-rb3gen2_disable_l1ss-dee3d53fa53a
> 
> Best regards,
