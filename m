Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739056;
	b=2taMNDkAvjciOLeidLTkmwDyjqiBji6VvNMLN4njMzXp6wXmjHonSL0cPSi6su2T0f1p
	 PLtGl8rMRuJld5xOFlU/CzWsCtbDHtDSE3Spyyt0t+IB2oI6ViAoAoK5/oDdIYvZIMmct
	 wDiyj2rZz1BJT9qG4xs2prxzKmgnuwQldg1Wptz3K60Uo0oPj+RQu79lDrfD7sYeTqCfJ
	 mV9u7hcm1IRu9AkVJl7vyMMpsv+AIYn+KJaIsVMaDN2xc5n8jI0C9rkGFo4Ig38BHt/jK
	 O6XpUKVHUVzWHcDm8CAwyh71GALgBEAC9U/p0hTq+3M/rb8whRZXHTNKRwp0ugTGPsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
	b=PBg0SSr6W4UnS8IOaBK5kAsU+EUL/KPfBXZGAG6w8w71NLdoXv4gdi3AGvKoeeFTqy/y
	 IbpXMm1LvlaRzXWyDqkxwK5OR4dSgo3BYyEXaENaMHfjkUZAayjFJzhRuWKVlyvqIgeHT
	 PGu3Z2MtweTZh3/uK1ZxC4Z3UIbcH+W4xFEN/0nO1uyZyDv0iIDrGrFRONFD+oS86OhRu
	 dXyz8sBwnNHgkCdeMnf/6sWnBWzeN9/H7zczpXzpwLl9HaDWcVaCCf2G0ihEmVdoy0JhK
	 DdGWGWPqkfKLUCv+lNgiriDtPSJ2PCuSmv6QxFWmnoJD5B4acaVXP/Xaj7qo3v2NfWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5DA606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5DA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so1458745e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:10:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796739053; cv=none;
        d=google.com; s=arc-20260327;
        b=JUgR+PBhr0c9CBWF0WiRip1Txl/02L2/7iNWWqIbngS/KJI44+3X8iscpjXPZolSYz
         7dX5hVeAUNVRDt63R5YweDnc6h4vRJVvvR3XhLfyZvJ8Uz/sdbddVeZVhJLRr+SkBhjb
         5EVue1lewzTw6B0vcnrESafwXWNZe4VN/MDLAqwv51QPcMor77Np9usPudj00IvCDrEM
         IJH970TKo4sGK5f2DcradKizyw1cVI7iXYTUBwG1dHVvhTrGdaA2wKmkj0AyA475Fr7O
         0CFEksx1lgzb33S3RGR90RKBoKQEzLxao9/GAGafI5+fllgO3jZmtJwSOEtF80qEUTj2
         /2pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        fh=q5MIEcPG2f68IXW2fsoQSj4m6/7VHUDIaRWhwcVgKbY=;
        b=TVXL0iXV/npzoNBD3Xw3YUtdg5Kmvp/wJBN+RsWv6r/YMbGd3IHyEU8i/mOMZtBD/6
         MIaM+wM4pdcWzWofEzwi80uVO9c+fbB3vsJHv90loh+yqkm0vG2KfzjL7nzuhBTZkHX4
         ilmuP7DGvDYKk45ehP1BAOesONV9DeSDIHHFnCvOUIww/aBaiERtQhfL4RpZd/qU2GyF
         Eo5xwL43b8+6a3+DuhgtYXeWgOneho46t7/d0G6J04S1hA2S+5ZcaqiCOWDGJvHwP8LA
         Q18zC4YsI8Lk/wagDwCT+XG6f0g/iIeKj2ReH/mXjC5HGgsM765JWJx6TTNM8ViCUeLU
         2LfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739053; x=1797343853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=mW2BWxCKpHBsBnOvLA3et4ZTVPM8YWGk70bWNosYe0MaH6e1YxbWpAChV2CMPnsCZP
         SyAIEUOQ7IpdbQ50xBw2CZ9H+jiqc4PB0H7jCAoYHfE5MeYMSy4pYgm7WvGbCdRGU1fs
         EuH4Z9Jk93lEpf8y9lgOApy8wuWtcQMta0vaonVozKzyTg/JgJjLFa96AvrxVFW7FTCT
         cF0iGGQErZ0GkJWTLEmXeh2NKzn9CeVdWUD/ZMdsN+IGtIT5wKTkh9z7e/MVc5S7HwVy
         HgRmGEAJqihLYmI5vU7tAA3uDSNvJ+03IrHEUtoIcvn8m7D5j2Dq5bFNGsFH30u3gKUX
         VShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739053; x=1797343853;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=OXFMw472uVL9lnaheNbvo6jhLHgLVLAWSWO77vJCJgbPwiq8JX9Y16srKsJ+0iAk1H
         eHWAqLKqwqyjnR/jy3oBgsFP6Qixp50M5fff/QdP5mtbsOSSZH1ka/8Q/KF2jm/yliEl
         c8q3Yr3D2oNnCWePKEh9db9OpgHXUH1ISrjqEULphwHTnaLUgBSFR0uNaqaWV1D5ayKQ
         i7yi4sEJYbzg65Rh9M2L6NErHdQXJKk/W1hOczD9E//YnqZOia2f1l6AsM1O5vLvgCOL
         gTOYd9OnfeN4KOiWJrkEJTk8akWoHQaJXka2Uvm9qe7i2lHjOvShTCQ8qQEv9SRXy1oo
         J4kg==
