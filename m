Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433945;
	b=JmpS04KbwvJYxJx52ZT/CN07Y6azd1pQBglwhYtVpHNt2vbuz6Pno7rh1Xa1Bnqc6w2C
	 hEvT/2kQg3GGEGjkJuN3R+9jN4YWnD9LzHViZT4aseTNhehI9dKcZktDdAW0cI9UqloWv
	 t82TIt3fxKMzNdo+EkudqGqkCi/2cXVbMk1CF/HHZ78fcO7oMtuROk+U/6v/wbPpynI5k
	 YwAD8yXtuWdoK/DEir5EIKoEMH9iUzt12sg/N2DochEU77J2uHX//0xoCw1ihy2A7Ve7l
	 ZD1zEMXKVept6Mq/voSqwdmQ5jp6VhQYfFZks5S3OeK2hmUjSBKn3c2H1+c/FG3Lz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433945;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=CLjkSnpZJlP9yk1hC3riMg8hUfup2dJAugBTGxwa6nA=;
	b=3VzY0D8mgn4axkNQcEEVNasVVaxgiuS/f44KSiDmg1V8QztFHK2tW+INaAdRhGPzafq9
	 xUM8JtMwrDPKHlYL6lc+NTeAv9y6ONiEslT+iGKEZWWYYIWjcFI+tPynAuupRWKBhRnNQ
	 lbvf2sIcb7c0svKEYz8xCSA/xayE2VRTV0DaQYXLIiQGNlUBn5rlThwagnOtTj1T0d4Pj
	 PSqlvPdpDvjX0Vs9WxoSSf5SwA2SeVlZoeHqW9RecnZyYmkv+O6GDo9sq2AfQ8lSXBcd6
	 yhbpAJ+rU7+vo2TFvaYD+bPd0mL3b7d63Q1olJcO9QojHjyvhaQ9YviZPVWpU+DfOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HHfwE/9B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF98F606A32E;
	Wed, 16 Dec 2026 15:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHfwE/9B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F721F00936;
	Wed, 16 Dec 2026 15:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433945;
	bh=CLjkSnpZJlP9yk1hC3riMg8hUfup2dJAugBTGxwa6nA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HHfwE/9BuKbnOfk55wZq9H4Hc7HJemVQ+iyeHcA1agaQ0HK+q7t98rASNq5hrHCrk
	 5ezaFbRv1GUGVFQ6eyryRZd7vvENTy+pwf0E0JYL5O6iM9b3o4C633Wzlr28j4MYBM
	 yV3g7vpWn97xu8oJnoHsGr8kHZZOGHDpP7f5m0GDUWe2CidEw4672+yAJVOIVWXtsT
	 8TyS70A/5SpWSeZ/AUaSD/otWceqCJJFyCGmAcDZ0tk5UbK/u1zhmzemvoclwZTPEw
	 s1yEQSHp7O331zcOPrWZcFcM+F2MvtHDQNFxXrQCmVpcF1P9y6r1yubhz+0XhrCRq0
	 GiL3u6PqXhUCA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, 
 mani@kernel.org, linux-phy@lists.infradead.org, jonathan@marek.ca, 
 lumag@kernel.org, freedreno@lists.freedesktop.org, 
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216103243.345527-3-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-3-admin@mswin.me>
Date: Wed, 16 Dec 2026 16:12:22 +0100
Message-Id: <179743394200.49586.7289874037228928914.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 13:32 +0300, Roman Linev wrote:
> The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
> v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
> the Huawei MateBook E Go LTE displays noise instead of a readable
> image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
> Lenovo Flex 5G both use eDP.
> 
> Require the SC8180X PHY compatible and update both examples. The PHY
> binding specifies the SM8150 fallback.
> 
> Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> v3: Require the SoC-specific compatible instead of retaining the old
>     value as deprecated. Explain the impact on existing boards.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
