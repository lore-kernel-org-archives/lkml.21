Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617389;
	b=GnDjo1Qdyrx8zBC/1Hng2+raiMBH5mEcCVNrgjpCnM4nhEvWANTWJUJMBJEWXc0AojC3
	 T6VhBEeQDwJEB9wgIF6NWKe6gO4e2QiJgQJklthZzw80sL8+oyxVpVrolyixMwGsgafwX
	 v/T7CSCRSgg0GndnqSUs+bRwp2VJffHQOKZkXNDsnI6IICLeJNVcGBlZB6UGi7R43P0qR
	 myPzoVP+C1dQq8s2unYX8PxzCVSFbT9e4qha/zknxABhVSuXVTtJbIXE40VZS/Jj4r2rx
	 aGNbJptPBr3KZEOfKAMoSgZhJJWgXwzPSiFkDJWGKGeZ6RCckb5GL3AwfwrBX86NMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617389;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v52+60jnPOAf2rKm5As6+MvEs93+lm6LBh71xTf3QDQ=;
	b=sgkFloTh4K64QOsZn8oH7wRu59/eiKdrvAxKA/05HhNV4waqShmNjR3QJ3Jjar8fBXhg
	 8J3zuQqe7m69SAFPRsiKBrDDqSYeSa65mDwcX8HwiXn4OtlOJSSPWsSDiVCNC0ZyPXEfD
	 r5Xq429u6IfxiAuSPC1DpWksHaKw5FJTxTXPgcnkW2Rn2iobar88u8UO24UEMhTJPifkx
	 aPuSHVdhtIuq5oDW4YrOQ94HFaOwOiBX4eVdyM0bgyLdUSWdeJ2C9A3IM+fmfC3NBfmEq
	 3VwxYd/nc3saITcUJCy56+jkEoejDGnbWpZuaSJpuRlPQ1O2LEVRHz5wLrh/Bjb5jow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiKtvZlz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FAC606A335;
	Wed, 30 Dec 2026 07:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiKtvZlz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158471F000DA;
	Wed, 30 Dec 2026 07:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617389;
	bh=v52+60jnPOAf2rKm5As6+MvEs93+lm6LBh71xTf3QDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eiKtvZlzP9ZnK6c2wJEOVFkYhpwRyvFX9OI4XYCvJquFSCwEVKo/iziMTmypPYb4n
	 iG8pU5hQJbfe/L8djBB8tY92YuRkWvAOWJQhp1qBrrJCCPvCMIJh1EF/E94F+89MVH
	 dS5i2vRJ3DJHQQUS7i8SmKGgfpQWwNbB4hCEFCrAHQHpsmHIwtGwjh0zhT7UG8qtk3
	 y1SC9UacF+774kne7+EhTC8cIv+Q0+vH4NJzL9x0ieZaFyXQoMDJQ6rnv9LCtHi76W
	 9d+2Kp9DeGSxF0fjNJycqGpnGsvB0f7lOGM83NmJrAE5pJyDxPDLQzQ1Qmigx6En4z
	 AzJ9p016U4sHw==
Date: Wed, 30 Dec 2026 08:56:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yaozhong Li <yaozhonguwl@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, 
	Chris Zhong <zyw@rock-chips.com>, Zhang Qing <zhangqing@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: mfd: rk8xx: add board level power
 hold GPIOs
Message-ID: <20261230-reliable-pistachio-cricket-4bc59d@quoll>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
 <20261229070025.647-2-yaozhonguwl@gmail.com>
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
In-Reply-To: <20261229070025.647-2-yaozhonguwl@gmail.com>

On Tue, Dec 29, 2026 at 03:00:23PM +0800, Yaozhong Li wrote:
> Some boards route "power hold" lines from the SoC into the board's power
> circuitry. Those lines have to be held asserted while the system is
> running and released before the PMIC shutdown request is written,
> otherwise the rails can drop and come back up instead of staying off.
> 
> Add power-hold-gpios to describe those lines and power-hold-delay-ms for
> the settle time. The driver reads them for every RK8xx variant that is
> the system power controller, so define them once, in a schema shared by
> the seven RK8xx bindings, and reference it from each. The bindings
> switch to unevaluatedProperties: false so that the shared properties are
> allowed, except rk817, which keeps additionalProperties: false and lists
> the two properties: it also references dai-common, of which it only
> allows a subset.
> 
> The GPIO array is bounded at two entries. Firefly's vendor kernel
> handles exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and
> its board files use one or both of them with an RK808 or an RK818.
> The delay applies once after the last GPIO is released, so limit it to
> a single value even on boards with two GPIOs.
> 
> The lines are released from the PMIC's power-off path, so they are only
> meaningful when the PMIC is the system power controller. Require that.
> A board adding these lines is expected to switch to the generic
> system-power-controller property at the same time, so the deprecated
> rockchip,system-power-controller spelling is not accepted here.
> 
> Claude Code and OpenAI Codex assisted with this patch.

This belongs to the changelog, not commit msg.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

