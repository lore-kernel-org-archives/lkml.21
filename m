Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284767;
	b=K8hUCB2Wev+6j0CzD4/5mOVgZ7n67KmQK35FlzMUho0WGBHRzUFHLK8ZfqxqjXaPfBM1
	 k6ivuHFvwIeUj9jDnuDsN3xAtKQcqmw0jwyNB2fMhlxkUsxKNEsraK9L40iwFe7O2CZg/
	 jg24RgadLojJbPmY0IJxXJIyIqEKlE5+jALnDwy1KCql2Txi3NAmE2JI4WM3mc5TC//6t
	 Q1duJyM8KaZXi5fmQfDotRnVndnRq+aS4Ysmq7hW4T/0u2/fAuPxt/rnSoszGKh82RMzz
	 QD3HEFyzjo966T4V0UBfS/kyhLvg0/K3PsUHKXP+ejIYJC9PHtp3C6qEjx/0X+OsULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284767;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=y6rwliEUSGC6wzVbG32QWc2QtSOtbbxQIB+ZnbvgO0M=;
	b=U1gZSpRR2ArQe3kdqBCJpnrqKIwH4HptR8B80E31o0q5HxF8JAV2QtdUAsDxrY3zW1b8
	 4ovfAjP1uwhyWAyY2anpmQL1Ue4wbzYxJQzyVXS+ucvI0NXrOHUx8uqIlDiHCyDvtUnKp
	 jAW5uYurINxv0qCyfyUrmWFTXskcPv+VzFcXVZmjnqm8bBpEsWRHGz0Wdzjs/I4b6sfoI
	 T6mmKtsBBHqiP/UvM9UvpeoQGjNhSGXpn3unjt6f3GU9NBdkIhBf/X4tqTdBYO938uS3S
	 bVP3N2/dqdmDyJprtFtBsCNwJwy4PddlZphQ2F0LGeaoy9XIRDqc1f6peWJQRwz2lQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LZ9bajNz;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D19C606A322;
	Thu,  3 Dec 2026 07:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D19C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LZ9bajNz
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id E94C41FA58;
	Thu,  3 Dec 2026 08:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796284762;
	bh=y6rwliEUSGC6wzVbG32QWc2QtSOtbbxQIB+ZnbvgO0M=; h=From:To:Subject;
	b=LZ9bajNzRrojO8YDN5yrJhgPhcKZQ7Vt3C/bYt3bdBWQfJ1Rw0zlt9zQfypxJi16V
	 yL8rfPA2WqooZgXpPxE9anmND05iTfP9jC3Jr0OlSDg4RvY2NE/ZAR6HdkMmYTTh+2
	 6YAQyhDDcPdg0Q5Q/iKF8Wd60qFv/JXfdTavfBqPYTL1jEmrqMLcwVU1+U0WSH71W0
	 vD4p3MBtbM3ZMU38c85ig57pes59gU5LeUzYdtKhQaSX5zhbyKBsrlCn9ai77oWyMS
	 FaAYkFvcAW/RdUchp5nq3KGS6q5eHEFvhKI2+lB1gCC+JEsKbK4naSxu9rrpehR3l/
	 GwsJbNk8fBiHQ==
Date: Thu, 3 Dec 2026 08:59:18 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH 0/4] arm64: dts: ti: k3-am69-aquila: Add Lotus carrier
 board
Message-ID: <20261203075816.GA24263@francesco-nb>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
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
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>

On Wed, Dec 02, 2026 at 12:42:17PM -0300, Matheus Barbosa wrote:
> Add Lotus Carrier Board mated with Aquila AM69.
> 
> This patch series adds support for the Lotus Carrier Board with the
> Toradex Aquila AM69 SoM. Lotus is a carrier board for the Aquila family
> featuring a small form factor (Nano-ITX 120mm x 120mm) and built for
> volume production.

Reviewed-by: Francesco Dolcini <francesco.dolcini@toradex.com>

