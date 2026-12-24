Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798093388;
	b=oxdtYa0dVOetC3G29qhNbZWP41fsDwYv44mvaIZqUkkjI0NkDt/hEGKq99MkEKeld8+/
	 5CC5aibtGbnUwnCfLsUv3iYBSvsbaLSGPTbAXvrdBllRk4DMBJG5SpukRm5gJhob1jAiJ
	 XpiiSIVkck6r6cUlOIYQUxr2yPKN+zUAy9m0OSSvvOmpiilEvjzNO6FTmOuGv6D//RLKU
	 VJrNVKn0xoBbQvdBlW7bnCD+mTnlO2sSQeXRvLe0X18q1VvqRxsKyq7dPmeCXL/Q3FSkj
	 28qDOXMd7qvuYnincnSIXdv9c4b9V6NBQPSswRsSBtpNN1ECvSHx9Dpgh+RUr5CH8Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
	b=zzB0goBuYaY9UIKsV8PRhgN8v19aHPQobiXXypCQuLRqWw4Ww6OHi//RnRiVGi/bZPuY
	 HYhcLa2E5B4oeB+B+8MjaziAZj/uPYCqHfNXXQCkTq3JsouI7AHdciLDhRnTBNhKuDGVI
	 WAyVyNGjHRP2/ZMiEMxfKsyOD+L2kOMoM0PtAkinlnzPTL6S2DyI2yh2s/pp943gpP+qb
	 nSmsI7W8RbWWiRQrmMIhIS407a+7LRolnweQtOHcDOrn1o1xZQSiOjttKkofMPDvSRWdd
	 lzdATDxhcukKwkTW94aqk0jTaKwZ+NaRa5/P0iOac+llAe4XHRoc68H1R6eNOx2DzXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYht+zHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65287606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65287606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYht+zHo
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3319623a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:23:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798093387; cv=none;
        d=google.com; s=arc-20260327;
        b=fe+fkIMJrZKIEfZfDW9e3FNlsAlNN4tpE1Lnl2DNHEG1pCcO1CetkoRt/HCx4pr0yd
         Y/MC8jEuuZ7YO+F1vJV9t/gaowKIxjz2STwjpNPH6Xr1po/Jic8T4ffUk8xf0B4STcwL
         CTGpk3vsv6p9bnRx8BIZAnZ4zAa80wkp7KQCmv2zhPzUnD5J5gvJs8bZQnEfHqtPKUuA
         uneMVhcUZqR94f2KDpsSLkJ6A4sHk55V0naY9af2IPgEL4q+iTcRzEVMRyVyCT5BfcGc
         2v1O2tK3wKWbcI5Idu4xwq+0m2adtaALSaIrz440/8FekyUuGWa8+bhPfDKEmwNQ6f+y
         A+0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        fh=5dXKOmpxovT3M1Fit0HiEmkSCl7edWksrHoEL3zf3vs=;
        b=Zli/ah/taViGkZwxE4fbgE5+pfwuhOOQjP3+4hSOXygMCHxgW8IHHXM/j7X/7fCkb3
         x8ES1RdMS0zJeT4B5F+kzTW0vbR4ZVinhfp5061qkiomhyZ1fI5n5eOuOC3/ONkyhdmm
         y2oCgtzmjgJ+dwdo97pLIC+vGaJx2fLEsiOeU1SMJoqVv6JYIBpsNKG8EJbO9QFkkFGc
         DE6XYM/BaPeXAEX4BSl5hZHMfPFft+lxoahmsKCKDYHzMvA8Oxx/tVWJJNwpCYbixK5n
         xDN4m2UBu6zIAlwWc5YmgNb/egEZIwtBPoXdTgAuQOC5nV3iFH5T8F57OKwJ3qsAxsCT
         tKJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093387; x=1798698187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=lYht+zHoQElEl/3LnkllGelCfanwc5+EbBRh0lHdwJeonF5nfIfqo0FHXp/vGSAoUs
         NqSKh1sJYQGle/Xahjqyzin7V8NfBt8G+N7xHKt6fPclb3mQ69Fu/y9Jz2B776v93hey
         SClRh1uHhctxszyPJT0ldTgppNftrvpCdJkVNDgZCO/SSfXr2FV9kGWknM1GoSYu71KI
         9ZyS8wIE9bfKv5iOt0vJA7ElhYwAOxti/bOFAeSo/WEBh5uC7OrCz3ucel8vYWIAJldU
         TpAu+Jy/WIF+VbaMDZ270CSWpciJuqKi/pb9p4RPG5+zhTdI+qy23XnSHTgUrKEKF6Mf
         M6LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093387; x=1798698187;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=Ijiy+6zYGKRR5Z5hTIh2kedbyrGsxDThcosbsVKuEW8LGQobWedIzi1MDEOWyXuINS
         TJ95oVIyl+JU1Ot8zJi2pIWmxuckQsDXwl+XA5YkG2fBGEb9pDdyVubEsrcSC68FUWY3
         HrbyId3pGDro+5Hd937CoH/6N3RLmjYLyV8+IcT31KkLpxLnRbV324FizzDkxYdQigZv
         2sfzAxxbuFErXxIKmAJ5wUdJiSGPowTI8wc/pmLeuErKnBtynnEAt8jDAr+kkm7FvRGH
         253W1i4VXf4OtApbsvxd297tEPrd2+KXVGwriXR2zxwFXiHvWXjxLSCFzNxHb4+SIff5
         cHFg==
