Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936860;
	b=b/cxbc2X4O/koIUziIJMeQybgGn9Bd/x7y7xuJML0VQO3B1PerYsrY3YXBToom9kg2vp
	 O/o1BdTkaKCdAuT2GHmC1MkFPKgNwStZ6O3uV34ZwDbbcUCfe7ROGoRIrS221WJD4s/ag
	 0t6g3vQMfD2JcwluKojSBz62fbRT441+TGaZCfiQ/yoR/aeivma+W+Dl9yRC7KjLhCmdV
	 5ba0PrikBl7OaZiGhk9HvSC2FQUEfA19LKtIN5RecEXQvnXuGlBe33fz2mxmjqu54/+Yl
	 uiBaYE30S1OA0HZfOmuEjjMKaksD3c/i1rFKEamjDDzPbNrYCilLuoeCNuahOQFn1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=1eX+lQm1UYEcCkdl3gR08n/bwYSiOM05Ycfvoo+gjWs=;
	b=CpcSYXyxJUbJorvqlY2UkV546sv0XxJfSJD1qNsuZ8+LbSHOsL2iC56GsJ9P8+UPuvXR
	 mZ2Gzi44sYses+93EocpWkZ+8zeb95SBJ2cBqZ0GsykTQFO2DNZsXGsd/Kxt3VVuP4hwE
	 SX5xTNUDJtCN1vkh/lvfSrB9SeQ5nexGEwbgMYnYQhUVomTTyDwUGiS57fsv1ITHG1t6B
	 Li4WMp3TrkiE+pBnfwHOlo9pAAld1ggX7pHAml9D7fxcZ6ElJ1S/DNa8I61dfoA5TMp6H
	 fbFwfNvB0lLuEufE8k2EJP5P8Qa6xdtgRGm09pmwbrvc6bbYHLzN/lme/rjYudtKJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/t2pVDR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7765606A31D;
	Thu, 10 Dec 2026 21:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/t2pVDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6721F00936;
	Thu, 10 Dec 2026 21:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936860;
	bh=1eX+lQm1UYEcCkdl3gR08n/bwYSiOM05Ycfvoo+gjWs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Y/t2pVDR8LyHgO02qBghVziO07DVbJL1I4SOku3lHZSKi1cWRBrx59dx4pcDJ6hwn
	 pbSXH9ioBb+zDIcFzV2AVe7va0l3uyaJVWMx2azZk0R5xMTbxfdsFi43mu+YUFMQD8
	 TQ7Xw9TTMVveP4Bgu1NGm/BHiVtvIX3K0OmyaAhCQYJb86+fctGHfvXJN96pmxiaeY
	 9hQLBFjd40ap3bFQjsb7XJF+2KSmWUYuNElpmLCMZ/+AfQfdPxVxOAEgzgYAhHO8Hl
	 2KKEVM6W6Q77nqrcxSp/ds9T1yxXIHqbXrE5ucplVrtsL8i5TDDMfC+yv3H8RNVTcW
	 IaZD6H462xJgQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
In-Reply-To: <87bj6ti456.ffs@fw13>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
Date: Thu, 10 Dec 2026 22:07:37 +0100
Message-ID: <87fqw4hmjq.ffs@fw13>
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

On Thu, Dec 10 2026 at 15:47, Thomas Gleixner wrote:
> On Wed, Dec 09 2026 at 14:23, Alex Elder wrote:
>  static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
>  {
>  	struct tc9564_msigen *msigen = irq_domain->host_data;
> +	int ret;
>  
> -	irq_set_chained_handler_and_data(msigen->irq, tc9564_msigen_irq_handler, irq_domain);
> -	return 0;
> +	ret = pci_alloc_irq_vectors(msigen->pci_dev, 1, 1, PCI_IRQ_MSI);
> +	if (ret < 0)
> +		return ret;
> +
> +	msigen->irq = pci_irq_vector(pci_dev, 0);
> +	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, msigen);
> +	if (ret < 0)
> +		pci_free_irq_vectors(msigen->pci_dev);
> +	return ret;
>  }

That's actually unsafe too because at that point msigen->irq_domain is
NULL. But it _is_ safe to do:

	msigen->irq_domain = irq_domain;
	msigen->irq = pci_irq_vector(pci_dev, 0);
	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, msigen);
	if (ret < 0)
		pci_free_irq_vectors(msigen->pci_dev);

Because info->init() is the last operation before publishing and if
request_irq() fails then the handler can't be reached.




