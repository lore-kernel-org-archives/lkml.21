Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751462;
	b=bbNXfJ+pAHKanOtG9EbXiJGN0im9zl23Hbje1QTUXqa6c/rkj22FyUTiic5aeipSjkGW
	 QjlvXKqp/nLAIPdvkew4WjDM3TeuqdH7GDtpln4ZEY1aEp+a6ZbT/7HDkgBmwMCfxTP8j
	 6rEj6UPrDjbyczjx7oRbsYsGrk7YWLe4iGLMdxfPAPDsfgOZ+Xces2eKL7nJz4oAzb51h
	 UhkuyazkRgJj4F2fXNmf2nxqcVvMNtDB/hD05rd8OynDjqRMNOrkuCTeh8b7XqI48zN33
	 VWX2zbi7tgs0HJLewyWqI1qgIVLqAgtrSzNLWJ7iKiRZHaQdtsy8y7UfUdD9sRoAkkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
	b=HrsH0rkEozqQm1Xd9cSppWMZenBkM0JXbXp8cA12e8ukgu6dqJi+TqVnhMsgKbd3Dia0
	 k0tHEFnXsQwyl7JP338b58VUtIIc8WFjiTgrfl3Fdt1B9nJKVKrRoa9Wo14g9haip7U5b
	 zWbLLS+NHgKPuVNzJGr78GJv1IonStlhRnsqWEszmHTYpfvjfYbyDPgU+165jSLTzBpUt
	 NC4DA0sYJ6EteYtz3c6C712i3sWjoNQMKXFbheLkXDVDw0cNkAFN9pnVLuzWsWdvgq4Im
	 EJuL/oqAoTyJrxbBrKZU2+s2wt7H6/BqHj0kDNTdE5mFgy4H37riI/4e5Qnc0LympWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G8W/Y+mN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADD5606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADD5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8W/Y+mN
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b79ff36685so968467b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751461; cv=none;
        d=google.com; s=arc-20260327;
        b=DK+v7lZJjtwzSVa4YmBnOaE6IhNaNBRZEshgTA3ITQHzrueju8zliByipkUDDxW4Az
         aYiPJm9AyD2DBO+v1F46qZ09mHn++li5wH+fJF3bl8mWxPz3vy0ZBAp9e79aorlCVO8H
         Rp9WMmkfUJKMA/7fPLJeSOXVePb/M8a1fC3fnuNlquPap4qV57X6UdDcNaVHJFcDIbfS
         LwOVNTv7ky85XxwQcoZC/DO0IltiSmZW04ll4iTZQIQnrr0nVyf6OkFEj/k6yUii/1s2
         qrMjFU6vh6E12j5XwKmicUMB0BAmPtszF/ZA9H3ssLiVv4OsgrjCEuon0tbpdh6NYzJR
         yQOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        fh=0KXw8Jw328QHp2AybL/WO9n1kBkcND5WD3bBlrCuhy0=;
        b=mKivL71qYb74EjcA4P0ula1k6Nxp2Gfn9MFrYjZFVLcdhMlHVE+7fhetuPYUud9d0v
         KsqKUUd4kC+BKGuYPS/jWr+ScfS+nhvQVqaq/WGBLL38W8pxu8b2aIwskT0NS1y0sxk1
         BbNGULAqurO3O6VAlmfvLEWsE4Hlzk7JzSX/ftyO9b06fulnMcczpha2MUbnPjSwYJgn
         HPFtLi6FO1Z1lhAC5bziDxzOvCD+TcocwFkuNu/bH1w+KmEE2ezJSGC8TUrpPkaGNVYg
         hlXI9TmA25RaAGwWv2ACiibx6e0reoTXs9v0xN31gIgLL4s5pHwWNOKc9LDilwCzoTiV
         rX0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751461; x=1798356261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=G8W/Y+mNIEUJiUMIEYHoDyQawaxhE/rpjpHZc9Yqq2NMcHw5+rYWpoCXmL835AleHj
         KDdQ3jv+ChZrQrj6uWvEsuur/uOEyfeagHo5DAgFk16+uZSbddywXK2lj3K+GYfxOKVz
         5REkI3HD8ng+Gqx5+MvQeAC6vsEs8GmaSMhSLODhLSdSqqtnbrocbHT5UfjoeTi2NuFJ
         +nWgoWwVh3fEqMdK88AVmkY5d7b0qWqbyVAqoh3qYLT9IsY8MMHw1ZJFRTFglnremQ0N
         9lXlXOKOMgMYFAO6NIxw4dSLWQnBRETyvLhvg9pYuNRCXQnFtFpKZlo72jYE/Cw2LOmt
         ACbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751461; x=1798356261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=lmyhCE0AxxF0/YAOVraUs9PCSwwLd4AWjNQEWrCW9tmMm1iBPL2x49LDQ+MkHVRalC
         B085AMvIimU9SIb4/TUVbE0nC1hXpVfrBTzDzgVhZFyInFUqZ5Okb9YhOo98ST/tH2yS
         Xa7JwFvZSc/qzEIg8ZNHO5fsv2zI8fr2X1dOrxN6ePjrmeRNUCADV/mWeuxS9X2furZd
         Xgr/4Od2JeTjt7wBYM/pB/8qct15feDD/4ARArIhBprAIwCPbgqjiz71aAQal6VruICS
         VF6at8W6WuzpXZL+encjCNs2yRxH55AQEIwoSReaiizBJP/Jy3b5yqGGIFtWZ4p42Ter
         MQWA==
