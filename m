Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242634;
	b=KPr4Q8x10CXujJ8fHEaU2w5y56fejsxWQHEd0oT2iV4Dh1iGQkbb4UxVHLgFREHHzYgS
	 YGoUNlaoPt3n8Z+daDwFUHNlBMoa8FNC3n/n7ORAT3Gq6qy8LskR+Xg3zF6o7Y75HHCYG
	 1F+NtUbta08t1O0yKVXTbTSzEop3n3sE/BfP9eWaCz+nONLqrrMJMsGx0eZahgRi3IM8m
	 cfBy+ArxDgYCmfV2zQt766OnuaLOjZiSfe7Bc1KUHnUMGUC6XYCwHGE0+zQoJ1Z5BmVqY
	 oiGXKzQc+o+Sb6Q/C3LJsfE5wYcZhF6uCi2r+HNbEtI8qOMLbRHUUNgukiPpVKjhCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I+LNyEwypf6/lEioKn38RwGomrIWsmaICFybQ7QZAqc=;
	b=m9hdmseQoqoGYDnz/us1RD/962JsyDT8yKpz8duf7fiO1rtsyzM9/fGfSoVQ04DV/fIO
	 /nqVG1hEC5y6w1caqxIR3CFjmiKMmIclL2/Y+LYvxMlUTdc7zMzXb0LFzL8MHfpD89iEc
	 Cif6y//t2yEenKSYBPNFI5TbNEarsicUgOqHpIrPqHvrgIaeMpEch3IW/79A1Yo9GnY1V
	 le7Ck6F3D6USo+YTe8yotdo5nZAepVW/vBUnFgSo/vzZbiJHf5S19qEp2oEvqcdFOYBoc
	 acImzrDmjMp8XsXQqlGXk8VQBbDHe6gojLT4WtAr230onvM0YxvREanSIP/wDEWBVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TACI6499;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C8F606A32E;
	Mon, 14 Dec 2026 10:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TACI6499
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EC91F01564;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242633;
	bh=I+LNyEwypf6/lEioKn38RwGomrIWsmaICFybQ7QZAqc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TACI6499XRek1lvJ5fpXx7u/CvdxVkn26G84u7mmLfeKT76KVbLiZFOMmmiz/OhNI
	 oFjAdscBbdAPsD2EVF3FtkZ3JhCjVyuYZGQqREO90kPGIwnsatv6QOiarmhYMZ7AH8
	 95Hv0HX6u/3LiUun5U5YUa3E+gxIWijQ6sPuLPhlgBS2mFtLNQ9TIo6Vc4dKSpBN+O
	 xmPilcrW3QigdJoAX8pSao1obW3xj/DDz/yShkbvcBI6ulwx//YryIE+xrh0tUxbWa
	 Wv1U+6sx4yhINAelPAe0iairZkQNu0fhpg6rwqZzTmh+a3Aah83eEATK7XOGHFdw6O
	 Q8fSgXeqzHrOQ==
Date: Mon, 14 Dec 2026 11:03:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261214-girlish-avocet-of-luxury-ade61b@quoll>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261211114750.102115-1-paul.cercueil@bootlin.com>

On Fri, Dec 11, 2026 at 12:47:49PM +0100, Paul Cercueil wrote:
> From: George Cherian <gcherian@marvell.com>
> 
> Marvell Message Handling Unit is a mailbox controller present in
> Marvell OcteonTx and OcteonTX2 SoC family.
> 
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

