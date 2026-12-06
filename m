Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796556308;
	b=yzj2iN7wjRCH6LF7558isDtGHaR15wtpP5gFWBWLy1e4sXcGffV9Kx1x0MkoTdiDrHkc
	 Bd0u/2+psPwys/kRscEM/th/UKOD7bhFiexp8BIAbInLWzH9tYU+oAPfKLnTxAuXWJtV8
	 79dE1UNc2f5pusY3vC5HZ6XrEEsPtN3mpz5o6s/x0QYmiaNxRTky4sd4JJtOF5H/aYWOK
	 LLM3PcouOBJV9SjjZ0cdA3Tl1dJdfkQp9mghreTlbDo6dbIydetLN4/RdWSvMP6QOTKGn
	 OKl0bJLFJ4Fe4S1kz5QFxQqttOtt0vSz5NxWqZyNxadea5/kjbFI6QQh7jELaXZ5iKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
	b=DmrLZAETKw95hJ5MbznkgaoC4LTbx6aZ2fiK4dmcLa8cbsklhRG8uElcJrVE8rmB0L4m
	 4TrDs9FGgvxVQhiR5+3np0JwmlWZHDYf2iEzcjyktxqnRrSYzmGtfEaFnUDoPWzQIM6xC
	 EhZCcw3FYvOuS6imDc39c30Vw3krYH3oHjqJqOBLchLxJleA/5G954QGrv5hHCEOUea2B
	 xGAXhlWtdj41TUU4wM3Xfn32TAGPC+Fb6TMA7m5VI+NY3qXkWGnawpUvL0YyQzNaLbOw+
	 toQxC0109hnNbA4YBuGM00BINrntntgFkWN1bQQMnCZ5+L7npZoM1yZPbukWjhcYrNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K+rzS/Ay";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFFA606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFFA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+rzS/Ay
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67990a45e02so2281012d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796556307; cv=none;
        d=google.com; s=arc-20260327;
        b=GA8ZCIzx84DTcKCAYwlLaRcQtPePk16bRWFLu/uEqlBseXED1fwbFjavfcDK42C/mH
         TfTd8KXVoJAKm5mr8yzgCFu1h8pE/wArlVzG0ZQh2rxxCZsj1C6cmebUXsP6UPZyaWJO
         vFgsw+ospv8+u1CXNWiXycn1ZnCOSEF1ZwcLwDOXDdqBe+3k0LN3IT/WFjfY0APG+rIl
         HZ+MfRWBD955PUeb0UgAgQkSNfymKIKsCyzajZo+cBFhMCSEe5x0DiL+cWBWs7zliJiy
         vO2sbB5/mL7gBTPhrIx3ny//siSX4fZKTPs0dpfiV7al587casRldtXwA9H5EJHkSYLo
         oAsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        fh=7MKSHVEonbTj3HXlmcs/ztOtdUZj7U0CIrIVb/yCg70=;
        b=Ww+cOTB0HsNV6h5V+onBy5EbWkBw5zmbQS5MkxGydWivgYGPjjpOQM90a49lUfNB8r
         DAyeEoP4qPn2Sr2VVK7SAhOViyfnokfIB+yjvhLdBgMw3YiFxkab3Pd2/Dl4C1E4AIPR
         /R965ixAUdX1rpI78i5uaJKL0eHvFZd4ZJ3nL7lOT7HqcqED+gv1l02kMDxjdam91rOO
         xZpFUPvyBKNC7qx4hgF3lZtrfrh3RKG4Gh26ivSKFzG2VHC4Ixn2c1DacQ0hwBun4CmP
         rHrtvULH/eCpmYUgRSZlImhlwhdXimgANcO6Da6FvKMdSQDK9GwlJo2XzfdYKP30D4Ed
         3myw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556307; x=1797161107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        b=K+rzS/Ay8wOJ9ZaAKN83cVu6Ku01fZKdA9d+QAfp/r6D4IBSQ5xg/xjJo5XLGFiw4P
         Y3aLyqKFvoAeNQMXoF5aPhXwyF8/8JPccxGHk5rW2lbwIAy2GQj9bhYBGTgxw1JTDAbk
         QOofojUyYAcHHLkZze2JSBGvbQeOTtdb8Iz4N88DhpepUG6GozUc4GRtr41u62VjQsWR
         OJwjXbEPOR6lraB79ymHHOYARMHraOhW67qjn5U+j8AzNZ76VPEZa4A1fgXO/nhQF96W
         29x1aKH6bunvS5y2Z8sgYZXqu1xYmnFmbhz2cfMiknf0WtSGhu3aFKsJHOQndjwNxlc9
         +pnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556307; x=1797161107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g40esMWgbjsboaSj/Ql8n1PYF9XgOtdulPqROkwPV6Q=;
        b=O+4CUH6hH1fpW+IxkGgZWkV+z2a+Of3Yg9IBol/FK55Oix9ECnP+LkAN3DZiiNp6sY
         iN/YQW7wDDeVqltL0dAw+eEQCSjX3D2yfT1G0jM6bASifZr0AJVt+JYxTpkKx0TyFSOj
         DXKSSXaDdSDdJV2a6aLlUs9PaJjZkYgGv7HXbSMfGK0J5og9ftndeAtgBPoy07foes71
         at8NH90Rxo9rdYNRVQV9pmdmTPbHYuwa6v8kz90c1pwbzIfULptz1//ic/Y+zM6ElL2N
         2ZBwag/oOgEa2NtONO/PNuyE1DV2XtWGsmglAVRKvC8SHF5XU2Fl1rmc+V+9WQK3hXOc
         D3vA==
