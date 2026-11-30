Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035245;
	b=bx8QMUH33jpgssF1EEdQxcQ+pGdys6K1d/Ubt90MgPM7t71i+77TSuZKHWt/ruaXJN8x
	 UaLgPo6v6eOo4tZwekMqwsVT5E/anYwuExOSeYkwKikIsV4lrX4YBhc1z9ZV+LlHau3kp
	 TYcJTOt448hYXwOtVAsbyp9nfG9HGPO40ehuUXeJ0kXT6nUdkcm90HaiqOYgLuFHcmMH1
	 /XMw0i7vJ3NEwb+Nb/o918+7iqmozbrse6tayFlw1/hwna3e7iQKa3fESWMu9YlKUnVIn
	 PjcAE/5vBi7OEjXnUvr3YP9GhznrdtGDGMGgSCJJah5UIHa7JlMtvofxg4yyTNJgcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035245;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	b=3JAWHsbhXel0dTMhCegOqK4mV35A/dY1t+vBlJzw98tLawfib2oXME2rUV2B3a5Satd0
	 xR0aF48UmpDOe8+sHhn1hPUcMfciuPxWkq2cM3CnMjLjBWtcAYBj8lBflPOSwoFPyF3L6
	 JiFZ7L28Z9khsVVehxXYVsu6rYzvMInlSXPF0aRV8I9MMIOAlmzUhVcCU+9SVWeOmWwCX
	 YluQEuS8EZ/Ez7DjDOi41NaRQHf0+9QPKaR6V3vi/qFsZ13PGmC4sRxBRGRaNASAFxh2E
	 jy+CYFMxdMTzxHJztYdn2RWBp7c3jdHBEl7rxYePfTSBG/N5myguA1dqFcc85nLQNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A22606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C387D1F00924
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035244;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bq8t2Z8ByNNjU68qaf3NPjFydYqy6tGmRTVBhdM/bM9hRMiJXtjL5ARcmMdOxg+r3
	 omPEKBpQlhIgj+cjJffAslNBLaQklURmh6y6mShQ+LcnjfGjzT5qE1U2eoKJRPRJYm
	 4ok+Xd9IEvLUMEDscZ0Q4oy+GHL+PXwfKchmbLgchFf4nGLhxMqCNXBRUFPLUWPBsr
	 xbIlT3uhePe3REr7jSZRVXEZ9VMyVx7gxXNzlgSyNAtu2gzSvMCPZT2QJ7ScTWs1UB
	 DFYLPlYoSvfXZ7+LQKrBCzEg2+h5bbYpx+v4pdk26h+cw6c7EUfD1lmNgdIJgT4iGl
	 58z9aogJSRi9w==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5118deebcfso1545464966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:40:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+3fHEJzEjTNRqU3WqnawQxWqlcUnNGebtbef29Uo5PTNTIb30Yh9k7U5KT8JDuonN5Ra1x7cCfH72Nqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AZWYcFnU2NGxqkBDQCSN55D6e/7FE7I4LHS30i0tNqgUsxHlW
	eGZhZ7P4DzCg+ZUxCTEixwgMjYIJ8gCKn299CI9dvCmkDkRGrvJFFUYgbVGk2jJ8hRdLi+hf6ZA
	ZDY4k1iN6PpNoYIiChIAAqdh51B5cKug=
X-Received: by 2002:a17:907:e00b:20b0:c4d:22e2:1a2b with SMTP id
 a640c23a62f3a-c513a47e2ffmr1760124466b.1.1796035243355; Mon, 30 Nov 2026
 02:40:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130065620.2178115-1-shawnq1@163.com>
In-Reply-To: <20261130065620.2178115-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 19:40:30 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
X-Gm-Features: Aa3M54oyUh9Dl2Qm0y0BuFf9coEB95fOCWLZJ2ghFd24sGQFbvaopT4uVJgyRoA
Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
Subject: Re: [PATCH] exfat: skip FAT walk for out-of-range readdir offsets
To: Shawn Shao <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -90,6 +90,10 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
>         max_dentries = (unsigned int)min_t(u64, MAX_EXFAT_DENTRIES,
>                         exfat_cluster_to_dentries(sbi, sbi->num_clusters));
sbi->num_clusters includes the two reserved clusters. Please use
EXFAT_DATA_CLUSTER_COUNT(sbi).

>
> +       /* Don't walk the FAT beyond the maximum dentry count. */
> +       if (dentry >= max_dentries)
> +               goto out;
exfat_bytes_to_dentries() has already narrowed the position to u32
here, so an out-of-range offset can appear to be a valid index.
Please compare *cpos against exfat_dentries_to_bytes(max_dentries)
before converting it to an index.

Thanks.
