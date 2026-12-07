Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680834;
	b=FHGqMaa0njMK5Gg+HL3qGK9nwrB4aqio1zQxUP0YJFsTCkYsF2wDNezeLLRNCDv8XZ3d
	 GJP8WlzO/LUpgbs8T/2JL/TA1hYlBO0Yo3mOe264uuod8ANM97ZfJF5FbmAQmjJ4JVLxX
	 JD9N6yL8HksA/5yIZ9FpXw0X1cQmptTXBWtidPOUflu/kIs4uuGHKMjsF+CKfXyzaJGDE
	 hatLfHBYZOQAj5P9bOzRhwiw5L++malMeL9PMu99nwNfSXxbFefzyuUVVpiSNBx6VHBN1
	 A4r3CM5JApUiXW7FGXKQsDIim82FVP7eye+/JCTomBEGp6t5vDTkZ6scOZL0YuS4/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3/WVC5DtXQ25nJZKCZTKT6UKLkRGdRKkNcKAFv/qd0A=;
	b=EkrqqSBC17MW8JAMPzOqvS6KokuIjmfM82o8SM6kB8TNemTPSU2cdyWWcZrFCFstUP6L
	 ed+zOs+il3D5qztch5sbn7rOdxKOBJFSLavF9x/2T7e8VQrp5KvTpWEmX6VzRLLpF20/F
	 uORcK5IyKfjo5/IKtQUwSIXy9pBJN84CCiAGHTlmNoNUN4Yph5144jrXQaaAIFjGpDE7j
	 EXkf1knNSXzYmBPBjUmPN2ol2cGuWTnoIi2nZ07hMWmnT20I+EZYQuEUIptbQekU2zicV
	 OCEkllMNLzUBCd/PA4MOvDnV/918AnGxkCt4Xp0zYPYW//W1MgEXPglqqGv3wolm92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvIFk8ka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8563606A31D;
	Mon,  7 Dec 2026 22:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvIFk8ka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2DA1F0093B;
	Mon,  7 Dec 2026 22:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680834;
	bh=3/WVC5DtXQ25nJZKCZTKT6UKLkRGdRKkNcKAFv/qd0A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gvIFk8kaqwsdVK7x2IKny3oewWhop4V31xUif5elrirPZo4YqoSH3sPC7D4c1qZDT
	 KSlow+Jxg8CUR3EDnRIjtYGzJSc7UH7yY+x7UDnRUbEZeSD3ESn9PiKKFRJYPSsi0n
	 GyXR53chFSVTlU48ctsWUQh75IE2iWBYjSunQ5m4H9v/4AX25m59NoJFB7vPeEnkre
	 6Iw07GmTJf2APcj5pcXMzavpo1n4YQqVgsqL0b+Kie1fEGTqXi8YYWaiVLPQDDjacU
	 S/QdFyjahosW3sT1ZmKTDnTBhwxILgazrtoj+J3Nmq6AnnP5UTGJ2QAPOXWIQDiSbc
	 oXgkGA7M0LVdg==
Date: Mon, 7 Dec 2026 16:00:32 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mtd@lists.infradead.org,
	Markus Elfring <Markus.Elfring@web.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Message-ID: <20261207220032.GA3439770-robh@kernel.org>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
 <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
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
In-Reply-To: <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>

On Mon, Dec 07, 2026 at 10:36:15PM +0300, Fil Dunsky wrote:
> Describe the register bank, banked data aperture, clock, interrupt and
> reset under a single flash controller node. Its NAND interface has two
> chip selects and can use the receive and transmit sides of SSP DMA
> queue 5.
> 
> Use the common NAND chip properties. The example uses the 256-byte
> Hamming layout used on Almond+.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/mtd/cortina,cs7542-flash.yaml         | 114 +++++++++++++++++++++
>  1 file changed, 114 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 000000000..6015b5a26
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,114 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mtd/cortina,cs7542-flash.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 flash controller
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The CS7542 flash controller on the AXI peripheral bus has register space,
> +  a banked data aperture, an interrupt and a reset shared by the NAND,
> +  parallel NOR and serial flash interfaces. The controller registers select

parallel NOR and serial flash are missing from the binding. I think they 
need to be included as that's going to complicate the binding.

Rob
