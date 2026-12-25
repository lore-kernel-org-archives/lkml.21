Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166048;
	b=md9k5oCBcCWLqJxOM3Nys0PISW9hFN9RMe5qOaDnXqscRvGj/JfrC0XpYWs0CUjairb9
	 X9dsuoXnqV2zL78n6u38Q8LVEytNi0ZVvp3lbMpSFHMPA8z2bHIjB1w6WoyLp4Apzgh+e
	 EhO8ha6a3XTaz28v2F1x0CNf4pfcMxYAmgSheGR9ARxq7QnMFZUhftB9DUkxI7kbDzVS5
	 YIOYiZvUZnbd5CYd9JcVZskFhCQIFViVQmGSXoxRSwZ4ygXfuR9JIUYglQWvzSUTgWkr2
	 pGdJt1sdZLghF2p81aqUIPI0DslB5XiJMNejnhYh/4fDTNWZl9MVQDz+5eBCoCE5zSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xw+/7czkyu6R4O6BE1kvxDR9kp7caXlukN3+ZGyO05g=;
	b=vqkFM0kZaypXpyG8x671qLaamNf/h8LQvmxymMb7H7lP5N/mFEgazAogcj143ThLYa/j
	 xZ+n1zhsXI+aeOKjVo0Sx9iOdG/JrlN5n6Kj4+F/8TZzFAfMLEToxg2kUtu93WYw1HHyI
	 ISy4FwVDHkaqghm25vmiSwUpa7JOI3R/Ie3vU5sCeIm+yxAP52TfVjlEwdyoOuyTHGjqD
	 CxChb/iJDiTQlBy6c2TT2j1m2pHkO/m7sbXnWCLBB9YUpFWNxqbwHMa1K10OJsGgdsdYK
	 pATXf3qnwIlS3SJjbr0yGQU8KOh2reVEnR6v39VqDU4vhXqayRiFXeOjObrgC1ZPY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayEfiXeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E886A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayEfiXeT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F221F000DA
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798166042;
	bh=Xw+/7czkyu6R4O6BE1kvxDR9kp7caXlukN3+ZGyO05g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ayEfiXeTsDs8n44r0f2zBp861u+Dv+R1oXQxsR4bzw6Lj5CZ2Bnprx8cJaycGzraB
	 wHJzKOMBLQjDKv80ANLAz0lP4l/r14tD82wac3zqXx1kwdYm0wte7fPk4rFd4umywy
	 P5mj2SDlTgNtHjNGPU+y0NihXbbQ094hDzyDQEUabcDTKihzAZ94ijEPTBMy02RD4l
	 Ns3f8gYKzda2Q3/qpmQFwagLh25oF/rtFINeOUBK0Uspm6xhPYgZO0gtd5hsqczLAW
	 8G18p8Po/v8gvyHeGccb5cJeSnb7Etym1AS28DsX9y6O6lBE3rt5vmkuHBJn6EEF9M
	 k/z+ftoShJU/Q==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso2719663a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:34:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOiTqhdXBZ3zpo3dqGlxueLwLwIiKFgBvW11st5OpfSeImxoWCYyB2UhfzHqV2c+3cXRG9cTxL5umVZM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpZChWxxvcLcU9bE4STyF9elYO0H5Vu6mZiYob2Hhi2TSVgGzC
	ElYy8MWPvuUIkc68ozXZcjmh5S8a8wSRBS1bRQ/KmhBQUnvSXo2glCEIC3321aDk3QJoq3OnkpR
	bnbjZtJOH+dSPIUK7SrBLjhy+UnA0kuw=
X-Received: by 2002:a05:6402:241d:b0:6d1:c40a:d1b6 with SMTP id
 4fb4d7f45d1cf-6d2ffabd32fmr6382366a12.31.1798166041334; Thu, 24 Dec 2026
 18:34:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102628.1988111-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102628.1988111-1-luciano@lucianonery.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:33:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9VOXG75A4JxD=97O_yr0uVmDhbTbiMN-we6Z5TG1sN9A@mail.gmail.com>
X-Gm-Features: Aa3M54phYgy7JvqCRG7-UC9K5g2W9FhU_pweK_87o43QvaONXS5uwsX51N8rE10
Message-ID: <CAKYAXd9VOXG75A4JxD=97O_yr0uVmDhbTbiMN-we6Z5TG1sN9A@mail.gmail.com>
Subject: Re: [PATCH] ntfs: fix mft_zone_multiplier being rejected on first mount
To: Luciano Nery <luciano@lucianonery.dev>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:26=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:
>
> Mounting with mft_zone_multiplier set to 2, 3 or 4 always fails:
>
>   # mount -t ntfs -o mft_zone_multiplier=3D2 /dev/loop0 /mnt
>   ntfs: ntfs_parse_param(): Cannot change mft_zone_multiplier on remount.
>
> ntfs_init_fs_context() sets the multiplier to its default of 1 before
> the options are parsed, so the check that is meant to refuse a change on
> remount sees a nonzero value on the first mount too, and only accepts 1.
>
> Do the check only when reconfiguring, and compare with the value the
> mounted volume uses.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.
>
> Tested in QEMU on an image made with mkntfs. With this change the values
> 1 to 4 can be mounted and show up in /proc/mounts, changing the value on
> remount is still refused, and remounting with the same value or without
> the option works.
>
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
Applied it to #ntfs-next.
Thanks!
