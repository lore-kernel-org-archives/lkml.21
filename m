Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797707193;
	b=PWqACZhGiF4yRFpfffmaRlFIN9TF4sKrR6BQEdjj0ocA09TUn/n5Vm3VeE/83rb+TFol
	 cC6H8bN3M/6yxyoNJF7uBDITcDWqlQ5iEvV99L9SB2lPoV1yUlk5S+fgvonpErObN7mtc
	 91dn+qa3e+7XmGoGpYgHTtoZ8yMevQ+z89hbzJb+9TB0U2ori9pGOc8ybotzhlf09jc4M
	 TbEIXZoYeKRS4EVj2uGeQtYm5+tEe1N2x9cVRITKVzIjmYto/9OR1OFuV7wjVWpMZQDJL
	 APj0PK/TY8gSFo1A+fnHCZKXfzn6XZbGrrvqVjTTy8fEqfa8ZMIhlkibX0ixPdJK+cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
	b=tPJ/R67tE+Re/rmiGgHqgfixX8BWg4Q1H1C2b2eFlnpvyVegPWUyH80IGKONmIrq7PdU
	 pHbt1knVDAZfkcdPNTS+hcuixbpc5NxbcMoQwCAjDQEGVh2qggmf/8zh+IHO49X1QLMzF
	 mcrF5QZulDFyEbTw63QJRCRs0gc2/Z3Q/F+8sDEwLurd+wGfBXVFiU1DSHgAWb38cj7pQ
	 VZ+otGdkC59y9ziDSrJNptbX5DkLB7Zpyft6BQabffAWmMFq+/aOTShwcoEvUotvdgkVj
	 g0xG2VNtw5aFXNUq2+KPdmSvbAJCaPn8WduugICyrKoK3apFzNE0JgXypQp6iSMnOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6TxM8bp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72147606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72147606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6TxM8bp
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3490815a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797707192; cv=none;
        d=google.com; s=arc-20260327;
        b=N+m8n67E5iHvd05n73pQE4nc4l6pVtHahzOzTmffbll701ljSfomsAHTcdom7baIDx
         hl+zV8hRZKmfVku5L8zHiEomhIk4OrXnkk5UYnTcsDF9m0gvTR/2L1IsZcfbrvpFbEVb
         bOQH8AySgxRDEaGRMnHqJlej1O1KseWfvQMGv1L7z6C/ptf1S8ybOVp2J9I4Iv0Cwtsg
         WSvM5Yq8vC1WBFp0RGa4RnmhIhN9Z5bdDbmQAckiAcU9au2ZVRTL9R6BWiw82XPfe7GW
         zR7EKCgMl3/lTQhqBNUZwbnhYyRCr826zyUeHzhiK5RE+QskaLEp3GnQh8EMyIsTfOZn
         0Ysg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        fh=RQb3SjG+0HCPzA+dooXmNQlnOulg3pcnFCnbN7j5/pA=;
        b=oVroEhvAe5aojIq3Oar5AzvcYwNBfFeHhlrHndO7YgkRnADwdOKGLKb0tpG25Fkn52
         pS3OMRI3tR3E3ElHLKXd/TAnk4ldbipKfygwV9uQsV+dDHByAAcdNJmNgC0LlV4zl6Jt
         YYom0L9LyP30g0tqOukFaPeJzmxzhpqvtaObBYVQk+prM2DfopZSl3wQ449giSIxnWT/
         sKL2Udle83EebLeZl5qgRoggliZnOlv4cR65nWDtJwq7upnFLa9l24d4FvDIdDbwQC23
         KMzOmDLP1mbHNmweh1SB7A3ggrCqYFrcpGFe/paoStAHEaimJgHwjPMgym7jYE8btHaX
         PVdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797707192; x=1798311992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        b=v6TxM8bpGGxlmH7+sE6ECHruZXWc8v4h2PX5JbMMRM0JuL13s4vrgAedbyWPyTg6ad
         2ilyVCaZvOnWowSlLj+6VB6nIFz78PWsjof/NuiFPuOhYFZ88yOox/GSuVehzd8Y7nvO
         Cd9wll6ZHpW83xy4WY5lKL72b/ZFivLiH88Hva07Nm3PPiW/aCshJQPH3vHQuR1v8U16
         wo0knPP9flTg1nO7Rtpw6Gt1WH4zDnoqgrVYCrKoQpaXYsl6Xo5oeju0a9wJJpoq75iS
         660NgzxwCXQFK0RmvYE9IG7eAdjJxFVB/9nmjFnZ0c/sHT4gT6ZFKMXiFfJ+dtdYzsbX
         wmYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707192; x=1798311992;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        b=rE0KUraKILLXw57uMnYhbPO2vumghcqmnqd8wOyipSTkg+IS/V+pyh69rSaEsJAIjU
         96eEi9oCrHbVhiBqeHLQF3oggp+9xWf0YnImycTjL52DjY4VTq9c+KpJx2zu4akCTIgj
         ZBRzwIUyZXF8kWV5c49xdxsiWV7SKbqH0zvKcYg0VY1noGawEUxiORZAslMGw7TaKHm4
         xaGShAtoVRapvUEsJ19jHwwiO/6KIv10KUiqBoQc+vNfFVHdXdrzxUvV/jUZP7WKIB6h
         WIQVNdLE6DLztZh5mlpGBTVVK56fGt34plmvyanEDaUtVKsR4+RYUQDKarBroXeDAykh
         Yu2w==
