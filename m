Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884062;
	b=cA2nWyH2use/Ta2Few/xtpwPBA6ALy+FpMCsA7SCVT2D2G9e1FDhmfmNIgcN2beaRIcT
	 gIJfXTUvCIk7y+th0EX2RvTWZPMl7URwGh8uCNxMws6uJlfeFu71SN4IBp7Ij3lWYwxIE
	 Ep3EXyo6G+qsHWnqGbu7QFC9uxRAf/goXb7btozwgEBzMwrXqsMkNDrvzMlt/w1bhHyGG
	 x7jMDaR+y03sKQBCgk2rkVKUD/ejm6QpM5mqEUFxz3F1JA69uGybJR67zWu8KJHAVsT3D
	 LpbDuqy2LDQb5VX4zmeciuDp7+gMvhNQhZJKJ6XfcVnymPMD7tn0dHQb+iwwTZYXlsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WuoCk4KgMRoIdLBLEyevRXNTuvDtGhf/8qrvaKf3GZ8=;
	b=MYFz/LQeXQMiA8Op0AMuF5/5AeWlTYrMVsBGjbijFPItyFu+u2VA7KCHnjSPxTCGhvCo
	 rtlSwPaPVTNZU+WPx939eUmYV/MNXC4/AERyuxpaBINdgjUgrFX8PMS8AxYv0DL8R1lrr
	 16u/UXPPTYwrGg2fsx5MbRYxYMnZhBhenfEWBqIQjhLplhMZ8XTvXElGIDRrHJwKtiNep
	 DGs+RvJXGhvSPSNSQd2effR9qqoZBATv1pZ3aGhucisJmOzveY96gY2BEC5IqVeuS6Fb7
	 WXlAWl96xU1Nmx8X7ne4WGd7lnSwhPOEslqsnxgspQyXKniFTxXnqP90CDkSicNqyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGt3UNek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0FA606A683;
	Sat,  2 Jan 2027 10:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGt3UNek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AA41F000CA;
	Sat,  2 Jan 2027 10:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884061;
	bh=WuoCk4KgMRoIdLBLEyevRXNTuvDtGhf/8qrvaKf3GZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EGt3UNekAyC1sjQIJ0yXOnxyNye3G6QQvPnctoMgE6cZRmqnw7PEH6pVfSufJ59Ag
	 bt0iKAOXeEKDk8dUBeRgt332AiYyb4YSDXS79+NkjB8BJ4K0nCsl6rsz9qnP9pAutL
	 e+v2+lO+S0o4qzJnihnJl5XS/QLWeJuFfJK4jMb1m/r8k4pJL1ugNqoiNb6trqD7nP
	 KN+cuSofOzbvxmrslUgYlaqN/Bz/WCKgqpANOTFY04kphEb1waorczC0+wSelUmw+0
	 //yoB/LiUl3M4m61eZCSFOGgQohcypbHFs3CIxaGf7Ofpg/+NgN8nGwwmZydeMkBxP
	 WvmE3IvuZHMKw==
Date: Sat, 2 Jan 2027 11:00:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 03/10] dt-bindings: arm: mediatek: Add Volla Phone and
 Phone X
Message-ID: <20270102-orthodox-pronghorn-of-honeydew-add6fe@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-3-5511d03af302@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6763-initial-v1-3-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:55 +0200, Erik Inkinen wrote:
> The Volla Phone and the Gigaset GS290 share one ODM design. The Volla
> Phone X and the Gigaset GX290 share another.
> 
> List each Volla model first, followed by its Gigaset counterpart. Use
> the MT6763 compatible for the MT6763V on both boards.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




