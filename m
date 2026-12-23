Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016018;
	b=KhMSF0sSucUCA9k7EhDyRsRan46gJ0z8ZDS7CiPW8SW+uS82TqjmWgx/bxthOPH1SGQ5
	 G/9asY2Plw6eYKK6C5NrLhM7swL7iiPeLV62+DXmy/+2gkDxnV3C1u7sQWmKNzkw8BSce
	 X0qzwm/NH0gjzx59/PEb4fRYXfQTIrvLSTTqyiP3HOZ8YuyolxinCnQGDyaqXynIJ1hHm
	 2PVimCmSTaom96p5aV2DoMyr7CX2NxcJSN0OBhIsKDdv9hSUSwhHgV/MJc5o1Z/6hlwSP
	 J5l7bUBmy0cWO4Y9xSufRSDHsXDkBc9vhS9Mbfrb/dBchIHvElEpHQ6AwW2VaPLhvGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p665FpcRmWKwKIEFk0PV2wlcv8A2Eyvd2GmGcHYl7p4=;
	b=l8ixqnYJnicrPhErrLhd7RYOVVMH4X2++qKCkwPHFSIlHw6e+iTYLnhsH98xTMbLCt9r
	 qffYYFNqWfGqE38Lc4CWK/MJgToPn6V5ylYTjZzAaFZmdFEc4WM1kCmZiBexC5NpqVXX8
	 puESfsg7jAjzl3o+D8dGRmcJmfCn0gH7CcrsBs1H6JRXMY80zlWlmvzqLWVL2WCB0bNSG
	 LHSqO1tx/4k40qdJl4+nyxgnHN8TdSBNCLaEY9Gwxqo2wnnJebWidzc1QZjiyIoyQ+azd
	 YbvcEjb8/WtzjZDYx/LCC5PuVx/KdrqGgC+laZ+irFGtf0oQq4gxlXW5DflFAzyKAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozpaOCAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B7606A31A;
	Wed, 23 Dec 2026 08:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozpaOCAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BE11F000D9;
	Wed, 23 Dec 2026 08:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016018;
	bh=p665FpcRmWKwKIEFk0PV2wlcv8A2Eyvd2GmGcHYl7p4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ozpaOCAU3iItknEFnOKYkarTksRxt3JRGD/+ecYnPNh4ah1NX7xjeYjJv2DQLZOc7
	 AccYlTWcUHO7+1iSqQAxQGbhS4hwVXKS+NIC0ww/7d5r7wxeDno9pQPDvVoPWCPTPW
	 pbXI6onMjFQOmYPA6FeDbAOUdD15kuggBXkGu/lIzg+h8HiqE9D7tr7W9xYR0vousz
	 sxIJm/U06Uz9nBYhZCMKHxCK7ZFr22j4H8k1TnwSVaeCbS3EzgFnpYji7p7FPKdn7g
	 4QgCXQYUTtOfUXxbG6rZovwCqSc8K/Msh6qwHKyNfJM+jcdyTsMgXn44wGYmN0R0cF
	 q1wJBhuh3By7w==
Date: Wed, 23 Dec 2026 09:53:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Message-ID: <20261223-vulture-of-theoretical-symmetry-df350a@quoll>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-5-midgy971@gmail.com>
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
In-Reply-To: <20261222134443.120120-5-midgy971@gmail.com>

On Tue, Dec 22, 2026 at 02:44:42PM +0100, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and

The bus esriction does not necessarily look like different programming
model. Maybe you just miss dma-ranges?


> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
> 
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
> add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
> untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
> must keep the plain v2 behavior.  (The ISP MMU has the same limitation
> and can use the new compatible when its DT node is added.)

I don't understand this explanation at all. You try to explain what you
did, which is already discouraged, but you don't even do that, because
nothing explains why you have TWO same compatibles in different setup.

Best regards,
Krzysztof

