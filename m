Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108256;
	b=VvKh0p0HBUeLwbVt0I23JoMsleT0V4IH5/YljIfuTTFtIFUyZk/e88aGyftfgG6L2B3h
	 LlO8RCNFPQ8Ggg/G4IBY4gavdaY3ZknjYlEZCURj4PhKBPmsR/OVbxotTZrfP+S6r6+gl
	 /y54RreJPlpVRyjq+PTcc4+BrvhCL9TxLywe8adLP1truyNXKk2f+hcMnt7cp7i+yX0QE
	 YU62wgN22txIktc9fWPrjhOsScffGKLIsi1ijvYHHGljcfbHSUglxAv4pMTu0m3L0WE1A
	 nMdDt2v0bSwWiXrQNHI8/co+TW69+b8vdSHM7mr4pD6gEjQWTfhmud564eTwLe+KucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
	b=yEDUjHxfhrElSew01oOEpAZnWQEAtX1yMkAFb3ybvuHYuB8/DRmNMFMTpRLM3a0l57r7
	 AT5NJomrCYcymDiZjCZeu4kVM1CMGvsRMRjYCv2NQE+xdE/jMDxUVYoqbHUGuWy9m40w+
	 S5gO9bvUj/IZS8fKGD1ddPQklB/3TIRB9UtRtiWouLi3oVlZL6aTdlttoP4h0Hb0ZlAvH
	 QvIUwxrCdGX+4ZRZdYQPEUBe/i5/J90J1yYUSjv5RkSVinpc+lrQw+Ut+mxQRKCVcTJfX
	 vyxqP/8DlYS9JSspAPJQCENRyMmvPMI4GP6Kw2ALYOZcaK7z9SZ6za17EZu2yAhAf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80AF606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80AF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1588443f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108254; x=1798713054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=HaPR6naZJ+0qhdbH4Jun6kRic3EUztHJ3r6Li8l9AZgkLQRhutZa3Dk5ekhgmw4EvT
         vrgro7UFoUKmtyN+0ZEL0uuaBa3mRF5xIU+VvcZh5fGwr5oNV8/PvhIgZ2NCFplbXKwM
         y5GBYEDjxcIssGBupmC3GL77Q2RIRI9RzYGZkoqtDioQ0Xnva25xgB7SIYGWjuwcYqWN
         pF0BQVySMnGBR/MPYg4K83t+lgPe+mlEM6LqCLOw6Kguovzc1PgEEfBPI9FqfUa3ReF/
         Sa6Y7rc9LH88WWGU9ozK8+TruVZ1+v5pHHibXmslVDt8b1q2v9gEQYOAKKzkTRARz3ND
         ztvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108254; x=1798713054;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=E55X1GLBHM1giQ3gliNB5DZ/2K3spONcOzTGUcO6T/Pw8cLaczNnEdRXtfP4pw26h1
         BsUXdpmKh6qGFrN/D6J2qTAdvNG8zd8sDFkvqsjz7Ft+XGcDCTHkHDdtQra4FEnM3tOP
         S2buK+YLVXai80UaCEHIg8BSgDkLW2Qz/QM8DRNmfdAzBhf9lU9Uo8tEi+tTd7EQ6c8k
         an363v31T2hzG6aa8apGCLMCvZ3yOzb13lcBdcnCuvtblM7XsSR8QPfRiOBVDgVJKljE
         P09YaD1EI1vesjARWyk6wu4WfMVoSLVjnpdGf3X181hk0bJWmE/xk/08L1BatgxS8vEY
         Ra/A==
X-Forwarded-Encrypted: i=1; AL+hErHX83gX8po6FnvSVgXCIQ2AKjawwWS6pZBdy70ldjxHs6vYg62wrbnGlpGc9UWIIRudd5NHE/emuiR/uU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2Grhb4luKXyYgQSJUXaHpqXOIKq2GmHYrKcpVCo7V597ivZiS
	5rPEPH/inj1BjUPAa2N5vqhv6iAT1y203mGAzlqw9VhGtQ9+acMRQj7Fcb+lYUkThTM=
X-Gm-Gg: AZFdTZeA1PuA/FJjBOWBFxlmgW5DifKKENBoGkeSDND9VbpuvK7OmsFu1JwW8Hpu//0
	XJ1Joh2sMl4M6xNg83s08zX5JZxBNWdmEeE+LPujjwuybkbYl6uJvlJsPzzyxowjkAOpgm3Z2Vm
	ivuuuJq/gR2oJlbzTn7mcoyy4yXv8IcHtkFElsovTrqXwr7ySd8LTwpAwOJHp3zYrgI9ALQ0Rsk
	vIg0wtC6UVCXjnazL+EMkZ1xVBLAW/UPcMinSp6wn2OCqVimbailA4clH1QSsx/g4s1wzzc7i+o
	SeELktMVWyH3tZmHpzg6nxruc4/GWM556IfRzbUZjNloM+/c0yxY0LRLt+m/7XBLHCQA2Ypwbdj
	ATZV+KOZFPVXHIWoSkL8lV0HKLi3eUu03HB5vYXliwvRvUVDnd9Mf5tlVRNX0J9ALM0suhipswz
	PwO+CBGDbuBZoaCuZ9I2U4ROJhXDa8SzTSqkri4QfddnXJnZFf0q/tEHn0KpTM4CCs4+7XphF+R
	EF7wEiUMCkEwal/CqhY4xRA/4YeRp0htRtBJFSqCHgwwrNopZ+gCdjFlv/6o8bRSfEk5E8D1u6c
	VRb8HpzzE7fqXA9BIMrlZpnyp9iOrK/V3EWLXpo62Z6DZx5DQ/ZzTbdF5UksScla
X-Received: by 2002:a05:6000:2381:b0:4ef:21d8:f24a with SMTP id ffacd0b85a97d-4effb7a5c3amr14935556f8f.1.1798108254164;
        Thu, 24 Dec 2026 02:30:54 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm11600753f8f.36.2026.12.24.02.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:30:53 -0800 (PST)
Message-ID: <d0b00c43-b2bc-4d23-800b-9abd32c9e9da@linaro.org>
Date: Thu, 24 Dec 2026 10:30:52 +0000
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
> port, and its registers through the config NoC. Describe the four
> paths, named as in the sm6150 binding, which has the same two HF ports.
> 
> The properties are optional, so existing device trees stay valid.
> 
> Signed-off-by: Erik Peterson<emcp@enser.io>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
