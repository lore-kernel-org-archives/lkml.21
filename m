Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541904;
	b=ZkXparusJ9bhrxGdvP5waN9/tBAVeZbqFK5hcKTq/3j3jeLJNXubIH6q4XJEw202+hV+
	 lGp+dF0NKiAtWJNzUO9ogXaHASaLgdxr8dIZDCmRY+9uGlocnRs5wkGxc8qxMAjsKj7CY
	 /jRHC3Tiwnp6PcsM5VRReIn9U5KcYmu2uG4KVyJDXfDkQYpFHZ/6/KwHrGIsVb7r9WpuR
	 1AnDHRSlKHVVvdjXpF9i+x4bli6m2cnfUzrFnhXyI2LweAvEBjw6i7szQFf+LR5iJzRuW
	 GJ19jwnFhqpbjLmV8BdVHjxPSW5Lm92LzUQUANH2FB+0jP0+jKWRwJE3AsyS4HvPihw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
	b=T/tak9ZWYdAAt0MtI8MqvoZTOim3qitQd11HlCYNTAVlnogt/G1NcKZ+KEdXiCukXV93
	 IY746XuS8WN9xUKtwsBmPW7kEGZHI83etT3aYptokUuHkCcyZyXUPSScWtd9ArRxJOiY+
	 8LpmfbjWvUu53mA9k3UHwlYI7XnM9aNMA2l9xJhQW+MvUr1FUG4JPzXw8E4uBxZBtWG5E
	 RsJ7g/MzecdF/eUPdLTIRdw74xrF8DEgEp4sWm15Ab5T1sH+5rks/gGPgjiKXrvCDKvHs
	 Xc4gEsa1UxLYBeeHT+iqnIErJ7AurGHOfU+O4Yb8jwUBeK5yNNefEzdoy+CuNCflNUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565BD606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565BD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1615755a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541902; cv=none;
        d=google.com; s=arc-20260327;
        b=PenSnhuYi1HwA4F3FVVL7vrDysTix40LGYpRb5w323YBJstf52VWWVSy8sU5UdfLzM
         6ZYeTLv4Ntm+Sn8gIUyfK/6LC79Eb0a2cVOCy+H0YznP+JwLb6pT4WpkzUIkHSPydHuk
         t1NLwVt+wWrYGk4vppgPeOy4/6PTpeMC7CNGNVp+UQXaUgy0yTKjNyeDN0ZPPODmoJ67
         O1m6xeWQb0hct1d5NriDUMbDuTUhrzmOP94R31CeOSMEBdY71agAawLpCw3UBTTRcF5+
         +Nw9CPm2kQyT3LMLrViTM1+gWU3uwUae9zT/fx7VApCUF7QTgIxL9JOlM8BRQz1yoUXa
         p0Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        fh=gN1hhIiPS1drdsKeV0ZEEZfutjvn7PDfQESDhgqj5AM=;
        b=Nz/sHi7PuOkvGYDS/h7h6qntyGOHhh4T+xVudNvxhH2PxokLF8fVOcZoul5Bn/tkPa
         bvLe4GDT9I8yOR1fuLCu41OOCOBpnqTroJVVKnyOHZDfViA6hwHNp8Y5neQdJ+5JL4ex
         JvUA/jcizJEMNy9gSD53t7ppSnVe6bQJeStkekVBqwxRJzWXLXE9xaaD8wB+OqhxdXn2
         aUyyLAjALAqcf399BuBzf2xjjj0sIiDg36vhtX6CRkJ+xP4u8tQWoA/RFhZZY41Z+Gl0
         UTyi8sU56GfG1lImyqWbUiGfZRf31BIEhYHYg3pN9Dh25DTAfa0Ev7TrcxfzZAfVD+u9
         SmuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541902; x=1798146702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=pn97U5dieSP6SyvgpIiPsRYBHbvW16oLo4IPhnIVic19aWh9JpZ9HO2z2wpHpI4T5g
         TnpD/gaI1+QUiLXAG1hOI8u1mZpnEFwA0ZKITnsiaK8ECp3I+oqDNrlkogCrsmxCO8gw
         O/d394rVdw3obpwCH3V7TfvObNYQ2xutchm5BQSegHuavFq3IL6IvlROarzVuK7SGQLF
         c6BIwEGp9CbuMKJE6sdPrhmcPTlOlJLyaDvsoJ6Ft3RUws4EwpjIA63Oi4SpEfW9NM/7
         sm+DzsptDJmK2HnHGhUxWiaKcWrN8DgQi4jLXg3BKpCDhsQiVy8SeXcSdUbl0odhGhMR
         B5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541902; x=1798146702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=guArHwCye6Bty+WGlAxwauEtIRTwr4Ea5/USELYq1Y0vViL1r6fhVqAyOCFdInQAX6
         +4AlvQ51LulBQQK5cH/pRsSnx3x0O8PoTSLhtBkqr0Df0P3YqdjCWXL2FIfB42DXuASb
         Dp98dkvChKwPqPRZeoLJ6f/nvhV+I0y8xNc1mANCDWP//nq5VoWsAJX9mg7LNTsTuapW
         FrPRkyLQRmkmeNIfAwpV3mlxvkc5ppTyH7BlGV8Fsf8cYhDFpVpFgGm36422r8MtJA3x
         csTeDfGlelbIpZnlutsXkv67Xuj06iNHGQAI5mmWdQt7oG0Zl08o9iI5cGKfUtDUU3Jf
         oLZQ==
