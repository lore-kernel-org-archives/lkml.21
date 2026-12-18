Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621918;
	b=bVbSI+byFmXgTeX0sOXVxnisztLgjRl3j3HSLbEiQBi5G794bZV174JFrobtnCi2wdkp
	 rUE/zNJxaLPa/vpbg9WeJT8S4tH4JfYHAP3vPniVS3Udw66yla7uYXf2B7/FKUi/PuwKl
	 zOTRFXY0xFpNzfPig51fqU+oicE9AKOfQydFCsLMExb3BPuzTDxfRuhB2KYz2k62yfr8k
	 e0EaDQ6DFtaRyLWL0M43p2+2KyBj7xn6n/H0WvCmH2AKL24kv5fOJavnRW9HkqmOJjY0W
	 zeeYA74d9HvHtxR6kQj031Vx4rF6hUvVJloIL0n/Iq2MJSFJdU07/ch9MZygLJSpzkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
	b=jgEAOA3uSoEshWR48de/mWJNuULPlvNxvVu7ucj7LoDqRPrKQUfKqkzjIoI0r3fQhCJ/
	 uvSUdzfdVDPtEQilWesTxzXOYTM9/itceEaWu69LwI13zj1Tdu6nF590K4NC6U+NS6Xkd
	 IVQccYmPCmsdXWaafmAUlBJydIag3vGDzBNgHFvcaWFVCsFJ9huwgt9SVN5rgwiCsJcxn
	 aNS02oMJPrcDWHyMj1GMHQthn2f5xdtHKF4fEQVqEuIHXb1USiwc724L/+RReGaEd6rrA
	 4lv/0RVeYkzSLu0Kb4ViXJSuRJV1qT3sz/2KqOescRVMpy2/aYQawhocGlzkaDP4mHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk31NbKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315896073A0E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315896073A0E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk31NbKf
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so3348674a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621917; cv=none;
        d=google.com; s=arc-20260327;
        b=BADBI543l3/rsgkfMX9WAbUoAU2vuFtv8XJmuUupwTs2RYZ78ZbIKlQ56SqmsIvDj8
         z5NCb5CaCreXooxPKj6v82oy1hi/2BD9MejHIsaXm5JHH1pS+p7vSmj25OvVx33naaV2
         G2ea5PIUGo0+AkwJWXJ2X9seAdxGtaDBSbeeX+UlGC0ZjfJbfg74F2ZayasNpLYHmszI
         WCDFnEaPfPnCSlGsqKlKt/7y9D2DTvZAPz7TSRfIix3FwYjMLTwMNoyaBpVJHkduQI1M
         Gxy65Vr+7vaBtcjpZjDIjhQdYBZlHOGuRxv8vdPbSBlWvl1iwfoOWPWClH6qjItn+M73
         ZzIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        fh=fZOLqd5uz+u6M0movJC13FlVG6Itvoldk8SaysyLiwA=;
        b=LdFiPrE+bTGCzzzEVdp8e33S0X78ZBiWk9E5ZcaEwN2kwz11osTPM+TwCvH7g/4S+M
         78+9//vCbc1GWRW1Gr8C3KKyIs8oyiIyQGYN4t1DpG1igt5LW9xxNawk+xIkjPBoztIz
         xNHW0mZOEih/X4XmavL3ycxhtFiOk18v4unI1NiqwhErmlFVzKZm6+nlAZw5i1Eqrmqv
         lBX1C7RYa5VsiwUpCzqVgWri3X2duZtaCmJLTPF8UHNn4eUBqzNodjpGp2Arkfu4dp/x
         R4xDPYfjD2IKmrkSGj9siZ/I9hb3yY5XamUB5exiVmUnz0ExKT9fVQafTIjcdPK1KOeQ
         aiQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621917; x=1798226717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        b=wk31NbKfGRzKFT1iVjZNTojPcSFqA9rSX9AHTpq8gIG3iAirNNqpCVuyD3xAnuRm58
         qX8u3yf5hVM0YO6wPToCL2fkRgqK3+3fjYPslynERoE2F+5EW4iU48IYXx3WT6Fn6Vn0
         /R/dSin2OO5OsU+JbNe7BlLhF5nAYD+ahrEa5X2OdEbsBuGD1KHDH7iuv/E1DOaxftya
         rurviZo1mKdRc6mWsbsEv6yW5hLY45FiMklEv2skQc77x9xzL4D4F1KwJr0KR1wsub7+
         KmRvXNuCot/Gwod4amk+lgyCHSfLSFnZ0oAAH38R2ZFIKpeJRr9Xkh+cgaUWsGZCPwg2
         G4yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621917; x=1798226717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        b=ZmBkqMr/DKrFvCas8KU/CVeHL5csrEnC1WQ2JUK/Dik/UO1cw0fk5xSHc8AQt36bP/
         Y5xJUP75aAxexAnPmyhOZ21c6/E4FPJ+wE5ukX9+eU1xSuK7QboAj8NONHjjNRUrxU7t
         ahbtic7tXODbGNaefnFkwao1fxg5HjZ9UG4RqKGGY0LX06FW4nyZcZCQA18kXbQxtft7
         XvdCuu7aQ2Doh1IbWk+Adib9XEjQepzYWVMlnkuVtBwjSmv0Xmzji6m6qzHc1IhGOyy2
         HcsrJZZX+PsUCejlKOnb43h98JacCb+uecQtKL9oKqw0I2fnNKfTKCK22VB6tFgDf2Gr
         465A==
