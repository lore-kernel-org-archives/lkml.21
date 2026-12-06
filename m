Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=EkrnPLRigG7bUPk53xZ+cXMpEdS727C/EI7fomXTb37ZVjIH6LfXyT0zsOOrGU7imf8W
	 80rZu6GCFEfPSWfFtPTqOTYDb02tWeX5089roKf7z1OGv6l5dAVbfOwVXLpMSxmElqs4F
	 4gcrvLhtNtfAkFqcK5MjXEazeMAasMTp0c0a4bEt6Nmk44o2UrTHoIORLgcYQEQBEcNZQ
	 dFri/hvUcCBaFPkHH7LXHYBZGgPPkY6fZRXGijMijrHkio/R6wv0yYGjb95cR6Buxk7T2
	 XLLhfmL2hT++8Ler0GKCQYeFOXZAx6c4xjJ5LCvpQvo9uSvwlwzGJUaEhZ6dKA6deVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=JGrXtASLzh8USJJjgQMuReUHV5rwxLWG6JVZw9ctOS4Ke/q66OtqSYYrGp0VBr2evhhO
	 kKTX9myF3Ffk6SJ6EbzAfp4RXsBxN+YaD28XLbiD65OvvQ59xWFQr5Fqb6K/O6j9Auxk1
	 rv8WiBMyLjsfH91tcLqNlj4f6FmEMgcuOlcJAHVE8b7Ya3IocQQdCKNBz2VcVDbgl0kKa
	 3bNFSUg+aZCgn+49nu2HdH+IKy+OUg4vJmnqtlcpYc2pTJ0l43iybsHfomi/LuL+i4yjP
	 tG288CTHf0d9rHVtqNoclAng1ugTkYHiwZ8RVHWoQvlQrJIMUX8+rrcI+mFjazgRLYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12425606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12425606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3535561a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=pNVS5kju+45hrXGTkr8XCzvLw9jxD3LfXdHg6ZMs4NK8eqiL52pkYYi8H31NSNlvqT
         wXrvEXuf9b7ZGNHhN6dLzFqE6M0i1Bg3yFG33gflrY1Ady2AH709b8YApRIx3TlIFiDZ
         LFYwMO+9wv6rpJWG9xju3oSxGBoFFmNPQEz2Ygpqd0f4yQzfl/NMMVF5Bu3nkkFYcVx7
         aYoc/2AwjE5dF7vyxZ2n84N22Cg1T3JTg9D988iSg+9UgCcPtSyX2UvK/8R01IMxSjEJ
         pnssFOsXt0mIIRvkhODSPGw6sZogqzT2X/57pd8sjHn3l5OYnEUzc0BL/TBT5gIPqwqv
         OhIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=VKZSy12ZMD/Ttju+jxdbQncbvDwSsgNdusWGH43VXpo=;
        b=WbmqWpLlVlb8t7n7yVAbZKBUDoRXCzH6dH+081VZCP2r3/hNqnXKlbmTNeFG3mwfpQ
         cJ8WKUZKNPZFLrVahPDK52FcEWy53w23a13oTmH35KpjxBbNmbFtEPhRLZxAXKoNSNOH
         sbvd8NP/pdai8fqQTGKN2lTd7mAs47yhpYJa1L5xmeVAVkKxo8dgtkAwpecr3hwmGQfp
         jvKxRBbn+GPW2MclG+JDZdb4MNWa1KqCwG/AbMysUqxfO/J189i/PiGQb2UgwVjh1Pm1
         RKWG5s1Mhz4gUuS/LHty5fnYKrnKd9rNyq7ca9pxI0J7WqrXKw+t0nOfGL0SpIUwW5Zt
         EAIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cqd9Ygp+MHM31dgK0mRb5YGO1K7Svi690LHFESA9ouBBhEMiKy7jQU3FGjMEDAvFBq
         KaTELCq2cRTcHRnMPusKZcdmSphMnPGvc7FkHZ9fqUOIxSjsEQFw52WCgnb9RIVrKjNS
         FTRLHP+LBENDPoVCLEFMaGVmcnJRLxQNFLz0N6KhGJV7UfKB9E94ubneyLohsnMWfJPT
         oHn4rVJth2JNxdaH6M5IGoR8+7bPOXJe4XAZHkp94Cpu+56DibyNiaxsg7B4ap18gATT
         ZQMgs29P6R7C/YtiwNlpxSqxhto/wHnsKiVdbCLptVwbbiddA/UhYQIqrhlbWvZWTTsS
         kGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=y10Dpq+Z0masoBIX0CjivY+/CCrsHyzIdDleV/3c5R1kZD2xpn1cxpZ6A9LZ0/PSob
         zT1+rhIvg9cG+wrc4ucTz79UjSbl8pnT7uj3P1CcncAFlV9guChWibCYgGbYZqbKa3+E
         5Ozmxtl/+B5cf3u+TBge1AGqWkK9y4y9ImN8Vv+4djn4lBGrQdl9X90QaBG9VwSjtaQo
         ige0omJnbPorPYDXv6D22Tp5eA1bMsn00QvK07iRPwQ61XUmfnIZjJfFtxL5t2hItSww
         0uJTCg8F4BGPSOIsEqXxIYXhP7hwzw50r0d7W0GC7K5hMLiw3zGrCsjulft3FClM3cRo
         aH2Q==
X-Forwarded-Encrypted: i=1; AL+hErHREIiAiBe5FvtYf9/e0SirwDtmWDnkFjm9Xq7EggPt78b/v+B4HeSI9aeQCYRSsfQHer2cUlaqIDyo5AQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBShOWhA+nqegl9zPLky1WGtCOILDq2DDQHB8ohDg9zDmtdoj8
	ZBFjfNEFqSLgTzMV2raK/YOasKa/ZvLgupK5weWXflcs56SperSSu1QXv4eIDSIJAokelhPJtW5
	NaLImVfvLPLT9qChWMkD+9P4s24BFhdQ=
X-Gm-Gg: AZFdTZf4rUvOSu8baHd5YCwUE9dabY/fiPHL8A+B4C+Bgm6/d/UEf3KZt1t3vVWjCBd
	ROJIyjyTNWcPGm9YRwaa0q20O+axchtvhO5frDlTXk2TjDNByYLus8HzxTg0Ey52Op+vYiUssZo
	lM78go1r6AJEUcOYqSnPRsRpz0m36WZ5kfEDSGRVIKV+zRitU8C2e1PbdRh+dGmEn38cdLdJ8oU
	MSeM4PDTOmgdoy+qds4/PPRZkzwvbiXzGsOIFnJiQONRiu2v3VACW4AbW9rNUlrD6e/NXI9qrkm
	8GlEQcV2GaWqIqVo+3+y78D1kMGJ3L+sy0BK1e9pVUqnFcR7FlRPP+65jzkAoTUOMwaYtNTkTq7
	JKEPXY1xxERQDtkn/9wKWog3AO4qCfY589Hoc73ndqBXAaFxxIxktHFga7kBFNEXckzdIMA==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
