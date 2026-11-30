Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052309;
	b=vkq4l80fT8KQjO1MlgDMrtymrVbRBjxvDaFs4xRRATHb9PjGgyJANe8p6NTCX8YtbRNK
	 NHtfROIxf8GaXvwgCXAyASklnSAxJcQ1ZLIexRWbRXnINRbxDCbP0P01vaEFFB3vRY68G
	 r3CXX1ICeU8qJDFFbz/2wWC86iLqGjn01uqqE3meJVZ6UWa3kvz2u2bj9CCfbQsGyZANI
	 4Nx47+1Ae3co1nAUI1XtJv+e4fL5OiFNecUQvknqmTqyRSJhM+sevaMv4AwwiqjPTbWmI
	 zrngk+0l3mEb3tEBTBax1MLhQlUeo5eMlGFr34fllHm1l7nOBEC3P9lPixlQgEUqmJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=ey1zN7mRS8c2nEsxDSwoJmON6lOzwC5rHwGp5bptPlS1Ipg5+G5Q9i+Gm9SYd4KNjwlC
	 rAlsVkIdztxmQg2IQ3DVTLHgZLVl+RF2X38vumBpK3xwgSW4Z2mv0CKq6NxHNJBisi+1m
	 8rBACYukWJAwc6bKbuEQxQjjgananB1d7y6xi7WeDYqe9bLLpUBUAsAWJxYN7Rr7dtBjZ
	 RMLiEqtz/aq8r6+x64BfMFimsFjXxtipDQxohiJG/vmM2G/9NGVgSjN24hQCI1VHL9ID1
	 mGU17BFTtlTImf8pm6kj3ChCVzRhwDw0tSgk/zdtV2jZIxC5v1vlnsH+7wdQQFg9QnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6442606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6442606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso9272710a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=DtnI8Q+1/Or5CBm9uoHs4Ok6XkBupRDiRoZ2PTSdu/mlrf6ERHVuMOtgRnOCfx2KL2
         q5S3kcwzi4ZS89ju0MA7yf6QkrxBV52Nnv4/qfLyfMC22A1ZfTZj1Y9eAK+U4sIoSYCQ
         enxsJ3EHRuIF4Wq9U9+FRje5OnwcVM5/wSK4/4qPFkyuaqwYYb0HO12P69BBXGhJXMgY
         EzKoSOf3R8WOpUOPAZXesFjl/ll214ujsRa+bgDdHL8iazjJnI1qm4fwBXNVX32VuNIe
         aT6QtPpqBxu20KiDaGhthGyeikIt0rVAzM93QzaxtWEEHWSJI34XdgEFYyPnXhZbysF/
         SDUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=JYW+jJ/vG1bGSE/nHGL0wKdSCEa0BxJdkSqCnuUTBdA=;
        b=NmNxfPsorDV57SIm/m34ik16Cax8mtkIJLd3YaA94b04Yfbt5bYmNdpuYyyOD9mi+M
         YAtSeDQzcGIMAIS7jiF1G2mlvulbo3Pg6PK5JakjifGqmI1IVKSE2Vfe8bVSd0FyH+Rl
         +2s8ESIoi3zTJLjvbKIHWYyhzSJ3n/1wJ5lT+XhBj7HPNDPNtocp+Uu3HR7IFGPWXEH8
         b+hyKaNg7HfpDEuaTvd+sSW4rqBbQdm4ibhWbCpCpNXajDW40+vqsvoYqgOWF3BJtBmY
         soB2E9aVtc7HrWINXgs4Q+9h6uNLEamUrHXiy7RTibFDr/otgrdv+CgZrsvfZ5nsxTlF
         g5qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=tk2XGOxbjKej6u6Xop+gFmn0RkfoEhzDbPL8g3VXJYJakDAENtj3RmzsgZHeu7X+L4
         s0loQ5X/MD52QeyddCNjd2882qGa3cMY377BmknkDxZOCIvBPInIh6AafMfNND6Za9BY
         wfUHS4eYGUfVCBAgrlH7LpmcD06QCeHTcGOBqvIRzK+ozbBQAW5fne3jpawGhQUOju7V
         h6xwg4w2m5Uox7358FwwvD7FnqzCviWr92vKOsQDQCWyiSbAXFIQwIKWdGoWPO0XPYX8
         XIQoTEvhZ/zZn5mH5+V0/F81hhsiYzeVV/5Fm7ZVJnb2EATct95eolY28huPhPHRZywo
         VM+w==
X-Forwarded-Encrypted: i=1; AL+hErHEd6wyHpRhtDwywdKuPeGJIO3JZh75wagA9YfGoklqlf+48XAnY4/NlKQq97FZYwuojzfwhltO5qTw1Ag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NLUYWI9iuDoySkO7lZ8p1n6UqxYbDxmTMmwuQCmWWfkvz/0CV
	5F6K35CVUVA5NXjqXJQQLizyxSl7O9PHNRwwz6D+mW0aOePx6yqzVJ/Fnus1vf9/cgHsyQdOTbr
	Flc9DIysFE3FCfSW+B6ERQS32xIjYFS9cJRLrQec=
X-Gm-Gg: AZFdTZe7DlUYXf3QuF+E9Oei+VodtFSkJIZb42sSpfl+cLORnvXVZVnJoOkcWheHy4v
	QY2tMF0qdZSWvHYd7jbZzC+nXUHL+xZZgEaocmMk54WubI645ByQ90yK5QV2kBQkGUwGAzQndwX
	wEXe+VYFGhgrbATPiGkCQaK8Qld95GEG+OjGQBA/lsJNhHiksDMeelHcexm6F9uDxtwTmDN2Kbx
	K+DH7a7XxS26pgVBMwkQ1/cxvELWIXm79wamztaIm2JbSxQh3SqMF00CpFfLJjUHyAfUY2BAwUz
	XjxQj/aB7QEKyQeiRjI+uhSZV8ox/b/DDegxn30GsKk9BgjXK4Xy+OGy78Xb90is+HS5C0vXUvn
	/PfSKSKUkBuqW1ykrvHfuMjFjnnNN/EFxih8BBs3A4kBYMPoHIuQb8gcnoKQFnlsToJfayi7Kie
	yf
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
