Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181360;
	b=3Zz6gKERfSVw5Ik/9EPVNV7IFF6bguL3PLzocVr65ywdr+dmClExxRZJcSvI3gWPBONJ
	 iNuds0HCf54dh5/ZDI2vKS/2BpuUUFl1jwH3nblR+M/+Kdk038z+wJfdFII1UCliQOAv0
	 LpmHlj77F32FNCOkf+vnMPCtqIlj5eD5N9iONuH5201SZB/YxCbJTrmUfXP8wp3k2+yGZ
	 Evx6gwjjld4EwPd9dngm5pNDOggHXkxP/Y+RNmyg8xMm/PSzapb4p3bVFZ5jLglIq6ice
	 x6/lEh1apDnf5bWyuIML9SEf6X1qLydL2vIKL4PqBj/G1I5gjHoj1nu2uLCAz0hsrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9+I2NeWQY+OjcahzhOt6ZwdaH6r+cFQb/8fdrTGezKg=;
	b=lJB0TletFx0YwZX3Va/XR77t2O9fd14iUtp7bKr8viXh/efa2bkiJRUas6o+nLd21jzD
	 maotdgCLRVvMfFcffQzXH944zbhaZ6uCA0v9rqG6VWxN8xvFPHSH6KE5IxnmtuE2uUX3w
	 HQIKVUL65CbNoIRm1tVbdVBCkacqnKxQhqj2sw4AEQ1Jxt8jN6J5j7k5FmdZ/9KUT23cN
	 3Be6pj0dnkbWYBQjmlfEGKmPkrFRXnRqRgw3FWsEraScToBLZp6GspoUzNlAbUuojZwUb
	 PweTVqQnQbUXYRA3NitRVvRnqgO7CQ60Ms70IkLvDrk8VYpNP/Y7intauV3ZgRUZV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZmEOAjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FD3606A339;
	Wed,  2 Dec 2026 03:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZmEOAjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E588D1F0092A;
	Wed,  2 Dec 2026 03:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181360;
	bh=9+I2NeWQY+OjcahzhOt6ZwdaH6r+cFQb/8fdrTGezKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DZmEOAjm2aOlXb1xR6olOBn4Q/46LNnDNnIFjLE813Cb1X6hxnMjbbNusbNEoANq8
	 7dMR9195r/cEqNFU58c2fTBbqO4gcAmC/VnxsD7hD6wMMIT56KBL2+jPErprZqcpSn
	 /YFMcwKE44+HIOMl22ydfTBsFFRsXNiW0C1hmDexaDFuk2dws7gXjpbjxE+K5B/SBV
	 t4MX9rkPO4PCHZfyv25rPePcNp9Y4M+LtWAcU4q9TPG50hhdxctxEE7RJVxtc3vdbN
	 Ox53TX+3GGNcm049Yc2sqSCyx4GK8h5pqOgdxXwKoibDx2wEiXBhvXpHnzZsVozr2D
	 VK3wCIOOFu2OQ==
Date: Wed, 2 Dec 2026 03:15:58 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>, Yangyu Chen <cyy@cyyself.name>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
Message-ID: <20261202031558-GKA92497@kernel.org>
References: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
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
In-Reply-To: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>

On 08:48 Tue 17 Nov     , Troy Mitchell wrote:
> This series adds device tree support for the K3 CoM260 TQ board, a
> K3 CoM260 module on the TQ carrier board.
> 
> The board uses the CoM260 module description for the UART console,
> Ethernet, module EEPROM and PMIC, and describes the carrier's Ethernet
> PHY LEDs.
> 
> The TQ carrier board comes with one of two power schemes for the CPU
> clusters. Both are the same hardware otherwise, and the system currently
> relies on the bootloader to set up the power scheme, so a single
> compatible and device tree cover both variants. Once the regulators are
> supported, the power schemes can be described as overlays applied to
> this device tree at build time.
> 
[...]
> 
> ---
> Troy Mitchell (2):
>       dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
>       riscv: dts: spacemit: Add K3 CoM260 TQ support
> 
>  .../devicetree/bindings/riscv/spacemit.yaml        |  1 +
>  arch/riscv/boot/dts/spacemit/Makefile              |  1 +
>  arch/riscv/boot/dts/spacemit/k3-com260-tq.dts      | 44 ++++++++++++++++++++++
>  3 files changed, 46 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261015-k3-tq-dts-based-on-com260-37d5d99a2b9b
> 
> Best regards,
> --  
> Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)
