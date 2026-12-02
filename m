Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230811;
	b=zVbS/IlRDmeOCjCXm/7J9Ri8M3HiRAtApmq5Ef/hn30kZOGtBImTaJ5hh14qXFSTxuHU
	 H2p1aMntprfYHWNJP+FQjCOIQVTJzDovDAqLfWgHNOQDGxw4/6frqZpvEYBSeX+DtfloV
	 YAMh/jl0vfd5yEbTsnRkJEDR8teTu7Cl4VsPdZdoFDyA+ghwoR8nept9eeqSlGZqqfvQM
	 lJ9/payOktatSfpP+qes6tlVjfzuyQ5O1qpOMY9Y+Yy2UVpj7mkTtf18oT/YktK3RxIpB
	 gEtsMAdo3JPGiPp90Nd+6PMYUp3JJVZptGYW5+IwPJ6P9gHVUSpb9qdhYU6p5FFQ7vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230811;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=IYss//3iNtOXnJg1zZgSnJy/+pSlZz45cTJ/YEJZI2Y=;
	b=3bDeIYDD0hkM/yVljfa++tYtHM5Ye5wrnTQrRJUCbcbl2yFEub1oaNm3hfkgOZaQ1OKN
	 WHsNjAq6mryXyICr7QR8F7Bhoez8Uoxop5MeRSLXG9wp0a6xjudmYc0iSgcDi6Bcs7eVj
	 qMHOiUwmceqRXJlbuC3wiZrTrBhdONPU5wuP9S096KX/IFfqwzklibNZwuXo3NejTYfEg
	 FNkaaqIs1pqww6xmhIPXfuuhgpud3JIKNrezL6QvkcSz4q4nFC+Nez0PJ4v5elYV6ofE4
	 LpquI/HUcSVAC0Mdh6mEbchfUYhCvPGg+Jsl9GIdTdT2Vl5U0x8cYtd0HJiGA+tYT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgRuPZC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D24606A329;
	Wed,  2 Dec 2026 17:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgRuPZC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D111F000C1;
	Wed,  2 Dec 2026 17:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230810;
	bh=IYss//3iNtOXnJg1zZgSnJy/+pSlZz45cTJ/YEJZI2Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KgRuPZC6V5AXr7UlIVv9WcVhW+1ahRHwc3Wj8bEHpW10UWbTC/zH8i4bqwEkQ9L6B
	 PHVQ9imG8ABCWr7oJBDv2i7hA4YtyiAEni+CNzv6cZ3PR1+DE/y2CCza91tpTtK75z
	 7XD7FyupUl2ubrhT2o0DbIZLRdKo0dyUKzumaDGQdfGvzpNXxAdvZ7vsC+b0HC5pAC
	 YklZh7UdlRpl+azGD86XWJQUfguRSpmL6Nv3JSL5E7gQyBTG8eEDr8nesu7WVl3tW9
	 8NXF3Gf99zL2/M/l+nUo/C5qZ7rcMbJYWdN2SWhlmX5qMhST+Etok/YAj0pvRCL1dw
	 6AQM9BYJ6sy5Q==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 "Rob Herring (Arm)" <robh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261124-dtbs-marvell-v2-1-663009a769da@kernel.org>
References: <20261124-dtbs-marvell-v2-1-663009a769da@kernel.org>
Subject: Re: (subset) [PATCH v2 1/9] dt-bindings: mfd: Add Marvell
 AP806/CP110 system controller schema
Message-Id: <179623080844.97699.6785988232213812599.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:00:08 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 24 Nov 2026 14:46:34 -0600, Rob Herring (Arm) wrote:
> The Marvell AP806 and CP110 lack specific compatibles. Add a dedicated
> schema for the Marvell AP806 and CP110 system controllers and their
> child devices.

Applied, thanks!

[1/9] dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema
      https://git.kernel.org/lee/mfd/c/4e36685019a6

--
Lee Jones [李琼斯]

