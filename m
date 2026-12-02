Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209449;
	b=Ck19nfA5f7RO4Yy6Bi3ZXp6fRR/eV8dKW3K4Xn3VYrgfN+KSb2RABdsA7DJlm2gJsJ+j
	 p3xmjclvP1+jgvsNqxxNbKUheubsnmiSbsi/pSKuNu3duI0vK3DZfaLEaCxg8iQInUSeT
	 TcYwz3e+p/gFv/BPdXDLWhv6f0bIYFLCt/TKIHScV5CILxmAgH9LcuXhw6luRl2qKHnjm
	 L/O7psKYLPAc9eboVunlD1W4eblop0mX8TZq45d90PQFikPPNXWJJzrxnIxI7zUgxfs0O
	 mmPA3yVGhx0xbLvWpKuxjj42mE/hz/g/uDunrtVhvEmayxcNXA8UGo8kFEd3jPcdBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209449;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3YAYAQV5CZoWhsdOmBUZhCdypXqCrx2EZN80XkBkMtc=;
	b=FhbOXppBlNW/m68tqjNUtac/5PF5Msn0bsFZhxw5/DRc/wrBmY9KMehKt0RPyxbanLy+
	 0BauKZaxNRADhsQ1UUVPUuIyQujPFGF+txyddK1qivsxQqoh82UQPbCu7U7JWAWGQxp04
	 6vW+1xzhv3H0/vmVMpg+fYNeycLiwwRLgiVHTt/nccoy0JIzNL06Pxnotr8hoTKc1dILn
	 CDPsca0Xh8X4QIs4zXh2m8UNG9MIPPcnAU4B5VZPh9Hk0h8rx2khfopxxgNFGmXjeFYxM
	 sAiZa9SiYugLE5izEw8t0aOeGJA+yFVZIHl5VroSJDulvJpSRXpAPBwdZaQ3i2zv6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl0zWd2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4786606A33A;
	Wed,  2 Dec 2026 11:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl0zWd2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12121F00899;
	Wed,  2 Dec 2026 11:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209449;
	bh=3YAYAQV5CZoWhsdOmBUZhCdypXqCrx2EZN80XkBkMtc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gl0zWd2Q5nh+ubqYU0ku4vTf42mHNchltJf1qEvlOdTUbX2R94CBmFsle4KwWhnZT
	 3hk1WhYn8GcgGpwhn7ZKp/w/Pvd56gVPU/5XWrtVY320rszWCW26E4hn9GSJL1bXlt
	 E3zsZKys+XOFIcxPvbTQEwQthXTunzZ14nXS0yvhHM+JHM6Q2HdJapcYPw274aYEdV
	 r9+IG95U1lotEwS0jYzo9W7x7S1fjIfM4Vj0/pPu3TZ5Lalht/5sOM/n0KEUO9TpDY
	 4xgUr/DVaYNw05UJvnA33ihZ0zGNIUcGb0Afc/ZOnDMX+XMne5mVsvy8nsc1+Lv9a7
	 DjhyNe4K1eWcA==
Date: Wed, 2 Dec 2026 11:03:56 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>, Yangyu Chen <cyy@cyyself.name>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] spacemit: k3: Add support for BS01DCMA RV2768
Message-ID: <20261202110356-GKA92780@kernel.org>
References: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>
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
In-Reply-To: <20261113-k3-bs01dcma-v2-0-3f0de4a3e1ca@linux.spacemit.com>

Hi Troy,

On 14:28 Fri 13 Nov     , Troy Mitchell wrote:
> This patch series adds initial support for the SpacemiT K3 BS01DCMA
> module in the SpacemiT Cluster Server RV2768. BS01DCMA carries two
> independent K3 nodes; each has a K3 SoC, 16 GiB of LPDDR5 memory, a P1
> PMIC, an EEPROM and QSPI NOR flash. The RV2768 carrier only connects
> the modules to PCIe network cards.
> 
> Enable support for the serial console, EEPROM, PMIC and QSPI NOR flash.
> 
> ---
> Changes in v2:
> - Split into a k3-bs01dcma.dtsi for the module and a
>   k3-bs01dcma-rv2768.dts for the RV2768 carrier (Emil)
> - Add the spacemit,k3-bs01dcma-rv2768 compatible, with
>   spacemit,k3-bs01dcma as the module fallback
> - Describe BS01DCMA as a module instead of a board
> - End the uboot partition at 0x700000 and add a read-only var
>   partition for the EDK2 variable store (Sarah)
> - Add vcc-supply for the NOR flash (ALDO2, PMIC_VCC1V8_QSPI)
> - Link to v1: https://patch.msgid.link/20261104-k3-bs01dcma-v1-0-794025247e4a@linux.spacemit.com
> 
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Paul Walmsley <pjw@kernel.org>
> To: Palmer Dabbelt <palmer@dabbelt.com>
> To: Albert Ou <aou@eecs.berkeley.edu>
> To: Alexandre Ghiti <alex@ghiti.fr>
> To: Yixun Lan <dlan@kernel.org>
> To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> To: Guodong Xu <docular.xu@gmail.com>
> To: Yangyu Chen <cyy@cyyself.name>
> Cc: devicetree@vger.kernel.org
> Cc: linux-riscv@lists.infradead.org
> Cc: spacemit@lists.linux.dev
> Cc: linux-kernel@vger.kernel.org
> 
> ---
> Troy Mitchell (2):
>       dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
>       riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support
> 
>  .../devicetree/bindings/riscv/spacemit.yaml        |   5 +
>  arch/riscv/boot/dts/spacemit/Makefile              |   1 +
>  .../riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts |  19 ++
>  arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi      | 264 +++++++++++++++++++++
>  4 files changed, 289 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261104-k3-bs01dcma-467fe26c462c
> 
> Best regards,
> --  
> Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 

Reviewed-by: Yixun Lan <dlan@kernel.org> 

-- 
Yixun Lan (dlan)
