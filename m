Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159705;
	b=kiYTpdBzmfsK4twgB6jKRsZnEkm2SOdP4zX6v+4vbZrI8JnVkquPvnEtcL287rIbMhNR
	 PfrX+sYFF60NNVbF0chV9kv7L2sxRG2VitfeJPc0Vz5qK3OIYVuM+Gs9zQtnBtAl+oq5Q
	 GHoV6QBuqQZ2cDyP+EsFoE7afiTyyLXpkJC2EESAsnst9fbB64IXlhEavPM+afsxIdZ/z
	 9Esbnvt/7QoCyArrC/XqpOv8fSKS6vaMiCVsnwgKoTQs4BuqzBx9iPE0RTLtQMunT1d9V
	 zzHPgBcRoBsDjhx7A7Pb2ZfYGx/IKS6jUePS1mCx4JxTIO/RrmuKA12GmjS8lTrJ1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159705;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	b=SVIdpkzhQ8wyiDPGMzRP1wB4m9OM+/7QcJICruDOxNoQ7lad053ghVes6VbociSGU8US
	 +O+Z/NwZtIqSAJOiPmxNDoLk3oWrQJQJvukzrDpxj5GKn1KZ2n64nsdJ65H5Q0h1ROOvK
	 6fqIJCxYroUjx4Yuf+t8kWcadBfx0biqU9b41VADfHRHMRmWW/UabUecpXqC4suwnPDq+
	 Xg8nIE73saH8hfOENUfn/DhVPWwsY7w9zPidj+K0MLCXtXFbkx5VE+wDAFBOHHN8MWoXw
	 xJKmesrqk7Rg5hwDIAqD/wEZ3Rmno54d4f04LQbHNDD2yi6q1m3vx8TDrMFlUi84FfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxwyp5oY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E57606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxwyp5oY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00551F00899
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159704;
	bh=bN94sr3lIYCQ4lOYDcJqKAGdcpM0bkaKB5qgoRbSL0U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hxwyp5oYqy8WP+paJi98RkYHrzxBGCTQIGgQHlJgs6+HY5BzUUTyTmfkcU9Xp0cTb
	 m0p6nGs1gLU9VGFrDW+wGRaA94zmtAxDVAnD9/VmvuSHG6ePgG89WDvocr3jfWms8J
	 +nebFsmsu/wIirapvozx6urqYSlF6RYjNVIJm7wsHBDk9nH6RnLLcjEKCTh0wfhVKQ
	 An3cHG/Gph/d/FHEZIpqXt8uSailhdN9PmzMHwvD5rgLdZMKR8zXY7TxIUNbIK+fok
	 SOmtV447w1GZJQw1mtswq931HEWFw+sE+CMTssKMuJRgoqwu8mORhiC4Cvmh8iQjvT
	 8rpGSyLtdT9pg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c31369ae36so5121345e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:15:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiMW7qfzDs6MqtpfYrZFGYVmTq9gGfVxVe692SkB7wuPBhokxHH0r1TuAkPIq6kaCCCSo9zt++9bvcmyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x2s21j6DbiGgAJuiOaX/n9BlkJPbGt3fUJhgvVm00o/TKnQpH
	SqskAnD6pKT7sEOkHxWVM3h59gxptZkYUDhJhC4Ptnt5oUpY6sFv8ofbr4gM+3nwgXA/NYvmMik
	hKdg3YElpDUsrf+MNF4BCAXvZGqczKJk=
X-Received: by 2002:a05:6512:3d1f:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c3411b3286mr4329795e87.29.1796159703575; Tue, 01 Dec 2026
 13:15:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201024151.872725-1-rongh7426@gmail.com>
In-Reply-To: <20261201024151.872725-1-rongh7426@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 22:14:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
X-Gm-Features: Aa3M54rb9pxkZv92R_IYnBcW3Qe1susMhLAR08sqCrVXW66wF9UmRhzal6SPkh4
Message-ID: <CAD++jLnVDDdvEYbV_Uh3RJ33VZzZrik35viTA42+in93b3NAxw@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lin Tzu,

On Tue, Dec 1, 2026 at 3:42=E2=80=AFAM Lin Tzu Yang <rongh7426@gmail.com> w=
rote:

> The key attribute of a lookup entry is a configfs simple attribute, so
> its store callback accepts up to 4095 bytes and keeps them in
> entry->key. The show callback then prints it with
>
>         sprintf(page, "%s\n", entry->key ?: "");
>
> With a 4095-byte key this writes 4095 characters, the newline and the
> terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
> KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
> attribute is read back.
>
> Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
> is truncated in the output instead of overflowing the buffer.
>
> Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
> writing a 4095-byte key and reading it back triggers the KASAN report;
> with it, the read returns 4095 bytes and there is no report. Normal
> keys and the other entry attributes read back unchanged.
>
> Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the =
GPIO API")
> Cc: stable@vger.kernel.org

Oh come on, a small bug in testing code does not need to
go into stable!

> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
