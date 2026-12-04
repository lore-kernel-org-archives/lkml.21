Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423076;
	b=EnKkGUozT17EUx2mDQpMUtZEzIzaIaVbeF3A+sgg1t/8Tk20o/IP2iT9Tur5BBLgZtym
	 apiC7G+8FT/Azsd05hC34Ydyz4bwVQdonQB5NdhmTlsi9CM/hkszSi0VS0GQwg01I161q
	 x4tSyJ82eWCqDKqpQb8BkG7idGYFFAiY85R/6DhPXj8IbJarnN5k0c5r0NNrKEtsz5WKG
	 zGDPrwWJgX2NYtJMaAFE9UEkJEoso0Nc+RU7L9NEs07cZbCMi5MPTNFELpUrute943J5K
	 upeCcPionsv9uOfqAffjBi+eOUFvKRsFGrd9n10IVepFnMs6dZuJQmtHykW2iPFvJsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p8BXPlM7C2sseCbqIjrxHbCgeFCd+MbkeuMfSjkOK3A=;
	b=oo5qbSb0BthX9OchvJYpiOUT1AS3RdolBuuGs+suOZbn4MoJXgy81PhIf8mcL8XuxBWk
	 5CPtXlTJ6LqQQSsnNevkrF2NNe+4CeInDT68fnmy6l4zetZpYWnd3NLQanGTvAbFjnhVI
	 h8WamSl58J6zbH6GJDO/M98/QbX40wLx2A1oM1pEzAMTnmJdFXCvyi6Uj/bgKIYnLgKVy
	 BMFvMT49zcT9XsPKDcMPo6LK9Y2366NFuSYsEEYg3ad1RiI4fI+41UMM0KKhxBkgrIESC
	 3oG7Nt/MTdZBoxf5EXEa0JUGZVEg29vo6U//OmEwhiVJBjUEcd7iM5m4BzzEYahj5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7vke6rO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26689606A322;
	Fri,  4 Dec 2026 22:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7vke6rO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF9C1F00936;
	Fri,  4 Dec 2026 22:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423076;
	bh=p8BXPlM7C2sseCbqIjrxHbCgeFCd+MbkeuMfSjkOK3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L7vke6rOjI73wqt9Bvi1J/tEkIGuZ4qLH8cNFJ58fBJKfb+JIqDRSg5gU4IHtogiJ
	 BrOssdaeO2yJKUKTOqh3QTTTWWva+DKkFtH3/l5xoak8WV+XzvAanmsouWqRljFkL2
	 IdgsR3ycIo+vH1X5hH8MgcIvJ8hpnp4p+HsvQspQqB6F8JaHMFfvbC6ZFPHJ6KAp49
	 NFov6utsaBKD4TDxPqwenYXTVElwCpKfrYrIWmme9AKto2nNbRJntZdowtXrMbvZEZ
	 LwBUMDjBOgWrtBqMciFZ00z0i5g0BXMSYl7EUCSwPhcUEpHfeKetHl1jCSQpNHhD9Q
	 RRHDmJzNlNgrg==
Date: Fri, 4 Dec 2026 16:24:32 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: emcp@enser.io
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: qcom: msm8974-hammerhead: Link the fuel gauge
 to its charger
Message-ID: <axM9kuOGxd_c6Uit@zenbook>
References: <20261122-b4-hammerhead-gauge-supply-v1-1-7ea708ee19a7@enser.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122-b4-hammerhead-gauge-supply-v1-1-7ea708ee19a7@enser.io>

On Sun, Nov 22, 2026 at 05:12:49AM +0000, EMCP333 via B4 Relay wrote:
> From: EMCP333 <emcp@enser.io>
> 
> The max17048 fuel gauge takes its STATUS from the power supply that
> feeds it, but its node does not say which one that is, so the gauge
> reports Unknown however the battery is being charged. Point it at the
> bq24192 charger with power-supplies, as the max17040 binding's own
> example does.
> 
> The driver only reads the property since "power: supply: max17040: pass
> the device fwnode to the power supply core", now in the power-supply
> tree. Tested on an LG Nexus 5 with that same one-line driver change:
> with a charger attached the battery's status reads Charging, as the
> charger's does. Without the driver change this patch is harmless and
> has no effect.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
> 
> Signed-off-by: EMCP333 <emcp@enser.io>

Please use your real/full name.

Thanks,
Bjorn

> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
> index e34d7b864e..48be1f9835 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
> @@ -120,6 +120,7 @@ charger: bq24192@6b {
>  	fuelgauge: max17048@36 {
>  		compatible = "maxim,max17048";
>  		reg = <0x36>;
> +		power-supplies = <&charger>;
>  
>  		maxim,double-soc;
>  		maxim,rcomp = /bits/ 8 <0x4d>;
> 
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20261122-b4-hammerhead-gauge-supply-6c0cf213ae0f
> 
> Best regards,
> --  
> EMCP333 <emcp@enser.io>
> 
> 
