Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423377;
	b=osIrJW9tPIRBt88XeiWagnTzsL+4RqOhAnh8fyGzI+KvBd6zupsfstN+0erSM5NkOpvS
	 M4/7zwp9NM/CmJVlk5RG1hYQLYMab+/CYphmdvkYRMDtCz7HMRVBYx4rJBDs4EWdiHql9
	 NC2DcNzmImsGo4YEkyhFjTvl/XmmWXvChy3vovvzsCflvar+3qy9I96V2XRHDgPfbLHMe
	 YM4aHaqLH2FsDJ9cSHFZQ89BI7uVNHsb73bgd5cmROo1C2KiAbsuZ0hBU9NtZ9mNH1WIY
	 aPDm27KUx0x9ComYwAxIacVLTcoAfB8b91btO6q1UJBfbZQLprAeagxh7ZyhWhatBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423377;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U9/UxluPrsJyVd1wSKT5FqbRrjV5D1kV/sKOI5mC5Ak=;
	b=bysBzR52LvvlDJbJy90u6pYGGnVQAcad63tap8Cbg3Jhz7bil/zdO8oE0UsNpEBYqeiT
	 voBMId6CA9jEiUmsNfb8Q6uikYxHwv5UCoxOsMZKPlnZS6dDBsHfvSMXcpyGCyJUG8Lnq
	 IGV+AQoBR975WOSvIcIWAh3VXgBQU8V58Aw45uNp8XScibmbj2eZguO42qIVdRQ2xFyk+
	 6Bx41fPVh229dobXwGTrOSc0khYN14223K6AaBsH87Z5JcWquC971lO4u4DJErPgua1r1
	 72NIkeLjSU6t+AvIEzhzBZDDlgc15FFU1vFVEKL6dR8Nnxo8YO1qwsgsLnz8MbbQ6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etreVZ6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0813A606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etreVZ6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9791E1F01568
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423376;
	bh=U9/UxluPrsJyVd1wSKT5FqbRrjV5D1kV/sKOI5mC5Ak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etreVZ6+0IperdSj/WfQIfMrdsHzK7z3b4rFDYkuhJMuLJ3UP9zeWcOv6wND7oA5V
	 bYriJrNSOGH2Lcg/rIHoOP8mtm0wzd2d3hjCDbLkexRRx21HAo6OcTtn1TKSYU6GpX
	 fUZLPzuZnJzoS5cCmKcsL4BP3R0r5TY16VwHP86r/9DiUkMa2nu0ekOXD3JJkLUS+e
	 qCOaWJXpf+cSAJOWmmUnvZrnCNpM5jeW37tPESLYK4H+2tjFBUHyNheyJNBgV5rtwJ
	 UHIXWXxqB8iATK6Q0MWbBw4/50CetJ6Bkp4YQE+367/uRgkjsNfSt7qM1jnWa9ql34
	 YjRXjKsjwQAtA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so270467066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:16:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEKwuuH4j+GAKhFkQUkUu0Ecmqvv4+D3/BTGkAp644+6g0rCewqGFp8oYkK/jAobhTWWlJhwSh6T1+SEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn7pSQ2vINEKsV9CxzgNevu5HBVCCi4uJWCZhj/E+Z4x8RyFXt
	/gZV4Hof+/FgXlVWTr/RCCu9VyNvARlAogFZ6gLrIxjvJxnZ0MiLX0bTcKhAvg9at/+j4SNGt6I
	Pv9LohQhxlve2+l9bHKSNESNHCXYe5go=
X-Received: by 2002:a17:907:3e10:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c5675032604mr158043866b.8.1797423375224; Wed, 16 Dec 2026
 04:16:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215162040.4109321-1-foresthhys@163.com>
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 21:16:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9AfycHfk0dunCXxiDguHgTpUq00HJF_D7qnh3o_MyqEg@mail.gmail.com>
X-Gm-Features: Aa3M54pW31kDjN7V1Cc8voc-IfNU6lriOFluI0N5hwwIZot0eL6pwS0EN6fKelY
Message-ID: <CAKYAXd9AfycHfk0dunCXxiDguHgTpUq00HJF_D7qnh3o_MyqEg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
To: Forest Huang <foresthhys@163.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Hongling Zeng <zenghongling@kylinos.cn>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:20=E2=80=AFAM Forest Huang <foresthhys@163.com> w=
rote:
>
> ntfs: require ownership for system xattr changes
>
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
>
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
>
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
>
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@ky=
linos.cn/
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Forest Huang <foresthhys@163.com>
Applied it to #ntfs-next.
Thanks!
