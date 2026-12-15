Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332484;
	b=tSJyr39IZvZpAhowb9LJGDbwhvPnznia7nspoyzmlh+AmusjGiX0HSl8WAfX2OicJalR
	 O7VSqaw6QRFk/L4zEt7po8I5feI1MQd8j0GsyTN5Kk7Fziq8dFoTwOc+USKHoRNrsWSjh
	 jLqbWmVQpd1B6cmw5G9pGE94gIsdSNWUAnMGAiLFOAIG/IjUR4YnFhaKzaiSU0nwdAQ4T
	 3lYbEvzdWz/1Dl3Jgc2pX6qGQ/+W+QiHrKkKnSNXe3+kUJPjKenIxt/F46Shh9W25HVi2
	 CJVLF4fSjYniphEGXkXY7JhAvB1/ZsD1HtVMBwh9EC1dRGz7Qa0qvTakg7YVDwtH2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332484;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OhbSSCR9xBwk4X5fVrPBA0p7aLbkUMYiviLWJ1Oyzqw=;
	b=mAAx96fa6zK1SvRqPKBIBcqRbMfYMGuMTXRlylORQxVqtE29XIBd6bwuaHnsbLQNLWro
	 LoKD1QQqpAYjUwJbdZff8FySE789h91pv9jF/dNEWVYe3O1z5Y7sQ6wEw7HDwdC/+48Bx
	 in7YNmilTGYR6GMk77TJqNsPg+uchD7b/BBmumnsIXZvJ1QlKUSNdT54vFinFfZ7LCQCl
	 gELKSagkgwAatfNSYt5xc9XuDLOpTp3ijwrxnm3DX6rYWfjooHp/Xz3O9Mn74aG6VVB0X
	 Ovt9T3/YbMDFQfrolVBh9NJcGR8jkGhd96uGSC9hYVXOcjP91vQ3neBMx5R30Y62oQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJzdUD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28681606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJzdUD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6691F0156A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332483;
	bh=OhbSSCR9xBwk4X5fVrPBA0p7aLbkUMYiviLWJ1Oyzqw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ToJzdUD3ZF0a9Y6YzlJYY0ZPpnDWzDUMGz9SIutv5aqhAyflGt7s88226NUsKEoEK
	 oeCIrgmJTdMVga7EcIE/CMyqk4KAcSqJp91SppBFEihSAZwr/q45c6J/JhLoBA/Au4
	 ImFvUIgpHlb593/QEEhavmIu9FFTNEwrWLvT5ABxbtwP1p9FGfeZP9gimkorrrx+UJ
	 AxQEU1cFRNyb1xoJe8e4OdTMZTo9p9sHRT2xVrzuhRBvwYGVAPw+oDN3cdsHwsDfG+
	 W9+BU7sYDc0UiwelI69zNEq65HjBfEC9dVgxrl8kllz71sPU0zJX5WvNKbKIOoK2LH
	 rytTR4YS1jCqg==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so645858a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:01:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7QAkSnVezEAkhi93zFLBHZ1se1z68K0i14hCLua0Mp0uTKhjPoBC2T/BPDqhutqLqv4ZC1CUiy6QhHJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcdO4czGcHTINRdxrBZTjlUAme/whbLyXlclNW++ms5IWrydCe
	9Jl6CxnfGJcuWCZm07/+yGFqvojOxfJvIHd1rpMuxU0s23jiqysAqhu9RsRHenzisOFEkZAStTy
	9Lx/i9oNI6hofxa/E1LLJ1HLDhLEN8Cc=
X-Received: by 2002:a05:6402:4596:b0:6c8:2588:5e72 with SMTP id
 4fb4d7f45d1cf-6c825885f67mr820261a12.29.1797332482376; Tue, 15 Dec 2026
 03:01:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215050512.547015-1-hyc.lee@gmail.com>
In-Reply-To: <20261215050512.547015-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 20:01:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8NSAoqku+mzDBskt_gfzFDsTO9zza7=6+vEy+epRsXpw@mail.gmail.com>
X-Gm-Features: Aa3M54qmZ0nCqP89IM4V-qpRxM8oE8dKKN9CQhlE8KpH17ZRXdPF9DRfCuExgl0
Message-ID: <CAKYAXd8NSAoqku+mzDBskt_gfzFDsTO9zza7=6+vEy+epRsXpw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require the root inode to be a directory
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Hyunchul Lee <hyc.lee.gemini@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, cheol.lee@lge.com, 
	DaeMyung Kang <charsyam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:05=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> During mount, load_system_files() uses the root inode to look up
> hiberfil.sys. A successful ntfs_iget() does not guarantee that
> FILE_root is a directory.
>
> Check the root inode mode before the first lookup, as we already do
> for $Extend. The existing error path drops the inode reference and
> fails the mount if the type is wrong.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b8854=
2e7
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it with Daemyung's tag to #ntfs-next.
Thanks!