X-Forwarded-Encrypted: i=1; AL+hErHWVj9KIJtj/Sp8SKM9rTPb0AmCpUCHXtbZxozaqoorcmLBVT5939Xzp+p31v6kB3P5IyLVKvshzzdrXz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQfzrsbXnXmS82jPL8RI5/DxYadzoO68z/U55tTBCr9BWbzI7B
	QvjhX0Y4yqEjfXQ0UA23ixFyEO8fzM6xSXcjG12XZYBhbWUXpFDGC000GoPK8x5abphzJm6mAhl
	MCid85Xg4wnGJUuGzaaR4E1IJLiok7R4=
X-Gm-Gg: AZFdTZeCvJcJKUJBvJDR348XaLQwiXrMA2vdipxdKlF6yYAu2w1ItLXO/rtbLdcXavT
	vSL70yjxmt9z/nAF8f9t2y2Dc3TVLXTK5jtRZaex1xGU2VNK6oIz3HDAhFyFoyUS+849F0cYwbg
	yHCwhn45xxfcbY87ZXHFBqS7OZCpKRsCGC4xD/9YxGOpFrgiB2jGQXBqUscjBsdB9Qn+plr3jO7
	aCkXBar5x1Ap3/7wiXhy1+bHzuMrvLFqSv5FdttVAXw8YDj1zHV/s1GtiY7TKWrqajEMK7ebu9f
	wFOUTZh/oV1Am/d37RvuFjlIUOA55SLXbn8VX61nJQIETZQ2+6x774mPTgrlZEABbIqkJE1KFtd
	ho281HqtKRmcF3LzXfjuP4ZgL6QKjrtXot4InpsIi5jhY+U2D+mUqFFAJUPw6wi+ArOvOru4Hm+
	YReOD5j33sj5Kxdh8=
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr3097917a12.22.1797621916189; Fri, 18 Dec 2026
 11:25:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152119.638223-1-tnealt@amazon.com>
In-Reply-To: <20261216152119.638223-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 20:25:04 +0100
X-Gm-Features: Aa3M54prAIz4BWKXPR0I1qixNf2CgHQi4RlT6hMx1Ux3A08Ey8Lit_KEe8BvgrM
Message-ID: <CAOQ4uxjnbjGw5xyY+fCyjfVQm9zfcxkbYu8=X=89iRP6Bu-BZg@mail.gmail.com>
Subject: Re: [PATCH] ovl: don't require ->set_acl() on the lower inode
To: Todd Neal <tnealt@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:21=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> ovl_set_acl() checks the real inode for ->set_acl(), but ACL changes
> are applied to the upper inode, after copy-up if needed.  If the file
> has not been copied up, the real inode is the lower inode, so setting
> an ACL fails with -EOPNOTSUPP on lower fs that can't write ACLs, such
> as erofs or squashfs, even though the same call succeeds once the file
> has been copied up for any other reason.
>
> Only check the upper inode, if there is one.  Upper fs ACL support is
> still checked through IS_POSIXACL() on the workdir, and by
> set_posix_acl() on the upper inode.
>
> Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
> Signed-off-by: Todd Neal <tnealt@amazon.com>
> ---
> This shows up with container image layers mounted as erofs lowers.
>
> Reproducer, with the upper on xfs:
>
>   mkfs.erofs lower.img src
>   mount -t erofs -o loop lower.img l
>   mount -t overlay ovl -o lowerdir=3Dl,upperdir=3Du,workdir=3Dw m
>   setfacl -m u:1000:r m/f    # Operation not supported
>
> setfacl -b also falls back to chmod() on -EOPNOTSUPP and exits 0,
> leaving the ACL in place.
>
> Tested on v7.4-rc6+ with erofs and squashfs lowers: setfacl -m/-d/-b
> now succeed as with an xfs lower.  xfstests -overlay -g quick -g acl
> (xfs lowers) shows no new failures.
>
> The fix and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  fs/overlayfs/inode.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..1121a7a4a53b 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -542,11 +542,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, stru=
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
> +       if (upperinode && !upperinode->i_op->set_acl)
>                 return -EOPNOTSUPP;
>         if (type =3D=3D ACL_TYPE_DEFAULT && !S_ISDIR(inode->i_mode))
>                 return acl ? -EACCES : 0;
> --
> 2.50.1
>

Thanks for the fix.

Sashiko [1] pointed out that the remove path is still broken on lower
fs without ACL support (e.g. squashfs).

I think it's worth fixing the two cases together and we will need to
test removexattr/setfacl -x case on noacl lower.

Please work on sending an overlay test to fstests.
overlay/025 is an example of a test that mounts overlayfs from layers on
a tmpfs that it mounts under $TEST_DIR and tests ACLs on it.

Thanks,
Amir.

[1] https://sashiko.dev/#/bug/linux-c8b218c3-3be7-4705-bc61-5284c1e54f35
