Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850702;
	b=FOqythf7qddHNnYFO0owio5if/baf9aUVZEHLP9oPYC4Ta70SK4cDPMh8SH9nHUZHIOJ
	 zGSCJ3QkzKw3AxScsrtccrEbCFrBy0CSSqjESm1JcZC9vi/zdY1Qd5tjESbUMYHhXRb1X
	 p3zh0zt6ZBhZdRXgG+rf65fq0qsGR5jveFlM02xwuA4zF34lpGKKOkUpAV6pa3APHIuck
	 z7HQKZGk8rd3ltVC8hK8mT9OIhwonx9cL8Y7HWSUjyY2+Itp55DYzzJp4MwNDkZAyiRQ4
	 HqWjo35f8vJ7ZVQ0ro3FIq2r+EcF+ivYouawecsloK/xroeSNwrc89vR+CilMQjbbig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850702;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	b=C2YPhek+BBDvW/J+OUt0jgO6q6ThHETawmKWMxZj4+AjAYMNDip92yXxMrwDl2w7RmZp
	 zIubN3iAIh45+YG2X1OhMVY1P+P6IphfiAAWD7BmgMKfkZdV8TWUMy6RsR0KtcXMbXcEz
	 DPouHqAJWJFFQO4gAXCuuI+F0VnVHTA2FkU7acEPhEsgGP4YWjP4dYevZocXG1al61bdE
	 Me73PkFWA15tfUc9f4DtHHS7BsmWMHEIALYepWYj00MuOPGhLl3gu6yGumAi2mtw7kOVG
	 UPsaZWwGUdY8QlnYeJSAETGXj8J5i6uf7IusOiB3hN/BFTs5HASYXHoPJNUJbbESETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7813A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47EA11F000DA
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850702;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NFioPO02/lPShfF7EAvhkf/wERdW7m/h1x88He8aRhhgXvO3vsBwHIDjTZ1F7Akjj
	 qA9rgs1hxChZl0ZQoEALpGX+8LLz6KXwdx7fDvX+R8zQmqaoPenk3As9xYG48HieG6
	 15vu5kL0ZAe/Z5+2+ra6A7UkcikvbhZ173YSfFApQ4O5Y6kUi3HSkysYJFZbFTBkYy
	 h/0JPETHnnI3HKS3QpvUgXaUVQGX+ay57CUeumsmg0rExD+fvq70M0TArxLn/U4rNa
	 +cIe20TcYSX0L2drYcfzdjijBxX/o7tkdCOlAeg60yOV06fKx56o/TVD7xOi6NNvkk
	 yvr5Uj9wdzNSQ==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so20891a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:58:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGoj7JWV4Mcr/2fBRx54VD5E/mXzjXoFYWfthYaK03TRkAadEcz6PA/qk5QlMXR6ZiBxpTet0SV5TBwRpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAaxilIi1WOHYgl46w/foVZwP0sRS2ncY6VvQtRV7bwfUmUEB1
	UztKsVr5rKuHZNUbb6KCuQeDRcxJSLwZR+2T0D3Iuv8DDYJIucb3AwvxVhDdNqRBN+QpMZE8Lmi
	26eXGns2H6i3LuoEkRiIPYDMAFD8AbPE=
X-Received: by 2002:a05:6402:52d7:b0:6b7:834c:ebaf with SMTP id
 4fb4d7f45d1cf-6cdb6c374ecmr3228313a12.12.1797850700948; Mon, 21 Dec 2026
 02:58:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 19:58:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
X-Gm-Features: Aa3M54oSCjLOXgmVDr526gUbPvAKshtBlvK0Ni7s2cVwoWXQhKMoMXH6Jm_VZKk
Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
>                 return -ENOMEM;
>         }
>
> +       err = ntfs_check_bad_windows_name(vol, uname, uname_len);
> +       if (err) {
> +               kmem_cache_free(ntfs_name_cache, uname);
> +               return err;
Please use goto out here to avoid duplicating the cleanup code.
Thanks for the patch.
> +       }
> +
>         ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
>
>         ihold(vi);
>
> base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
> --
> 2.39.3 (Apple Git-146)
>
