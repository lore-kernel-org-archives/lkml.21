Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315002;
	b=B4AQoVsLPxeVS2BPeIk5rRl8OOSEDmYtlQ+U165LAH2oQPuy4HUxsMlrnTKBlkd622rE
	 BBVaP1E4T95xk9HYwKN1Qqw39oVU3Rk61otF4R+DmKARz2bZ3U1FaA0V/2yA/pAA/aW+r
	 42K8sMGV7ixWYs8QhWd6z23/45s6DHzY9JE+MyoZK+VHat6dSbtpycx8dYlmadcsSQ0GY
	 hVEtJSD3eidpOBw6vWCtHbhadQIeR/+gogEHZ4XxPJ9FD2D9It2H7rzdWwifCCSSy9GYl
	 vsyHcRULkmcza+rRPUYSHvZCYajEZ97k2ZgBeom19uc/mCk2KShqEfUYk35Yb67Mh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315002;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cKjkfM+4s4fjSCckXO1+/wcjTsxTvididb0blzZRq64=;
	b=Fu9l4kX8705yyhBGmTj7NfBQjp1n13sCmpsAekMGIDX0O/pH2TSmH+F/KDJgqJ3LRv/W
	 cwN5C2aow78QqKz6JaF59HUs82I+Cv8T40Oy4U6PzzzdCnPQCeDU5vnZ4uO22Zj5kC/jj
	 IjpZMyDptGce7Pn+w4CjhKwlhs/v4A67lS9ey8bSvb9uXLhm4kVmrx43ejJ88oZWvIFdA
	 ymF72lQoW7TrKg9uZ1ruAlEl7h/a8QDD7N+ZiuvJjIHKTuQEEQwe8eI4amXkAjIQ1ecYA
	 l2ShjrL/4HjCzA4vAujrgtEGzgSgq+nPHrm/hfUrB2Oh3BSOtrYz+sTZkJYBM8efgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClQ+Qy44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7681E606A337;
	Thu,  3 Dec 2026 16:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClQ+Qy44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10ECB1F0089C;
	Thu,  3 Dec 2026 16:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315002;
	bh=cKjkfM+4s4fjSCckXO1+/wcjTsxTvididb0blzZRq64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ClQ+Qy44rmO6OUIxDYRMJgD7fVbxEzLtQVh0siPv4rCRMyjuk3RYxJfnCmLkx1vZM
	 xro75dW4UJNaSsFB/TjfSzQCvpIwqPgnuSlBXDZX9/zju3eRly1YEqBItniNHx1ZNB
	 f7px1Hax57vg2Mz1HWsLAhZD01TXtyknvnJ1SPQCUYL4unihjHVpyq0KK99i13rpNy
	 nQh//xQVwS5DyDuHTe1AaMdDLyDI5P8zDihYLfiNKVbOV05VpEzAUX0qSrTM4kaZrH
	 7nGLiHFKvXnURoQwXNStdukFBD1J6aprF2zjmFmabaEjYXEx1Atav0vJsxK1j5cjMx
	 i9J11hCf3c6gw==
Date: Thu, 3 Dec 2026 10:23:20 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-mtd@lists.infradead.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-kernel@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org
Subject: Re: [PATCH v7 1/3] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
Message-ID: <179631499878.3171059.5206980281632306801.robh@kernel.org>
References: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
 <20261202-b4-cs7542-nand-v7-1-81d3ed341c77@gmail.com>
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
In-Reply-To: <20261202-b4-cs7542-nand-v7-1-81d3ed341c77@gmail.com>


On Wed, 02 Dec 2026 09:50:02 +0300, Fil Dunsky wrote:
> Describe the flash controller registers, optional banked data aperture,
> AXI bus clock, flash interrupt and shared flash reset. The controller has
> two chip selects, 8/16-bit bus support and Hamming/BCH hardware, rather
> than only the configuration supported by the initial driver.
> 
> Inherit the standard NAND chip ECC properties. The example explicitly
> selects the ROM-compatible 256-byte Hamming layout used on Almond+.
> Firmware initializes the NAND bus timing.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/mtd/cortina,cs7542-nand.yaml          | 90 ++++++++++++++++++++++
>  1 file changed, 90 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

