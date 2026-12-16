Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410574;
	b=QjCYcLRL+dy5tVl8s97mizS0/qxOSbYiBKtrmKgNci9zOH/DqWUz5MSFFwUKjTa2N4ri
	 S/EoT/qdnsIr7CgRWKuvnPeGLxGQo0dM/byVR+GlqMekAJnOT+3j2/R1rkqB/BQgN+RIC
	 6DARF4cdyeQCnoUgy3+rPXtlJiCwRpGE5c96zrACsbhjIOSi2RyJtL3C/UByiPk9IWdWS
	 /H4x3tAwkfumErME+HBr82aPf1og26JycrmyhT0c4NuOrMvIEVt5cnpD5awo/GIF4fQlr
	 gWL3+0VNDGY0778t11pQc8k/iaksJUbf11ndv9LjUsX5vb8MVTB5vfvKTfk2oIROkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410574;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E2Pyn8+E78k1GNScbgCj0KBcBe8Ynlp55Ouc0J1LDXc=;
	b=jevEDHDlUOxUVifzbyFMVyxiQz1lqcYYbDJTkYcQxsr/G5wXn+Xw3AGbMq803W/HG4ZS
	 kklcRDZXmcY22tMmqGXhWKB15oRCUF+3gEdadkkWWywUtiaQBBJu0bcEU2srLW3zlbce6
	 6ZS0F08XSwKtWiqs29rduAj0ArRz1TsIJ8z3TpzO7bwiripWFKYh0XUU5gHO3Cuynqqq/
	 xvniwkEI/D+8PdOjXqBdju5Fpi4bFcrFM8AcY0Df96mgskqivibuO6ntMNYyiv4HM8XED
	 W1qVmITAO0yRm8btTQN8OwZMXdHrJS0DA6XjKqGBhuMumikWHMC0uUmqjeIJ+qHjbTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhVm96Ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0083606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhVm96Ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F811F01567
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410574;
	bh=E2Pyn8+E78k1GNScbgCj0KBcBe8Ynlp55Ouc0J1LDXc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MhVm96IkNm5C0TKXb+AkVYRmYmGJp7Y0LJQ3D/0WdU3eLmpWPzizONx521onugbD7
	 +C51CJS/IUBpeqhFQAZ9dCN1VAlbxGtez/IK2qqh2x+VyWia9sab/loKwTrVfk1m9Q
	 YeJOAuv6HfRu3JKvk31vQPDzbD3I8tiZxpC5rMdN3GZ8tbvQsKFXcJ/9AdBXO8luSP
	 PPYOAFVWzqlg9qU10r0znoL8iOOcmjJoLL1CfVm1G1xk1Nkw9GrMoVwgIWlpzHm4+r
	 9CZL/4q+D0L5iYC/FZL0oYYK6CY6cpAKILMUdZoWuJiG1bfedBzALimnvnFHmZHz6g
	 i23mzfphe5oWg==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b471f641e1so19453001fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:42:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9DqhZdlC8ts3pr8Q6jqJF9bI9vGQ34jLGdrSOA9LfHlV1ZWwGbZgCRbH5Za5KtPTt+Ky5wdamvmrtalE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6JSrh/mRNrLJgYur4jtnMZ0QqD9NFuXLLKqXogP8Z5jKojCkC
	WbL19w8AWJQ8G9gM7tZMUPr5THrCtIKFgfOWsOV6raHQOoLE1D5iHMQPeCI2JLDPGYEzmLYyKy5
	ivkgjAP/mRJp/Duhoje55HM4AdyQI6uU=
X-Received: by 2002:a05:651c:a163:b0:3b0:4980:a11b with SMTP id
 38308e7fff4ca-3ba0b0ce815mr3686161fa.28.1797410573444; Wed, 16 Dec 2026
 00:42:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com> <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
In-Reply-To: <20261210135627.1031-2-laurentiumihalcea111@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:42:40 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1mC3A-dk7QVqb8fLhiGVewJSAOKzgBsDV0R2nUiKuvQ@mail.gmail.com>
X-Gm-Features: Aa3M54rAuJ998Z3R9yMWYGkaB-CAI42YY1r7W8W4TZafMrjZ0eZirzA4beamNN0
Message-ID: <CAD++jLk1mC3A-dk7QVqb8fLhiGVewJSAOKzgBsDV0R2nUiKuvQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ASoC: wm8962: implement GPIO .get/.direction_input callbacks
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com, cosmin.stoica@nxp.com, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:58=E2=80=AFPM Laurentiu Mihalcea
<laurentiumihalcea111@gmail.com> wrote:

> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
>
> The WM8962 codec provides two GPIO pins: GPIO5 and GPIO6, which can be
> used as inputs. Implement the GPIO .get callback to allow consumers to
> make use of them. Also implement the .direction_input callback to allow
> consumers to set the pin's GPIO function and direction to input using the
> GPIO API (instead of gpio-cfg).
>
> One important detail to remember is that the .get callback will not
> function correctly if the input pins have debouncing enabled and DBCLK
> is not enabled. In particular, for MR-NAVQ95 where GPIO5 is used for
> headphone detection (LOW =3D unplugged, HIGH =3D plugged), what would hap=
pen
> is the get() function would always return 0 even if the headphones were
> plugged in. This would happen whenever DBCLK wasn't enabled (or, rather,
> when SYSCLK wasn't enabled since DBCLK should be enabled automatically).
>
> We might be able to get around the aforementioned limitation by force
> enabling SYSCLK before reading the pin's state. See TODO from the code.
>
> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
