Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281297;
	b=FLq1cUcxAExci0HcyguQ2uoeWqE9//JHA6Q9NHbHGhT60HA4T3WYXoJE4E/Gcx+98B5Q
	 0eRZ959S8Bpnt72CrgxImZXUtsjr7XOrXSoXbWQ3OhjKJuEzu+FfqWZ0Ii7Ia9l1x0GW9
	 GGymh2LpFOK5RfLz3poQa2dzO/LX8Gg8Al17qLeZidBUJXuvY+7wnbPyE4xa/S/+aD/l8
	 8Igm4WBVCY/ZF/LnsovwlwC0LrmNsRBtzzMBvkGimpuncDZZRA7zvP+Wo8Pj6Q8GX8kvm
	 2fvDI+DfWcBi1BSwBsk7vfFm1CUY2CSr9Fw75fBbMhTtjtBCixyF2fKiASaU1QUR81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281297;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4YKCJtI0Gkm43ixam/yNSk8ptMd0E93lJxhXM5kzWbc=;
	b=u/IFnRW1Bwi7caOuxKgkbGhk6I1VWZ45Q+gEk4JXUdbq+h6SccQMl0EkKkd3nzfNZOJP
	 LitDJbYi7cewdWiZIBOijb2mNqJF2O06qCIF0u0Y1I5q9YgODkspZHEoURu0eoEpGgGIR
	 BnfPKfXRXtKTxQti4rwF2VTE8M0iByCZTq9lIauBXHBYpoD5KvVyWgw+ShdN5QJXegqUD
	 xzIaaf2kMB937gmuvQaCTHGNgMOmvKm3qpCT493ajtrZX4mFZpH6kEAP4yHolHAEaBZOn
	 PnqQSYY/N6cZZUwLIImCNIcAqXPvhOBXM6ZT/c4X38KQQ6gf1Gz48M6Ax2QwkqSOS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYao1fGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC509606A693
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYao1fGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709DC1F0156A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281297;
	bh=4YKCJtI0Gkm43ixam/yNSk8ptMd0E93lJxhXM5kzWbc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TYao1fGyDDhXxj94SF6XQES2xp+Ah3HPWlHU5PBYUIPKET8mWtkLNNIkemiWtX9Qk
	 3H0fZnLR1wpSycRYtcl5DvqlNWygpRfBk1fTVYfLgVBlQwnvn3mOMkwLk62lvi12Uu
	 VTW8T55dnRztLBuIYSufSNlIaELzeWnacldyCDxjhrWj1QFLc1Jb9F8e9bx86xT4v5
	 Wqdby1m0zBlw82LIb72ZkicyG84J4audlzaELUG4nSN5LBHMMgoLB7+3ajcArqku+E
	 fDAVWMZCQuEm8v8xG3745J0bLFNQEiseCLwGMc4nB1wRWcbUbMRkiDyiW/bcmOxjSo
	 rHZo8dEIb/VEg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2911477e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:48:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHvhgsKE0aZjxbTx8V3MLhXpWPJ2mI0fYUEgjsPGRmTkHhJ8AHJNAe6kLfqcEpghPLmwYek/vMlKm9i4MQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaxP1fwV3CdJlLchuwd38GLXlM9wBKvmFi711UP9Fmd6RyBNYQ
	duYL7uoTxbtZDaUcLv07t9Zw+FxAgjrFgXg0t5Eyj2MSB/sDQbWC8YxbrRsjPMoftdj33NCnMnc
	c0Kw2EAcOUoM23S4SkPF/+fuqPqqnDc8=
X-Received: by 2002:a05:6512:10d2:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c518968a4cmr2314424e87.42.1797281296260; Mon, 14 Dec 2026
 12:48:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com> <20261213-cs75xx-gpio-parent-irq-v1-1-3df4e9476594@gmail.com>
In-Reply-To: <20261213-cs75xx-gpio-parent-irq-v1-1-3df4e9476594@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:48:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmgt+Eh+rsN8U2O37vZHDK=ppfsrb9L6VzHOram4nM+jw@mail.gmail.com>
X-Gm-Features: Aa3M54qixfFgPOSkGyEGcNJfcp4wyxUDbjxnCUu2Z9pvsT38cTCLxMt__ZOKS4g
Message-ID: <CAD++jLmgt+Eh+rsN8U2O37vZHDK=ppfsrb9L6VzHOram4nM+jw@mail.gmail.com>
Subject: Re: [PATCH RFC 1/2] gpio: Allow gpiolib to request a dedicated
 cascade IRQ
To: filipp.dunsky@gmail.com
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

thanks for your patch!

On Sun, Dec 13, 2026 at 8:42=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> +       if (gc->can_sleep || girq->threaded || girq->parent_handler ||
> +           girq->per_parent_data || girq->parent_handler_data ||
> +           girq->num_parents !=3D 1 || !girq->parents || !girq->parents[=
0] ||
> +           girq->first || gpiochip_hierarchy_is_hierarchical(gc) ||
> +           !(girq->chip->flags & IRQCHIP_IMMUTABLE))
> +               return ERR_PTR(-EINVAL);

All other things aside this if-clause is completely unreadable, create a st=
atic
bool helper function that check all conditions one at a time, with
explanations about each bail-out criteria.

This code is supposed to be read by humans and this isn't human-readable.

Yours,
Linus Walleij