X-Forwarded-Encrypted: i=1; AL+hErG8tTTb5DaZ6aAWn7giHxcIrgDyW5r3aXNLF72B6WVJnoFJ0eTMIZf7059xtTZUG71i5vjOzePuzkmlpN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpJvth+7BXcFofpA2Yury4UTTZPxRV9bfAzTY3bmD3OE9eWLKR
	BKtBPVapUFqPcM47dUewgkU88BupXou1B92xiwi8IyuRsK0KM8RAO7K45vxO4vTEZMCYbCH+DFP
	nYRLI4J79vMeCtEJoT/YZk/+LWNL2Yp0=
X-Gm-Gg: AZFdTZeDQf8G7QRT4Ef+D6tiR+YeRQa7qyZuAY241MmGy0KxuWORhYRb065sSs9iMUx
	OvBEgbzIQDRVa1NJJ2CMdaED6yFwO4Ogqvvz6XFBf9YSl9ePY5bvTh8Gln8zXi5VExoJ8Vshvz4
	QDdRbZ+GCJHKiIWiGonNCFytY5z5Qbs9DFiFC1K27roJFkvsykKI34uBP6+yQ44FuBFudgr0D76
	J0Omtm/vnKVmY/dH8kRKDUCpaF4+HuFO2hgR23r7nHCZWdIlGlQ9SJSppR3zgfch1JBN0F2QMNN
	asvDB9kkJGM5eouCJwY1hAHUTINLLtKaIFEGg5YG4fUL2oWdjUT+ua5VfBMnVeyaWRdOMkAfGWI
	NekuVYZ4KZDsKSA9H+mWIXXNaoQq2GAFUojeMDdRtpwezpvz0xhHTsUpFeFOgxmEVylN7Kho4d8
	edcTiYl45bXLmcijA=
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6d2fce4bbfamr4632684a12.1.1798093386483; Wed, 23 Dec 2026
 22:23:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
 <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <179807665242.3287.1563798380342894016@kernel.org>
In-Reply-To: <179807665242.3287.1563798380342894016@kernel.org>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 13:22:54 +0700
X-Gm-Features: Aa3M54rp0UAen9nSKoM66sAd-bum8u0hEMXTidhcBzUVG3m1qfDWQ39_ocDVasI
Message-ID: <CAOzJNUQKhFYx-za6ajororvyRUxrF9Q+yUPWb=WB4M18vodOGg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: validate the device-stats reply
 before parsing it
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the feedback. Here is the missing information regarding
this patch series:

1. Discovery: The issues were found via manual code inspection of the
virtio-net hardware stats parsing logic in drivers/net/virtio_net.c.

2. Reproduction: Yes, both issues have been verified and triggered
locally using a standalone userspace reproducer extracted from
__virtnet_get_hw_stats() / virtnet_fill_stats() compiled with
AddressSanitizer (-fsanitize=3Daddress).

Specifically, malformed device replies trigger:
- Case 1 (hdr->size =3D=3D 0): An infinite loop in the parsing loop (`for
(p =3D reply; p - reply < res_size; p +=3D hdr->size)`) because `p` never
advances.
- Case 2 (out-of-range vq_index): Out-of-bounds heap write in
`virtnet_fill_stats()` when calculating the offset for `data[]`.

Relevant ASan trace from the reproducer (e.g., vq_index =3D 0x0005 with
curr_queue_pairs =3D 2):

=3D=3D2077=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x=
5160000002d8
WRITE of size 8 at 0x5160000002d8 thread T0
    #0 in virtnet_fill_stats (poc-virtio-net-stats.c:279)
    #1 in __virtnet_get_hw_stats (poc-virtio-net-stats.c:298)

0x5160000002d8 is located 32 bytes after 568-byte region
[0x516000000080,0x5160000002b8)
SUMMARY: AddressSanitizer: heap-buffer-overflow in virtnet_fill_stats

I will make sure to include these details in the commit messages if a
v2 is needed.

Best regards,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 08:44
<netdev-bot+sinfo@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
