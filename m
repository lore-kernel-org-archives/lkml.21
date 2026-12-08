Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769651;
	b=gb14aUOvFCVILZw9wAhFtVlkzq1mJ5YGI/ETOGPt817D+QDOi8F7EJ+XVRJxOiCrPkOO
	 fT853mvz9udoIteMPeeggOLzFYoKR+BGQokOPDxHdO/GncnDisRKhHzxYJJWmnKOJZCcs
	 IR3L2uy01hZIqJVCDaUtS2qxwmspLW8XVjiQ4rlhaGakTd/DkkMxseS0Be3G/Uy5asMKW
	 d2HwpteElAw0JPph/7UX6c/y7ZxvzAD+ZVSt7OCYgMWS3aTJyDlHV5Hn2kthxvExDTIIG
	 EO0eCszXnuQ++KraogkvHzsOFQoqgdbrBiNS6cP/BwcdKDZ8z6nlOnGjDZ4TJSrdL7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
	b=riEi4Kg9siy2ES1Q6GtVdtwr8SV2p3RmirQ41qKN93dJOjVv9Opixq7KOVeULQGziyzn
	 kKRgWkfCwQYyDbz/Lml6WY+ZbFurp7tbJwTwx+yXJ93Vi254MhNGoKdWSlIrQOElHwPR+
	 kt4JZeA1zBaxY3g5Q7XtxMz1fYNwUbhIMibRqujDlt7XZPhQPr/ZTduHIvEpaesEL4Vjj
	 dMHmxlNfwtW/dsEKKTDKhkgMFuyy5KBTz9ZoZjuKaN037oG4xK7s22NCPYKBqqlmcVmaR
	 KQ/ZDDHMjgBTXRDptIPC/b+bpLcBT/twOFtYns11J/YsVOW1FTVVpKl02tDeZ8dBbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6082606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6082606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsGc3n4i
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a9b26481so9094e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796769649; x=1797374449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=dsGc3n4itGPZgCaQAvvTT2TC0ar23TFW5JmeL2m/QXdYLz6jNktvgGWAmsuo3UDkI+
         lcUzTyn60AzoxiS6CuQP/uX09Bb8a6DgM0cJKd8ufNBfobRUwpWTTEkfjUSZdQyMavVg
         tQMUcBWLMxb4vnKMBXqIsCVEA5OVgXQH5/EIxMBn0f7MrPgCXahIzito4wsdQVgDE8cH
         egrWBeHINjfGTjtAskUhlqcic2758mQvs+sZ3ilhmWWGa6u0/jHvs5tYJHQRdUfgNoYq
         +nWz7mrfUPupoTWiBIruY2IRTly8fxanIReTd1bdRRIpH26vKnoG/OkzYX4TJvqcQiEI
         wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769649; x=1797374449;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPJSixGv+FEPaGKN7Brj8afI10/jFHONOKkvT51omFk=;
        b=duHnrAJhiQdB8PrGf4usqyWDYP6Zzb3IUFjBj4eaynwCB2pEpues6em3fQYFkFi8rW
         a+hE2QhKyWjqAZszCoNwxlQofzms1vfNh7Qi0Eo6PVbZWG4jvfABbUf3Ah+rmQPqAKYm
         SN2XaLU5BcQKGXXNFPS+5rMN2I/N3RekEPmF5Uv9CVhIYAslIWpJSULixO88yejCUV6i
         gmPYqLZb/jCcZVlEPiuQMSdMKYdwzmOC1fpcQBj+tvrQ4coTwS73PUwpaq/DWrUuxs1A
         2/NqkNdEkK4uDK8NOlSjj65NEPzCtbAi2BUCO3NiT1YX0KHfPUyxW0uHjBFRuLPL2TpH
         ywmQ==
X-Forwarded-Encrypted: i=1; AL+hErFDOD1g46uOdXZnXXfwtAZ5EGIOoW7NPPCVQIDMD4rKcW2+oRTTAWgrPcM4Tn8YD+px1DuT0UKlMBH1bV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGk28REIa6jlEB4wjUYuflAQdFHKmYUHjW2sVtH1E0FCHDzUxN
	NvGGY4z6RIHuAvI++qzf2UT37CvYqrPmXHM/CZQJnp+oWzntvtkQIoFBi9cvA75PQ2o=
X-Gm-Gg: AZFdTZehC7v19j03aftgqdOfNsRg6X4VelkFSqSN+qc2vrcl4nBuClwiR7ZL4EXLEX5
	GIq6dGR7IXeDy5FlSTfdlOAsLNKi4zSeB/H669wHQqYTytcOWrIQzsxP/eQIXNW2r/veIbFvyDJ
	UlKcietvbK6h+BXnbEFTY2AsJfRlJ5xljRi7j/NTdqNV9PcOI30PjLHSXij5pJMvBc5zsxpj9jb
	Of23AAH66zTiQFoP5jboBRd4OiQYDiQjxQhl16I9I6m2z6d59Bz6lEWfON+4ZZdgW8HWhiPY6NH
	MRDHZLLaKPShKSKelYWxVGTJ8jFC0c38GwfuHUKX+/eONMksWRKwcfHQ9YpoVmpFgsMk9GcATTQ
	hYa88WhALc5VZoF1v6YE4D8zjNSsnOXkGFGCtKqCxecJ41BaayoIoAHQ8DVkrTF/32MSarI8ykn
	dxmHXxvopCN/JtcdyhjXtFEvXubY9Krk1rlO8LratzXGW3bnNvQkWl4aoLj4XNx3Id9mJ87ai0e
	baSxjNX0xpkmIRj1J22RMV9R8Xx0qyVQJxzn4iv3Got1Vw5B2D9Czh0WmFnUuPDMh60oTIeDUkb
	BSCz/CfLm+sclefK096g8lqsbvJ7Xk9nePNx3Ha+TvGv+USQCPLaBdKBfZZnXKfP5i9AL+UM9Ij
	zu6oR6Q==
X-Received: by 2002:a05:6512:4505:b0:5c3:9e05:140 with SMTP id 2adb3069b0e04-5c3b4b7ac23mr181087e87.3.1796769648920;
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c9d1sm858541fa.13.2026.12.08.14.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:40:48 -0800 (PST)
Message-ID: <6a06d5f8-1f70-4c20-b4f2-f48ef7d5ca99@linaro.org>
Date: Wed, 9 Dec 2026 00:40:41 +0200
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 15:18, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