X-Forwarded-Encrypted: i=1; AL+hErHV12sfkZ83g0qWyijuVQJQh/SLDdwiA/ICi+ip01OJUbkNqwj+k5O/KfcUKalkWIaprvhJLHV1DAeIaj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBl7RfCfetNymihgLuZnQ9THrJoWFTtAhnIvF7Yri9qLq+nuv/
	5MRj3bKOmflfxfxopTKF3G172WSmaM0jf7yUn8sWnSkll+7q+EE3jIWQCvOW1o9RjqaWshxFUOu
	R4PolAXOwO6YOplgBoeKXGCCDa1RJ5LM=
X-Gm-Gg: AZFdTZdnA2fHwnvrrYGKxzFMDt201qxG0K9OF80BRveHUyr6N9IP32CajQO/cVJ+pod
	biyHa4jfk9yjpjabO1AhiOxijnAUvH/yGvpk1vEBC6vWSCLBCnI670XcZOIEtPgbTwpWcGC7Oo3
	0gJSybYR7CMtEIfwHikPVm70Rf/El2vjs74DyExWRDb/QCl7G4wXRjkk+sLHxfqww6xTB7H56Hq
	8k8Ogzt1ZQfzuuW8xFt/6mIXbf2Q3zrrtFrgxVozra34TvTzhm8/TgLLCAPQ7Fq2lfb1QuUem29
	e2ozJ8SRvStyE73IJvJ2NZc9XZCka9qU+2Zx0HbW8LVPJloz0ipSOI1IPOsjtc/nO4gWcPF53qF
	olgBAAmZ7MXR9N99o7/kQsDOrFrjrF5s01XykoDsH5tIWtSCap4Mlt70Rdsn1MAzxfh+R63JYtW
	OrIgI+kXU84xtEy/8=
X-Received: by 2002:a05:6402:c51f:20b0:6c7:721b:9d72 with SMTP id
 4fb4d7f45d1cf-6cb349b838amr1477549a12.19.1797541901485; Thu, 17 Dec 2026
 13:11:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 22:11:28 +0100
