Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016873;
	b=L5cP76mnIyqV5oNTvDcHpBXXnG0WmfP92cRu5FK2CLmaOHN00DvtqJ1GBEaF7DS6KE18
	 KtS44NZwbw21SnF7jG/vgotMkJ8tcLE4OmMespfm7U4liwt4HKZNAR+I/7U4gFHn3xLJf
	 ypdjmppkdqPFw8BOA+DsAnKND3NIGDgid935v2J7nWOsup4cWl8L/k1ybsrvFk/7/wIMP
	 NyOMU3/D+W+7ZE446tBJ/fA6Ygg/909scwvxgfhc/0jJ4WeGg72Qr0LWit9mtDNvkhFCu
	 h+d4dIRVh2qryrT97sF2lM6xyh1JJubRjL5sy6t9rkp26TuGrarxy3Bvm/Miox2YAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016873;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U/21uUWRz9OgUFRAorl3vlCpNVoVaIAgkZ2Lyz4AnAk=;
	b=y+gbi6RA18lVEX2CqmAK4/ciaNf8liWmFXjXmj3uhpU14MfrV+vzQIquZH53pRv+7Hxg
	 Okzy3+6POEBrVCXkbj8eIPdOdvv1zFQWmdX4eL2dnEyidQrShJJ2/mHqf7JdKN63nDqI1
	 1JZPml3ldyKW35ihRFSx9eJn2v82K8SJhDKg5E26a6uW6so+b37lovLBjzkvQFnuF4KYf
	 tzEOxzrVp3T/zRC4JNnmADhZG2ISECydawj7+vTm1KAej0nHF9kzM2saCoTW4/BQYIDNG
	 h/9mMTOdguD2CclJzLVZVFZDMBbcA3dykmBqu2Qsps5HFgDZ2Jo0gtdaMzPugyT78TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VH45rrn3;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9176606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9176606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VH45rrn3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2mNmmW7oRbGkw0yU1tyRuvBhEzL9OK41WrYc7cVw/YU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796016870; v=1; x=1796621670;
 b=VH45rrn3PtH+DTvA4//lIORP1d720L0L3eBfCbpgkBEJ2i2zVQPXNOL4+0Vu4xHRsw7/v8Wu
 YniwOYSD0mXUqUHU6MH3l3dk5agDIMpbktccQ+nu8TwnfkgBtvWny1k+eUaigdcjVtbEK0o/Wzk
 rBg0xkVh0ciPX43v4IsUTEJQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6d71fb33cae87ca;
	Mon, 30 Nov 2026 05:34:29 +0000
X-Mizu-Trace-ID: f6d71fb33cae87ca
X-Migadu-Flow: FLOW_OUT
Message-ID: <dbcbde27-02ed-423c-97c1-d33062fa9ad2@linux.dev>
Date: Mon, 30 Nov 2026 13:34:26 +0800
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
Subject: Re: [PATCH 3/3] riscv: dts: sophgo: cv180x: add PWM controller nodes
To: Hiago De Franco <hfranco@baylibre.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@gmail.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, sophgo@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
References: <20261117-milkv-duo-pwm-v1-0-3f1786ea57b7@baylibre.com>
 <20261117-milkv-duo-pwm-v1-3-3f1786ea57b7@baylibre.com>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261117-milkv-duo-pwm-v1-3-3f1786ea57b7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/17/2026 8:57 PM, Hiago De Franco wrote:
> The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
> 0x03060000, 0x03061000, 0x03062000 and 0x03063000.
>
> Add the corresponding nodes to the shared cv180x.dtsi, so that they are
> available to every SoC including it, and keep them disabled by default
> since the boards still need to describe how the outputs are wired.
>
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>

Reviewed-by: Chen Wang <chen.wang@linux.dev>

Thanks,

Chen

> ---
>   arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
>   1 file changed, 40 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> index d2ec70fd515e..c478e7eb549f 100644
> --- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> +++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
> @@ -160,6 +160,46 @@ portd: gpio-controller@0 {
>   			};
>   		};
>   
> +		pwm0: pwm@3060000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3060000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM0>;
> +			status = "disabled";
> +		};
> +
> +		pwm1: pwm@3061000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3061000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM1>;
> +			status = "disabled";
> +		};
> +
> +		pwm2: pwm@3062000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3062000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM2>;
> +			status = "disabled";
> +		};
> +
> +		pwm3: pwm@3063000 {
> +			compatible = "sophgo,cv1800b-pwm";
> +			reg = <0x3063000 0x1000>;
> +			#pwm-cells = <3>;
> +			clocks = <&clk CLK_PWM>;
> +			clock-names = "apb";
> +			resets = <&rst RST_PWM3>;
> +			status = "disabled";
> +		};
> +
>   		saradc: adc@30f0000 {
>   			compatible = "sophgo,cv1800b-saradc";
>   			reg = <0x030f0000 0x1000>;
>