X-Forwarded-Encrypted: i=1; AL+hErGkPMB5CK+z8hIXc9IHM4tJxJy/uqg72Rc149uznPdhB0JSYRkbrhGRmaYHo1OvjFZf29kKnnbiNx9k1ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7XFm3jnvpm4EqG2/GdbCc8v4C1h+HQ6KYlFBYLRlpYtPE1VyR
	LuE1B5rkLpd4oDGc+uXZ6QYUt5o/EBgxWbd/5yFkqqaUFjTrQ4nB5WYS7ypY7LsUhKpHWyhF2zV
	JJ0/ADuyY/Ui6tZwLRcoK7Xja9k7ldvY=
X-Gm-Gg: AZFdTZfFEQDczJAtR65CQ+taRsfo/GH+dNrHuckY46rtCL0RktVkQZJl0qHmUb9es37
	wUFgf3NVeccbRBpr87se1y8fyG0/Gu3SXh9Rd7WZRx1BaxPwk4rbcnys75yCkmYWHNvXGYu5lEt
	Rzv6xcHr2irXpwNpgvQQ6pEDFrDDfo8LQhjRqN3uOo455ajJv2O5SFgwGAn3KqJHRhO8ul57qDG
	tfN85/ZTwtyYEa/wnMTQ0uAt9bMvIZ8valaYmDmIYwlmS+k0PQHAofE7hULGr2UXrAEuhUJ4WeZ
	8y0UI7Ww2WYLAn1sJQlfP6R6T7sma6uaxZFyzhK6pjNfyChp03h6COXQd++q29T6ELlD3vcKz2f
	+I2Wq8GT3IYZz2LriB16cg+o9/Fe+9Xg27vXHMcz1SCPuwOwnItshPfxpVndSN5xFF+kHNzPdsC
	EqBIGcNYQjfG6D+D1vIMHGVcPhLHsJrgOGXPqOKS0sTcOs+dNbXYmekP/rusKV8WzlM4NDY/kWc
	7pc+Zb0lW90i7ZU/fCCoeNXuto5mVo652iK3TqDNs/eap9XJ2yHxH036MaBdcB041rsnC9+pVVu
	CE2x02Y=
X-Received: by 2002:a05:690e:12c5:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-67f72430aa3mr4506375d50.65.1796556307083; Sun, 06 Dec 2026
 03:25:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
In-Reply-To: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sun, 6 Dec 2026 13:24:29 +0200
X-Gm-Features: Aa3M54oY_5o16k_L6Li_4BdoDnketVKz8lSSaF59CKQ1Ge_NltokqhoV52ykpHg
Message-ID: <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Linus Walleij <linusw@kernel.org>
Cc: Gary Wang <is0124@gmail.com>, Andy Shevchenko <andy@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com> wrot=
e:
>
> > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
> >
> > Signed-off-by: Gary Wang <is0124@gmail.com>
>
> This is in series with Intel patches so I hope Andy can pick this one
> too.

I can do it, but they are not under Intel realm, it's related to
specific CPLD on the UP boards which are not made by Intel. TBH, I
prefer not to mix it, I picked up Intel stuff already, though.

--=20
With Best Regards,
Andy Shevchenko
