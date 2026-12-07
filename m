Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617320;
	b=uhkmDNslg/VsaBSKC6Dtw/5zhCyUqLG9EYYBKiVEpbkUwhKP6t/bVdog9Ht2ZIyZ87YQ
	 UhlDRWC1fqMWcd36xuj0BdHaGluKfqDTjHnREawuCAhQnOf9XENZ3iP0klp/D1uYYDIxW
	 +GvegmhBKOnYmWm7lGZg3tDLIORPpisGeZJbsI0NCC0LhILK+cCNHjZMTkNCyxZoAik6k
	 5XyebD8glNmoNEndde8Nxn+YtZiw/zrCHCgo9iOYMZUF5eZqgosJu5MZ5nidg4JSh3rmG
	 Y9mHXF380ih5OJ1z2ISP8tg3J5dz9y7PoI3kBLEPcng+EFzi0X+c7YXgIkYyTr8XQ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617320;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Gvkp9apB7bGSrr+A8ydDasHA4Sfjg5mgWa2Qki6GLA8=;
	b=nZ8wuczJXGT0Kl+HfepnXPzDtjwgSzrQaPL3EkyYCZ7mVQxT3UmQwqExkbr0HNwN3p+H
	 U+4qt3+ItfoIDqwJO562VbFqsGd8mb/SwXIwz/7Gmkxhgv1IAK7yYPc5YIgfIpr4cLHG5
	 ///rrTOCoZM1QOf5fT7xqkXgTV/SQe5xeiedGwQA/w5IygpDb113xQgbavSeVnqKDnQfM
	 65AujxqTEcsA+8YTijlqS1gaaoQl43yKmXYzF3mb7FQHLDXpiy4dKGgGoWpFH631U2pi8
	 VdchqhxG03MoseXFJGM8EwdPJ50dPssPJn8qujHGFr8COHVEOz1qPjvGO4JFJyWMbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw7KC8o7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753C1606A31F;
	Mon,  7 Dec 2026 04:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw7KC8o7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350221F00936;
	Mon,  7 Dec 2026 04:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617320;
	bh=Gvkp9apB7bGSrr+A8ydDasHA4Sfjg5mgWa2Qki6GLA8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Pw7KC8o7gJK4osQYgyOAKWJY0ahbTHi7GaxuNYAB34HZgEYf2OeZtKnn6QoPuDpUL
	 iFjZT84f0E/VgzEL7d1lj+1fx9dm06KZ/d+DNxdItRDFunhlxTE+KBxmlqKFLzeQ2E
	 L7KivIfEnz9Rzgk9pf+21yejQn15R/R7coIoLxhwm6lyJfL4OG07EcAkgz2pKPtJYu
	 FEaHnJqR4WfqkKrTz9/ee155gR5UG+KRsTelGDAz5OHs61JViAG0x4kNUEviZLCKXr
	 l9ml2WGOmwZQh5x4cZT066JGDl8qDgqWFfb7snmRljoI5Goyzl22q8g96hvIXK7LVu
	 9YdnQ7PVYBstQ==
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
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3576-recomputer-devkit-v3-1-eafd1788c36c@pardini.net>
References: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
 <20261205-rk3576-recomputer-devkit-v3-1-eafd1788c36c@pardini.net>
Date: Mon, 07 Dec 2026 05:21:56 +0100
Message-Id: <179661731642.531324.17225552130314049375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-05 18:44 +0100, Ricardo Pardini wrote:
> Add the board compatible for the Seeed Studio reComputer RK3576 Dev Kit,
> a development kit based on the Rockchip RK3576 SoC.
> 
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
