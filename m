Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704255;
	b=FSZWiVlxdOKERZTc9RN+uX6jhUuGXikyMuF1ncJXYy/T+GSl1wYSiO7S7QBEcig740Ee
	 0e17OrBzl/fjvku1KkXPxFYm64Rq8i4IIYvANPRXtksAtPvoJbVn7smtWrmy6WzeTS0AC
	 rBZdDNV6mWYnXaEEco31d6ZMZJbskd8PGzlZxQxpfEcY43CTD+zSqI///tL09Rr+rYHId
	 brH2IHCc7L+vE1v+R5mr3cJpgEZo1oU94lEC5AC5aRowQUMNKMdIcYw1//aUkfQ3/6gT7
	 qt6RGMZpjmW/Pf4HHoN1VmvBkUzrr9PPYHHfYdBMCqndpYfYIaHMvNVOR5ai+eA71gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
	b=Vjr05QThu45jVyrznen34FaisesdAiF6iMOMvUWuqY2BfdWGaAwNoS40Hi/HCqMwzBBH
	 mdBjJ0kd6gEoNFwLjCchjEN/TbpjOiRz4e1SxZ+ca+VonihgGU1+qNUcM17f1u1u6LZGi
	 ZMZ0HXQj8BmZP5i4Fc5c7JwPIGcADfRcuDsxPE9d/eEtaI2Ek2dXuW4cY46xKCWdJzI4+
	 j0MaM2sKuCgtQNihBXspB45lRxkhqWQOhNiguVCb3v3WbdPWoOT8RPWN4cWlBFnRBrY+e
	 /WwSfLKBDzND5LdsvFgQy49hm/WaMRMlCib2nt+3MFf2Q0+0btc8c0XH8qq3aarMArw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsInYvi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7AC606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsInYvi6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3457183a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704254; cv=none;
        d=google.com; s=arc-20260327;
        b=hVJblny4x/rAYDocxJ5GuQdkSgR9wR3IdV5mVTsj4qkJYacMQUYCF96wUlMS12kQtF
         wcTmJa7h1Y8TViuFbKR5CWzA8eTXGNslmKjXO++jWYKxiau66phZHCQypFcaywFLi4ZO
         jVPDx2a/w8lAiPi2lpNw6AsoNHJLipZSUzrcEa1+eFwM3tuXBfnHyO+klXUWas1PSPOE
         ALugm9IkndqJznyMmOkkCK2MoXcT4tBu8LmptkzIKgeeRVa+wzooNbltBUSd8M2Qa6ND
         N9jN3pf6DQy5e5H50kMBlLsOoitv9K1WoFUFRagjapiHA5jLbMCN5fyD7u2MwL8sPEiZ
         GXRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        fh=Wbjqy6e9DjY5h7oDUIBErdUh0fMATHfBpa7krCxCo1Y=;
        b=O80zoOQqxGK3kkdYG03zK0VYy6S5WTQ+eeqzTTm37N7FyF33Ku2Xu2FUM23sOM+0sX
         qcKhixVZowp1xJHHErDoDl2TRCodaPIola7+fwQEsfbGWWjh42xqrMJ4C4vpxzzG48uM
         zw4jlXGNymQsJuXVwwtpYeIMHsZg+A6QwG5gdPyCB7jVP4Nz79bd6whiEGCuAoe/Wwid
         RaRvDpBVAgVI5ZRdc1QIP7uuOj94BbQKhEDsBq5o4zuOOT10mQrf0TVJ9Gb/zkbTrE5g
         klcoQBrL/egmRUCXguL05Evylu0oB7YdMOBR/ZhNBdk5nGDyRbDQFv8OPZ5Rjqy+K2QO
         aJTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704254; x=1798309054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        b=MsInYvi67G5AZF/EIOsNhE6IbeGNFs17M4kaRKJThdJyHKK3svFGn0xehB7YvRddP+
         iJv+P3/NFD10nxWS1pLHU3haUjPqqEpfUE16bO3v8YGAxGv/VPJSDHJbs0TJ8wrtkzlS
         G6UavSs7RVTfWAX2nBDhzlc/VMiatN8L/Tl4a6xg69GkWKEILotlyEy/WZms4pvLoTlh
         Th4p5UvBw75tIjTT+VgXkbAWWTNUceZ/b6jMFLMMPnsA/wy2d9g62yxgnbMWAKVMHkos
         D/VApXHAw1d6jT2nHFkcWvb2TSCsxSA/2buixO25gu6AqYjlVTcejn+d/Kw3gYcg495T
         v99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704254; x=1798309054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        b=OjUlWqpK4BZ8Sm6Q9BvemF+WNCWIM/1cdq3iLKVDHSFgm9lAhgW/lW/qCKA6fTo2JH
         pAJcaFj5Xi7IYmlX9uHDVccCQG8Ik1pnbPIWxFZeG5z1PfQtiEs6yEgjX4eCPrVa92ae
         Mb6y+qC1GIpb6aHsL3iwmxsArveOpDClv/v6JKgaGA4uxIGQtQB96cfpLOdGWwphebtn
         XON+4bHqUJAtjfRvY1X9KsYPafqVE5NGqBwnAZJT2biEHXeeySO5dkHSOhOtwl3UkKst
         t7yESTZZ4q3jOzrPE+aWljzpNumg9hQjzc1o0o9+//b7MdJHtd9NoKCkhGZteqjqAFaI
         p39g==