X-Forwarded-Encrypted: i=1; AL+hErEMO4zxt+JjowAAy50FH37oZ1NosZxNrANTX02ABKkOFLPhbBEaaLORicy61tIlU5KXgOl0FY02lxTmMbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwbYFXN4/xwA5XMB1qPCaGk23G0Oqz6kbtiqYbprRrpxsqjsav
	XZ+31mv3hT9HcglzrSmB3sdNbdit1aMHQJoefggGclSBNsf6wuanRoCLUNv0gRD1XBmyg0En+Ku
	AF97JtxlKiAjV1VYzcrSz0csfqkLRJds=
X-Gm-Gg: AZFdTZfoi/0blFGlvpQvJkAwRM4Fryj6L8g0Saxu6cBsLYuOZSt2I8pzKeeWObo/+47
	/mymJNO6oHqfU1wPNADs3Q+EdUNHfpCVD1tMYErR3OSKUL4QsgoVSAYt/1Eg+/z9Tq7sVpehKg4
	wJfV1m3sJC7GOzWi5HsjXCXLVEn8pRdNS+OO61jFcQv9p4iaihuqQ5+xVotmNbTjcSdNbVBd4IR
	q1Hkm3eSi1fVEA+kyvnIMvzYF7nLpBpt/fXAbEdv0RGrKJK8SWfP6/QYPYTQIhxCJ+mIR0RUjAV
	0WtZSAeQvyfYaCr6spcRQukVdADQ9dlJ6ImH1BVDJ2Hl28nvD75Zojx61Zo0jcgBYoaRgnn5Mr3
	V38sjgR44RGyagNXQi8EIwnI/lt63/J4qUg/yM/irCYV7u2FxE2YasNM+H/RDS2bWm1qZGps0wA
	FOuUDapwU5VP0FDoo=
X-Received: by 2002:a05:6402:13d1:b0:6ce:6a8c:ff6a with SMTP id
 4fb4d7f45d1cf-6ce6a8cffeamr987661a12.18.1797707191682; Sat, 19 Dec 2026
 11:06:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152119.638223-1-tnealt@amazon.com> <20261219144355.3107633-1-tnealt@amazon.com>
In-Reply-To: <20261219144355.3107633-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 20:06:20 +0100
X-Gm-Features: Aa3M54oNy79-yDnFSPTBBJtYaAOtoVvLEpCsGeoyjCVYJHDpm_WAKdoAv-X_9ss
Message-ID: <CAOQ4uxhggiAo=YjHbEtJpQvg_+81+RpW7FbgyG__K4SfZSrRow@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: fix ACL changes on files from lower fs that can't
 write ACLs
