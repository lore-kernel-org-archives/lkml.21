Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075164;
	b=oaV5XOcuSC6yoGiM5Iuay7V9SXy0zG5AiYcjEw45Qsk0AJ/qpRzvO+Dxb2JX7jSWmfCF
	 Mnf9ALfHBLCKnnCkPto0cbIELahk3+opall+PqU6mLiVr+An49zM0XjX/VhRIup0DWm1V
	 peOdrVQxv3P7+vTnXb9WAd2zgwdi6SSPeM0MCgnpgTQmiyBnSxzVX2Kdbv1+gvggSALIl
	 4kxKMyNQCtBbJ99qdSKHf/XU6rVAWexMsrf6pk3+LFlrRh8Uhm87BBrNA6EM/glHq3+JK
	 sG2QuTtsHu7mLc7XV0KIK6dayK8rL5e/MbirlKtTWbHkJKVxtjA+3hAvBfUamzoycvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075164;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=;
	b=fHz1gb/v+wr9YnfubBmi9L2UYHoGS2+QHmmrIDJgppupfLbUzQPfuKtd0bPk4IXQsZXH
	 w6b6KG4bOcojqRVTDeZUb1b3ymTN56RyiI5LViutEg+i60tyzVHPeKbbe0DUWyBjsXZet
	 lvYKKkG/Ko6vHoORV5cGhdzdx3+ZbccIrAhguThdHjGaIN46lejH17uziWzsVDUcJfRE0
	 LVSXJv9rGURgSj3sTolnpej9kJQ2cj0hs/pQD4Zo/7zRoWKAIVBbNDVlX11I4uK17srqq
	 OzPnsFQ7yAUH9AxkGqosUPYntCAFi8MvarDIUd9RG6LeEymYfEj92B07I0+Ji7tLkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP7GjmRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E567F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP7GjmRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7B41F00898
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075163;
	bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP7GjmRwxcJ89BgV9XfAKbnVqOOA6b6vP0VENWhrLUkMn6eOsP+LuNgAOf33XAlSD
	 joVbdKTAnhGTC8cMu29J0rhwQGUWY5JBAn4/LYrt7dOXgK8+A3dsaB2FYbgbw3Bbv+
	 w/zphtFv6sEaLYiWhYAopFd5y8ma1D7KlkPFyWBBQ2UBwH5GfCDH+pAJmN+OkZUzYj
	 TYaEMxRlyBnOg/0KNgrdq8E0XPDshmEOpm8cOsai60HJSSMnPJOdvOrAjAYsXMmKnf
	 QsDjoQIZmYHSiK9AY65OsPZCAsA9I8X8KUUCp9ZpBlPgtnSXf+rA0DwY/MP56bQxeL
	 rqMko4Rb5Y0DQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae2ab35d82so91052501fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFg2nn9uVzKdfDIGwouyDItKC4L8XPlypJz2DjmUmDZRA+KN+voEMcx7qN/F2+rqdMy05de7gAbX6anB3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WNiwDBgt8mcTrCRjLL+bzxy8vr7wOcXkLfzxq54sxInGIkxyT
	3065CwgU8n9LhrrkWBJMrsju3q5PdB9Q8BknC4Rmy8uOHq1U5XUA50wL4mATEHrNa/2pMAb+3gi
	VjxF8xVQf0lY2UG3wKlxOUsa9e1AxhKw=
X-Received: by 2002:a05:6512:31d3:b0:5c3:3e18:a7c2 with SMTP id
 2adb3069b0e04-5c33e18ada6mr3674903e87.37.1796075162540; Mon, 30 Nov 2026
 13:46:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-at550-rfc-v1-v2-0-b0309d0789b2@gmail.com> <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
In-Reply-To: <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:45:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_4SzMuiBCn1VJh3lIa0PKaz0unaLNTLM4Y4JrpF99D0ZgFe0OVL6dTqw
Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2 06/13] clocksource/drivers/timer-at550: add SiRF
 AT550 counter and match timer
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Drew Fustini <fustini@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yuugo,

thanks for your patch!

On Sat, Nov 21, 2026 at 1:43=E2=80=AFPM Yuugo Yoneda via B4 Relay
<devnull+yogo.0917.sabu.gmail.com@kernel.org> wrote:

> +static int at550_next_event(unsigned long delta,
> +                           struct clock_event_device *event)
> +{
> +       u32 target;
> +
> +       writel(0, at550_timer + AT550_ENABLE);
> +       target =3D readl(at550_timer) + delta;
> +       writel(target, at550_timer + AT550_MATCH0);
> +       writel(1, at550_timer + AT550_STATUS);
> +       writel(1, at550_timer + AT550_ENABLE);
> +       if ((s32)(target - readl(at550_timer)) <=3D 0) {

When would this happen? If this ever happens then
minimum time should be bumped.

I think this is overzealous. Do other drivers do this?

> +static irqreturn_t at550_timer_interrupt(int irq, void *data)
> +{
> +       struct clock_event_device *event =3D data;
> +
> +       if (!(readl(at550_timer + AT550_STATUS) & 1))

Define bits in the header such as:

#include <linus/bits.h>

#define AT550_STATUS_IRQ_RAISED BIT(0)

if (!(readl(at550_timer + AT550_STATUS) & IRQ_RAISED))
...

Yours,
Linus Walleij