X-Forwarded-Encrypted: i=1; AL+hErGwA+ouUfjrT8zpJ3xR4ST5E6rvmKK3aQ7fWEa1cAyk7AmEga2jDgwwx2MPo6Uy8WdFCv5WNXfuEj/YNBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHztuMv+Vgi3MM7pShDTMzE165cX9N24QClpjPBhY/5TdYdupPY
	MaW2h4pSKmgkis/Iie4DpByZ5Fy5B0mrKPdMwOk9kHS7he61hQhBqFLcF2WIiuy7grJ6z/JePjX
	YBBFg8BuaU0S95jfBfvZJKAAajybT7+g=
X-Gm-Gg: AZFdTZelV/exn1EmLW28V4UKbNluDpOhQK77uYFelTy+U6p/LiD/h/Q5ls2SLREbO0T
	/5ggu0VmOhKIlT+uBsFWxpE9ayZ5Q25w8k2JrFBF0B39Fvb8D6BDXJRVbSJUpQvix29xXX1rhbc
	/yUn17oYTXp2JugD3Gp5v4LhC4HizIBpZFpgwTZJQ4c/CPuwk/7Ozc/XyLU0i29cVYSKJ0u9jOc
	J3V/DvysDmrqVrobrQZnavnyOiEVkrW4emf35rtFFmvg2+7rMvlYNVulX8rzO10JO089NdmBDsx
	bhVpZXvmPn8/XDGtgANv4jow2aUXn4Z8KlcZYgNiQuzvmwcXa39lt0Bw/g90yjELco7ZmeVkZ89
	chEZk6xl4CjDtztMTeYuocsytc9hBPPwVqQnr2QT+Iilj0/R/7mfiDmxmuKgI9GiZ7ZeVIn+w5V
	JCzJQQyY/+ae6UbwyH
X-Received: by 2002:a05:6512:3e0f:b0:5c3:97ea:4dc9 with SMTP id
 2adb3069b0e04-5c397ea4e57mr2040174e87.2.1796739053275; Tue, 08 Dec 2026
 06:10:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com> <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
In-Reply-To: <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Tue, 8 Dec 2026 15:10:41 +0100
X-Gm-Features: Aa3M54pGqBgB6Ep-2CeM2aj-Bqq7IiBdFLQWCbcQ5wh6sL15wBxA_zaIfd47zC4
Message-ID: <CAPcTEm-mYjc1C+R00x5_a7KOSADxVKo1o=ARbaO8vQSmZRRinQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Val Packett <val@packett.cool>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 6:18 AM, Val Packett wrote:
> In general, this is correct, but what's the rush?

Hi Val,

Fair question, and sorry for sending v2 without answering you first.
There's no rush on my side. I didn't know you were planning a single
sc8180x camera series, and I don't want to cut across it the way I
did with SLPI.

I'll hold these two patches and resend them once the SM8150 camcc
patches have landed, unless you'd rather carry them in your series as
they are (v2 has the bias-disable change and Reviewed-by tags from
Vladimir and Loic). Whatever suits you best.

All three cameras work on my Surface Pro X SQ2 LTE with a downstream
tree, so I'd be glad to test your camera series on it when it's ready.

Thanks,
Robert
