Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028103;
	b=CeXkq7Fg9ysqD13D/DG3wEvCw7QIln0uoyDbO9lItWqaDDF/Kl3nwLwxb9cKYpkA4fvI
	 5ZNdCKGXR2W/mN7PKM8HQhKkBAsyA7ROC6ittFYQ5U+bDUQMoUSIryYcZLWJQ6suTUFuQ
	 nWH0NsK63qGhL7D7cz77Owopd6eyXDol+4QCBF1fyuy9OepvbpxhRNiNptRuV83VlTc9j
	 gmuRFzJI1BrnEiEFFqo9CTs5Gak0TmwHIWjRS725NUOAxx7eIh4U8tz0ZqYMvF/oCLvin
	 2lnxPJEMDZbxY2GhmY+aAaoi7h1LVLAIoDpZO1PgsxWMN3BfTx9kfc4SG9OuWbCbsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pG9qc4KsTdQ1LHGQ7S94EZH5uzcvcDAOkUvh0MNtKbk=;
	b=j7H5MH/aEIKu8E09Pxy6ohe9JOqfJhXG3oUOwnVoSWNert8LWWjepwYyC7i3KwgI3HDz
	 4bqEl0qlLu5Nvgq/8ba/+MfqForUMk6pAu/TzQ8wiVtlxq4FQGYYiLJbmziaV48en4Jdr
	 5ksyNlM7hehcqxUHAQ8qnXarEcDyL9z1g4YPZL0Ufs+ZyJigs7s7BoOMUyyxlc+LiB5zh
	 MVgudxYj4zgWo/9caYBq47fXLmm9rJ6apCa+6NVqREWMtZr/+AmyHEMGfYx1eLNIXz/DF
	 2exxx6eNy7phNQkrx90B8A+E3UxVQf+VleM91pa8VyUopTtkPJEPNFaaOfA28Raokkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z495j+DJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4426606A33A;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z495j+DJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5541F000DB;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=pG9qc4KsTdQ1LHGQ7S94EZH5uzcvcDAOkUvh0MNtKbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z495j+DJYYxkVfeXX3lUvuZZPy9GeG/lmpzpDXmHaosK8AfCnlMr5HT5O7z3weAH3
	 YIGb81eFM09SL6F+sHmdYj/1CLCRCf5Z61rn5ra209rdvrRkrz+NgpsbE+7GCLl7Qn
	 CC3KD1NLphL8WCmI/Z+v7t8uIEGQ4B4LjMj0lphQo3rXMU1/VHzBHoK5O01co1bfZX
	 KVofcZns6H/Zgs+D0EgEvQK4/MShAn4TOvaYxU/ej3aMpSIZpGLVF90aSNzvrcZaw+
	 AmYO6um5yNGdNjrv9RuBFAJ0ehDw/xJdsrDLEGLEVDKZBxWx1zxnCXv9JljXNl4rBL
	 CU2uetYcN4RmQ==
Date: Wed, 23 Dec 2026 13:14:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: arm: rockchip: Add Tronlong
 TL3506-MiniEVM
Message-ID: <20261223-auk-of-easy-happiness-eb1aae@quoll>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-2-c48bdb63d136@gmail.com>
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
In-Reply-To: <20261222-b4-tl3506-minievm-v1-2-c48bdb63d136@gmail.com>


On Tue, 22 Dec 2026 23:54:28 +0800, Liu Changjie wrote:
> Document the compatible for the Tronlong TL3506-MiniEVM with SPI NAND.
> 
> The SPI NAND module routes SDMMC to the microSD slot on the carrier.
> The eMMC variant lacks this interface and would need a separate
> compatible.
> 
> Link: https://www.tronlong.com/productinfo173.html
> Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




