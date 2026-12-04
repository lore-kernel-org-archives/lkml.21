Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416304;
	b=Fj05ipK8oPNnia/+2snUfSADopm3wxVkSF/l4zh5RlCmBM0qBWUjm5DkQx4kEaiUkE/s
	 QuTwVgOygYfHtsZo4GiM5G1fJcQntZVIu3i5eKf0fxB4HXmWS+d3X1yEUrLurFFy8dIGc
	 ZfhgXSWR4OXBRkxcRP5bynQ1k8wgpkE7F+c5LBBCSP8k38vepiHOMhtNOSYn+z6qDygpE
	 ivByuu/7Ax85nmFWsRJC8v56ntO7xgLoY5pFaYCvgS56IMRVPjYgBcjB55wpftK7GPumI
	 YcLphI4DW8mWtScPfJzmwFho71uRcskGf4hob/n7qQAzeinrGcdtlkhg81b01sA8PmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
	b=qKo+NtFKDnSEGKguXrNbjCNRa+OkpgM6HMqans3IlVfawCjPLvJo2QlNgfiJ5xMgiOK0
	 6KkG+gJWXD7HWRVW8cfK1DjoUTNXDn3tSeaewQnsiYa1TlYOrUXv1pRnswUh7j/kF7n2u
	 zASKAlvEfdZFdwx1AxadthxUj5vFZrI9i/L7f+FT4wL2g12EfoxJO1GASFGBCVLxITE5l
	 tZZsgQrWST8rFwfTki8WPHA/M3Mis8Wx6mkFmWI5K6ursgApsH8yylIWGRwgiFwRhg1+k
	 PtRqC0+kUILVso/DdDe6DU7bbGyDZAzwoiJ38E9B5MD8ZPx2bSNCkTAtilOLjNSC3EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D2606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b3a39d0dso631270a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796416302; x=1797021102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=eWpWASVuAseN7ZaD97WS1LRpvUIT4jVYCp99AFptAj1Y5tlIyjAprkeyKBCtHdFTGa
         N/+3BMZUketuP8ACoQUrIGOvceAVAC07tvgfhKl/icafafdi0fyEes5bwj3UMZxnfc3p
         /qNNt0Q4wA5RBNF5bi3YgkBYU7wI18X5Adolc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416302; x=1797021102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=YCgaLJeOT7z2YGlO3Twmr/I6NTg67uiX1oqXBdOU7l3QiKSxcR8B0IOaEGxRLdYMkM
         U/3p8lPk/qqkS0r2dXaWllWwFOO2B2NeEM4YYg5ag/9x3OKeMLjEu8F+9DAWOwpBsvaU
         Iz5NGSCgAK9+plt5pXUjguU4pD5cioJfVo1MR0FRxg2VEUlHEFXzU9dK339js0tzubR5
         WuRgt1cJNqNMzVJv0hSdQ2kEMyFppo83GAHjITh3i27mDm9qlCqsJ4B7OeZBm2/bQdDx
         JdaKAsMf/iFe+EZ2n4lPLCK1ic4s8c2NASmsn0buwXDgzTu1YLaXQRIVrj47GEOB1IS7
         I8nQ==
X-Forwarded-Encrypted: i=1; AL+hErFdTtaeXwE1s0r3C5rXdVQE6FMzDynWK4jkF+9iDet/5OTv9oPmf4CQhmnMy33SsQFL7QrgkoEmCXy/QlU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zg4rolS1gT1Vba9GIIg1KfC7wnBPvVRbHa2i1cDqNstOS/47M
	NaoNiCLKC6lcQFvbGH55BbloAt4mnmC77LSoNqdEmyAPm7FnS3d1HFJG/k8mDCkIUA==
X-Gm-Gg: AZFdTZdy7JjLIOX1idbOv5LvAGa4+hnJiByAO6vfqm0EJIPHlGmjvTp4jX+V0lEKHYL
	Rhs0J3FSIlYmqa0nm4oewmLNxnu61NLwtCw9myPru9r0BVvSP+yN0YFJuYeydCKb9GhrTnLjih5
	vyyuFxoS2RxyeW1AZzrhdPynWgt+OGC5KpGSch3QzxBh0xITztNto4DUMXwc03eSg1+AYjqu+/p
	dLHhgnq/az2lbGIS6Wwvrg2GFdDiIFb42ZSpY+1NByJqEX9ryaPhqXgB8FYXuwy2LzLGngcwQoK
	BGIsAxicrhmcZGMv7NFJHUsaCALjZHl+tJJFUovHyLErXfXy6E9u/vvKQ5ml6Q5XsSh6AKABanj
	sVULC8Gc46wp9nAoKGHTTZU7PPp8Ghc08qNuA6ZJG0kpliNozZ5EGO4jR8YDYRMAS/v294gQYDE
	O6sCHN7y9TXg9Z2Pw6Fe/c23XjHPDKrfceDMBtz+WolPUIeyRTlFw2NZAXfNChC9WP1ywahWhHH
	Q5Qf/oL5Q/irNZkL0xprluPzdidIgRiYyTz4loTPvkoOySYhICjNDUWNlUSsEEM8NDpFarHasxQ
	DlhGS9QXZQtTkX/EaqXluexiUQ==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr4087737a34.9.1796416301957;
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3124220a34.3.2026.12.04.12.31.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Message-ID: <10a2087e-71bd-4601-8587-514d4736217d@ieee.org>
Date: Fri, 4 Dec 2026 14:31:40 -0600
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
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: qcom,ipa: add
 qcom,sc8180x-ipa compatible
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 2:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X (IPA v4.1) compatible string in the
> Qualcomm IPA binding.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Looks good.

Reviewed-by: Alex Elder <elder@riscstar.com>

(Looking at these patches now...)


> ---
>   Documentation/devicetree/bindings/net/qcom,ipa.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb375572c8801e06fbb97c33d9d89..99e5464dc47e53514dc8012ecd06654789ef6019 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> @@ -48,6 +48,7 @@ properties:
>             - qcom,msm8998-ipa
>             - qcom,sc7180-ipa
>             - qcom,sc7280-ipa
> +          - qcom,sc8180x-ipa
>             - qcom,sdm845-ipa
>             - qcom,sdx55-ipa
>             - qcom,sdx65-ipa
> 

