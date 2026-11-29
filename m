Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934583;
	b=dWW0CQMQrph0ERUdavpBOish7n9ntwQPywiIA5k3uwPf8by7uYZJN+O6JPwfwvY4lwmM
	 TVWQV3nfLfWxTJMcjsrakhzSMi9gGpts0FagctbDlVDaue56VRzAe2/QdQlS6x64dfUx2
	 N5qMWdBzRmGeZiWX8JOhDmaf3W9DeKyf2EjCrDD2rWc9nw27OSW3DbYLJYa4RLdWEfnZD
	 7jB482Z+ZItALCDCZOgIsbm0lujyTmHVPJvbg6ZEoQbVX8rjgEpap+MXkDbRgdw41nYhx
	 tJ7Op6oNdCH/v113S4r9WuuZ7C/e/EoFn3J10TsxfBOYE3oTxmV/GlnSgRB5Jz51doQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934583;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UVXUOJt0eR5RDXsbAH/vSjESyUu+BNsL9MbujG/5ohI=;
	b=1qX5MB8sSsFg1JQPucgqnSPdUjWMO10jXQZKpqOnMJRHZjV4EO62WyaesatyUSN9KBrf
	 rT/iQLPW3lYL/JEdC1OwHPWLGjbsmLT6jC00ykkKHDy4gmbqY9I659Ypddg0AySMOBgcO
	 hKhN4yzvHqUfRQ24mTePO5lULxrMH9ijrfPQIXOwFGmdKF+yIVJGnElFXtccMZp+mLd8e
	 nQyREWeASLA6qFerz9Cv0J7HDC3YCrI4KM7RctLUXjnHs6ZEiLsagI6zhE1LYgb3CVURk
	 VQQv5o5LwPELKMvd01Onz7IhAoGcXlcfVceFpVe5cert/1TlEM4d9WqvSIXxG7fo+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlpNB1Ll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF4B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlpNB1Ll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FAC01F00899
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795934583;
	bh=UVXUOJt0eR5RDXsbAH/vSjESyUu+BNsL9MbujG/5ohI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OlpNB1LlCLpL0dsis6thUvUffX67V1tCnT+7NvTja+CZmNQb8S43/7fAasbwkOtWN
	 BtYz++wIQzMyETaqxv4NRR+1HwnlSGFjoiXe6cIBPUdQF+bUR6yuXxWT9/6MjSNSMG
	 T6JUI+l8Ahs6zqWWcWKr4JvvTaQ+cv+TGeqUcgZ3K1tvE7plhSDISSQ9D5cOtSLnjc
	 0OjeBTG8mIAjwA/j9OCwNct829knXbn7r+w6bCmMVDZNGNIXKyBLLqAm3PcRFRrYTQ
	 csZdAUO9EmichAF8AkXO+d5g1u7+rMaAZj0Cz/Vknqy/4JuGTcWzhA7HvosrggVYRq
	 PAPifaatCjMzg==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so14145947a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:43:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxoL4i5MYi+mgnxVSg+WdsaDKs2fJZY/jke021F7pG6qLPI1whyH44aKp7a8rUi5IuCZRY18WA2CrTDoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CMapeFmxSjw+BAQSgrHYHCfT5p/yCCSH4PwjK+RXgECbQK0Zg
	CB+YzN7VjXArbRL7D59B+HtBg9frz+BYmQzKkrBpM3XJwr14tjAHKTWVlDPWEVt/rEeXmpTuMD8
	y2gyo4WTvFrMZdBUuDzKFPxmP9V0HzHU=
X-Received: by 2002:a05:6402:5486:b0:6bb:33c1:ccee with SMTP id
 4fb4d7f45d1cf-6bb33c1cfbemr9803707a12.14.1795934581970; Sat, 28 Nov 2026
 22:43:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com>
In-Reply-To: <kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 15:42:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_DU9ax6Qvg77eFNGeSroCv1_SqDossiN1xU2d2pymZJg@mail.gmail.com>
X-Gm-Features: Aa3M54qeT8f_RAbsSnTIOY3IdZ0dG13A_w-2kE-vnEQ2_swIHo7HbU1rJxuEn20
Message-ID: <CAKYAXd_DU9ax6Qvg77eFNGeSroCv1_SqDossiN1xU2d2pymZJg@mail.gmail.com>
Subject: Re: [PATCH] exfat: free directory cluster when zeroing fails
To: Wesley Atwell <atwellwea@gmail.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>, Sungjong Seo <sj1557.seo@samsung.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -345,8 +345,11 @@ int exfat_find_empty_entry(struct inode *inode,
>                 if (ret)
>                         return ret;
>
> -               if (exfat_zeroed_cluster(inode, clu.dir))
> -                       return -EIO;
> +               ret = exfat_zeroed_cluster(inode, clu.dir);
> +               if (ret) {
> +                       exfat_free_cluster(inode, &clu);
If clu.flags is ALLOC_FAT_CHAIN, exfat_free_cluster() follows the FAT
to EOF. We need to set clu.flags to ALLOC_NO_FAT_CHAIN before calling
exfat_free_cluster().

> +                       return ret;
This also propagates -ENOMEM from exfat_zeroed_cluster(). Please drop
the /* -EIO or -ENOSPC */ comments at the exfat_find_empty_entry()
call sites in exfat_add_entry(), exfat_rename_file(), and
exfat_move_file() or leave the existing -EIO return here.

> +               }
>
>                 if (ei->start_clu == EXFAT_EOF_CLUSTER) {
>                         ei->start_clu = clu.dir;
>
> base-commit: 36edb65f309977762fc001c17dcab748bad4b7c1
