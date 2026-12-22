Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934087;
	b=djNRfj6maqvLsFerWENuV1mFaVEvzlenM0A5pEnJqUg1U9yF4k6zXaEpAoOVfqY+Q1rB
	 PCayNXa6Uu8FuKdGJtBVfI/WKm6GVusGOt6/OvAezN04GB7JSU3WxhdyAdpFv2MKbdOHR
	 q9V3TVOv8tExXKpOwIDmArydsrN8or5i9PG7mA9Ra4RJcOfzYkELKSznBnF67gWtEkVSz
	 ErNDwbpzG+2KpOUesvB9eU0XxYLvGBjX4dKyJZ3xp3+jffbS8tLegz3YM6fjdXTdNFUMM
	 BmvAlzKaLYas1BA9LBN/rMwftdItt+QhmhMrNlM031bC7fMiWew8yAjMh5xTTepjLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ejU0jZWV/p1xR8PLM4GfCZERt9JEp5n+SJjROVUoCFU=;
	b=rEgOs39StVtFlZe+1LGzcN1p0uTCKLzX8QbvRCc+lFvStibC/fn9DaMkGJwED8qKufjg
	 +p3GSFeXSAot8E7fFq7SbtKFrq8J+yAPFKG1H4rE+6+FJTXLaGxmUfIAq4wxDaogs3pxr
	 RupbnE4CRMlVizftygrh5Hq7dgUJbgJr/RXpxPDhNfshYODK7HKpOus2nkolQoY961XPl
	 ZaWoG9Uuf0loEG5E1v0WURZvJ2qxv5RYpzdiyo7dBFF6AIAvJUrv6fcQJIBEoloVr5VSI
	 nFcf6rhj0Y0Mx0emxYZ1SAtT8G2ZqItkZuH0DIpGabMlplQRnyv4v8Sh9tX1sJtoLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHTi74py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C170606A336;
	Tue, 22 Dec 2026 10:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHTi74py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3531F000D9;
	Tue, 22 Dec 2026 10:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934086;
	bh=ejU0jZWV/p1xR8PLM4GfCZERt9JEp5n+SJjROVUoCFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UHTi74pyo/j3rLyirB0mh85UmAy60FkYYEvWW/G3egVcsjtvg/7UggcDyvP/8OXbs
	 FMLrtnSN5oXApkzpapPIDWurK3vi43ODG3CWHDwnlH4k4p2RGogs74GvrgxSeW++zV
	 rNHP0xk5ergU5ZVymw2jztbNeFZBIRz2Kwp/FRn09rWykLOfXOjP5HHKM9l+4UDB3o
	 irCd2A9mutoBg7mbWG3AHV6ZMAQcQ8l1O0Y1vDW/bbLx2ynOqsUe6qe3qSzPftC+nw
	 XMbnCo6xrO/XOFNGbwHS8zXDJ4DeKKBdEHcNH/8M/AMNusZvBq4GMj+TB7nPRxqGa8
	 31D/KktmVKSmg==
Date: Tue, 22 Dec 2026 11:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
	Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@outlook.com>, 
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, sophgo@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, Yao Zi <me@ziyao.cc>, 
	Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT
 supervisor timer compare registers
Message-ID: <20261222-rational-cassowary-of-influence-f0dd19@quoll>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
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
In-Reply-To: <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>

On Mon, Dec 14, 2026 at 05:58:59PM +0800, Han Gao wrote:
> +  reg:
> +    items:
> +      - description: Supervisor timer compare registers, one 64-bit
> +          register for each hart
> +
> +  interrupts-extended:

interrupts instead

> +    description:
> +      Entry N is the supervisor timer interrupt of the hart whose compare
> +      register is at offset N * 8.
> +    minItems: 1
> +    maxItems: 4095

Why is this flexible?

Best regards,
Krzysztof

