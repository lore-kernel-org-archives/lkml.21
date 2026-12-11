Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982789;
	b=4KHG12v0FLkaoB5D5/rzwot89wsImrcOgLMhocxq2c9tDd391zDrTxCIN7wkOCLY4BBA
	 HD/yJFdRq7vrvtX6nHo3kTfbCop6vUGKGX1b7AAQPpguSeYcoVKYHTDZ8z5BaDU+fEaXk
	 nkF/lfjykfOj/jv8FO+z0Q26q1TPuH0kTiXIkDNDLudHvvpV0CcqAFMnVAOFQ8U17Tvf2
	 I0MIQE70cKddusxNO9Jny5W659Jf2vdntsltBIJT8xJ/HyrICI3wRcv5T6ZvnnEZMW2+W
	 AEge7x7XKvFLcY0o8lYdB56v2+5+XRUvrp9R64SLQUO0VGP6xH0cg79DThc3YIH62RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
	b=OOMlX+sfhpJzcWzE8z6A/sulfOt0cnqaKn3kPJ8zSHkn1xETNpbUJCr13F3wm187eJCR
	 rGSE/rufIM4DTFw5ONLXrSWUnI8ZLhlhvdlowaKLweSiR0Qmm9F2W2U0wnc3HEPSQJ/A7
	 XWqxnxzVOuupgqLFAHFw5JAI2Rr0l4Ofxj5qddT8S/bmJbZc4IakOTWVG7h/y1u42mBnq
	 SUCOpweJZsCA//I+J6qdv+biIniKa7kdDjJFHgFsHbW5ODvnPgk3XEm0YDRSiQA32Q/3s
	 0547n1djj1H4cG5N5WAzQXQtGlKUG54Wt9LT4duZAynWDrSb+ckAcv9KKvbqyd5AdiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6C4606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6C4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pIZ83882523
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
	m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
	Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
	ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
	rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
	oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
	24/F9w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0s8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2184591cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=bIIpXPXqJgRIDB/YYlMJR5kB7zO4q+4psIGY8n2mwNUry9p7Udevi4J6lnDWMG+4CS
         W7YYU5oHg93AfKaP47wXwKQSHESDujqsFvhlTPgn4w5pRlE9KYCrXKCPmHMOIpyNgkT0
         HqCLwJXskgt9x4hLTKqlRQVbq411irirSj9gEV6/e+UuFYqP/tIwkPxUhJAvRctFo8jk
         IEp0JRBrjERjESs3T3rB2mpv1tTL1B6nh1y2HGJLUPcUOSwgZshSMAtPIOSSfw1hZ/rz
         CBEbg4BgzX/QRlALok4cXhnZvo8sRfsLZeZ8nb7zfkXFKUxZfJhDbtPb6BdcgMUgs4Xv
         MTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982786; x=1797587586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=ua5/3IQNgc6CHwdK+gh7E96I/Qkhxs52zu9rgFTI9ukVmZf1/8hHG8fHMnzOxIm79w
         bZdhnlRnsZX43wfyDN+jL3fXbwDzX4OjCswL+JB36FLVLXdmfScHoFXgqZf4jIEHnRFk
         Nq/KfcNbyrtTXSjyUG7zCLduPWheq0JvPdRruQuokTuF7TgLeH1ejUCWnCCCKUj4Zh1r
         wDWCSzl4QeOgiZCc/KQz8bMF4W1jhZRwKqtP5tT/Xyg1v7ZEh5XwKUe2aEyP/eHYeMal
         i4K/iHRe28DVzUnTFHEVuvDFxAZAYeyFSVZF05xCQEGt7dLZnlyMM1oIncDkMi5Lfu1T
         nQ0A==
X-Forwarded-Encrypted: i=1; AL+hErEKppVUTma+oEjjj+vkyEuoQkoVLG4Kvh7tVnEc680CMySE95XDBkmwQSEV1zXikrqfwBsf+EDNoSgQbDM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sx14AHAHvs+dvLPUL2SnZiF7LBkGGYI0Fy2Yyt5xJzH6h56+z
	c3e/eOxnembRo5t2EkujV7gwRNgDsqSjUKEOZJxzMPyZF0N54zT5fTW+TmKCmnmQk83iCplvBSP
	pu4ITfpOUvwP9Zf/YGZSnDvuvbuPA4UKfiv8e0CO63zdnKr0SKvRTvZjwmF1XnC32lJk=
X-Gm-Gg: AZFdTZets82tcmWoYDSuNjNnyuW8ktQp5Fsun3Wi24GEDEX2KlhSKb4EEwBFCws7Ap3
	42mO6ziIOPLSvbKsYKwUNIE1ahSmFFdpyDVRQiwDEUD5eWxqwCDFMF3BHZcG96FK2I4a0p32XYj
	onYJs9LRkTLjoye3Hq6MzU/egzhHG59kjVjuGlGu1xWArbGPh/KXeKeIAJP89R0bciZOvs+nf29
	3udjsU9HCRhEaDzfJw/aMNLdAf5a9LKeOrzaQIPlM1Xi7QmyEzogCQQw2/vtLoksIsL3Mdscocx
	rkBZRV8gbP/A6WIXQTURJzuVqEDS7e5Gqf4UfDZ2duslBerKSyfEYV69QcQdk854j18eCfrlvQw
	GFAfOf+STV9Yf6cyUqNW2sy2g5/cqk8WVibW1aDJwRPwdf11MlBhZP7lzXs9yUyqYUPIyoyA=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6275241cf.5.1796982786017;
        Fri, 11 Dec 2026 01:53:06 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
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
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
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
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fg2V41IFgESlByYRqKRhbUKxMNZ6hAzh
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bc803 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX1mnjCTGT/7I0
 6RMLRW2P0E4f0sYINyJucgjX2rf+p8d4WteSGZc/xNsA1dxyGPPNGlPy6MJw0Lmc4s1/9jsP4fJ
 ig1A4/56SHbfefgVJU+vi7UvJCsOaG+4gvN006GYU6R/LWHvCQYirmzhzo9aUBVgor/jm6pcTYG
 xsayx0XOJ6Mne20jdo7KNGM4EYQMsHYwhqbqmeZq+laqXOx7SweXQX8LQSS6CmsQnte0fYY7ZIj
 1I28b8J3BADaVUkbM9uB+VjLcxf2Nrzf8BkecK3DxJlVCVEVqeSE4PoBva1JVceBC0zszt75FGT
 0EZndWic2/DSdb2AJIQ9vzXRySzvWnSPdAumHT7dQI+9Kj5klNaC80lkhywG04yNI/z2YuKX4LC
 heQRP1c6YUiuViJQWrVuK/zdXqM1xg+JJCDG72vytJxr1ck3DemBqma++/147hzAD9tvgVmzYhW
 pV2Ehwn4whAGicLTIqQ==
X-Proofpoint-ORIG-GUID: fg2V41IFgESlByYRqKRhbUKxMNZ6hAzh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXz64bH5QkzuT4
 tUQkrxk7dUA5T1hCX/815kYAbM40lCw1VTpDvnbtKKX2jWlYWf4SsZ2q3ETtuilcbaLtj6O5Xv2
 gyDB2KBrfCpbhQ3Ckn6oArB9YBPyMq8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110039

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
