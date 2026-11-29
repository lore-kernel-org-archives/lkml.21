Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992727;
	b=cJRVGXpm9Cc9WEr25eVlYyUQk2Rto5Sd7w5k8Zuz3SWaKxQTXefHpB7N0rTFfZ2tZRy1
	 cCz2F3g4bMvRp4OYODsLKLHfJvJDJVfm7SluKDirBG1pKwZZbSsw3fdtwwniPn+y1cePV
	 SpQBqfZWcGzTNcdIzgq3yrL1e0dGy7c0IaDKLLpY5mz0srNREehkgPNU6IBa680bOFSQ4
	 fblddC3vPOJ2QqVXFHG/X/gdJoRR/gMNhoB8nM2V2Qme/e2/5jj0wyQfvz/GzEJBEeucF
	 xLLloKSiEdH2DCYHws1jY7Fp7N+SofPBt5QpeY09vENHU1BCo0VBo/vkkIQAn2Y/YlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992727;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pxRD1zmK/T4XPNsCNZ4Jb+8gVhR8pBIdGTxdG8C+dSc=;
	b=aNywKLoq4eL1QLFjGUkDpoCyZSp2XPjqhCUtEiIxlDjgAoHD429DtzivEOdJ6JrY1QwN
	 aXj2DhNqBalUIm8UpKjyqMVUBh/6EKJclCkd3Nvt7PnFCiP7efi5GdWPspt5tjGyV2eFC
	 bko2WHxKoWNeXljmGI0s7cquYAr1+D5Phmd1xffcuRVk3m54uhG+RIJcXXa65dIWl63z3
	 JjbiK8hC2I4jR0EblPUWqPjGdPKQNBlQIJd6mvg9mz4jNknColgx4iA1xfqus4yQI9MoF
	 XhvAb9zU6/rkz/Nky9IUTiSg1K3HGEEQ4CNOof6mqMimUy/c7hzrY+gf9rA1VXuXa9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol1A82NF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4405D606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol1A82NF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AAE01F000C1
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795992726;
	bh=pxRD1zmK/T4XPNsCNZ4Jb+8gVhR8pBIdGTxdG8C+dSc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ol1A82NFwHmG6eAqdEFISM8/zmD9GnGqoNbqfAsOY+IaYZHXMct8m1sB/qQ2MIxLG
	 7MNK9CjRbQ5QZoNcFPXT6mWqjkEBBBk/y9u+Cmw7f0YUqwJ9FKiyTpP2a0B7vcxsjt
	 1f2PfMxRwN+34NSvBkcwSfqde8IZZvV7uu16okWRXsakdrq5GwT+MD4UH4BYooy1Se
	 4ywguzlqsZNfLx/kYnfY2ExG5kfSvFSPn/+kIPlYibdreSyVcmBpgEvPVDdxJPpjUq
	 KPpFfujoCD3gRUbElQlDOm8prr42EBFs8r7HHocqNT+jWvwjwPw5t66ScnxDgr/CGC
	 ZPq0yLdBnb9tw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4338618e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:52:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWN4RnTVrXWowyIdFpoFgjVuLkNHdhVgwqZzwnNxOUFCVLEbJFbQmOJh26wxdf7gTYoB2bmj9DN6MyYu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jxZlzsMpKf34vUR9SY7kI2kt3hfAsPeI/NHOSGA4i7AnT79qy
	0VUxTD56l0AOn0ooeKM0YK+RDD5+26R4kY+dtk/XwXW+FlZrFNXIcR7XhQpqKTZQPSqCmuFKLfB
	gvCqz7vk6TcNzATyEeTnD4j8JWxbkjss=
X-Received: by 2002:a05:6512:4018:b0:5c3:390f:eadc with SMTP id
 2adb3069b0e04-5c3390fec8amr3038867e87.36.1795992725440; Sun, 29 Nov 2026
 14:52:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com> <bcf290e8-dbd7-408a-bf89-df7b47e6ad92@yahoo.com>
In-Reply-To: <bcf290e8-dbd7-408a-bf89-df7b47e6ad92@yahoo.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 29 Nov 2026 23:51:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=U2FP+Es0xkowRSkREX7kRvUxnYEYb3WQW-7msdke5PQ@mail.gmail.com>
X-Gm-Features: Aa3M54oGX_xZFjMFfI6D8N0V-zwvg2_XEdYIYu4n_czBkL7Mhy0JmCd0fZcJyHg
Message-ID: <CAD++jL=U2FP+Es0xkowRSkREX7kRvUxnYEYb3WQW-7msdke5PQ@mail.gmail.com>
Subject: Re: [PATCH net-next v16 13/15] net: dsa: realtek: rtl8365mb: refactor
 QoS priority handling
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net, 
	edumazet@google.com, pabeni@redhat.com, linux@armlinux.org.uk, 
	luizluca@gmail.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 4:12=E2=80=AFPM Mieczyslaw Nalewaj <namiltd@yahoo.c=
om> wrote:

> The shared QoS layer hands the backend internal priorities that are
> 802.1Q traffic types, and the backend stores them in the chip as they
> are, together with a separate per-port PCP for untagged frames. Family D
> numbers its internal priorities differently and has no separate
> untagged-PCP register, which the next patch adds.
>
> Move the conversion between a traffic type and the chip's priority, and
> the programming of the PCP of untagged frames, behind three new hooks in
> struct rtl8365mb_family_info, as for the VLAN, PVID and L2 helpers:
> qos_iprio_to_hw, qos_hw_to_iprio and qos_set_untag_pcp. The existing
> behaviour becomes the family C implementation: the traffic type is
> stored as it is and the untagged PCP register is written as before.
> rtl8365mb_qos_qmap_init() now iterates over the chip's priorities and
> converts each one back to its traffic type. Name the qmap index
> hw_prio throughout, because it is already in the chip's numbering.
>
> No functional change.
>
> Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
> Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
