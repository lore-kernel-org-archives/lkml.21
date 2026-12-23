Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028103;
	b=hZ5TohgLEvJVdNNBXI+WVKUpDu1jDMvnjDz48VinqNlfwpibnoajjZfDrA+EjOnc26z2
	 Se++cN2jlnD3Cmn/QthO71ZQVk/uHm/Wox24lhhZfu3+hNoQLC08882ho9s/2vWzvtuof
	 lzUFammqTi8y3E2mlDAHJ5ZQf6FG2MBSHa2SFs2lDqcQtq7E1EJ6Sj+5oWoz5OFpkX0Zy
	 bA5R8wvmIPFpBDH9GkoODqxLjxnMu/N6joRRdynkJPDX5Lvlv5P3X2O9UfSVDchjTnk65
	 XJVGKQE/MO5r0wb9QsKpFw40mx833fXGVJKQJdLKtgi23HVqQTJLaUoB4HYO5/VxnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+HumwplEC4doaW6MbdxMO9A3RX/wbQsdflperNf3Jk8=;
	b=047cSxZ5jkQuepNvNgihbJRhYUUZ9FcLw6xZM/JRzbEWOYD4DycHbw4dTzlWyqfUvISY
	 dfG/zlzopchOC4Oupi7KJVF4rUlp2ZAMdGFC34w80Jvs/q8BiDNzcKxSYNV6g6Ptq1L4p
	 ye1gdoRnOlhK143Y2MLD4LZ7931cdp/XiMOvz6aBTwOrFhFnBndUQXjxwhayfG0M/onL0
	 Wh45uOk5EMy6ftSmKUyoEyZUJk7WDLR4b3JuINlMnZgxHq0Am21Lrh2OpyXs2CRw64JPO
	 +Izeveyyt7G4hdZGBlFB4rYqhhvPC2jZREia8wigQykp7IQ+ZBsPXuRo7VhZmg5ryiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSjCGw+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43F5606A339;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSjCGw+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CDD1F000E4;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=+HumwplEC4doaW6MbdxMO9A3RX/wbQsdflperNf3Jk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HSjCGw+U2OAKn+C/EJ4c2PiY2JPTHaLBmMKWSntSq6epWBdUFkSd6FUXa0kgk2VL2
	 TaYrlEMZx7UFYuUuSdgMfR7f1qg+Ojd8KSZQKeVb/dx7FWN/aoEH2zAAkyhDAW39Dx
	 JPSDYeqUT7nFYpalGZgTkTlEbJmvUQr4+umj7714IUtNK+fVPzvQflzD64CFBizA+z
	 lZkOoeaAE9KgK3lQ+HHxwNgkSugthqooFc0h28UyWBbdV7BKq6xv2KBFnhJO/OmKd6
	 J/NuFxu+1nXFVfMbma+u+wLaKl+f9fAlt7ALfzzyGwvK11XOjmLhjQR17PzVSDix4/
	 8OeZrMSIj0gUA==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Tronlong
Message-ID: <20261223-blazing-fascinating-cockatrice-b0d563@quoll>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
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
In-Reply-To: <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>


On Tue, 22 Dec 2026 23:54:27 +0800, Liu Changjie wrote:
> Add a prefix for Guangzhou Tronlong Electronic Technology Co., Ltd.,
> a manufacturer of embedded modules and evaluation boards.
> 
> Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




