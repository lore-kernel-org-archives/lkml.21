Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216769;
	b=IFM3mcjKA+hMaCiiaEFhdnOutNoKs/AzffhsR9ypD7D7wGPm40eZYNYtjZdmuAcULxwI
	 Oam9TDMp9BDHxAlM6+i07Msm7j3bSPBD3WaFmh9UGB1wCBVK4HqlvA6Bm/ugRdYLzJU4g
	 puncFJL6aX0lde3M1OXdxnhsDWgwoqiypPYWn5rKua1X4+gHAr+iyU7cObvyD3VXKuFfO
	 xeU7/9ViFQymyYDUAxgW43CMrrmqGxjDhuvODOAU1G3c8AbpCglb2J6vzPM4csxYFMLY7
	 1bzp9HDWMz5sYh3HAsA11NDhjyHb2sOyOheKJCfi+s47YVvZdYqKb5RMKmwIYzDexCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216769;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UEyKPEgDjlOvMAYq6RiZnsFFHMTLAODcUe8UO9EihJU=;
	b=0sRXSfbVmNHP3xY/5I27vhh98Ue+64YJu0AxXN/YydZTfp+eaCSndZJeqY13ZMXyu+J9
	 j+hlDzSBsnA38i86WaaBVGXkgT4wFQ31/iSupa96Q8o3bS8NSleSN03xV+f/3RqYE31/K
	 2EOZHuj8/+hhrFVthq2qZAOE1cXEpr2l5Koq1g4ER34+I7U+623qGnuZ6jpuVwkZuZOIo
	 QruIuJYpB3bfOVwAA7fQjLektc1Jnd2cMm+pmY/UaqXbs4R2CbLCFbh0GPtgAoTbtLx/w
	 UCN8DvrTy4k3WCS9vzNBaAAdyatDKtTWObjt3GS+RUHgRmvaKdBf17DUmmxNzG7IaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGmemYoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AC3606A31A;
	Wed,  2 Dec 2026 13:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGmemYoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957E51F000C1;
	Wed,  2 Dec 2026 13:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216768;
	bh=UEyKPEgDjlOvMAYq6RiZnsFFHMTLAODcUe8UO9EihJU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TGmemYoEzYeAEB3rO2SQ9uGLqdfDVPnQbhRgQ6MXm9mMcpeQ6T0FxaPAH8aUS4cxZ
	 3tBSSKeTsI5WDpa+Xcf+pkk5auXNy84wN/kClLXu+CfDt+05bS8WTdxRMRiV7TGzCT
	 AmroLVwc/7Dnhydd3Ntdz7mekSNfHE4jRGAiz6ZCp5Zpzv5h2zc1H58jmQwdQY0oIG
	 Ln5S9dG2DOfVC9ufJd1NiAOKoQE5xL95QqmtkrqZhL5pxOa42Vae7kO1ZneorTV/fP
	 ah/NBCeuvHq4kcGy9xBclhWJQ0uzARhA0YAlLhhv3YgicE3FpkoJb0kiug2LEYs5ZC
	 wtpuOrWX6Qneg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yong Wu <yong.wu@mediatek.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Congcong Yao <congcong.yao@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Friday Yang <friday.yang@mediatek.com>
In-Reply-To: <20261120-8188-smi-clamp-reset-v13-0-9a9516e81c1d@mediatek.com>
References: <20261120-8188-smi-clamp-reset-v13-0-9a9516e81c1d@mediatek.com>
Subject: Re: [PATCH v13 0/2] Add SMI reset and clamp for MediaTek MT8188
 SoC
Message-Id: <179621676170.50395.646601626137246003.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:06:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev


On Fri, 20 Nov 2026 11:24:54 +0800, Congcong Yao wrote:
> Add SMI reset and clamp for MediaTek MT8188 SoC
> 
> Based on: linux-next (adcad7f4e633, 2026-11-19)
> 
> On the MediaTek MT8188 SoC platform, we encountered power-off failures
> and SMI bus hang issues during camera stress tests. The issue arises
> because bus glitches are sometimes produced when MTCMOS powers on or
> off. While this is fairly normal, the software must handle these
> glitches to avoid mistaking them for transaction signals. What's
> more, this issue emerged only after the initial upstreaming of SMI
> driver.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: memory: mediatek: Add SMI reset and clamp for MT8188
      https://git.kernel.org/krzk/linux-mem-ctrl/c/a9d30b4148a912d1591eeb961fccca8e4a8ea357
[2/2] memory: mtk-smi: mt8188: Add SMI reset and clamp
      https://git.kernel.org/krzk/linux-mem-ctrl/c/09a983166b91ae39abc733703b0bcd68802bf1b7

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

