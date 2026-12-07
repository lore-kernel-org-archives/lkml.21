Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632580;
	b=ilQBQkMyj7skKTB6ynSOwDzBU5sxvWbrB7FIAS01fTvdbYOQvuiRpK4Ucmi5DTtt6pjQ
	 Em9mW4iC/IQ0wkK9sspqZKDeWjyzjFUl5X3gyXKGXEvENkRPzvJ20GwNdtMW+ba+BIJCe
	 0RYWgexUfW0MCIbxHV3i6GGcs5AypuiFhoGVZ+lwcPE/iDR7uFTjPe+Iy8qnp9LneSaM3
	 HxlnR1KO+OXH5KHt5yWGq9VSLhRpQ3+gvjG7sUC6OCbYfKAG/Pm8f1pMjYxtbqIlQFdic
	 GJTXcFaQ1Tb64ESqr8Udk1Z+P8vI0Hq/vDM7N97Y9EWqOjnGgvUMA7/q0tiSpxbthbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632580;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	b=NPRcZEk4+Z1PndKgkd1Q/hl5P/zJdf1HOJYxHu/hk7XBkdGmvrkAW2jygTvSqr1uuEqb
	 k5mzYftjA20A+PB43fx+KoLBZsUOjQj0O6oWeCqOp2fOTUc9+lETBmJPSvzrmXd73wtzX
	 D4Al+SNJYHyzbPsa2zCcGlN2+PkAwkaG8JiJuXDFPMPr1+cUmsw7xO4ikkWdjO9k1GkQP
	 /IFDzpM0mmE4ofMqYqGj3hPZuTlGBO+5q3t5XbsNDaR/P/wSEJZWWlGWI+z17zudHFWO6
	 Z+CmgE0PkQqCpGuXEwBGPL57kBVtajlYh/+Be44uv81xCmblEjs3wRLa1cj3kou+MIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AA4606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F43C1F00936
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632579;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uaku96cyv94kO/6XYAznDPzPE88VL6O1BKGgAMoMfVdynwlZom85Wp4KnD+psiRqH
	 eyivSdvVOwoNPk2eJkH03SRdiwgDMYEwxS7VYRF4WuXRqUQEL8jY9lRSVEyC2shNnX
	 BWvyKuQE74hf6XLngQqt+wwlCO9Ob9kzXh1PWoQ23rIOtvA35LIxE/lhaVaGG2K2Mc
	 XRNc1Slq0L2MxTFAfA7o29rE4ILZva2Fib0CxhftRoSK1YDuP10u11jyOS7s7ud2LQ
	 7gl7wRxTxEXxEP3o7unBfHAgC/9bwSlQRitM97LImWqmx232dWB5Y6/lghwmCilfD6
	 sKXILIzvNdReQ==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so459131066b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:36:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEy7Zbx+ahU3ji8dWKwiwzXCS0zgLJb0KQYLGtolEt4QsyssadO+Jytp8GEX6up07M+AKXD7iMVhi3LgFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z83jUCHSiPLnuMB2oM1LjRzX6hwul2EwK46i6J7uXPbBBbDogY4
	WU5SVhDwS+/sWvhOpEqX26YHVvlgQx47nkZsUT4zCAEpMJTWmIWfHyYPJKsNyyYfu+ghkuUjXiE
	q9Y8KFuSSbkrwyUQHoWtUZM85mJ57+qs=
X-Received: by 2002:a17:907:5c5:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c52624738a9mr574518866b.27.1796632578290; Mon, 07 Dec 2026
 00:36:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207044845.814798-1-hengyul@cs.unc.edu>
In-Reply-To: <20261207044845.814798-1-hengyul@cs.unc.edu>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 17:36:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
X-Gm-Features: Aa3M54qtICbi0OPGEYuBcf8GIhrQXyPrS0HF9tN5heOzcKnpPbLLtqVH4pQ4jGc
Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
Subject: Re: [PATCH] exfat: do not change the volume label of a read-only mount
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Ethan Ferguson <ethan.ferguson@zetier.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:48=E2=80=AFPM Hengyu Liang <hengyul@cs.unc.edu> wr=
ote:
>
> Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> added the FS_IOC_SETFSLABEL ioctl to exfat.
>
> However, exfat_ioctl_set_volume_label() does not ask for write access
> to the mount. As of now, the ioctl changes the label on disk when the
> volume is mounted read-only, and when it is called through a read-only
> bind mount.
>
> The issue can be reproduced with:
>
>     mkfs.exfat -L OLD /dev/vda
>     mount -o ro /dev/vda /mnt
>     xfs_io -r -c "label -s NEW" /mnt
>     xfs_io -r -c "label" /mnt
>
> The result is:
>
>     label =3D "NEW"
>     label =3D "NEW"
>
> On xfs, the same commands give:
>
>     label: Read-only file system
>     label =3D "OLD"
>
> This patch will call mnt_want_write_file() before the label is
> written, as FAT_IOCTL_SET_ATTRIBUTES does.
>
> Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> Cc: stable@vger.kernel.org # v6.18
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Applied it to #dev.
Thanks!
