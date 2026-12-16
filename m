Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413033;
	b=AFyMH5UAW02wDwD7kdiMIbDE8NSeyC2JwYmnYYn5iDiA/b3daWeLeWYdpOMZCxfTwclI
	 0oxSs2G0Ra4/4n0pMPitFw0oXNxu3eLXD56a0lpzIYCJNRiehIWobiEvyEl0SBhQpVkyT
	 UKUUn9s7T1hJo8ArqLry4egXKKfnUclF+LehjR4VLHSLYK8Xtcog1jWyI1FuNNT+bShFR
	 +AuY6No4e80UmFuhiOKTdggM0TsK3bCNg8xGWp9mImnNXLxHcESamVJTBBj32r2ANd6Y4
	 G4U7VOj9/BBa/SyH5E7u2lpaR2gz4NoD7LJAan7xwE436p0fZrcTEj281e9kBZD13iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413033;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=LGbQ9zMFdsXQJMk84YIt4lIXXJnKqGvyeJ5ZUw7r4wA=;
	b=bBtt6YsMzYLPKE/ENh6Bm2N22tquFUeV7YVQJBpehCAFGh3hmat8UFJM2tikoaaa23gY
	 kholDuQ7OB8w8o/mFxM82+mIFplfzRcApm2ZHvSpO0oktMZwrz+g6bK+QuuFLknjvQ6+k
	 BE68E3Wu1tRq4GMZYgxypRHIvzwgGK34SQkjAZEvzNTmZpOG3OLh3ctNmU/Acn7xxpUhc
	 EhNzppVN+F9yHlOlTngkE/qMdT4Y2YPuiUGJTWoAO5E1GC0Zj9A4Tj1jwz2tgO7QsaWP0
	 oM6AU71eobfpB7du7Kr0bWllZbdKMe4/3+BLHGIvfbd68bWWo3Fv1y7ScVD/eA4322g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GON6II4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E11B606A31F;
	Wed, 16 Dec 2026 09:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GON6II4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295BC1F0156A;
	Wed, 16 Dec 2026 09:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413033;
	bh=LGbQ9zMFdsXQJMk84YIt4lIXXJnKqGvyeJ5ZUw7r4wA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GON6II4hBKNNbusO3cqRuE0tiUtmqCxuEhuBcGxlxpN+PFAL5dL9BA5MSWsHpzGz3
	 j5GUGvLu2FcC2JYwd28vFvg7/1ZDgZ+F3F4FpktRG1mFuJU0vI8oq+wKgXdkeXRnmp
	 RkHWNA4poCb9yYZiWLeUGrVkX1OxmSiLr0qrlUjWtQZWZbpLeg0LAFYBlvkvwA8CTf
	 74ZEkDpZh5SncEstQjZklX/kPdxQAWlVtjF0e3N22jWi92NzXn23MqwV/OyTeO90i9
	 Ku3RsLcHEAaI5vx3FBkOWtaG/znKNIlADLT18Lf1zsH1LklSLN9ybtAQ7rvxr0dqy9
	 PKu3iq0XxtD8g==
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
Subject: Re: [PATCH 1/2] dt-bindings: display: simple: Mention the reset
 GPIO
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org, 
 victor.liu@nxp.com, miquel.raynal@bootlin.com, maudspierings@gocontroll.com, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215153840.352578-2-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
 <20261215153840.352578-2-alessandro.zini@siemens.com>
Date: Wed, 16 Dec 2026 10:23:49 +0100
Message-Id: <179741302938.18224.11374664349926997644.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 16:38 +0100, Alessandro Zini wrote:
> The three panel-simple bindings accept reset-gpios (panel-simple.yaml
> and panel-simple-lvds-dual-ports.yaml through panel-common.yaml), and
> panel-simple is about to use it, but their descriptions still list only
> the backlight and the enable GPIO. Add the reset GPIO there.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple-dsi.yaml     | 2 +-
>  .../bindings/display/panel/panel-simple-lvds-dual-ports.yaml    | 2 +-
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
