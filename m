Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849887;
	b=Rk5EACRYsd2zwVH88pBMZlJdJykcoYDDbvhByKxQrpscoXy4TJoudR1R/x8xZz50Qqik
	 w6Zha+ZYUf/yr0YBG8i0fU2u3xEB+Ad/VLDemABNcNNlvH/V4njrulVvjVvXPM60yuVRC
	 tz1l2EWKEnbwX8ZNuL/HGqDoPTwj9LoU6QRCCDnv5sQ5EasJFnqLRSsJB2E8NezAf8WEC
	 uzLCEhK03hsKoBwyXR4cl5QtcTNWjjYq0t18hmpT2hvFta5bzZSF59o/QlbPCSfcylKqN
	 La+iaXKAp92Ev7tkMq4o6c9rRzgqvEL0C1ejaN69SHo3KiIG3LacH5H0a7DHgpEkWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849887;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NQfoRRT9tFHECBrIATztWxZ1bBREUZ2UN/yfArQX4rU=;
	b=YhNyUCSWDdX1GBUoL3Zt/+bzRzosRUUniES8hlGiD4brVsuiIkbUPvjp3KlAsR6Uih7x
	 vbFUNeoCLd6JpUS2fnWdSUca9RYMFbg4TzSENLflwaWsaqtyp1r+l36vKi2b2UdqrmYqL
	 GwasKfQTGCeyK22aiDSaerRlehDhJNNR7bstA0cKH9gzzrGjZk/vMakrHoJ9BwnMJ5lxg
	 Bg5WpKLCJgsICcjrrEd/G3PTxThq1aXBwnxhYALwppS/j2PdBunHDkRXtLdbV2eLlUMRl
	 pibz213NRF5ieO/IZ2cF/FSn5jYwAQ2X9tU2gKK5G4zU4sDdYm6a2lw/tLGlkb0IF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASqA2ySv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1629C606A31A;
	Mon, 21 Dec 2026 10:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASqA2ySv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75DD1F000D9;
	Mon, 21 Dec 2026 10:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849886;
	bh=NQfoRRT9tFHECBrIATztWxZ1bBREUZ2UN/yfArQX4rU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ASqA2ySvvBkL0n4/dYT+rmWhJo0K9Hx38xpPm3g5+gluqv2W+kv0FJUJzDCKW7G3G
	 Y6FQAo3XYiXlyIMTQ1e0WS3USbZnx5fjJTgAvjoTSFxRW04cM21KMenkZDRjEqWVWS
	 6j6Fpajl2m50unXJJSBHqGhkw7pXM4ZeaxXEZdzty+Xj3wxzTrAJ9ArUZIrPS/lVBs
	 Ehv8zk8z5jQv03TM1yPreAKLoPSw+jSH4fVLygACSqtlm868Xs/3pj7s9WFNTIXXd9
	 y7a0lt9yord3QXhlyjRx0D3Ob0zuhAL807VAtwUZjJ+N8Md7pX16rrddv4HWVaY9A0
	 FhvCK9JfPnrPw==
Date: Mon, 21 Dec 2026 11:44:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: Add Renesas
 R63350-based panels
Message-ID: <20261221-light-tactful-tarsier-4a1691@quoll>
References: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
 <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>

On Wed, Dec 09, 2026 at 04:54:40PM +0100, Devon Openheim wrote:
> +title: Renesas R63350 based MIPI-DSI panels
> +
> +maintainers:
> +  - Devon Openheim <devopenm@proton.me>
> +
> +description:
> +  The Renesas R63350 is a MIPI-DSI LCD DDIC used in 1080p video-mode
> +  panels, including the 5.2-inch Tianma panel in the Motorola Moto G5S
> +  (whose exact Tianma module model number is undocumented).
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - motorola,montana-r63350-tianma

Usually this is followed by IC compatible.

> +
> +  reg:
> +    maxItems: 1

Best regards,
Krzysztof