X-Gm-Features: Aa3M54owFACQq7OEZMQnXVzNWhTcKqoE5oh5t1H0WOc2vZ53Y74-a-dTqx-uT08
Message-ID: <CAOQ4uxjOsu1PbvQO=Xn9fLNa8P0cJWjckxg6mV1i_DHio0hR7Q@mail.gmail.com>
Subject: Re: [PATCH v8 6/9] ovl: keep i_nlink above zero while the file has a name
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> An overlay inode can have a link count of zero while its upper inode stil=
l
> has a name.  Two ways were reproduced:

How was #1 reproduced? changes to upper fs while overlayfs is mounted?
In that case please see my suggestion about ovl_warn_tampered()

>
>  1. i_nlink is lower than that of the upper inode, and an unlink finds no
>     other hashed alias, so ovl_drop_nlink() lets it reach zero.
>  2. A fuse lower reports a link count of zero, and copy up keeps that.
>
> So far such an inode is evicted with its last dentry, but a modified inod=
e
> is about to stay in memory until a sync.  Until then a read-only remount
> would fail with EBUSY, and link() with ENOENT.
>
> In the first case a watch gets IN_DELETE_SELF too early.  With the count
> kept at one, it may not get that event at all.
>
> Fix by keeping the last link while a non-indexed upper inode has one, and
> by setting a link count of zero to one at copy up.
>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/dir.c  | 9 +++++++--
>  fs/overlayfs/util.c | 4 ++++
>  2 files changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
> index 8fec18dc5fc75..f1c23dda2f06d 100644
> --- a/fs/overlayfs/dir.c
> +++ b/fs/overlayfs/dir.c
> @@ -926,7 +926,9 @@ static bool ovl_pure_upper(struct dentry *dentry)
>  static void ovl_drop_nlink(struct dentry *dentry)
>  {
>         struct inode *inode =3D d_inode(dentry);
> +       struct inode *upper =3D ovl_inode_upper(inode);
>         struct dentry *alias;
> +       bool linked;
>
>         /* Try to find another, hashed alias */
>         spin_lock(&inode->i_lock);
> @@ -939,9 +941,12 @@ static void ovl_drop_nlink(struct dentry *dentry)
>         /*
>          * Changes to underlying layers may cause i_nlink to lose sync wi=
th
>          * reality.  In this case prevent the link count from going to ze=
ro
> -        * prematurely.
> +        * prematurely.  The remaining name may not be cached, so ask the=
 upper
> +        * inode as well, unless one of its links is the index.
>          */
> -       if (inode->i_nlink > !!alias)
> +       linked =3D alias ||
> +                (upper && upper->i_nlink && !ovl_test_flag(OVL_INDEX, in=
ode));
> +       if (inode->i_nlink > linked)
>                 drop_nlink(inode);
>  }
>
> diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
> index da704878293c6..735707768a65a 100644
> --- a/fs/overlayfs/util.c
> +++ b/fs/overlayfs/util.c
> @@ -595,6 +595,10 @@ void ovl_inode_update(struct inode *inode, struct de=
ntry *upperdentry)
>
>         WARN_ON(OVL_I(inode)->__upperdentry);
>
> +       /* A fuse lower can report no links, but the upper inode has one =
*/
> +       if (!inode->i_nlink)
> +               set_nlink(inode, 1);
> +

Not very happy about dealing gracefully with bas fs which
vfs treats with WARN_ON(inode->i_nlink =3D=3D 0).

I would feel much better if we could say this is out of scope, but in any
case, fixing this in ovl_inode_update() covers only an inode that is
already cached when it is copied up.  A fresh lookup still gets the zero fr=
om
the lower in ovl_get_inode(), and ovl_get_nlink() does not treat 0 like 1,
so it looks for an nlink xattr that a non-indexed file does not have and
warns on every lookup.

so if you feel that this must be fixed, how about:
use max(realinode->i_nlink, 1) for a non-dir in ovl_get_inode(),
and goto fail in ovl_get_nlink() for nlink <=3D 1?

Thanks,
Amir.
