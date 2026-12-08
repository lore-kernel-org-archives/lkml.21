Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756824;
	b=Hec0DN+9rXLpM9mfcTI+YSJ+x08oa9r97kbXesT1l5zRoZ4XXzKCqxxSvnUzohvKTU2e
	 ms7uqtQXnNZvO0jV6T5F/36BpeY2LPQYvLEtWKC0H0hkrbLEmyJ46m0KtGHfcoI4B53b/
	 aOro3EYbQHgAozSi4vagArya58zWeamKKxBZHdHyEuNVuHPHqa5d+FOb68iFf+WzHDbbM
	 SZUPc2yKe5dlyz4NUkqUBzQFbZCrc5qr/nRa/TE6554N9o6P28QBIt7uCR43dQYOp7Yi6
	 rJeYHViHqXmVSFdLju+gWErfvV/EJpUpgPfuKwqOGW8c61YtW/aQoiOYf2Vp8XXF9mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756824;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2sys9lTIlXa+he7+9IBOh7VPksa7e83pPgSDBISZFnQ=;
	b=nNwvD8WhEw7LSUPRpYJYzimfb5AHFNr2GdSRNFWk+kWs1qAkp1rqVUKDFo6+rAIUluCs
	 yXiE7S/Kwpk+nGZ5jSJQgk771ntdoWO6PU77ert65sPcY9qOXu8OxtM4GCi4Tkl91oGH8
	 ov4Xw/tdiCouW7xDszCf7cJ1fQ+SW/I031I73lO167j5PXaiPVtIoENrE85DU7acefj18
	 nMyw5qjqbPOTX37dfPzEJmeySDziujgY2RmJ0Gob1tCE043uRXN4cqEsbuR9q1vdtUFbA
	 OjDqR36EaSJyj4r1Zst9Z2k1xATh08UJgyZ4IGHrOQIsGjUQCyovp31INtZ141p1dCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0zfugli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47223606A32D;
	Tue,  8 Dec 2026 19:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0zfugli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9051F0092B;
	Tue,  8 Dec 2026 19:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756823;
	bh=2sys9lTIlXa+he7+9IBOh7VPksa7e83pPgSDBISZFnQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j0zfugli6kvuKTVthK66ah2M1cLS9kI/wwtEBL+UETf6B3oMdu1Nnqqymm91X+8fA
	 XSUAVWAC88DP2xVOyy6EPAAJOM5JDUbRGELZZqEnd53/UrXHwtdIbpqsjPlMlK+n3w
	 vSrfObi5wfB8tM/7qPma3UoQyYdzAmJH2+XfN40p2TaY/skgAdsatRPP6BUvrwSaEZ
	 vS5nrkuIXjqyCTjQdC1Oou7jv9KFXqGRcWnz1XHHq9c1/cfnP/s+MNV/LmZTrxRcY6
	 m9HYQKd0T4y5OHelVNuhrFvdSp7BLkF3UZVuWYeZM8RMst7b6nvKmW/dIOts/FKHhr
	 8/jSDtEWw/tyQ==
Date: Tue, 8 Dec 2026 13:07:01 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
	Yong Wu <yong.wu@mediatek.com>, Conor Dooley <conor+dt@kernel.org>,
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: memory-controllers: mediatek,smi-larb:
 add mt6797
Message-ID: <179675682139.1894995.4265323508076647237.robh@kernel.org>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
 <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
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
In-Reply-To: <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>


On Wed, 02 Dec 2026 20:11:46 +0200, Roman Vivchar wrote:
> Add compatible string for the mt6797 SMI LARB that is compatible with
> the mt8167.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml     | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

