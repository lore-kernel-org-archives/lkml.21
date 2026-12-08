Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796770715;
	b=LKm8E5NgcOdnkQ4CsNeUSU4nrGzLe7fUuFI/2ApcJ5LMrLOio91BOw8uIwIQzJbV11Dd
	 YQxhyOWZZkkKjsAkBUXU6s5OsvzgVQcDvDBaYlz4VB7tB1VoTElERpjPLI5dUeN/78hvN
	 rmjSoc6CDkb3CMMpkJWtnYtP8EpRGwL0Rn1ugXZEX1ioFWQc7n3sZaRGB4uL17stGVtCI
	 xHalHOGz9A4xsNTmvcy/4UdGHbya7iP1HbKccvNbYsd7WsGwfv8DuxwGL3+TH9kjjNXUs
	 uphZXSQHzNcYjNglbMhDMF+IBz3sTooHRsc+DgnQKO2LqKHd7jyXkWGSq00DlxNtGDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
	b=O1FO/6kYFR3EjDze9JLuT8QsxiipCnIjmX/Y3oEJeriMuhSVktya5VGCStd7VrWMSNuS
	 plp9/GLUmd1M/vL9IUM4IwUCRT5CWHInqYzAkjTqaMBjAEGGT2op+8X408VnIp6Ro92bO
	 lMku2CiSUq9cqLpkEbhDVZTV3r2NxVgh08cdGEIUMP15F18esHwid12+f6atLw5NfOFT/
	 Vx72m8HZWBf3SuJ1O2KXYEa3uV6N2B5owap/uypNQnhIoBVpvKTPDPVvYT7rS7Pxx45sz
	 dtYpKBusOtYCY8gEJs3+Dli3kkzxHqlUSaaBoOvlHk+JAfe66+5GnlyH/PacyQ9nkrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTL56mX8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E6D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTL56mX8
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso80760241.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:58:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796770714; cv=none;
        d=google.com; s=arc-20260327;
        b=VoJTaYfjYDU7mUgBd7sZ+1YppqC7feHMQ7wSUrWThfIkTZfNqkf3tcxxHVRKjcjJDG
         uorYnVlBStfBAtGSaWvjLFMacfjkO0+AdUj6P2aAyQqDoOC/91JGg51ctbjyXdOVn20j
         WY63GPMnyhQgtq4zGGFMrvwb+bsy7M1A9gsBa/1Y1FYnocPgP+/hy/fCUZFwNRaA+zhQ
         NjDZcGr2UNRLCX1BZoD+Hnx1UkFEJrFvezoN4uEtKGcAlqXO5U90AxvYNqV7EFb6jtK2
         3MHE/tXvofUbLdGAf0k8ocdojCIC4WBZuGGoj91Fgd9EfvX6fllssyvWRkG37J0UIgAW
         i0jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        fh=wNUYdjJgeGFHFzkqhPp2HRAhO3Y4Ihd4Kpb7sKsxFbk=;
        b=nDzrnY9xepQsOgTC7mDLbQvmZXyyStKrwSYDdS6HLGLH6CL0Pp73kq8EHOP6Q6o03T
         CSmJwhZLWZVqy4XZF6BU+/OmbNtb/lKZZBqvcYzHrHVKtVaI/+CX2Z8PeiX2WKxEQan9
         jPHf3RmUuilwUbcFz6ReIociLq3wn3K8rckEbQ+YBnnky+lnBeD3b35sQvOT7It+667n
         mhr9M+3k2Nn9WB9alWjOLRH0TwqMUpJ7/OUXfvKsf7S7q864SfOmDcn520Gf2h5SNjpi
         AFFkI88himXnC+ZX4su/W6hzU82thw3nJ2VNOijAIns3NBp50xTi3KSzJlL/YwWMrWhx
         SGUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796770714; x=1797375514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=OTL56mX8Wuep7pJkNcV+S3AYaYCt77x+VjrByXGV2kcZ8pmkSHyn1goktb2/BdzzVh
         UzFQ4dRDYYtiD4+ecHB4eEAh/48DDTxA+u+dwhXFpRg8Ih6Nh7+M2XKK+LnVmPJ8ZUO1
         cxzxSFLeZKZNxVnNycAXy6XGmN1tYYUPQUhuNPSSJ9nRJWZfmTVioF8EKrBPRujJK1q1
         H2NgpnYyhLF2b+xwwA7wGVxA4hfmFsmDl2xX+C5wH4zLRgXtANchKM49c/QEulj40KAY
         igiiZB0u/7CVYCWhD+xHOmdx/0VAxQHapV6XWCo/gVDcXyfACNXCK5Ek/VDTPpQdmlC6
         NzWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770714; x=1797375514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=Jc6G2ihWH1OenA7niRRc5UjStMyTHpqx2ao/lfbUTPkB5f7XjRs/iqnYkMtlN3QDtJ
         M4UrbewSgGUtpBspBuwocEiBQvamkAXEIvF8gq2Js50eA9myJ6PlUclMeV6McaOBJwqG
         5oCiFeLxuTgASX80D4zuKZ/u6JdNiHKSmSEw5iiwgMNHNh5uXiIM27a7oLIobEZmLtNH
         J6B3yvUk4E3q8z+z/5onbUkYBjoMZxRMkIIpqkMv5xXVgo6xT6v69kkS14edQoSbzAE+
         OCjxylAD+Lb6K25jsA76iG92aWfr/l60UaqHxkAWqJFqGy/CIkV3HyVXNM2sWoqpjDkD
         OPSw==
