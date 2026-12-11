Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994239;
	b=luLkqzkDKaKvX3tWnaCrZNd21bjNmWW2Ac1Gn4o1EYXkki5ecGKfdjHM/mogtQK641fn
	 tUcMlXg9WVs8SQNNpOtqvWaopAKg8tWCfpzvThu4x+8jp7x1swWTSe5u/L4a/h9IBI59W
	 xZzKd4/y4FZoJil9B9RFyJ5sfFxMcLGM002BW1l9rBV2K8dcJgFGzTsSAn9BzUDVy9ezQ
	 yKy8MeVSCOuJV9HvoQeC/lmbQUJfeNgEk00od7QHnkOdhxcvF9gIT7t+YcTUr7IS9Lop+
	 nayQio1YcJEKVEVjKY6cCBXQ2NGnnMGjlVgbzMM5VlinSJHhSFLOXuQKQ80J97ca0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994239;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=;
	b=tLifDW8hkVDfuWoqtPl+kZYt6UgwooSLdsRPdb55EbqlGI0gJuvdZ1dBw8IsolrHIpqF
	 H6TqOzf0PE5kaJA6GHI/Qq46EqxBXCPMgKyk0FpxE18qtfyMxFvjLewnW/FZpuBPnTvAl
	 YyWvEY3SwSqVRWKNbWiQXYFrBxtDM2/1jNNLDJ2OuabU8h0hwjGHtQ8m+m8OqoONzufxy
	 YniApWqsvdNBLSuKBhrd2Lf7DBRcx4vx/dbNRoXhJWHBGN/0io4AIDw/nADNnwGygnFEb
	 +LBwPVIfDWPQkDZHRjv623i2OadIv+eUubg24uWo6abXLBhOCFNporsGRILxLwRuO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR+ojQ8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658DC606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR+ojQ8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9C51F00A14
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994239;
	bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NR+ojQ8R+pQQ2BXNcqQnNzaOFHYvxkmz0JRTzfSZ4UAanarvchR99QGdd/vQX+ury
	 5gbSb8dmru+8wqCwAGaT/N9dtJlg19q36dZX7pFkqlvb23MDZ99HNVunjCkPhXZPij
	 FkHAW5q8qB3HqWz+9fs1JaGRYcSuGofuH8dKFyqm+h2GCZeUDj3ACXB5P8GZKzGXQQ
	 LOMJS4BD5fb9za8hRYniF5easjr1I5gwZid73luDyk1KQh0voHBopBHLMP6g/UfIO7
	 1UGuKRzF9IGMu0ngtW0XBQiIh4Ks1NWSY6+zLjXIgFEVlDYF2AMJLmhz4JpisvAI8w
	 kaY34PBRC4Ccg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so728190e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:03:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxSNEZbwTRtXlilNZC+vwkh1AGFCHGQKyY41/KNsdFMZKtt5N1BEIv50DW5h7v+aa7JhJNhHwz0XWlTJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRnEBOhQGpNJuBwKrFibovA232Hnmc9q6cUHpoIEe/W0b7eCMv
	thJDyqimwN5QVSqjzhEGt65sh2Y5dRKQ0o5IvwCNc/BYF1+c92C+Ntb30jNqNxKK+2ABuXws63N
	C11RfuessRFMVnBp+X+kj8gi25gvLAtE=
X-Received: by 2002:a05:6512:3d03:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c505462defmr617476e87.3.1796994237807; Fri, 11 Dec 2026
 05:03:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com>
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:03:45 +0100
X-Gmail-Original-Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
X-Gm-Features: Aa3M54pGGhyBYiVdQyh7WpJdtr4tGi6wGTXKEKHLR7L8gIvBWxUmg7I6ZeM__S0
Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com> =
wrote:

> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
>
> v5 RESEND:
> - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
>   carry the V861 context
> - add Chen-Yu's ack on 3/3

This v5 version applied for fixes!

Yours,
Linus Walleij
