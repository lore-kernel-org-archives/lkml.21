Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149798;
	b=vqgzTOtFG6+3/Ae27qnW7i39v3WM1DAackY8pM2ftfPXa7kfedq4RyVqlsYgSRhTdq9W
	 7K0JenBKxZHsUB/8I3EAaShgQxS83B1fus8w0mVaTo5Vo+nl7ynyx6oLdWhk2XxxnzxiL
	 yUW6/oKKLtAVAUgj8zb6AAf6a24o0cx9F2v8vbCUDwq0YQ05Bj+602lKmnhLD5Md7jrg5
	 OwTK3yEZDCWwUYx/IeIAurvQR0BNC/kKCvOkbw/0Y35QUvjiasPF+lg6vC/Q3VMIWhqG9
	 zIUUvFaphRw5/3epgZw/j5DSDv7LneweVbqioYwcldOafvYei3PK0j3AN3ZhNllI3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=MhY3nqSE4ATENo3vgL6Z0arOxZ8e8Cq1HU3vZknGq6A=;
	b=DG0JASkYJST2etkw3zjINokAOBNCMrORPg6UV4R0jpYdZ3PX7M4upr8Dr1H4maY+BGqb
	 Lht8sp3vIJpa+FSRDnGSVnEjYZUsnYl8DbEXIhmIWrJUmOGuDdd/A400aopWQAeZJ62dT
	 gnbJ3UkrpMw0ahGv79se7wfaNY7O0ULV1IU4Nr6Hk9MsIEW+hJahu92QrcwFtm2UyOW3u
	 fOcgN+gVEfBgzsNkGODEv/aoaD8glR00UHxx0eioRs0zLjQQma0yU4gOIGRQZOQiuBZNX
	 XpgoTgJtRK35Wa8GxLGiK35xd8Bv/TkQlTkm43Drj78QFypIBExBuSRMFLLVVd0YzQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEimTVUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD580606A322;
	Tue,  1 Dec 2026 18:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEimTVUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B0A1F00893;
	Tue,  1 Dec 2026 18:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149798;
	bh=MhY3nqSE4ATENo3vgL6Z0arOxZ8e8Cq1HU3vZknGq6A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LEimTVUGblTDWStSnK8d/2v0vJ8IRls6rsgiTHplLty93YCD2HK+TS5CG59DOhX/j
	 l7LPHhBx9zrvcBuILRazHOiKnCPs8dXcKClQwQyvX8G/1YNDIFIOoAqzYEkw3O2gto
	 C45FQ0OdHPBCfxSMDe3fDTIyPKGxyyhcZwJCIknu1AChKHATe6skYTRuw6yQx72Pdu
	 KEKPaqjX0ubN2ru7FWXvl/nd+SDzo58BMIiWKyKfeee2qQ7QhGwZQmbAcpFkPC+Iqk
	 wPObt/kkwsofu3OSg/GdO3DH+yy0RkvaZCZGxmAkjn3MSgqoNYmMuCxlUfHjW00dzt
	 BuKAYNennUt0g==
From: Thomas Gleixner <tglx@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH v5 2/2] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
In-Reply-To: <20261120-cs75xx-intc-v5-2-f2be75c5e97c@gmail.com>
References: <20261120-cs75xx-intc-v5-0-f2be75c5e97c@gmail.com>
 <20261120-cs75xx-intc-v5-2-f2be75c5e97c@gmail.com>
Date: Tue, 01 Dec 2026 19:29:54 +0100
Message-ID: <87bj74q2fx.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Nov 20 2026 at 20:24, Fil Dunsky via wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> The timers, GPIO banks, I2C, MDIO, SPI and a few other low speed
> peripherals of the Cortina Systems CS75xx SoCs share a single GIC
> interrupt. A status register shows the level of the 15 sources and an
> enable register masks them; there is nothing to acknowledge, each source
> is cleared in its peripheral.
>
> Add a chained driver using a generic chip on a linear domain.
> The driver depends on OF and HAS_IOMEM and can be enabled independently
> of the CS75xx platform support.

My comments on V4 still apply.