X-Forwarded-Encrypted: i=1; AL+hErHmaXisY6g0L9nRPb4WA9ANQtnyoVYo3RwcznftWJexL/EQpM36gWGXtKFwfd5qA6Z9F4gmRquGDkf55C4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwqDBhE1Agovq/JalJvH7CxJW7TRlY9SH/t89J1U8fFmvABsD6
	OLBWJ2B08x4/B6gT9DG8/37yVJHs2S0jB6CDUkSFwzJCkaO3iFwVipNwDOIDd6poqDFRXw+3Z6B
	louRzkA5dNSYcGGpBxG68RKO7FAhVL0Zh61F7jYWF3iFxjlRZTtEB
X-Gm-Gg: AZFdTZdsRsC9leaXMQ+y8R3cVqnlHRAPHhUhxOan6mN38teMOZqXOjf1NlaH1psc2gV
	RWuG6voHOJetX2HWS/xwGZ1K4Ekz833i7dETDMhAucJpbF3nzNg1lpJaDn1/tn4IqcSJMpcVK5H
	0LRq4MGgqQMZyP3dxG8osP2/KHN9JJjX9NddnRWiWUF4+CvAB3LKV9ZfPwU+ozq9g0/Kqtfd/rr
	nYZXysEKBc3MIuh3lI8z0OsO41tFCYe6UT22abrh1kjsvqHJDF6iC05Lk4C//5JDSzlnklLY8me
	XvZxXrmDHNqvhYpzIbopcQsVie2mgc36LYo7AcfdnIQvDEwYNG3iWK5LgqBGP8DG6urhT+LYeaZ
	0zm8mmCljbsDZcMVMQ6SYRFbsFzhWYoxFk1BDSNl2Je/+XQDn1sOKRqpCR0g=
X-Received: by 2002:a05:690c:a0c9:b0:8b4:d6ad:55f9 with SMTP id
 00721157ae682-8b8e33cfa79mr10176587b3.16.1797751461021; Sat, 19 Dec 2026
 23:24:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044643.3921444-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044643.3921444-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:09 +0800
X-Gm-Features: Aa3M54o0m4AsLU5c1N0lVFU5a7mTvtuJfvoHl1ceBhXdaaW2n-258E4ONTUr-f8
Message-ID: <CAAwbnpf2MxEnPivj1ab+vuuZc+ofuik+cmtqob3dKWn=dCDD_g@mail.gmail.com>
Subject: Re: [PATCH] tpm: flush space only for resource-managed commands
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, noodles@meta.com, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:46=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> A failed command sent through /dev/tpm0 has no resource-managed space.
> Flushing the chip work space in that case can invalidate sessions left
> there by a previous /dev/tpmrm0 command.
>
> Only flush the work space for a command that used a resource-managed
> space.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/char/tpm/tpm-dev-common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev=
-common.c
> index ee91f45..5c12a11 100644
> --- a/drivers/char/tpm/tpm-dev-common.c
> +++ b/drivers/char/tpm/tpm-dev-common.c
> @@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, =
struct tpm_space *space,
>
>         if (!ret)
>                 ret =3D tpm2_commit_space(chip, space, buf, &len);
> -       else
> +       else if (space)
>                 tpm2_flush_space(chip);
>
>  out_rc:
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
