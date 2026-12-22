Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935236;
	b=eVi+pyTtbmhuVqZdv+/OZzRxsZX2ryJEZOGV9RkZNunx3KS2j13Hmkq2znnsxbFSbiNV
	 mUdf2lcz4CHGT3ViTtOG6R6wCb9NSxjGAGLsh8HP1l2LK71k5TsJEoAxgpP0YmQVtWtzJ
	 zjoGfUJl4nfZjGb8oclmRB1S+HIUMtIucP2vVR7Gs37ApUt43wM7DYOGYSzOOToVpviz4
	 J9L3wm873rW+YweE4HjfiDjEo4PupKCySX9dVpGd0KDuV51bXr8AZynv/KdUxwrU5LVjk
	 NFr03J1c2+92Ow2u3lBcQChyUUlSCxGV0JMbT9yWEby/6wER+RrRSA4d41xvqgoqwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=;
	b=BAkvBHg9YhLCwDL10xVLljG5x4iMhfbddkgFUPeubCt9wzpQLYGAGb82I7rBOKiamCPg
	 ubewIqAOY8k/C9tZiEetuC58iBPvKe6jHT/c6Xu2zIHlBqI9AufGodroirZVxtMVlpNGy
	 mExDlTzRtyUCjU+1MMepdgAiXobcmqsf1Ri6uy0x2tFhsZXMQ3B4SwurMmszRzwQ6cx/R
	 9SLdJbmz2D76il4kwBAfOFjdFW1vtqyEi4tEg6IdSXu3XMwu/bFV9ZYZABFYdXfciLp8b
	 GrTCud8ojzJu7U5rXxpetXdjhPuiOSbW138QaziSeTkBN1vgpKCqktVv7R6AXFL+vrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7954C606A31A;
	Tue, 22 Dec 2026 10:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DCB1F000D9;
	Tue, 22 Dec 2026 10:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935236;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GfvoAxpDqxmdw90LrF9GUuJ3+/od8M/cXhHwRR8vAmKZZQhe6iBlLQe7PwTHUyUdz
	 2SWIVG26Rr+8xrRyaMyYb5KQn/7x8S6Vyq7d6XJwhBc5kiU77RJ0GE10ZOr/zBr5se
	 LHbEr81RTQt92f55NO3mTBDH4jwAH/arnNZYnaxQiPEycELvmzWkU/A3laNI7i2Ml/
	 AXx6jAC9xlIc9FHBanz/CF0smpQtvNrIPirhCtlf/IwvzscyOF/tWVdk1GJt3VADSH
	 czw8haR8dULtDGzctrBM2dBPfcpNBMkkI0aPBoE3+6JmWH3f9FMPMe2IFyQk76OkYZ
	 ocpgRnBF/xpWA==
Date: Tue, 22 Dec 2026 11:27:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Message-ID: <20261222-antique-wolverine-of-abundance-e7ea67@quoll>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
 <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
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
In-Reply-To: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>

On Wed, Dec 16, 2026 at 08:58:17AM +0530, Prasanth Kumar Padarthi wrote:
> +properties:
> +  compatible:
> +    const: aspeed,ast2600-swvic
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 15

You can drop minItems

> +    maxItems: 15

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

