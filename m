Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409685;
	b=2iXr/aZu2d5lBtGUAaznpDfwjv56FcjouBSHza3k1+Hsapk/fHaNLN2UZn+s2yT+ZRff
	 e9ZTAnjU7gZ/eJnn5LQbHpRaJ/0bwI1whi2ZSCwUlNaAcXfZqJEZq92TD+NC+ugQfzdRd
	 HitQv8nNPMf8rAp3Ybwt0ODAjz4qf4X1zPb/TXpci+5IIxHmYAWNx5CggkpKz1Ge8wvKL
	 EFJM2ROcMfTsT+KeH+MtLzj/RuggciImb+8lNISP5dX6WFvu+R5nWwyrN+DUfy5EEmmwe
	 OmnFEzlfzDFnrU2J010/PtYfpvZGYL+fFf1OdmblHWuxxvfwR9gQW4+plpAXGosiUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409685;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4F3xxX8af3j2de4+P+Go+zD5coZEPWe9snG/XNfQBnI=;
	b=q/MmgD16u9U1eaTY9BMK9+GRQZQMRaF41vVbb+Kz/ok88ADoWQWK3QT325wHbtBLnmhB
	 ljXiW8EOcf5Tgqxzmr/szJhfle1u/VPLz8I9rlWBx7AYDuY106oKub38EEa5Q/uCwCDre
	 Z04VIZvPevfXKPWcFf+KSNHuASXIoiAS4BHhN5hOlJAcvxtmrYIqlBC/vZqMDpvdvKbWa
	 D112D+8yjhwwcqRN9zvB/gw3eSDKnapjDk6El4dSarZIh5SaPxXy3qUtRVgdJ8EpVoqJj
	 zl9Gq+MEfAThFhjW8kRGkjUtIn0HltSJxBkJwpGQqYdY/NXip6XduEaPe/Axo6GD+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsEpqO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968D2606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtsEpqO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670071F0156A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409685;
	bh=4F3xxX8af3j2de4+P+Go+zD5coZEPWe9snG/XNfQBnI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KtsEpqO4PPr4HzrKlXULGkgu0O9m3pzeZp2IFAVqdqpI6GDnpUj+UWjhzjx9xKBas
	 Lh0KoEE5/ng2Fcd+6kaZE7EEiz77TFMMeELHf7qtqcbXfB4C0xaAoKImzlK4uOKow/
	 hM/fHgy/P7o1ZqvjjM5dezWSMAkh+aCGxJ61TMpTDSeD9OaqexoOe0p2pEROLNftR4
	 ZWOTerMmWXTno0mQ3mHOD9B5+rhnMRgwxwxV+fpAyN7+Y+bQS6wlbEAIXj3ZzBdG5P
	 SQuCGLb9vgqKIX4cYWtIz2eXRPjl9Zfr9DV6KU7YGMGB03VkbL56kvO/oURBvANKKk
	 7aVHbNV9q5fVQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1301973e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:28:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/XmP2eUHN8LTHNXfpN0sNYb/0ovZHOuuObE+JjVOTP7R68ddLOqG2mXkz51mzkC231hd5xohGurCx84w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF71fTbOF1qQF0+//4G4XmjMyZqBz5lO8s3KW1NwgWEgl/sGud3
	oTwq1tPzu8baDznTq875wkRu5+tXxiYrhgdDK0ipbEDK4JO83CD/NNh5R8eBQOFdVm0LFWqasLF
	h+fJurKix/YQSVZvYJE4iMfVEW+KGtd8=
X-Received: by 2002:a05:6512:1255:b0:5c5:49fd:1b43 with SMTP id
 2adb3069b0e04-5c54dd11ee6mr508278e87.15.1797409684171; Wed, 16 Dec 2026
 00:28:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213185656.204894-1-cyan2254650260@gmail.com> <20261213185656.204894-2-cyan2254650260@gmail.com>
In-Reply-To: <20261213185656.204894-2-cyan2254650260@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:27:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
X-Gm-Features: Aa3M54qvk3Vk71FLXCuh-u2E7Xqt1xN9bkpdmgV2151kNxg7Xq56kL8RaVNjR4w
Message-ID: <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pufan,

thanks for your patch!

On Sun, Dec 13, 2026 at 7:57=E2=80=AFPM Pufan Jin <cyan2254650260@gmail.com=
> wrote:

> Consumers outside gpiolib such as the reset subsystem parse firmware
> GPIO reference properties and need the target gpio_device, chip-relative
> hardware offset, and Linux lookup flags. Doing this outside gpiolib
> cannot run a controller's of_xlate() callback or apply OF flag quirks
> and translation.

And that is good because the library provides encapsulation.
https://en.wikipedia.org/wiki/Encapsulation_(computer_programming)

> +++ b/include/linux/gpio/driver.h
> @@ -836,6 +836,11 @@ const char *gpio_device_get_label(struct gpio_device=
 *gdev);
>
>  struct gpio_device *gpio_device_find_by_label(const char *label);
>  struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handl=
e *fwnode);
> +struct gpio_device *
> +gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
> +                             const char *propname,
> +                             struct fwnode_reference_args *args,
> +                             unsigned int *offset, unsigned long *lflags=
);

What about no.

We need to find a way for gpiolib to either do what is required internally
or expose the desired functionality without exposing gpiolib internals.

This is just one big hack.

Yours,
Linus Walleij