X-Forwarded-Encrypted: i=1; AL+hErG5hw4/v2NMy/k6OQaifhkKVB2EDJzTFatxUJYBCa0IVh037W8rFfzBL5LWRIapViuMOseeg9yq9voglqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfz14SVyvDO/FSWuXtiQKrY4e0xZ/bvkpbNLLSq4X5Gn8U7D6j
	gLqicvOhIprAkjJrlLsr/NtPvcyzKfuP2S4+c34u1B2wFXgD2aRJ+BsNWTQniHjltRlJE9Cg+yN
	OrV0PFhr+9RuvcRJJErIIWjcy25w0Ulc=
X-Gm-Gg: AZFdTZfFfHavq6BCHKDXnyggOrVVGAWHaZJRtRwpCxp8Cb/KOW3Pm+UVC2EA4D5rW4D
	lhpFh7fLfh8OOPwucFGk8qeVUBXR5GfaFAnO59S1yrg0suVUo3GEO2+SOF9xQEnrCmAv8jw8dMW
	d1i+wx5YcpTYMmxDVv9kNcT0aAm369NB1LM01A9nmz+jW/NfFcJoiK05Qwz7UZsPQ5dmlqk6cdi
	CEuBSxVcoR0Hhtysa8vk69Gq23Wn0jAJGgEVpVDqBjXKXUXwwFo23Hl87A3kxmMu9MnQsvz5zYF
	GKaTqF9HJKyE3q/GxoLXUjeZ9qHdUktbj818RiEH21to0aqETG0CfUivx7Y0WVPKSez2KoQ/ITi
	v/eiylAWDQH6xR969WIKxUY7kiCD2D8GvGng9PRveInltyzoXSKzeVZ4zgX5I+znHUEoqadPHFI
	6xvJ/coUaXXhrtOMx6McDWmjLXoKK4bcD9k08fQaiWNP4A32gupKDG+XXDdh+wPO+z6WHgNdao0
	A8txPgro3RMFwVKSaqSqbOw+t4jbxA=
X-Received: by 2002:a05:6122:390f:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5f05312e251mr328675e0c.3.1796770714071; Tue, 08 Dec 2026
 14:58:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
 <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com> <87o6av5rzi.fsf@bootlin.com>
In-Reply-To: <87o6av5rzi.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 15:58:22 -0700
X-Gm-Features: Aa3M54rDuvjPfCZQPaLUb_icoRXk_bXD8Hsa_a6gJajgG9UOr3Nvlh63obgbSpo
Message-ID: <CADvTj4rzDvaBb9kSosZ+yYSM73sx2zLS96PpVABQBQ+9tz7uCw@mail.gmail.com>
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	=?UTF-8?B?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:26=E2=80=AFPM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 06/12/2026 at 02:58:50 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > A MEMREAD can return the same spare bytes twice if a chunk reads past
> > its last data page
>
> I don't think so. I'm sorry, I'm not gonna bother reading the rest. If
> that happens, then the fix should be to prevent it.

It happens on SPI-NAND. mtdchar_read_ioctl() limits the data and the
spare bytes of each chunk separately, each to erasesize bytes.
spinand_mtd_regular_page_read() walks the pages with
nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done. When a chunk's spare bytes cover more pages
than its data, it therefore reads spare areas past its last data page.
mtdchar then advances req.start by ops.retlen, the data bytes alone, so
the next chunk reads those spare areas again. Raw NAND is not affected
by this part, because nand_do_read_ops() stops at the last data page.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), take an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all
256 KiB of its spare bytes. The first call reads the data of pages
0-63 and the spare areas of pages 0-2047. The second starts at page 64
and reads the spare areas of pages 64-2111. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095,
and the ioctl succeeds with both lengths reported in full.

A spare-only MEMREAD of more than erasesize bytes repeats pages on raw
NAND as well: ops.retlen stays 0, so req.start never moves and every
chunk reads the same pages again.

Preventing it means stopping the spare bytes of each intermediate chunk
at its last data page, as adjust_oob_length() already does for
MEMWRITE, and moving req.start past the pages a spare-only chunk has
read. v1 [0] made the first change alone, in three lines.

[0] https://lore.kernel.org/r/20261106-submit-mtdchar-page-chunking-v1-v1-2=
-2973a03531bc@gmail.com/

>
> Miqu=C3=A8l
