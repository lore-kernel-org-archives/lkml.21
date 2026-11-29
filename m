Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958631;
	b=KU2OC/+L6lS1YhWtkXXq9hHkmq+634d15WgmmaqXYLuyF/fzWSJ1CDC77F+g+uLadBsR
	 4gkKFrsneKUMrot8FDcYFpQ1f12AGA4TQT7QPEHVE2q2q5ecb+14onIASrMuCvvwVwnII
	 5YYb4vowpFp+Ft5HtC/pKx/MaynIch5GELUUmz9kWtmNg/gnwT56/iFvtGLCakn5n8rKs
	 052HZOFPB4FvyF1CtU4Eq2wBDyXOuuoQSEu5zNwrBUjYTmf1jqYcVlavURCB1N9uRjQxK
	 nH1mMwPz2Ch/KYprDjml3CmsVBnVJX7zESee7EWtBAZo4sWGjwAMmsqRAeXl9GotDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
	b=tWk/UDAsTJs3M94O/BhI+xBC+KxoR92DihsWMDrzl79WalvkDSSlJAiwsOGT1Y+jRMuw
	 0fsFmUfg0GabOODcL9roPmUrRB8UD2wGGlEy3MvT83P5Yrn120ZO951OH79vgDhOXEdiR
	 8zQBLBBoh749EPRq5rLWth7rEfU62YayHy+/N8hM/g8uiYgj4OGuLMxMhUwB1YAJS4pQR
	 Wqbtgfy3fvAbYUsy9yntkcRkTSwd1FN8Arjx6IrnJgVEw9JwtMlpvunT5BuMge6gFnUeX
	 ugTsxEte3Wc0LtbFgpE0MSsim4qfX4zsk8MdXsw9ATCer525AfpOw2+2K0HV9r3Arvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01GDs+ZT;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664C9606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01GDs+ZT
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso5986869f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958629; x=1796563429; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=01GDs+ZTc3kDIrASsSG0zGqq6bC9w64t6d9euqyTBW0C/1CB5F+b/DIe00M3Ajfcm/
         7us4WUCsqQOZfXJHgRQMgCod5J8V8f2EHSaBbcUTVqc0CVxZSQ/wOTHQRN/TC5v9czXJ
         XGRpXEra/VkrYaS3fdk75qeECT1q1PJViNX/8JgNIYjmD/Btcsoj+is8JVr4MSXXITcI
         gOhp5jxFAVVpqlf24Wd6k0fpC5SGvGXbmsA/F2pWnQA5GO0b2J3N6xd9QVcu7fqxY6pQ
         qvZyMBKfTZmUWsCZXGL42km96SjmkO7WuQdyJjkP1mnuSB94ieKwuPA1/PdyImyxBu3M
         j2dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958629; x=1796563429;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UYyubKbkGKqhzIw6voszTOYbdoDf2fzW+U0HJ6tVmJE=;
        b=EilSXJ7jxUhMQM6yuiRG2mTzp9lpsau5dNYKgjetFUMTXRVLkQyTQS8eInk9L4UEZ6
         4ES63PU3N9QEegolsUINncgHHDEHz41lWcHPf7q2LSIk/+r5mJTYBhPpEgp0B61J7/yO
         ZRK1DgWJ+9qZSJDbRjigvxFdc2avrRGTmUjeSzP1Wx6EQD/bg8gm5bxftLNfmzl3sVk3
         IBozw/EUkqYGmKEDY0jhcSNKkCRB3eG6di/T2cW9F/BPadbLVtEV6tWJRLsnSOK0pCRy
         kMZaVDkNmdpkHoqi/jq5MnSDkP3DEIGpFlgb+4QvS2PJ6j2GlY4UBoQBvL1wJtQ2T3Zc
         fH+A==
X-Forwarded-Encrypted: i=1; AL+hErEDjxrRKwQTKiciShOvPE8GEO9R4Klkw5su17Cm96P7vsY/Lb2kb9qp0Nhz/OZBuCc1VrJB/djCnw0lLYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9W03BSZJyOdMu7wpuurx6/aFx2+T6a5bo8P2BVgAvudj/QG47Z
	UnPbM21sCnmmFB42/sw6clXmPuzdP/S5JqwhKtqAH/0Uz5y5DmpnSDyX
