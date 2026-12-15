Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355619;
	b=1JDn42w/tQDtV97nWoerlOUj8NE6iM/1M2JxOC7xR0yUJv+FxDLIU1xKiGQK3u3QEvAf
	 urWZCnPYUbzGmls1b83mlKgGQo50cfpapD+YZCyu9UeGGhZhdzBjioH/OLy+ju6kwu+/1
	 SmMAG1ZMKLALA0ABDY+HZiVG77U3RFobRARAMSC288GylNuRfzbchEqukECZ6Dz8Ftr8w
	 znHYOv9/PNdZHgxgudPgPBpEh3UYQ8mifBUcSjkJXzNrGWk/iMrokcuqUZTdQmLagtYQe
	 6BPBXE1ACexaLEsz2hEfRl/l60X1KYf0zRUqSyrjupKPQuHDGRQrwBuqwvwOXRIPpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355619;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iUcJ3gGqHSpkgJURXD4jaE6c3rX3d/ET0zuVw7VsjjY=;
	b=apoSq7UNvtBmbTnPOAA2W/13KsxvmPd7L41F/9gPxCBjiJ8xN+BMke15va/FSRkm+UKg
	 hMO++aR62RjrnII2HKXqXdmME3XkYNpysTJf9mJw8BaqCTld81MvZ/so6CKDdArVJ2sUB
	 MT5uPkV19ERZ/Z0OsAYFCF8IZ494ZtR2XR0zpkjZoakn1gHlGQvtM2geWZ4ViLFljzt2W
	 ZJ2G9/wC5wOdi6jc+OcPdNcrEVUuMxvWBJzmDcbcX7zOAL3WkBTxkPrcUyg9ty/Voaoj5
	 xta1iAmmXUZbup1bLabsSMgSB+tx/Smus/wEitanbCEyE4csRMFfiAql0OrHCoMKRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf3m3QBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9DD606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf3m3QBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF011F0156F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355619;
	bh=iUcJ3gGqHSpkgJURXD4jaE6c3rX3d/ET0zuVw7VsjjY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Mf3m3QBpw33T3QRVbml0aHrA7pq99e0QtvcJMzAk+XCNtAKXMJaQplDTNXLpAFzWS
	 4Qm3VPb9SVyrssMa1FNtH0EefvmXn/9TTOHghAS2SRfL71iLgkLhgJiDntj6j7EfjN
	 4LI0IOt/tw9jR6OoMzkwNKp4treQsw21mWGxuHC73z4HVi+NI4m3o7qxdH//M/48b5
	 Xg9qe2v4TbrSIvEv9FNK5PPUK/z1orIMSnCQDrDXvCXMuYO++ua2Aad8LWLVhaWX/0
	 JlrbE3ZFCdnIyh4n1I1jC/KtF3lIQbbd/RhdULkFWNs/0Lq2JLq8E6hYLMbmQotcK0
	 S3eX70sGF2LQg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so830546e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRS5dOEW90R5qbapkcznfSFOgDNFGpQ7HBSusGcidIoXf7QgaeSW+5KVlXI4O0jefIcHqu5cX3zah0c8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Gtnzc+Vszf4Ut65Kfuw7pdTrvDqCNsw/ptYNMiFhgp0idWGp
	vOpGzse7MRVWgi8a4A0xS7gHUBQTwWv2Fomfu1G+ebBwDrGePC52L0BwAhoUtFayZFlulDGfuB6
	L3YKod0ez3vtCG/W9Bgta6HhCQZOAHt49uUOEsCJo
X-Received: by 2002:a05:6512:61a1:b0:5c3:a7c8:7bd2 with SMTP id
 2adb3069b0e04-5c5189d8e8amr2809715e87.55.1797355617507; Tue, 15 Dec 2026
 09:26:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Tue, 15 Dec 2026 09:26:46 -0800
X-Gmail-Original-Message-ID: <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com>
X-Gm-Features: Aa3M54o-4-SI8klXLpTIqKiHU_N40YwJ1OOJLfq9QtACG-64LktPKLW4GUqRflE
Message-ID: <CALCETrWJRV3PZOphC-5ovKwzVN6=ddKQEQd+T3-XnFBmYjLDDg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Jens Axboe <axboe@kernel.dk>, Eric Dumazet <edumazet@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:37=E2=80=AFAM Josef Bacik <josef@bacik.io> wrote=
:
>
> Hello,
>
> If you pass an fd to another task, it can do a lot more with it than you
> might want.  It can open the file again through /proc/self/fd with a
> different mode, do any ioctl, fchmod() it, connect a socket to something
> else, or leave a directory with "..".  There's no way to tell it "this is=
 a
> handle, use it, but don't change what it is".
>
> I want this for cells [1], which get their files from whoever creates the=
m,
> but I think it's useful for everybody who passes fds to something that th=
ey
> don't trust.  So this adds seals to struct file, a bit like those of a
> memfd.  Each of them takes something away from everybody who has the file=
,
> and nobody can remove it:
>
>     F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
>     F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
>     F_OFD_SEAL_META      changing its inode, like with fchmod()
>     F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
>     F_OFD_SEAL_BENEATH   leaving the directory
>     F_OFD_SEAL_ADDR      binding or connecting the socket
>     F_OFD_SEAL_SOCKOPT   changing the options of the socket
>     F_OFD_SEAL_SEAL      adding more seals
>
> There's also F_OFD_SEAL_ALL, which is all of them, and any that we add
> later.
>
> Landlock and seccomp are for tasks, so you'd have to set them up in every
> task that gets the file, and they can't tell it from the other files that
> the task has.
>
> FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the fd=
.

I've actually thought about this quite a lot, and I like the concept.
Sadly I think the formulation you gave has a big hole in it that will
either make it have quite limited utility with normal software or will
make it unsound: non-OFD paths.  The big obvious ones are cwd and
root.  If you have an F_OFD_SEAL_WRITE OFD to a directory (did you
really mean to omit that from the list?) and you fchdir to it, then
you have just exposed the struct path without the associated struct
file.  Less insurmountably, there are whole lot of code paths that use
struct path and forget the association with the struct file
internally.  And there is even code that never has a struct file to
begin with, including basically every *at API that doesn't actually
open the result.

So the way I've imagined doing this is to have a concept of the
capability set associated with a path, to carry it in struct file, but
also to have the same capability set as a sibling to struct path in
all the relevant places.  The latter would specifically mean that
fs_struct gains two of them, one for cwd and one for root.

I have a big brain dump here:
https://lore.kernel.org/all/CALCETrXLBw0DxtYa_ipaSQRbkptphEonsq3CojFv7NJk9p=
FOzA@mail.gmail.com/

If all this works, one should be able to open a read-only, beneath
only fd to a directory, fchdir to it, and then be able to read but not
write through relative paths.  And there would be no need to create a
namespace.

--Andy