X-Forwarded-Encrypted: i=1; AL+hErHQNle1I8Qhi9lk/ro4M0y7eJr7mIYx5f3tMoD95384Ppmw+LXaMo1T8fzy5JylTu3d8SInYm9VS17xurg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfS2bLPzVgJIUdnjAPbbjsrDDKMhLrYnc1xcfIrSuA1NUhpbsK
	fvjflYiZlatq5iWNtt5nwIGxO+Igqwnei+cDMdW4gb/WgkEkTAnSf2cgZq/YdhVsD9GXIlb33G6
	dtxoowzOvzqtjU8LRBCBN9gv5qW0LPVe6MDbNImK9UA==
X-Gm-Gg: AZFdTZfA4Y+zmkykqD+akTZfbg9l/MMtBAkbjMsm5Gey/bAJ6oBhwH9iV5+jiMljewh
	gTWehKhBnTNdsd6grKfFOLwDmAZ6dWVgJTjqsTzE70zqPRSWokgnxBoPGhSopcViIlQMLFQ7HR1
	5FFnU/HRa19uQ5W9iuJDaj1XtOx5P1iajAYoOwQ+LZWg0KFXu3rbi4YCrUg6U9pIxHLgGEiXSzo
	24MoWIxDwIx//hrLIh5vVCP1kmk6EE8eSL1ELg7+BhXXaCL9E/SqKJP6N354DsXxTxw/I/Vc6Y+
	qJTG7uA3VVqn3fj6Ub4ppUSuhp5pyL3Z7WnO5ReSB/0NpmCTQUmM7xCLTvvoMCm99BwXqRhqZ7w
	yx4NvN8hNtFfNh3an2zq47nYQHzMcVnpr6cJQG51HZ4dJSiC6hFkDOtLsBDgoeffv0Bfz69a45r
	3WzNPl8/TV+9W3xoc=
X-Received: by 2002:a05:6402:28cd:b0:6bb:b89:8ee1 with SMTP id
 4fb4d7f45d1cf-6ce6571fa83mr923160a12.41.1797704253610; Sat, 19 Dec 2026
 10:17:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 19:17:22 +0100
X-Gm-Features: Aa3M54pQE1c6TdD7N8yjXDv_38jM-gOmUeI2YpuRTiEtpVqeO7PoncJiwJgblGQ
Message-ID: <CAOQ4uxiUO_4Sk7iNBa5hVBPCny4uQLFmaVonbmNHhc0exC-Njg@mail.gmail.com>
Subject: Re: [PATCH 2/5] ovl: refuse chown to ids the stashed creds do not map
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:26=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> With the override_creds mount option, chown() can give a file an owner th=
at
> the mount's own credentials don't map.  After that nobody can chmod() or
> chown() the file through the mount anymore.
>
> Overlayfs uses its stashed credentials to change files in the upper layer=
.
> With override_creds they can come from a child user namespace, which maps
> fewer ids.  But notify_change() only checks the new owner against the use=
r
> namespaces of the file systems, and nothing checks it against the
> credentials.
>
> Fix by returning -EOVERFLOW for such a uid or gid, like copy up does for =
a
> file that already has one.  Check it before setattr_prepare(), because th=
at
> can remove the file's capabilities, and they'd be gone although the chown
> fails.
>
> Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/inode.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index b2cf151b10886..a95746033db45 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -23,9 +23,21 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct =
dentry *dentry,
>  {
>         int err;
>         struct ovl_fs *ofs =3D OVL_FS(dentry->d_sb);
> +       struct user_namespace *fs_userns =3D i_user_ns(d_inode(dentry));
> +       struct user_namespace *cred_userns =3D ovl_creds(dentry->d_sb)->u=
ser_ns;
>         bool full_copy_up =3D false;
>         struct dentry *upperdentry;
>
> +       /* "override_creds" can stash creds that map fewer ids than fs_us=
erns */
> +       if ((attr->ia_valid & ATTR_UID) &&
> +           !kuid_has_mapping(cred_userns,
> +                             from_vfsuid(idmap, fs_userns, attr->ia_vfsu=
id)))
> +               return -EOVERFLOW;
> +       if ((attr->ia_valid & ATTR_GID) &&
> +           !kgid_has_mapping(cred_userns,
> +                             from_vfsgid(idmap, fs_userns, attr->ia_vfsg=
id)))
> +               return -EOVERFLOW;
> +
>         err =3D setattr_prepare(idmap, dentry, attr);
>         if (err)
>                 return err;
>

Josef,

Nice catch! The fix looks correct and important, but sashiko reported
one more similar family bug report [1] triggered by your patch review
which suggested that this is a pattern of regressions from
539a0879de47 ("ovl: allow to specify override credentials").

I asked Claude to audit this pattern and it found one more bug
of this pattern.

I kept you patch but re-factored with a helper:

+       if (!ovl_creds_has_mapping(dentry->d_sb, attr->ia_valid,
+                                  from_vfsuid(idmap, fs_userns,
attr->ia_vfsuid),
+                                  from_vfsgid(idmap, fs_userns,
attr->ia_vfsgid)))
+               return -EOVERFLOW;
+

And this helper is then used to fix the other sashiko bug and
3rd bug that Claude found.

I'll send all the fixes and tests once ready.

Thanks,
Amir.

[1] https://sashiko.dev/#/bug/linux-d948d237-c404-45ea-8a5e-c908c05aa625
