Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756863;
	b=btkssoyTw8hjBz2daNNBKbYBccQF37v58HkJQV68uDTJdxXbMghgkYyASuqU4IB7Zfdr
	 XlZQwz/3tB8UY8RAPisqg6hfUzOSa3e5KXBPWsG6hby+cb42MM4XrMLLFGq/dka5BAs/s
	 NUIDv3BK05kCfLxIMlxP7pHHwidooBhWhsytoXcNZdRWb2sNIdpaqf+R7FiBPoODOlwDc
	 yuWNjU6mg3HmOriPhzHiJKY340l+s1t5SM/GV2O9/u1lK9fxMXE5sWoo5tPINjhnQ9AQg
	 PFjoJ24QjhmTC1f7tUphp9q37nlAZy9FvfxJPDOZOnPTj+P+8jnprLv8zsYOlB3Ktjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XS3vgCSgYWcQ8Puvm2Cq6LbZxsx7/mR41Js4jnwJzLU=;
	b=cUwt/ZkTJAQl36CVRXQj0C4xT6sbZLBf0kF2O3A4hd518i9PtW0MgxMfDi0HrX95t9TM
	 B9F3JSd+U5pyK5hDPV4TdXAqAgL1566Zi8WHZFQI4iTXn6RbNx8an0N2MfmOH8vfHiQO6
	 gTLgYwmzjcPpyLIi4SRPp2EclrXE+MYzg2RV66kB+kM9SZBigCoZcg/+gNhZqeQkfGH8W
	 19ONHKywc4vE8ACkHrjdTGCJVZr+prmWvOGoCwp5YpD+fzuBp2prx81/0co1RelUZObVB
	 zJcvVcgnjulOGtdYKLUTkI//PhcWXi8y2tT09InDx6UbxDXnSK0WIOLZebe4lX4PIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d34VjTyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F75606A688;
	Tue,  8 Dec 2026 19:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d34VjTyt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB8C1F00A2C;
	Tue,  8 Dec 2026 19:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756862;
	bh=XS3vgCSgYWcQ8Puvm2Cq6LbZxsx7/mR41Js4jnwJzLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d34VjTytSc6lWNXnqAlDtGxnoYihtWElG4tsFq3CUc6dT2Y4pwy9bubmnEhXOfi+o
	 9bdC5NnAIm71wwHAk4ZIlVu2hXCx6v0pujlR5wA2yqYivHg4HykXGsMBlZCdCJIhKU
	 ycUZGe5fHnUf/FclJCL8YMhV9zm+/eI5xeKrDy3fOvjJpUj5fICBohkqhabOWQjWK6
	 EE/JZ1KA71AVcCaB4kit/xjWXZnyViZV8oCSZphUGPdBGegbCoctKfHns8tOgN4w95
	 3Pe39TNdYldjtJBbmORhaPwWtf3sFlYkF6l7Ez/6gjzespphNjdkNNOqq9TKoLsCPO
	 4zl12lnYBhzsg==
Date: Tue, 8 Dec 2026 13:07:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>, linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/3] dt-bindings: memory-controllers:
 mediatek,smi-common: add mt6797
Message-ID: <179675685879.1896040.4106936685844138382.robh@kernel.org>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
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
In-Reply-To: <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>


On Wed, 02 Dec 2026 20:11:47 +0200, Roman Vivchar wrote:
> Add compatible string for mt6797 SMI common.
> 
> While here, also wrap 'generation 2' list to 80 characters.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/memory-controllers/mediatek,smi-common.yaml  | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