X-Gm-Gg: AZFdTZd45MGSHjW4tzQwPNatVDl6jFlsODbrybq8VxFMOU+PVJeKJLUAwQHXSmORXEd
	6wUmmmsJ0rWglxfHy7fgHLfPTVBCyrYLh5Tsk6G6oxjxqzhICjjLx7kMjEBkrX+Uo1vZb2Q/XA+
	YiR7ucjQgBLdhedIe34/Pni3/Sk4LywBqhqi3PAgupPBbtEn+DE0LRcwkNBVRXMLG4ka3cRBj9H
	n6cEM3Dr076oey6xs0N+xRd/QBFFgLp+q+M7yzaO+UV8cuo6Ri1MOPlwpzsFrZfDiFreJqsLAep
	AZA7o15Pj8m0KceQtU3PR/bDnsyMIVrh2lWKOEdkscuvhnWSJsvU5JHkbBTypYY9Jy4U4Lfpuzv
	QFYll7zo8+1T/iOfjsPAS9XJx+A+JqoxMxlvnxsNC0Yi3pBW/LL1bdk/KBfo/+3kx7SHGOwFUmD
	qNqc4x3CCsYU/hrDXqFKntiWNuDPffV4nBeYfLisShayuZXaCRUcB6QiqZKlpr2fspPvr7PUYzG
	fQd1Et10uNAo5LU+lGqp+wsE7UVHoX2Z5y3+1/pQGTOQGaAOPK+hMpTHoCayviZ6myvG0NDyufa
	r5zyihId9wGSrGsGDP663PmUbw==
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr52894425f8f.46.1795958628541;
        Sun, 29 Nov 2026 05:23:48 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm64290957f8f.59.2026.11.29.05.23.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:23:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 14:23:46 +0100
Message-Id: <DN7Q76TPTKBC.1P3H8EP9407PO@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-2-koray.fra@gmail.com>
 <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
In-Reply-To: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:32 AM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
>> in the main body of vfs_fileattr_set().
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks.

> A note about RVB/S-o-b order.
> This is not a rule and not universally followed practice, but for me
> S-o-b is signing the entire contact of the commit body and commit
> message above the S-o-b which includes the RVB collected by you.
>
> If this was a standalone patch and Christian would be picking it up
> to vfs tree based on our RVB, the history records will show
> S-o-b: koraynilay
> RVB: aalbersh
> RVB: amir73il
> S-o-b: brauner
>
> But if you posted v4 first and Christian would pick the series later
> history records would show
>
> RVB: aalbersh
> RVB: amir73il
> S-o-b: koraynilay
> S-o-b: brauner
>
> I think this is a more accurate representation of the change record.

That makes sense, I was indeed unsure on how to order them.

> This is definitely not critical at all, but since you are developing your
> developer SKILLs, I thought this was worth mentioning.
>
> And also if it was not clear:
> - You never need to post another revision of a patch set if all that
>   changed in RVBs. This is something that the maintainers pick up when
>   applying the patch set
> - Please take care to carry RVBs yourself in following revisions, as
>   a sign for reviewers that nothing has changed since their last review
(Added yours now on my tree so I don't forget ahah)
> - Please do NOT remove RVB for minor changes!
>   This rule requires judgement and common sense and the definition of
>   "minor changes" may very well depend on the reviewer, so if unsure
>   you can ask, or better yet remove RVB and write in notes after ---
>   what changed since vX, so the re-review becomes less of a burden

Thanks.

koraynilay

> Thanks,
> Amir.
>
>> ---
>>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>>  1 file changed, 23 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 833e03810b24..40d6518f1d8e 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>>
>>         inode_lock(inode);
>>         err =3D vfs_fileattr_get(dentry, &old_ma);
>> -       if (!err) {
>> -               /* initialize missing bits from old_ma */
>> -               if (fa->flags_valid) {
>> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLA=
G_COMMON;
>> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -                       fa->fsx_projid =3D old_ma.fsx_projid;
>> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -               } else {
>> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -               }
>> -
>> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D security_inode_file_setattr(dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> -               if (err)
>> -                       goto out;
>> -               fsnotify_xattr(dentry);
>> +       if (err)
>> +               goto out;
>> +
>> +       /* initialize missing bits from old_ma */
>> +       if (fa->flags_valid) {
>> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> +               fa->fsx_projid =3D old_ma.fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> +       } else {
>> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>>         }
>>
>> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D security_inode_file_setattr(dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
>> +       if (err)
>> +               goto out;
>> +       fsnotify_xattr(dentry);
>> +
>>  out:
>>         inode_unlock(inode);
>>         return err;
>> --
>> 2.56.0
>>



--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawwnYgAKCRDmj22qf5IG
XC2lAQC8sjO2+3RVrVwxqXBqYPDycPhJJOs76ftrtj8C7kYhOgD+N22fSHi8SL/+
/WVxi1icq8/+B1DM2RWVmn9v6Ryzlgw=
=wsyt
-----END PGP SIGNATURE-----

--43ec91f6d9d32f89167321fcd311b2ce8f798f39d9b40e0d4aefb9c514c2--
