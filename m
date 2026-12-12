Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084132;
	b=DB/d7ES0AvmpTSHmNaS8ZocoVVafs6HG4Jb3YjmhumrXIQAuan9uAEy2UjRjR0dryDsq
	 3CLxHaOnEw14sUZ9h00qia07Y9Fod7ZiBikP6psWdpOP4eLtgk5QOMPWRU2DmPP3MHPKd
	 XbkTdasltFBXgtkdiHbtohZLFguvoCIdeAwbt7x3k1nnW37DyFPhsUbaC4bAbkfXcwWfU
	 sQqEGf5Po01Oo8iuxIwc6QgITvhgx2dSy4GhJpS6Zcw6siNFRjKI6p3V6av/BMNJfuPPx
	 q96q4Ruib5YnqnMVWuTZ5Rczh1k7yFgoftj7qUfp7cyHF/0V+NaoNT5j4Kd1bT5Hs6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084132;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FpfTUGbISlv73rK5Gkwy5xvLX1dr0KLCZy/8ln0j1BU=;
	b=eqKPpr9EhqFbH3SJk0p0XgDYrZ4ylSR6DK6m1TT0xZViXJ08v23r9J2uXS3r4c8b/UZb
	 CwN6uEzISeNgD6pdXevCkBE87W+Qoz+HyYGsi1HNona4QVR/q9OzWE2Eq59wtRMYPYhkc
	 TRgcisM5oxNIsJDc9nEoH0GFUKV0ypKqc1yY/3pFkQbVghyqdMIKVx+94DiN4BVh6cPbZ
	 GglX9BXiU0RSD1gqUyb2f6WljYmHlW9see4cpfSQd37frV+Km9Z2J2tK51rq46qrjwlM9
	 n2ONS+OiB38UKUmTjBeRmlmVyACJ1toTuXXj+lf/Vd2L3CW6hqKSiknIBsBOCEVY02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEkhWLgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97617606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEkhWLgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E01B1F01562
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084132;
	bh=FpfTUGbISlv73rK5Gkwy5xvLX1dr0KLCZy/8ln0j1BU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UEkhWLgrpraL0D8QfJguoMoaDMTaP1ncK/eCtzVKqKQWdILGXDHYFUbU4vC5XNRnH
	 1k1zcxWA4sUOwuQ+miKzFjKa7pi6ujp5SefUX2re8hl1dbJgbizK7WS2ZwKrxDHLTx
	 ZHvJ0PS4Wc0eVs14RaQpcoSYnvX0Hpj9hLcOpPMzUiFIUfBCFtb97JONhcHLsP4smv
	 ZHieLyJqq+Lgah8AzTL3ZNjS+GUjDuoTn5xKpgf68BT2KYioLTZ5xwr0XHw6sXH47q
	 Cz5pwhLXNsFJ+MEvce/6e0xQvns+x6l5SweFlsvSk+dodVc7mBVylqUI/7kimJmQWW
	 cALwCea0I9enA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso273091766b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:02:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfB2dML1Dskb1u2r6dHFS0S8vs6AKBCuIeYmNORUIMSJ0pBb1tYlUvHcs43Q5qIhNWC2mpGUNBE/FwayA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIZHHrq+BWW5Af5JTIfHfw/03ddSs5WwmbOjHCTDXwYSA1soO4
	PQzTko8lFbXiQS4wv4Y2NKfjEck7A4fG4FUp+b5YQTOUOqgVnl3JKznb/1LNbCMtj+Nx68TJzT6
	yCojkuQFnswdvRAXWpBe4cIvlvm2ub4Q=
X-Received: by 2002:a17:906:5194:10b0:c55:f3a0:42f6 with SMTP id
 a640c23a62f3a-c55f3a04580mr42891966b.18.1797084130874; Sat, 12 Dec 2026
 06:02:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212030653.176419-1-chizhiling@163.com>
In-Reply-To: <20261212030653.176419-1-chizhiling@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 23:01:57 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-hzKLj0q9+ZRTFU_q7b6etgCC5orERyDOrYeSrn29_DQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQNZBEpny1lWeYEUZyDxmJNcbF5S4zLsJKM_oduoHTU8pFIBlR4EWGl00
Message-ID: <CAKYAXd-hzKLj0q9+ZRTFU_q7b6etgCC5orERyDOrYeSrn29_DQ@mail.gmail.com>
Subject: Re: [PATCH] exfat: hash the full i_pos in the inode hash
To: Chi Zhiling <chizhiling@163.com>
Cc: exfat@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Chi Zhiling <chizhiling@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:07=E2=80=AFPM Chi Zhiling <chizhiling@163.com> w=
rote:
>
> From: Chi Zhiling <chizhiling@kylinos.cn>
>
> exfat_hash() passes the 64-bit i_pos to hash_32(), which takes a u32
> and therefore drops the cluster number.  i_pos is built as
> (cluster << 32) | entry, where entry is the in-cluster directory entry
> index, so 512-byte clusters only produce 16 distinct hash values and
> 4 KiB clusters 128, leaving most of the 256 buckets unused.
>
> Use hash_64() so that both the cluster number and the in-cluster
> entry index contribute to bucket selection. On a 512-byte-cluster
> volume with 16,000 files and a cold inode cache, du -sh drops from
> 338 ms to 68 ms.
>
> Fixes: 5f2aa075070c ("exfat: add inode operations")
> Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Applied it to #dev.
Thanks!