To: Todd Neal <tnealt@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:44=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> ovl_set_acl() returns -EOPNOTSUPP if the real inode has no
> ->set_acl(), but ACL changes are made on the upper inode, after
> copying the file up if needed.  If the file has not been copied up,
> the real inode is the lower inode, so setting an ACL fails with
> -EOPNOTSUPP when the lower fs is read-only, such as erofs or squashfs,
> even though copy-up would make it succeed.
>
> Removing an ACL from a file that has not been copied up first reads
> the lower ACL, so that the file is not copied up for nothing.  If the
> file has no ACL, the removal fails with the error of that read,
> -ENODATA, or -EOPNOTSUPP if the lower fs doesn't support ACLs.  It
> should succeed, as removing a missing ACL does without overlayfs and
> after copy-up.
>
> Only check ->set_acl() on the upper inode, if there is one, and return
> success when there is no lower ACL to remove, so ACL changes behave as
> they do without overlayfs.
>
> Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
> Fixes: 1d88f183734c ("ovl: fix xattr get and set with selinux")
> Signed-off-by: Todd Neal <tnealt@amazon.com>

Thanks for the patch.
I applied it with some minor fixes requested by Sashiko (see below)

> ---
> v2:
> - Also fix removing an ACL from a file that has not been copied up when
>   it has no ACL: return success without copy-up, as the upper fs and
>   xfs, ext4, btrfs and tmpfs do, instead of -ENODATA, or -EOPNOTSUPP on
>   a lower fs without ACL support (squashfs, erofs -o noacl).  Pointed
>   out by Amir and Sashiko.
> - Retitled from "ovl: don't require ->set_acl() on the lower inode".
> - Added an fstests test, sent separately to fstests.

I didn't get the test (yet). Please make sure to CC me and this list.

> v1: https://lore.kernel.org/linux-unionfs/20261216152119.638223-1-tnealt@=
amazon.com/
>
> This shows up with container image layers mounted as erofs lowers.
>
> Tested on v7.4-rc7+: setfacl -m/-d/-b/-k/-x and setxattr/removexattr
> of the ACL xattrs give the same results on plain xfs and on overlays
> with xfs, erofs, erofs -o noacl and squashfs lowers.  The new fstests
> test fails without this patch and passes with it.  xfstests -overlay
> -g quick -g acl (fstests for-next, xfs base) shows no new failures.
>
> The fix and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  fs/overlayfs/inode.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index b2cf151b1088..849b548f5e9c 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -517,6 +517,12 @@ static int ovl_set_or_remove_acl(struct dentry *dent=
ry, struct inode *inode,
>                         real_acl =3D vfs_get_acl(mnt_idmap(realpath.mnt),=
 realdentry, acl_name);
>                 if (IS_ERR(real_acl)) {
>                         err =3D PTR_ERR(real_acl);
> +                       /*
> +                        * No ACL to remove: succeed, as the upper fs doe=
s, and
> +                        * don't copy up.
> +                        */
> +                       if (err =3D=3D -ENODATA || err =3D=3D -EOPNOTSUPP=
)
> +                               err =3D 0;
>                         goto out;
>                 }
>                 posix_acl_release(real_acl);
> @@ -554,11 +560,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, stru=
ct dentry *dentry,
>         int err;
>         struct inode *inode =3D d_inode(dentry);
>         struct dentry *workdir =3D ovl_workdir(dentry);
> -       struct inode *realinode =3D ovl_inode_real(inode);
> +       struct inode *upperinode =3D ovl_inode_upper(inode);
>
>         if (!IS_POSIXACL(d_inode(workdir)))
>                 return -EOPNOTSUPP;
> -       if (!realinode->i_op->set_acl)
> +       /*
> +        * ACL changes are applied to the upper inode, so a lower inode
> +        * without ->set_acl() (e.g. erofs) must not fail the operation.
> +        */

Comment belongs above IS_POSIXACL()

> +       if (upperinode && !upperinode->i_op->set_acl)
>                 return -EOPNOTSUPP;

And this one also needs to test the workdir inode.

Thanks,
Amir.
