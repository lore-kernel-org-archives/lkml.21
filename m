Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948579;
	b=J48uKooWnaMcU0sZaBhXaWiyodJTNJZORU2iRL7aOYSjI8otalGBiZ7OziQSjgNMfidT
	 Ah85V1xUEWAcJspmEGHl14uY4NmfUQTkPHBNKmgjBE8Jiwr54Q+IH+z/joR468UTCx/em
	 ZlaM6qYcxO2njLYg6nWm2vA0WSOao1Ns0zc9XH39zp9szGbPhXItGx4Bfnj9Dpp52AwY8
	 11dgpiCqZe7vD5TUJ03xqk63RqgtG3XWO02c9VokkJdTC0kJ5HnHnb+y++0uj+NRXGT9v
	 onXL33Z+tU8rX65g1IBvldJHqwYxO4yZ24MPvSBMy108kKrlwoUsBHvf4+DuvG9ebww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
	b=PoOPreI2C0K8JupxzE2AkqTZ5fCcwubUEvf4Nxfz9bCjLVRL7zdksAg2CAIhacpQH0+A
	 C5WqKZyrjJJbnoHGMkQ88m0j3V1PLNlZVlamkGa/jwWkhf4BiR0NQ4n3WOIdx5y4fIZS7
	 1oISHXF8qBDp4zja2Qf9kDS0C47DXrXgnVcR8o93m/HpUW1CEHM/caoGA59CPb6BQjpMp
	 n0SnsGAdRr9RJZej+drZV0FXpkg6WXJsoVTeiJrHW4ypD7Rl5wJiYtKzMeSeSG30OZ6tb
	 xprdAWDO0qdTZuxOwuKgvMg3cZQwzLExxwd9hK+zzzThIa2W6+iT2n4tgADou1cor5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8iNbByW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE8A606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE8A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8iNbByW
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6820ba17bc0so889345d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:09:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797948578; cv=none;
        d=google.com; s=arc-20260327;
        b=efHIhvt97GESUPCxlDPJrCM2NSZ3aPuIIerKppe3U6xfeqzgCHxx1hj5TcNlsgoc7y
         hbetzTzgtzZahvMk6YXnH3ITdcFBYOW8KQpljiXEv2V4gu1vuWn5MIHZ5dI21wA3oOlD
         XU/n9SxJqW64WSIjicIBdGdM/wR16z9lvoPLXTYWII0JRHJR5KPc7V1huAbXnJy5uk8D
         cv08FWtpUtq5yqv+fmOAIC/4Ji+wggZDA4eHYZCrop47Y+2Z1i0VlYKUK7uHNhaGZs1c
         ofI5vs2umtNURKrk1S7HKD0WQrSbIbhsxGWhFn9PFvGtVRQMR59yhu8SbTpojTUkgvmb
         m8tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        fh=tzw44/K1b7E30VtO1KDKTS2FrQgGRUlGXrW3n0ykx18=;
        b=F1NA6fJnbBxMTc0cIRPA5Yg1SkVSxvPS4B7IOScRSObChnECZUeoBvNnBuvwhB2dO6
         1affIUAVU5XKHHiMBy44eKMH79SyWYz/FoIDkW/HT8Y5N902/arQsWAdj1qSjcosw4BB
         afuWS3IedyxUhzr33XUi1ABhhQY+eKz/s7AYJt4TZ+Y3eLnQO9v/lp0ei9IISgm9xl2T
         LpaIou3Gdji6iaUjHu/cCHxA6nh1upkWtXrXYnW4ryHfgGFCzwUSmF2bwujps3m/RDWf
         au5SnI/6sjaYDKAjqgPf/4pS/3upvE8b5LNltPfv7Tu+TubIb35A/DK/Ekbu1jdhzmyR
         dDhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948578; x=1798553378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        b=z8iNbByWqwjCkcArFdvwAK6eSD3EcV//kFjPMHGT3lbVM88IPmbCp+EMJLOvIVF8fi
         biUpWxfJBgE5Z/6++UQ55QolMB1uWzw9vk9xPl9CFvo29cBCt7yfQRKIcgciiEcX7skD
         nP3o599xrVcIuvTLQ6fU0y+PvsobF1PxCESRFFX7Fz00IYupRKn6Ctgy45QLIUmDPhMW
         luqaeQMSKWz7IkJpmvLUv+Pmo23zGl/5AAzMvEvwcfpx43JQqxpRa2U7keVCUY7g47NZ
         nB/GcrcMS6YQ5Tu0pfla2qi90omM92yQS/MqVeSipMiM/FQ1aS/yTwwJJNeQhLICXhLp
         Gw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948578; x=1798553378;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        b=NZIn3PcyyjEvZiYamj0968JhwfMXO0cfFu6xAdMeSF1OdZ7xLWg27kfqrZ8uH9XaXT
         HgerdHB7VyLpXZF8x1WKYOl3Qq1SXGo5o7lU/UotX5wHkuyWXl31dU0bF/zZW5XOE2NF
         IrwCs5aCAcGIjttEa471r1/JmCJdl79H5MD+sib6RU2BYwl1GVhHRScREBFapwZ2WCIG
         iVFzekyiMpPm46nh6Wq/uyz+Xcjm7GR3/Tpd2kr/KXi84hJAEKodtyarCXS0ycxEFEti
         T+UX0BtRVuy34EYqQ7IZYGrj2Boa0P/CNYes8HsLBXzdE+9/3fM31Qq21HjW7/MLeQZu
         EFaw==
