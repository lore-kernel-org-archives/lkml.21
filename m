Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770033;
	b=cSFZUAMddbD9aTHTYwyncYDbd/Bz1wEG3TDmhiGMVUGIvN7Y/04xMfr5rH4n0Xd+G1TY
	 QKBIui36yhwtByB+B9Caz7lOpebusz4AyHAxZgE59MjMs+Vgd4xSYHraIfys4sPwrlXCH
	 qi5ZpM/5lc4ShgMLPchERK68t6OYGH8EInB7IHAlv5Ds5HUoDeL6jYS8FWHJHn4WLnO06
	 e5TSLzuqkLBBuP/hDkcqsZNp2vtQufwegknHaA0zFi2esa3fXe3xQs8B338JlYctsLj+B
	 9xgKIJzJMPt/rbYAfgy7szzWBcCClEqrkhcE+GSRUq+F7yq5qa1qjDdjR9F/x4mcB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
	b=ZW3d7JP5ZztQEkVUh/1DM1W9KHdi9A0twn5xDaxKEe8W0mPZ+VyMAXZ0ICFESY2dJDll
	 9aaD5OknAME3UO//9lOmguSk8u6o43yb612gE0BMGA6fjqZyuE2kXVIpWYBC1rUweLXnC
	 0xp/fUbCMX1Aby3zpFlXtP23NlzdhnJjtA3j7L8J/dVR5EWYYrheh/IOoAifzAxgx3BGG
	 +H1jw4aBKiOFUyEmqj0w+QsMr1f6CRcq14U30xr63cXpvzVmO9UQ0p2wSyDGavnRacp23
	 zawa9e2y8ISwD37epoBiDz1ExUTGqdWZYcde6FMp4hY3bO7ySw7JU8tntyoesnAyUdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="SyD6H/6b";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED7A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED7A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SyD6H/6b
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so22143e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796770031; x=1797374831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=SyD6H/6b3M12dkmXR+J4dIy+EdSnC78Ocq+wGshj/PaLjFc3dEpp9TpYeHhUjjs2ro
         3awoXcqrJggqqOqtcnEfngyo9bN+N+b5yUeysmkE89ltYHPSW+s3uBTxKKtzKKS5WENH
         XFCXXt7sa2ukPun8AbGMQ5X73NzfFditoVdVIQGkEijTToXrjflzc2/L3nY53CAor4ja
         VwAOrvE6mUZNBUKno/c50Aoja1vWIFsKaENMKkFjXh80PxHSBd2Yg8tI9iti+02mrLhc
         9iDnDES9ZbfN5ZRBDQx3lJea5EfuK8tBDKjBnIzE173Q70rp6fV/NNGBFjRQRGPzKHHo
         igjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770031; x=1797374831;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=AOV7cfVc1OOvu7ZFHwP99wFjoDfGSkVFC8bHBeNR/xmhGDEkk6p1V652v8zTFI3T4m
         1QizBh3UjZuvWG5lmudUUv4jWfG80yst6FKeM/ihwumW/ZnzLKbBL0xRChacUk3X+isr
         y18rFQvRUfH6ZqGrzWEilTP2slnpurIqjKYh1tPUMAu3eGQj55grTu6ExB+Zyee8nHn6
         y+TlX3jIn0gZcAk11Y5KIAP42cTOetzXnSs/K0z4CpuE9PaPgJLXkvw1VB0f1NztAUnr
         6QZe7vM1xtKjh7KeLOGgr/zllVNKFRVEPqs/zmUbdwCvzad1iLBa3kL8Q2smcTMakRI2
         jUkQ==
X-Forwarded-Encrypted: i=1; AL+hErEnBlLj3oWdukFP+wU6Zr8hwaZ/8rJAJMYja1a8H52n6mniL0qBUsT+sgHvetjltnkqtXgHGFrMaML4XL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD3vy5EHGtro7PmwevhxctCTvr0LwOrkaw50FR68SzEqk2reKE
	JI9xftawARWrhg36MJ3Pt1KSZNfQ/P0Pw23hDRUDi50MT71Vw9Ravcabjgp57fAHIuQ=
X-Gm-Gg: AZFdTZeCY1mv0Zyo5exED2MjwaF05CzQsp2zLJl7YUAwwykwSqYkZt53cOHvb5iNVRj
	9Biv0ePAdUTj0if2djoHxUwT7CabC8knD1G6l8z3KhLlBAWTxYOZcqefMJtoy4ABmnmd1B4QFBd
	mVU61hhzWB5CHiN+5y9JKjMivneCA2fRE5U4pM0WAlwcYFO82Zf/7Ahyi+y6zCKURVYznVPpghp
	2uDWZXLY+ImebokOCXklvf5q6KysaLQjwkXqOeEoYbSDn7JX7px5FORXUG97zRJbzl9c97bpCAy
	9D/2PZxyWuDI1f9DbkgZYpSHHcf/DT9T80KCieckTSBympysO5BiJ2p7obf4lVNDh3yAngf3jmt
	UhGY6PHAoBRZG4lzJoKE0076cDXkNxTWCYRXrT7G5kpUktKN3Y3qK6AUtVMdjAH7md0lFHMXyeq
	mW4nOY6lVnXkB/9u7VwjeVdgOLI1G/v58ExjqeN/590/838ugrmAJMb8gY9max6OCUB03hMMLfb
	vhgKGGrg1hB2c+eHd/1o3SEYMEvhVeDj0mtdriUtaX8RXPJZFudHDCOnePfy9cXJiYzjIeAFIfY
	HNLPIq3j9ypMt3wIhGP+oNvqeiyJzP5AaEQUgJDlxTK0j+IpV7+EQmcVVV7RlnBrjNs/KpiBvBS
	tNNcQkg==
X-Received: by 2002:a05:651c:c08c:10b0:3b0:3c4c:4808 with SMTP id 38308e7fff4ca-3b0447ec69fmr1475181fa.2.1796770031238;
        Tue, 08 Dec 2026 14:47:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743736sm952631fa.2.2026.12.08.14.47.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:47:10 -0800 (PST)
Message-ID: <393df700-9db7-4d4c-9c9e-e79948becdb5@linaro.org>
Date: Wed, 9 Dec 2026 00:47:09 +0200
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
Subject: Re: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable IMX577 via CCI0 on Hamoa IoT EVK.
> 
> The Hamoa IoT EVK board does not include a camera sensor by default.
> Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
> Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
> clocked from MCLK1 and powered from the CAM1 3.3V supply.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
