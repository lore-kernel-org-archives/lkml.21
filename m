Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209276;
	b=vIPE0zgX4WrsGutseFEjIEn4d1BKubTqeH5Ng8M/BMkPYIsJ0freaJVcGK7zPPQIFOvT
	 JvuYXmzw+yHzzrX8h3znk9QG5gojW3LbGX2rmp9MJjN6teoWttOZcdFouxVCrZRXEPYT/
	 feth614Phhs/TKtY4j97PnOOnSsP2ohPzN8Mk95ivF8C9dGyvJ6bZq2bF6ZWbU3ZqfXGm
	 U+oUQZS9sdzFrxL04nMh270UZOL55JsSDRWs7p+yQj3PhojzDYkraE/eK28vBzzFCCEIB
	 ync0fjy3hlL3q/v9F/RZMHMX+YxBOUE4wvD2A5lEMR8Q0ZCTKnSGvJsAo0qs2ft28xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
	b=j7OxrUWiIj4oBDtKsfvRC0uWqzkbb03NqxcGexvagEJnvRVVjG/ScBHpOBioSX9N0snS
	 hV9Q8YDRnfc4R7FcFg5KemPMdnoFeMQxGUCF13YaqiO+JuWBrofFgFkF0A5xCAS3Y64En
	 XNT8RXZ/AzdY3FiKt6e4emY5oUdD45TK6qT+lZLJ1ReXcWy5ZZL3xbg8Og5bAxQfcJWlj
	 njnjzc1ZdJPlYOKpjqhUKMakL98rrkmla+YgNqzfURMIadE4Ua03A+ka0NV3RUSpTwNQa
	 HBE0rRxtNEI8WfHPoZH4HYZm0Xg/NiSuQVk2WapkS3hKpg5cOjIiC0ZjiwM7rebq2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s+1bgj/Y";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C34F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C34F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+1bgj/Y
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so319552e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=s+1bgj/YuhUeU5UfKYAcsVv8hFOcEy0lPclcHqTJKJPo4BxYTqHz/op24/75XSSet5
         wItOl68X2fGBt6biVEXxhDIZSwWSav4lCfX48Baw/m6HF+f8ePLFEETHbM3Gf+TtWOFj
         JesgS7waLqVKy8FzhfrxD2M12oNlZquB0RudZbbW11kEpPBix8inAn/29H1qnvViRInZ
         xcFaGLpRhBN9vwWrv69k9zQ03qOpAOkocM0U+9YhgGrxbuVHfv8S3dNRnOWKvUMtGy+F
         GRiHm1rlXyYYTbuK55LQ+A+61Vfw+wP1g2/HKzlOkyfIT29faCuFzJbYyfz6Qwp7RymI
         KYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=fbp3wyDD1FuLdJb0omjfhzftIV/WmD6UXRjQa31IHr8+V3TjGkjVbAViLxuX6yTjVD
         JwxqX/IKM88nPfIqvC0aDzfM9Wzs8i2fjWU8HOVnlxC5I35xJe9SO0ZTPQe6hArDuJhG
         WLEhB1bXwONecjoSj2yqRpaX10JQoLLRDnd3yjVCqzfB6mEbrOMG4ssI5PQtWvqDxzux
         TpcRYvbIHwWCtQFaNBvLFqUjbh9eam9h9UenB6kHq8yFqogHHckY9KdDfCj8GqQ+eYkh
         tqD4ABXJE3NTgsee8xnMuHOpgewbIilQZvQPgijZ48ZLvXCNNNMYSxkuYX0+9Jo+6IUC
         aY8w==
X-Forwarded-Encrypted: i=1; AL+hErFF3znKV+UV1b9/8AGsDbS7slrOe+U/9SHXp0zOs9HqeK2IkETZVNzjff8HWp47mVpXqd+WFPwIQv3l1pU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bjnoifLiith/QGz5baLwU+XNtRo6QKVXzK1EYrCOGwPXQxxTH
	sIONwusChXoJoeGObrhBJOUYDK5lYQHWOylK1SfrQCk2t13cigpgu+L/LxUzTrofYvE=
X-Gm-Gg: AZFdTZf0nenOI9skTLrZ124I9sULmqZEPxWYjVmg6u4pf7hUMiH7y7eUHlivw9Z5wSq
	1wzCRaA3EBXlAP6xFPFGdUoadgzk5965P/ADqRzQd7zvqyOo6ssvvjBdjZjQfakLEzmcnJW6fUO
	N649WQBgAeQ+tbDMY1pxRW2QfPJJyQh1LoZQK+UsuLk/A9i0GCyBYMaziW1PFI7W/4Jsq44pVtX
	9DxEszhIAcmpSq6t9fwme/zhKYKizyOWFesQ5GllMUono5u22cds6w2D6kEkfgVPyikrxLUWA+d
	Tnks18WzR7dH5E4TTZwHwLYvupOpTRgLhY0vcnzYtWCS3CAFV8GHo1Dnm7/yodDyYUnleLt0nSw
	hBuNIw2I8d6NxmcT7jtSoCi8m5hsaSMALN8aOEhdAFbIbNdaEQAeZG5bS08qrI9e8K9xXbANcOV
	xYtCmWZlXaPdZzXeEQRtP4fl8pPozFXsUr7taU16FClrFkvMVuZHluZmyzKqTU9Wjh0Tf8ObPsx
	kxmfNpYl0fOnXmlKyEogYbp7kLyAexxPxftmwCxNJpa8QT/nBV8thFR4bO7lIT4AyL5fiWC6/Pb
	BtUvBWQvkUHbZCJo9tzsEPBYUUrr6lKlSPx3XOigaHktVEijoBOhkrWAclbCp60MQVMZ2eXidhE
	chWclJLTaXKfh0QCU5/rnHM8vmjzv
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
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
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