X-Forwarded-Encrypted: i=1; AL+hErEuNqxxGVpVjsg+kkEa+GUoRflMvdlaZNjB1y/Fvdez9R8qXGJg05zDxRv+tnGks1tzdLf+Wnx7r0CFjjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpUn1iOEEZGPdrEQ2WxWhsFPzn3qlRp8LquyLQvhRwpEmINkKJ
	aBz6i4tCHyhtc0poKacO8UaA7GLRJc/hZ9aP7fZyAf6UlUP6Xsine1oLtoRy47o8F7RLW6XsRdA
	n9xkwKtpV4unqYBFDiMdP5j6CFyuuJhA=
X-Gm-Gg: AZFdTZcHIIb7gFq9QyDvS+jgQFAmjsVVog5DMRFOLBxqawRsiSH37F4d9VlsfRa+kSd
	zZmYzo8BRIChEIrkbqefYT1yRU8D97EvvjP7bcGTnyNO1QM7/9ucIEX75YXLCTzSwe89+0Frywq
	JI4G/Zjc0oqzrNfRwUdnzcDZAuL9ECpd8aZlXtKNXW0oW7pfKRuXsdBm+Tt6YwZ2PZ7RQZoxgsA
	Hg2Rvr4Xw6uk58EaYequZzSImp+FSPloRzovkHPstwRjsHMIPdLL+t7FBxRZIYcvQLYisz6uEu8
	X5fO2D8ejiH4uF3DSrH+hM8yEHL/iOmKM+fg7CAp8ie34wvkVWechCIou8rHmZbJhJXEHguNdNC
	pOcnaok8xVxgPW8zQZZDJlWH3rNLotU4wzFZR695xVdTcIXD+dwwGPtyhM5m1SQ0wsJkiE6rKWk
	uo1w==
X-Received: by 2002:a05:690e:b88:b0:680:c934:283b with SMTP id
 956f58d0204a3-6820eb7d6d5mr873679d50.92.1797948577826; Tue, 22 Dec 2026
 06:09:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 22 Dec 2026 06:09:36 -0800
In-Reply-To: <CAOCJsgwxy9tYUuaP1jjjo=BfiqG-iGfTgL=E3530Oz01MX6jcA@mail.gmail.com>
References: <CAOCJsgwxy9tYUuaP1jjjo=BfiqG-iGfTgL=E3530Oz01MX6jcA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jyothi Bommisetty <jyothi.b09052007@gmail.com>
Date: Tue, 22 Dec 2026 06:09:36 -0800
X-Gm-Features: Aa3M54qunHCzNzxj9AqYedRXO7tz4ZfIcl5QjgM5aHDMApfUda1I62ekH0cj5I8
Message-ID: <CAOCJsgz0-9_PdCm1Fp4n_gJ-_zgvL2f62vxoiZbHfCnkA9vqmg@mail.gmail.com>
Subject: Re: [PATCH] ecryptfs: fix use-after-free in mount cleanup
To: code@tyhicks.com
Cc: ecryptfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+baa24e4b7e349e388442@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tyler,

Just a gentle follow-up on my patch addressing the use-after-free in
the eCryptfs mount cleanup path.

The proposed fix handles the ownership transfer of the filesystem=E2=80=99s
private data after sget_fc() succeeds. I validated the patch locally
using QEMU, KASAN, and fault injection, including the affected
super_setup_bdi() failure path.

I would appreciate any feedback when you have time to review it.
Please let me know if any changes or additional testing are needed.

Thank you for your time and consideration.

Best regards,

Jyothi Bommisetty

On Fri, 20 Nov 2026 10:47:38 +0530, Jyothi Bommisetty
<jyothi.b09052007@gmail.com> wrote:
> When sget_fc() succeeds, it transfers ownership of fc->s_fs_info
> to the superblock and clears the filesystem context pointer.
>
> However, ecryptfs_get_tree() retains a local pointer to the same
> ecryptfs_sb_info. If super_setup_bdi() fails, deactivate_locked_super()
> can destroy the superblock and free this private data.
>
> The subsequent error cleanup then accesses the stale local pointer,
> resulting in a use-after-free.
>
> Clear the local sbi pointer immediately after sget_fc() succeeds,
> so the error cleanup does not access memory owned and freed by
> the superblock. Also remove the redundant call to
> ecryptfs_set_superblock_private(), since sget_fc() already assigns
> the superblock's private data.
>
> Fixes: 2ccde7c631f9 ("Clean ecryptfs ->get_sb() up")
> Reported-by: syzbot+baa24e4b7e349e388442@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dbaa24e4b7e349e388442
> Signed-off-by: Jyothi Bommisetty <jyothi.b09052007@gmail.com>
> ---
> fs/ecryptfs/main.c | 8 +++-----
> 1 file changed, 3 insertions(+), 5 deletions(-)
>
> diff --git a/fs/ecryptfs/main.c b/fs/ecryptfs/main.c
> index 5f37cddb9..bfc125462 100644
> --- a/fs/ecryptfs/main.c
> +++ b/fs/ecryptfs/main.c
> @@ -468,14 +468,12 @@ static int ecryptfs_get_tree(struct fs_context *fc)
> goto out;
> }
>
> + /* sget_fc() transfers ownership of sbi to the superblock */
> + sbi =3D NULL;
> +
> rc =3D super_setup_bdi(s);
> if (rc)
> goto out1;
> -
> - ecryptfs_set_superblock_private(s, sbi);
> -
> - /* ->kill_sb() will take care of sbi after that point */
> - sbi =3D NULL;
> s->s_op =3D &ecryptfs_sops;
> s->s_xattr =3D ecryptfs_xattr_handlers;
> set_default_d_op(s, &ecryptfs_dops);
> --
> 2.56.0
