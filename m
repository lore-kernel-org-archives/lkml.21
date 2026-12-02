Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209366;
	b=e7wNEUHI1jrmQ9hm9hKij0DEwJkRbWKcy7joa+keDisdq5wX81e29H+nwBatCVcKVLsF
	 ZjvY/KfAZEdkO00/EtsKQ7+WgnbrANVcyDUK4OITDUFKeb62quotIcFZ4TT50DVRK1Mxu
	 VQ4GPPK1wBRw9+r1isN4NvJDUWW8NBTT8RhwVqNpqOPQG4HYsHXOVOkFFJGqumq//Zd1T
	 gUxZ9GAw5KIpUN19SnKJxRzdLX0QBtTgqxAGWwSAmF33JtUxDLpQP9PZ1IACghtkbiboM
	 XXaKEIEdvzPl8uA3Sn/+2hNkn8K/vQn6zihBgKLvmqVHjH4geQswOwrRWY1lpp96ctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
	b=fUhmjsaSXgSeHcQLcoqsLCD76VD3AyZYXGffGzQB/KFOwOrgS/z0h44vM4g9MMDU61t8
	 HbSSo4Ymg6I8Lr7jbTsx8v4yQoc0Bfix/1GeKGyA8ih1RVgYCpG2oFjAJuKRCPC2dIGsM
	 cUwPWgnmL8GnR9wGT5/QlCUXK3XLFg5aOyGxbV4AsxGpKfwL4UF/twtlv07M2O5trb7p6
	 zrZjBQy5CuI7anXQAIhRkni7OoNCLzA0fERCKd9xbPdoOE7LWVU9t/0kL1vix6WX9QUSJ
	 hfOUpYbpw6rC8+ZHs6T2f7e6X3uuagxqIBthOceckWmD+6bv/URezdDm90ANGF+NCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F30606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c335ff4666so579992e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=mShQlvNYinOK3DXfB/u5nTxtcyVUY+eDE80sEL7oo5f+3JeowuGwZqebN1+QxqlKP3
         RsMs69gp9F211+xazJElmqMsHILebYDBlLvGPNIhUFwn8UPe7azJkFM+MB1YY5TCajpz
         OXhzYlsWf4JKKNYQWbTiuPmKxtFynLkWTeFs/YX6HgUI21lXhsnSxyNhvUyMcFnMa62m
         rNALvSkE7ckKbQEytjtj/sxlPXYl5suy3/vGohxVrGzOJfImMH7blryo5qwS/4TvIvWl
         PKYS7iZQCpbnicfmgKMTZ/1XE0uDxGcSDhecF7S8MC/mfW6DW8qUEgeqam4Qle+c8zNZ
         SI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=1kmKnOHNahtobVvJrH0YWZhG9fg3cutOBoi5ZNoa3TgAKZeYAJLWcC8XUONOkPapwq
         siqznA/bxnJpFXSHUVRVYL+zGM8saiDVUPj8B/aa5vOSo5eGgX/5XZ/Ulywua+gRDSfK
         zsnEcuGGQ81PG2GdcJ386eo3YqcFMOKW3vwPzYupShSYI6XahcudVXihoo8MVf1yRSzk
         AkJ7s/fV8HzHMFcPaUOSJxJaFfEORXTeOk6iAUD4Ym7APw5qLBuEulRyzzcAfmXvBhgh
         hh08oB/3kM+omgOhBNARSj0Gqa/qm4k/OsU7g5qTwvP6DyLCCkHbdJAZdBQtKx97u2Rf
         zPSQ==
X-Forwarded-Encrypted: i=1; AL+hErFmHNuXC8XZ25t/XtKU/cJfYuG5a8o2/l5NG59hcn5bqfWxESe/Ou2VkaC68+txZ+akkgEpb1mN9JXG9tI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8stvxLrhkQsJTHJBWUBsnPJlC4w/zK/OENo3wLaz6VIaUwKBRs
	A5HenWzpHfavH6uymc4G6H4sN/FGFoaPpRDfacfeSfjOjTyi/8/mh8qq15xffLUlVpk=
X-Gm-Gg: AZFdTZcySeZhJfLTwGflPgyfEZ9rDH9pXIU2RhX5cX8GNULdr30iV/B9i6Rc+iILaqp
	ADDcaBYoFCKa39E/3nEMienVBjFyvqhrXoDXjA2E3ExHM0S4hWFOk0uht5f+LmV1T16nCFZUANO
	VXwpdNMfB0FmXIM3JLY67/GWB2mHCVI/PC4bsZ6gilzbQWQFIJdZjbYTZFe3A1XvQqfB2NGPBFc
	MK/4qNLRo7R53KmuITaaU/bfLtgX/L6yjr3TMdQRKEDTBwB/v/qviYDYKRk+q1hNqE0O/yYzBxW
	lL0S+CjfFBAdjFScR5NPkDH/exKwV6MHNCnh1kyjsIlpBROnxnMklU28Hi4QqdYEdXi+2Lt6Zsc
	PVFhY0fmi1uOs6GYG2G8a65i9YJupd4zH6YouSbQoet7gvBFG/Fk3HvCr2Y19unea65Q/0cqX99
	T8znMCWi2tGt1hogyyWinyezh9nnjseNdTnqSoiLUb5ce9LEkQvCNCpNPXHxmMlCJ7SzK6qrYFu
	oFY/ABg2/PNgwKeALXxzxsZqidyMqLe+h+CumYM1JctHFW8UhFvbB7UsIFXOXq2LCqLT6lZq28z
	6oCRuPQamlwt2sU4Y94LJ4YOpTuJAsDS6ORHTTLUAJQVwtYz5dG2m69vRVYHnAGUh+P7j6ttkze
	LqewoHw==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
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
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
