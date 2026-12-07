Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667119;
	b=FX9isySGKtCTcfS6Y3QXqlUxulbM3iubF+2PScJJgfqNoZwDpkHi7DtWImpljskdhieW
	 LwQrJNYZHj/Qc4Xlb7c1M+lJCg30LJoYzCMobbs/haYqI4B/KavfsSDUp84wYyTNn3dMQ
	 nc1BIkrKr1kZAY0amuHBYavoWQ5ceo4CHvTNzXWiV+87IS2/ngt3dmv10FjUqUCL63kbN
	 cXUPBrW6m/wR+RdSz2XL/BJWkfGIZwuCMb/KDdcLKwodPW3KMUfxB/r0x8KamsA4+3kS1
	 qPSwmX8s2M7Am+Adddi8rqg9JOPZ9xh8wLVEc6nIrCPyoA27CeD5lTJjljYK4RoU7vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=AcFfhPS/Gbp9EIaPBLFRZYFVtEpwzbP5zLtgFNrF0m4=;
	b=TkUBOlNwulCG7vImnkxAEk9l452eCVYmthRykVpKHyA/LNce2P+mSo+JRfad6j8gxHNS
	 Ij1s7g3MykSDLYdbo1Gk/jUhGzRxQ0fL6nDgDkpht9QinNBEfTRbvfCnqcZbVTFC1ujMM
	 Z6bgMHF9G5wDZPizEwPUVtxjMOZA3gJZKudzSJiIrN6E6ZQo4zf3Rr4P+TKmnDlZgMBd+
	 gGUBowAymYJlbyLVWY2nIfQcrwqWBRO/Dy4qYjE9HEMiNFAnP4ViKCbnd5kdvh9Pu2COw
	 dH+9X+21QQXBzspXItTWRYfIxFN9veKe2hgr8GM6VNwPuo+fLzV5GsptRfC6Sqkg9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DGH8WLWM;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E35606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DGH8WLWM
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b51389f58cso37698707b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796667118; x=1797271918; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AcFfhPS/Gbp9EIaPBLFRZYFVtEpwzbP5zLtgFNrF0m4=;
        b=DGH8WLWM5CafZld7TQkgmRvrOHUTgoYehRJNvxFkKxKy7/3fbgaR0m3TcAt7wik/pT
         1kDqTTAjEfixcn5VhppmB1NNreMFjFmO7IubuqajDaMgXsRrLnqmoU3ms8mCXCfRgA8X
         63fUk9pU7H6oxHeFCcgvWzfLzodm3Jzoye6gq5B7iHi0JkcoZ2p47jwbw4IZZ6k1ucZN
         gtT7nhKKz911vciVRT8pL0F7CoNo5pL1CkALisWIkiW5wOuPLGsI/KqzEv9ozfw6tu+v
         N9KSZyVBV/+PeP9lC5GlDEGcdCb8fSgm4CwOmDe0kPXNrKSXYV0LkemzDa7rIRceNsV8
         n3sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667118; x=1797271918;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AcFfhPS/Gbp9EIaPBLFRZYFVtEpwzbP5zLtgFNrF0m4=;
        b=rIOyUIqgMbQPL5a+VQfN6PyCevF6DFFxIRn45WvSNZr/iy7mgfKAp+dZ9vSWW9ZrWB
         9fQKpX1+V/tHJFKmAGHwE0C558HFafTk7OBsF+4zk4fH+q3plfYvke9KYc8nUQhrqSt+
         Kc2AhrAy2EkiYULrgLYVx/6ijWzTLoKWvjGu+fcmklEoZFT+SmQyUBqa4RuqDEVCRzcv
         Pdc3h/8JjwQLTytJQX29Ay1F8Tgxcp4Zw4lPCgLmGf8AzpgM1oiH9D7rrL0UlsNL+LL/
         YvbSLAU9YAXnKYt9VkvwLl3025dCZgzggttVaA74yohfkAoEjsdm4vD/yINMB3aIsJOM
         FmWw==
X-Forwarded-Encrypted: i=1; AL+hErEWOFYwphquGP2T6hZdMKxeV9wbs9qYHb13dfk/QwzZ77P+Jpf9Ecvf1GqwgVKLTqt7RYKaNznxvsZO9Jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMu46O318QzK7Aqb7RATLIOSwUfs93V7+go4hG1Qs4P6FxWpM8
	Xt/lhJS4VJU9wtaM2y60gqjNNZBOM7ozv0F6bPgpBIBkGDSepFwLNt6CEPWuCbqtD8k=
X-Gm-Gg: AZFdTZcuRSE13O084wHFYvjvzIWwz1GbmAomJCXzgAKmaxUe6Q1ShJFVtGokSTXmk/v
	arzKZizHQmLNcSOgfgZMbHrADAcR8qdTN6nWDjOcTTbFyNpx8xjA0Syd0hOoBHlZwOtGo+aYb/E
	3u3cgI/oIgcQzowXmq2OVlR3TdJx0l45OjyCuMmN42+mgrjNEm2/J4HSgaTQiPAbGT0teGtPQww
	LonhMC3+NPHIlHR2XqK/54O+ohM55XFcWGt88txFZiexg9IjvWNkTXxwBEv2fDt3wy6XNDnPMzH
	uVFMNeurafRwMckqyQNp9G5gefSXHXNsYJZjhoEIY0Of3BhRM+jCA+gfO2duEHsz8YDRhZH1LP0
	HkQ0Q+oPn40uXb1Oiy2DoaeRU94S+sr029jUREi3+KXf4hyjPtpO02rSg9cLV931QRmQmmRC2G3
	g4qlV9YDBTe08Y2BOReI7s30GeNix7rVmSuHiQ588g1aJhDgWhqyctI5sWwjyCNXPTZ6vYZ3SnB
	HD+gx4V1Jw1TfEeZzyIs+29bnNgaDHTHTiz3lMM324GAneS3P8ANfCfVMiZj/d4xRSq7TLcOzsC
	zqax7GNw5QPsiEbECgiV0mqHk5qGy8ZS22mY6+kLOjmxg3HCTZ2nlAOikDyDr1Ing6yfcUxylA8
	FmXfix7jx2iJGGL5lq/D/sm1E4g1+HZT7p4I396W0YsPowVJebIof0OUgQWEAVynjllZTuREoqO
	i9XePghImP8HGUHV6RKL1g
