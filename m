Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382006;
	b=1SCHCl84NcbuujJpRoeT5j8uWL1lt8Y9hpkB7FSk12mIGZu57NkT1OB7feaO0sXpt24+
	 stWZjzJQ9zWW5Ib/0TGromnl9F78lTkL0OZD7zgv8UgTLaa2cUnC9D5+BRAKPwn6FGqnG
	 tlkS79X0ARrITqKAO5Z8EVz4LLWEynLz2X2t5eUpCCkrB5mDrTrlBou7rKsav9KBkLsDk
	 Gv6Rp9HQP64d0zoVfFYNMMux7CmW9Z5GH6fBj4ZHks+We2cJkXCpev0RQd7oLMO3iUIuJ
	 MNyMw4QPf6iTsp/vnrpQPO27zUj9PnY/vHUNivykAt1uxM202lSmv6+yUc7ybnIvj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=t66fmh3tbaBxKS32Gzqd07HV9ZlkPtI37pBmiP+lvrY=;
	b=0Fbb5AkW5TgVNTAqy4LkvBG8gPTLCGPZ73nasT1XT8nqLHel/Occ2OhP0nDmDnPTdUEq
	 L6W05afEL62nGwcC8MXLaeLHa3vnKzw7hiQebsiOR/w4juDkKYwaT8An/uulei2p9eigS
	 0isUym3nnsQQxOtmjGM0f1ZzDBKRF4mX5XHHIDcxvH64lyWi8WX7bA2jb3KyZZjtO7nsM
	 G2lZ515AH6SNjqyNrYVDLGAlZHn+b2KzqKrAwPdfglhIjf4BP17H/BiClraSxgjJbz+K4
	 nXir3st8pRfK5S2SlDcfElDa2E/G/G2evF1HnsIr7pIzr8orxhT7CegUOiJEzJC3IeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCyb+oiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A4D606A33A;
	Fri,  4 Dec 2026 11:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCyb+oiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92771F0093A;
	Fri,  4 Dec 2026 11:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382006;
	bh=t66fmh3tbaBxKS32Gzqd07HV9ZlkPtI37pBmiP+lvrY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=NCyb+oiU6qN14raem6NYSaGJoFzJ00c6W4xMu9fL+Wl6g2H5mfp0mXZw6YqK7ITMm
	 ZJ1bdNivn8KfR+nh03cRH6ViC7c/sUN+qiwlT7IiA6s12Dm4YqP8h8Qiwv+DAmYHVd
	 8u2itj5dW5GOrWoUZoSqRswn0iRyaMA/14Dsf54A6m2+fq+Rmx/+24XudYSU9g4SQS
	 psFapzmJSt57M6DZSM8zdFx8GXJBVp09gjQj7cprNYAevnTyuCio5Gfhr/NFpQf0Q3
	 HTfuerKv9zBq4TFA0Ya0KjRMldy2TKNZuKhrL24RqtZiH4lurkeXkHrqXeAaU4IZpG
	 Oy6vFYMrllKoA==
From: Thomas Gleixner <tglx@kernel.org>
To: Charles Perry <charles.perry@microchip.com>, Radu Rendec
 <radu@rendec.net>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Romain Caritey <romain.caritey@microchip.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, Charles Perry
 <charles.perry@microchip.com>
Subject: Re: [PATCH 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
In-Reply-To: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-2-e87ed786dc1b@microchip.com>
Date: Fri, 04 Dec 2026 12:00:03 +0100
Message-ID: <87tsktmhu4.ffs@fw13>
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

On Tue, Dec 01 2026 at 11:06, Charles Perry wrote:
> All source interrupts in a subsystem share a single APLIC line, so their
> affinity cannot be set individually. The driver therefore registers a
> regular IRQ handler rather than a chained handler. This lets userspace set
> the affinity of the parent NVM interrupt, which then applies to all the
> sources behind it.

I just read this again when answering and noticed that I forgot to
comment on this in the initial review.

You might have a look at generic_handle_demux_domain_irq(), which allows
you to set the affinity of the demultiplexed interrupts individually.

Thanks,

        tglx
