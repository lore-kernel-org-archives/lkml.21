Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150799;
	b=28x22e+k91SsPxbhSZfXTmRll4ZROTt5oE1oVBpsHWC3mEZlmMQFJU209TM9l3b47NVT
	 hiQHQZmiiLC+cttyPr79D46ons/o40Mihx262VVQfrRWO89WZh+t4W99JOs8VzzJyi4SC
	 thBmpxueVWfxuJu8xI1B9YNfT7QMAeHm6Kv0PwszYPMtGBjDbtj6D3Fq5bb/9gF8l8qE5
	 4/JcIW6nvvZOzz249i7ozu66XPQ0L+M5+yi5OUn4WtqjwijV4zxwuKh4QynBHmO8NH1nD
	 dzp6ziUS9mSW/u+4iBJJPe0qRbyeoAOUoHyEZqdTzk2HYuYvjXiNhD7ekaFOEFwMlAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150799;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xJ3X9sZpWMS8jk5ANm105w7o+VHMGZQKK78iw88crHE=;
	b=bAmY4OmV70CeDzIhf9srZX5vnAZDyFk9n74NBbxp9rF3lgxhchqmyM0h6lTI5PMfzyLD
	 SB3fZpjAwy4aW1M5TlIq00guXnLf1wALEkRAr4R2G2I4Qq+ca4eA+ayMYkTqkzGvOqVZJ
	 rpqRZP4k+3WAmC0Ld1jVJnN+aBsrAu9B1XwuJxfom/iJyIvYb+aQyR5Yp6T94XO8PdpvV
	 HDI/W1I6q4yn9Ch8YF04zozE5Eyxa1TwkW9AqYDHo8haIz0FjQFRswv7cNbpLRbCyEFiW
	 LwyPymXBL8zWtCEO/KWR/e1A7QCjrjlzwwK3GobK8Yg27MQ3jFUzwjj7ACLHTA5RG6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAqkRmmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5494E606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAqkRmmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055C91F0089B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150799;
	bh=xJ3X9sZpWMS8jk5ANm105w7o+VHMGZQKK78iw88crHE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PAqkRmmZACkvVOLKi4ZX+jZ/lGmp7sneYhF3m1YcwetyqnagRWir2DBmuUHc580vJ
	 9ssYBSVLhVRrvjqPl1RJZkZ7fgbhqHlRw8cOEIoZ40QJJqEts2oXkfg+Ph8+w6FIxx
	 pDv+20+DOyBswHlOgwbhOgsuDMrAh/NLOSiA7liTQVAMflTQrACdw4+ZcLIfZOdvoO
	 ak0whKiWW8+UzO73gAmEwuXEk7oFjNA+X8O5L1FEWGO5K5KHBQSl9qPSdTBtFkta+x
	 C/M+M9Hx75XQVWSRXVqLtBA2LcjYnxDkFNlhNy88ncoW23xmkXM449JgmxFO0QJzpy
	 gi57U6UHz1uUg==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344258d79so2688108e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:46:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqO5NM0mYf4HII69y4WVE8rtlhcOKBulNBVDZ13jemCdETHWKyH2SUVy3cUHcWn9KekUBJ22N5Z8HiILA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J7bzE1/+SWyMoe5DOSjgt0f6vf4oCNTSEOl6oqzrgLdYI23Dt
	DP9rBiGyQUR+crsDjl2q+x/8PmPJard6tGLpDuI+Q+U/IzM8vYIUUVx/eQwEpf+TeM+uYqk7Y+a
	koKtyd0xqt+qcNEQbD+IBkES3hXhi3HE=
X-Received: by 2002:a05:6512:3087:b0:5bf:f6c1:430c with SMTP id
 2adb3069b0e04-5c1b7bc999dmr9432956e87.8.1796150797783; Tue, 01 Dec 2026
 10:46:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181619.183139-1-artem122novak@gmail.com> <20261127181619.183139-5-artem122novak@gmail.com>
In-Reply-To: <20261127181619.183139-5-artem122novak@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:46:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ohnmXRqsVeie00Qy4bZqgK4RkBCb4dN79LTxF4zrztg@mail.gmail.com>
X-Gm-Features: Aa3M54rtuhEotSSf2vFHY5IflnvwHkRobT0tyqrBQ8N11QWURI_gCO4jV9GEDm0
Message-ID: <CAD++jL=ohnmXRqsVeie00Qy4bZqgK4RkBCb4dN79LTxF4zrztg@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] ata: sata_gemini: add missing newlines to error messages
To: Artem Novak <artem122novak@gmail.com>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org, 
	vireshk@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 7:16=E2=80=AFPM Artem Novak <artem122novak@gmail.co=
m> wrote:

> Terminate the SATA clock lookup error messages with newlines
> to keep kernel log messages properly separated.
>
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