X-Received: by 2002:a05:690c:6884:b0:8b0:ea29:c543 with SMTP id 00721157ae682-8b659da7b84mr40749797b3.10.1796667117927;
        Mon, 07 Dec 2026 10:11:57 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b707847ed7sm26378057b3.15.2026.12.07.10.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:11:57 -0800 (PST)
Message-ID: <981c72b298f1aecc88f49f355e40e85f6915ab1f.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: keep the current mount options on remount
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Yifan Feng
	 <evanfengff@gmail.com>
Cc: Eric Sandeen <sandeen@redhat.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:11:56 -0800
In-Reply-To: <CAKFNMonUvNxL1x+ESDAk4j9J5hH7QQC3eni4gvbhP-E+yZvQTw@mail.gmail.com>
References: <20261205032840.96219-1-evanfengff@gmail.com>
	 <CAKFNMonUvNxL1x+ESDAk4j9J5hH7QQC3eni4gvbhP-E+yZvQTw@mail.gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 01:55 +0900, Ryusuke Konishi wrote:
> On Sat, Dec 5, 2026 at 12:28=E2=80=AFPM Yifan Feng wrote:
> >=20
> > nilfs_init_fs_context() fills every new context with the default
> > options, and nilfs_reconfigure() installs them as they are.=C2=A0 So a
> > remount that does not repeat nobarrier, errors=3D, order=3Dstrict and
> > discard resets them:
> >=20
> > =C2=A0 # mount -t nilfs2 -o nobarrier,discard /dev/vda /mnt
> > =C2=A0 # findmnt -no OPTIONS /mnt
> > =C2=A0 rw,relatime,nobarrier,discard
> > =C2=A0 # mount -o remount,noatime /dev/vda /mnt
> > =C2=A0 # findmnt -no OPTIONS /mnt
> > =C2=A0 rw,noatime
> >=20
> > mount(8) hides this when it is given the mount point only, because
> > it
> > then passes the current options again.=C2=A0 Before the conversion to
> > the
> > mount API a remount changed only the options that it named.
> >=20
> > For a remount, start from the options in use.
> >=20
> > Fixes: 36defdd9d7c6 ("nilfs2: convert to use the new mount API")
> > Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> > ---
> > On the for-next branch of nilfs2.git. Tested in QEMU with mount(2),
> > mount(8) and fspick()/fsconfig(); with nobarrier the flush requests
> > were counted before and after each remount.
> > Found and written with the help of an AI coding assistant.
> >=20
> > =C2=A0fs/nilfs2/super.c | 8 +++++++-
> > =C2=A01 file changed, 7 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> > index ddad1e4f55ce..a4e17d6ee8d7 100644
> > --- a/fs/nilfs2/super.c
> > +++ b/fs/nilfs2/super.c
> > @@ -1286,12 +1286,18 @@ static const struct fs_context_operations
> > nilfs_context_ops =3D {
> > =C2=A0static int nilfs_init_fs_context(struct fs_context *fc)
> > =C2=A0{
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct nilfs_fs_context *ctx=
;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct the_nilfs *nilfs;
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx =3D kzalloc_obj(*ctx);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!ctx)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 return -ENOMEM;
> >=20
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ctx->ns_mount_opt =3D NILFS_MOUNT=
_ERRORS_RO |
> > NILFS_MOUNT_BARRIER;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (fc->purpose =3D=3D FS_CONTEXT=
_FOR_RECONFIGURE) {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 nilfs =3D fc->root->d_sb->s_fs_info;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 ctx->ns_mount_opt =3D nilfs->ns_mount_opt;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } else {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 ctx->ns_mount_opt =3D NILFS_MOUNT_ERRORS_RO |
> > NILFS_MOUNT_BARRIER;
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fc->fs_private =3D ctx;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fc->ops =3D &nilfs_context_o=
ps;
> >=20
> >=20
> > base-commit: 499a46e4a0f0ff642d5fe2a53bb04a0de64cfe74
> > --
> > 2.39.3 (Apple Git-146)
> >=20
>=20
> Hi Yifan,
>=20
> Thank you for catching this regression and sending the fix!=C2=A0 It was =
a
> bit surprising to realize that this behavior had been broken since
> the
> mount API conversion.
>=20
> I also ran tests across several kernel versions to see what was
> happening, and confirmed both the regression after the mount API
> conversion and that this patch restores the original mount option
> behavior on remount.
>=20
> Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>
>=20
> Viacheslav, could you please apply this patch directly to your tree
> with Cc: stable@vger.kernel.org=C2=A0added?
>=20
>=20

Applied.

Thanks,
Slava.
