Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242178;
	b=qV6xUzqC+GBv27w1AdEyWLCNBHvNV4SRts6AgOiuIuOJv7XZs2Xxc2NBrPGLx7JsJxur
	 6oJCHWBJQCOxzM6i/esvM2mZcyvT7GwvqP7H373EPiyUGTVEIcCws7LbnIpalNTLwUb0h
	 +LVhIwnzDKN22n+M8ccbcfigVZg/PuZdbXisLy7UL1794g7dylmKrUaf/31kV50vw485a
	 edBJPMe0SOxRplTElzIvzU7izjfufHAUBpaW3dPewxU584nOL1UUpFEkFeOm2teJnhsAf
	 /PAgNRqJxYwT+xVTZBT5WKlCwHxUAglrQ1O8MW+uvRwy6NpQjiXfDqFbDhLvaYJjF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242178;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IQIuMY5YdEW+r8mAaRCuKtimDPW/xJQe/sphzFfL3Dc=;
	b=zTm/9vExOoDVUpUoRVWOu97Gf6XKktE4QTN0xI6m4eTy3BPpZcWdoSQX7LhjpJI17ahz
	 7aB0lJSrmm1axzSdxQkyHbD2NaxSm2DIiS0OongqxVVUvPHU600wDmulHsKHlRdVM3dP8
	 48P9P3e/Wn2NHd0t8PsQi1sTbBuVZ2VxPmK0wrEhawFxAsiXEcM0jJg/TzTGgEN8e85Fz
	 69kxOwPvgz/PgHHDA+faKiOq+0eKTqeFqOXaX+8BCM3EUBq7Iq0eusQ8S6dGJqltJVPsu
	 dBuTGl/B6UpO9FcU7CbLFywGX0PKx9CbEGFdDimGYpyDBWsIq/PoeZAas+S+ubktSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QStn7WbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B82606A31D;
	Mon, 14 Dec 2026 09:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QStn7WbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928AF1F00936;
	Mon, 14 Dec 2026 09:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242178;
	bh=IQIuMY5YdEW+r8mAaRCuKtimDPW/xJQe/sphzFfL3Dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QStn7WbTOZ6dySSr3gI8GPM7Wi/10X96wpgrLzfFfF3JJOGMfj2owl/Pc8e4eqLBp
	 mKCKrkEGz3CHBRTcAjUIS8IO17vSLPd9+te8/z6TogLb878bxIq2SyL3JYpma/HswP
	 PBUo/ZYeMyHeZ4Bz7TKwAkfqv9dsqXJiOAsJi11I9TMeqfbqEDqMHHTVdPQcKh4CyV
	 YgyHXXoV3aZNLjdmgezfPAQNrBjDYrIXP6ak4cGy8U7xpte/9ydCVm58a9buVaSxrI
	 rj17ydeWS2EmfmK8OGU9TVUCBfhHCOaRbpyoi6eqriwB1I8ALMcO4zUgIp1CXVyuSB
	 L8MzI1d/98AcA==
Date: Mon, 14 Dec 2026 10:56:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 0/4] Add Cortina Systems CS7542 NAND controller
 support
Message-ID: <20261214-screeching-dolphin-of-peace-1cc9fe@quoll>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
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
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>

On Sat, Dec 12, 2026 at 09:34:31AM +0300, Fil Dunsky wrote:
> This series adds programmed I/O support for the CS7542 NAND controller.
> The driver supports a single 8-bit target on either chip select,
> on-host Hamming ECC in the existing Almond+ layout, software ECC and
> raw data. It uses the NAND operation parser to issue complete transfers.
> 
> This revision is for review on top of the two MTD core changes in [1].
> In particular, the controller relies on the MTD owner reference covering
> both device callbacks. The unregister change in that RFC concerns a
> separate error path. Please consider the dependency when reviewing the
> driver. The common API is still under discussion.
> 
> Changes in v15
> - Translate the NOR window through both levels of ranges. NOR and
>   serial flash remain in the binding. Use a single example showing
>   the CPU address translation for NOR chip select zero.
> - Use nand_get_data_buf() to invalidate the cache at detach.
> - Leave binding and unbinding enabled. Stop new operations and retain
>   chip state for existing MTD users without private module references.
> - Add module author information.
> 
> The series was built for ARM and the binding was checked with valid
> and invalid DT examples. On a Securifi Almond+ a RAM kernel found the
> 512 MiB S34ML04G1. Unbinding removed all 16 read-only partitions and
> rebinding restored them. The first 16 KiB of the U-Boot and calibration
> partitions matched the samples taken before unbind.
> 
> These tests used the local board DT and providers. The final RAM run
> also included a separate experimental fw_devlink change to avoid
> redundant proxy links when the NVMEM provider returns. An earlier run
> without it restored the partitions but logged device link errors for
> already bound network devices. Neither the driver nor the binding
> requires that change. No writes or open-file teardown were exercised
> in the board rebind test. Virtual concatenation was disabled.
> 
> OpenAI Codex helped review the v14 feedback, draft the changes and
> this cover letter, check the binding and run the board tests.
> 
> [1] https://lore.kernel.org/all/20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com/
> Link to v14: https://lore.kernel.org/all/20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com/

You are sending three bigger patchsets every day. I started ignoring
them and will ignore. Just way too much noise.

If you need DT acks, please reduce this ping pong to reasonable amounts
(e.g. by iterating with Sashiko ONLY ONE patchset, not three or five!)

Best regards,
Krzysztof

