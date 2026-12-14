Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266037;
	b=hB6PmpCpGVzJQ0OnKrkusJMAaRwoiL0a0sl1ypqfLEaET1RvrD1Ru2iJundZoZQ6CjE+
	 8+UMWePBDSGRQi7fueUYcWPHc9xDiYPySIZdJMvdTiNMICYREX9SphdcMLU6aM5nfNaQj
	 nZ3V/IkgeH9lborHRXq7R6eSa/QT1Xk19kVjkjtaro5EboI4pnPOE1/nA4le3kOEe2T2g
	 H3VoRGFvJQSb8i8IVbmZnSnTw+z92ERhRkBFm8oPqBhcpf0HGUty67shxzaEtha+023/7
	 78Ykt/rkWds5CLuODO3HBoZPqJySjjRh1b8zLEi5uFx/Li36ly4pZkSc9W9ONoxfcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
	b=h6FmK+/+AKZQTwmnMW54O+IfPpnI05XX4KXX7O9FAmpaZMFxR/6mt/LIBzGZ8hYI4jgb
	 iIGNws0Ojmu3s35G9B2CSAXIJnU1AWv1OkBnwsG4y4iV3U8cDAHzgIeO4XZwQynw56G4z
	 q7nUc5JU9Z9h7H4gre3e0HIcbXwBtKS5wc2q7oqsMPNzRyXAyAAcH2Ae1xwXDN010mJMy
	 MLP2AGgDdEUb55gjwnlhIZFJ16X6UTVwYpdYDEhHJ7P6FTeRoWy8CVQ39mfS5c7vzImkE
	 V1AD33VfF7XlbFONOHNmOkFvUU9a/GVESmn39JLjjpq84755YzkTukoozcPQkx/JpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67196606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67196606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1722055f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797266035; x=1797870835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=f7W08XcyyGRjbg0uH3Htfz7Clv5yKxDvrRQjFWhozQktLfsJwvh9W5n/+FOkrOiTho
         UlKlm/SYDluedZG6JjyBNRoQAVGnQmBQeN6URK+9fL+iw9IUu/7zUFRcaq+MAO94XiTc
         tuP1qRsd48QhlyobVWKf/qtj2sT30pc07r5XIqnDgx3CCRfjpuZyZJ9oHnjI7AHSEJWF
         WWDqeoK/5k+Oj3WrjxGfW9511mqkPc61qd5DLDVcZm7itKl0xLHgE+9qAkKLamLmsplS
         cnpz+szlsOn7aUHuSbXls9aPWjr8TOOLQamZZzdbWD3FvtXiiJZQ8osn7pqLhXLjKsTi
         lVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266035; x=1797870835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=eQ31sCMUYxz453AKLtvhLCMkDfYl7n54q5wMF8O/fdm3ZyLAzaZlvZJ0nUHkeWOaAK
         yeYphTQm2j4VfJbeFvNfqEauADr1sizaZqD4RQaluiB2WUoifycD0o5+IukSAMVYfnZS
         EWX/NhCbk1IP+/bFbyRJAb8BNxEUh7v7NKu+oljOI/pzQv+gbtx3PIArU41fiXRdKWVi
         rIG70q27cDiGAOSj6ZrzdxKbOxoVX8ElQeDONX9nViCjJJV5/TXfzUgDIVB4zgxlvh6B
         7JULUDbJFETQly3BTV9Mn72GStcdHQo+CPUtdxxTSJRIFKuJHPh7iidwD0g/FZJ0xdRL
         eD5Q==
X-Forwarded-Encrypted: i=1; AL+hErHZuBQ78IO2Vyp4w6X6YcDTCadDEx83XwkSoj5SjY83nZmB+Hx/uKEvONu4ZKdzVBjMW/2c5vXrvmuiK6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRUqNK18zr26WfPBMj9uJ3gYq5SE9jtC+Vm0/hPQnT3jdbmCHl
	jGL2Wb+e5213GNKO0ny4TCvuFrV9pOkJyle+Lzu8JHU/ShESKFQdNwPu9wh5YjcyhWI=
X-Gm-Gg: AZFdTZf962BPHPGpnai7uIWQRvyFXrmLVLpgZVm9oADyi0nKSwO4vTnDNpjF2oX3ivm
	YMttJL4YhhmQ5lGNgj+dm6G7x7DDqljS26+0ZbJKKRIEbHXQK7NM1G4lzX8ZeE8A9/5kSM1CV2P
	CgZeRW+FyTk73zTqP03Qbv6xdH0r3PGAhAJD+qPjrWoc0SM0tCWql6s4K+4d1FGju/aAaATL+q3
	rflSSjw8NxONn4LkvUdPys53Hxlx1aZBVsb6j5OwCuAa36B3ZFBeTpXk36w8VjUb9otP0/dbXoF
	LSUR7ja06/Ngd1MK4XXw3xn08egbkzEiK7DxnUHP61uM1pgd5pTLK7yxpNGLuXvc9L/bqVovDH/
	ay/IZtrbfMo+zlm8Eg7sMCddt5JRibX8oMuVmGlZ02oyeXoLFKIwu7BlBVcCp1MhD4hPkFbnrjA
	lO3zmT/k/GvkLya4fi+IfEF2D/nEXO4eZy8A8fKN99WfyUUCUBb38Fan1+BVuebGMLbwrLm8sEE
	w9V+bOpEBdX3EkVXYjvriy4MeIYekkVCKTlWNgVXWWMcxWBBhjLwOCaAkLTiOmV3M5eRLx5ayW5
	a+Ghxr0GMxgBvsKN6AUxv9dU42TTl4xxstFiL/70JuKn2JzBnATjnlzRAXeP
X-Received: by 2002:adf:f948:0:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e4e7eb20ecmr9949122f8f.37.1797266034687;
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm11048805f8f.37.2026.12.14.08.33.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Message-ID: <45b969aa-be32-41c5-aec8-fad767fcf46c@linaro.org>
Date: Mon, 14 Dec 2026 18:33:51 +0200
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
Subject: Re: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Peter Griffin <peter.griffin@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
