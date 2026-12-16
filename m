Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434001;
	b=mk4F0zvmThjLybeuZPwlDJi+mtaDxFyXkKmW4tGUWQdZuDDue/YS/uckqn8QYSTMnm3P
	 DY6EkvMsCVZ6abbIOAOiHejz3qUb933mkb6LCEegQwqtpHwA07VzLzn/ejXMKCrwC6vOi
	 JPzV/J6XHBWz4avZKlCiZ4gUDmHJS3IOIfSoomCRajGL5gEfkcjjTD5tE6+umxu6tThxK
	 dojKOBoaAin7c3O+GQtY83hbsj/srGWNtQT2haKf9XrXzkXQuJ+KG+XxTuE3DMQyuSr10
	 Dzi3GlmJoDVqiCBfcCQG/dz3b/+MCPWZ8EM/qrP60zBzyPBKBB4qg2QRywafmoSdsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434001;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=4S61gMDZGHIzJr5Q4gDjQgjQ/JWaJ9zfTbNr+R5/H44=;
	b=JDvXzf6BBPfJ8O7nnUscDHxYtpIJCGpnZlymRaP8lj8o/XvoC3QjDoM/0IOtvci6bqd7
	 p04na6dBI8QmXJL/7XCLrWR98qXQ7/Q48hfCoj6RuCQNI1xR/5n2G28FOCiOkjlJX4mDr
	 61d8qcVAobvkne9vCAIQ+1ag0GyVM1Bcil3UAGM0zcs8xllf6Kn7+qzTNUgNWABaJ4KGH
	 RKGrNBEShtmr8ejFw3tpIlI2/S2jm3/keIZEWdn4RgWHnPxxqrQYjGhDp4uFgUz5hYE9H
	 2szsxj9REuEsf53TAXk+4NFdaz1V+HJNxidVg51Ono4bQdFd5QV2HN2pQK7czV2y+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iid8EVPQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2228D606A31D;
	Wed, 16 Dec 2026 15:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iid8EVPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334661F00936;
	Wed, 16 Dec 2026 15:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434001;
	bh=4S61gMDZGHIzJr5Q4gDjQgjQ/JWaJ9zfTbNr+R5/H44=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=iid8EVPQ4C+4HzdfqXbVaVt4EmW+IdL2g2GAS/YrZA9EqYcvcFcZ0i+TV/6tsIVKT
	 2Hz0rJuopA0GS2h6ptISf1izFkeqcaJAyRIK3/skyXKV5D4GXhNYdLvmLPJPYftoPT
	 eQ30RvwdlUAVQbpjHAlgaidk4m4MhA7pAI5uAz6lw3FrkwXTTLfyxfnWzKIOEdO14N
	 ysvvKep9H3bx1C6dp/R4jPmcUQ0UTvesq3cxlWWZ+ASfHG1O2cAO1zcrwRtzrt41p5
	 z7zvcBOvZ+0o7NIBnoHMR2AdpCk1Rc8UmLl0BhPoDg0+ybmR2IJXg/DVoXzWybeqx7
	 APofkDSUNQOAw==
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
Subject: Re: [PATCH 2/6] dt-bindings: display: panel: novatek,nt36536: Add
 CSOT XN251
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>, Markuss Broks <markuss.broks@gmail.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-iceland-upstream-v1-2-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-2-2476ee171ea2@nergzd723.xyz>
Date: Wed, 16 Dec 2026 16:13:17 +0100
Message-Id: <179743399750.49586.14305500158939507683.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:27 +0200, Maksym Holovach wrote:
> Document the CSOT XN251, a 3392x2400 dual-link DSI LCD panel driven by
> a Novatek NT36536, used in the OnePlus Pad 4.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
> ---
>  Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
