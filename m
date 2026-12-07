Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657916;
	b=Vehb4fPfWCbg5fEAE+sQ8ISA2YgfsThGEvzt90QSdzdA0F0Kq0d8RNdhpB7r/GXEuinR
	 itENjtzVC9zN8P2dvOZ37N+iG/oYHy4seiE0zbLczjBvJprgv1NfwwefUUX1tbgRL75Dg
	 o9X3haKbDoP0moEx0bYCrIyB5IdWHI3pnCpf6QdBtGi8omhK5j9h+9ipgob4qx82Lm0eI
	 25n8i3WxhHwJJGsfeGYqOASgWStiHgaJ7bPEM8vBh3mRnJlx1Xi/RSgOUPvkKG8oK7+Ov
	 nH1nGD4++rYw9yC089l2b8fjQhsgZraAEmxXGpL5vCs07e3hsWDGVWxmhg0RgUe4+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657916;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6JoJIBEDj7aFpDi4cgOtLD5gm2nkdJaVXsG0oGd7/t4=;
	b=kq4BJryx+s9wV/lnN3UTa40snNaL5W4GVz/wY45L310vgL1xaXWxwcbmULjNHOjXEvkX
	 85zUEBaGtI73Fl6u2YPtd5ol36HYYxBnjeQ/Q3oy8Fy5j4eTRU3Y+F9pl+Z7HtG3K3Z/U
	 t4jak5EYYupyI1VN33ey8R2mPvra76mhnrAv+zlJ0ogJQx4QbuMKp1YuSG/PZaAMqghDe
	 BjVq6KsmETaoTIKBKMKPZ5qfSDk1/vj6K5r2jIzegG+4tPKwN6xSD0h+eMLtzpdkIrQAP
	 NFSniGDXeAOA5WiuOgVywSV7Vxslt0jruT5C8HJIVqfFzeiqSYUM8AEo6BHV9ugcOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfCenj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABBA606A31D;
	Mon,  7 Dec 2026 15:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfCenj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D1A1F0093B;
	Mon,  7 Dec 2026 15:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657916;
	bh=6JoJIBEDj7aFpDi4cgOtLD5gm2nkdJaVXsG0oGd7/t4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AKfCenj7cuHu3wQsEQESRUJ2as2b8HltL2C+f+ojcK4ouX9eUrPsmaWedRy1z9yAk
	 v/A8ieu81gDu8Ua+fJfeb0B6nIjWixJ9YuPISomvfoEhoh1HEeeBdRqrmUi86Lu5St
	 bqHqX82hYNdQCJYyoozzx6aGOYUo7S5bNQxATRpzDSdOVJe4UTYrscjplrP84bzNK6
	 /Kmbm0x6Wybbzu8FL2YWRImY3RknPoB4N8PBvf7zwtxAww6rVpniqHOtUt3l6+WXjG
	 PAGBYhs71soW/GFOpU9XJEbOTgQ5nopysFYrqG9OJ9+MkjS/5QB9BENv009y8Nd4Mm
	 mBwLfkNTQmm0A==
Date: Mon, 7 Dec 2026 09:38:34 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Saeed Nourian <saeednourian82@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add Firefly AIO-3588Q
Message-ID: <179665791359.496926.17917058263677790157.robh@kernel.org>
References: <20261125114757.654051-1-saeednourian82@gmail.com>
 <20261125114757.654051-2-saeednourian82@gmail.com>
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
In-Reply-To: <20261125114757.654051-2-saeednourian82@gmail.com>


On Wed, 25 Nov 2026 15:17:56 +0330, Saeed Nourian wrote:
> The AIO-3588Q is an RK3588 board from Firefly built from an iCore-3588Q
> SoM on a carrier board. Add its compatible next to the other boards
> based on the iCore-3588Q module.
> 
> Signed-off-by: Saeed Nourian <saeednourian82@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

