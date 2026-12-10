Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895899;
	b=WYbeawFO/4jBd59FXok9JMDa4YnOFci2BDjPiftKe7DZBclJ010BPz0fVE58Rt7mjub3
	 VZIg/CWnsGK91AItMVnkjywZ86AJMH3Teqf6LMNCgF8LtBgD4MKE2NU7nUyXSsedjmqu+
	 ws5QtofmA8G+PXEVpfMml9o5cQp64U7lWM5Pp7+U+3szEcgtwboqKxAQTiUkGTjyaXu95
	 QRkPAQa0C2UYPVJb6fpNhXBrK9V0mfP2yS+wAEmxo1jBomLk2MYedNLPJOBRJsG9zEL2Z
	 +NOnCc2PHLiNe8Q2eqr4orqQ6M6K3dlEfUFOmbMsvkuUR6EWrN2IcpERH2mMlJCwTRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
	b=tY9QiYHcJ5hYEk2lIvpBEBJTnn0Hen4nTLNQIoYvX3f1LwJaD/dV9OOM1pVOXUw9Xjmu
	 7/GQGz6qydnqB9UaGTEEh2RuX3sY+tNxHQuroIRdU+Po1hNzWfDtJ+03Mhu8r7ogofCCt
	 6N/F7mwC8juTRNEIrAVziKG0m5RafhBM4dVt3Ne3vF8kEf+mWwQYJnsZ8TT1u+/uwYnKk
	 M9mbBpL68xvb21xfxvZNyj1KNAhh7X04VPvfL2onA0TQUg6/x6livdiPn/65z/2gZ7zlz
	 v9ML7ROnnAM8f8e1AiRmehSnw2OSPLI0nB2LhHPU/HL5buPbiwgLKkOhEu8OMgfftyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tYU/Q62k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21E0606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21E0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYU/Q62k
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso287279e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895898; cv=none;
        d=google.com; s=arc-20260327;
        b=pm2bFcUVGLbspQUflEqCM73mKfALSurQM18J/4lby+qJ0iBuTyTDLlG4qVX4CtjbkU
         GnLVvd2KneVK49Us+S3laVYPGoqVBhq8K6BZg92HoC81oJECEX3X/7UfPk4j+v3QkRr6
         bJwHtqmq9rH+ApNbxZTHJ/kuEoG6+MEqgt2IB+FCzyA6hYvh597m2S9KGoYP+q4TsrAi
         SNXeudQB8uDDT2rCwvtmT+OYNWuM/YXtL7kQdB9jVX8lyXm74AvyIyhiPN7UB6cA4snI
         YnmfCf6DRfX4KrqxDNo3/455NQcLncp2OPMvLvgLrMzsyYJPEkV/mJO8cRvH2JZ1UXc7
         dQKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        fh=rYOR708PktttIj+8reBWnFPosopqBoofdCuqGdk4eiY=;
        b=KAWD37OR4lN3mnbI9vospqhclLjhVbm7jCcdrXKs052N2mUU/u8ox2apthAht5KZ/o
         i/1/wyPMyf37Nv9by3YDPDg9OuBIr0QwcZcLFJhMl77JLzqnYieFVi+AJa6XBdoqhS3t
         eH0NNuEUkPsCMFdbbCnjjrbXKyO5O/BpwzV2v5zsMSqAkGBsebHbeKHv4BmQE3VBD8hV
         OzxiqE1DX14tfjOZKprHdIIw1b9k5Fesex6uIzCji8XDETaJoqMIkB/4LyJt/dyA9U6N
         HB4XGrvlZRQWYfOnmkDakT8KP8l+C4/hPRzj8ZQQ1SHV0gOmWCwuwN1u/Zr4xwVJv7rg
         LlKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895898; x=1797500698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=tYU/Q62kvwfkmZmUgBy35DmycBm1ZVaNvEjM6W0BN9LTflE0XCRULu72XSZPNesen6
         ShbNM+LEF9NV6jvREEdnCKo7u+9xkavhMaCHx2U2gdWmogHTfBlaUOpeu1X4jz8a0TqR
         0gv5yoAefY9rRrbbniVeatOoDv+Un5vd1CFeTHElck8Cbil0O9sgxFG+YbBmh220yjXp
         rjwVvfL+fow4i4IIR56HrKpJJqykx+KJvBp/zWT3uGrkxhZYohadx2Cq7UacZn7EpDlM
         VrbfRYlQAHnWMaj5cUgFNgvf+J/uER29okVwrMLFLKaS5makLanorC2qR8825swyVTM8
         Fjxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895898; x=1797500698;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=SY5T6oI7I1sqZgmPbhoZwfBY6YP3yCS4GoSE30RljnJwHHFZzw8k3kpPpEa1MWRymY
         EoO6iUNpb40/vuo+8zilRrewjhIqymh5/r6sqiJc2rFNrCKHG+lCiEVX72f1rOJKipj/
         Y3JOqoa2vrtIPKW4DGqN56OF5j9RNAMfmv+CiJuy9FHdauOKl60mvMRyesJulV8G10Mw
         bowbw1uXVqbqDU5LOGKuWlvZ131SSZJ8vMu12XZSbqHZvtxc+pdtRCig97NOef8r6wDc
         JuanbHyXxBX7DcFe4SOeJTmweVT8XYEvGvmAXv2YOJG/wGKwld4ASWyA0r+DTowVNIuG
         Z3RA==
X-Forwarded-Encrypted: i=1; AL+hErGSTQCy94Z7iRGLwZV7MMQa4SyhfgfIVw3c6OqM9rrCMX3Qz6U9rWC66ZC4BDK2Uad6jKmF5S6/VcGR3Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Jv6evg3rGCyRkvnB82nEoVaOkXqerlXwr2pLxjGdgNy7yQ/L
	EI1RfNNkUzB4ljBBe/AWBi1MAYbwJPZJU6L1bL274j2h1hZTwCEkNgkyUH9a286M+DgCzbJYuPH
	v/tNgZOaxv/9J8ns0FC8VH3rPrVPTqYY=
X-Gm-Gg: AZFdTZeZIlaaX+q2cWtkux/vUnkthwM7ztYyABvC/dlcKAnKuCyTMuNgxT2BhK3KyiW
	IT86bzq2FiBX1BEu7knfhgLHnYYQ4dgg4ShtMzYb3YbbQsDFRErhqR/+T8/gxbwjlnZkYpzVBHi
	EWH3wVadD/C5xTDGlINavGYuQ+W6XZlZJmM1f+YPqJmgogP236TxGcREXkhwZ5XzX/B5RcHf/Zo
	JyfGyQpozVC4RecnopmqluHKh0vQbWUaJlrUgp5E9mtBTFXuWrDmvl/ymBcZ2I8d45xhpwd7Ik+
	h46F6R0yaPzFoSjXutiP4mWJ9CrhqDvO7QohsbnF8eO6H61heWc6RAAB9fxBrsHAHfccEXsyJtN
	jHXqaYcrXqlkas0dwd3AFgiBZtk7QplYpjTAtBtW6jFAAwwBxOB++UImY1axf1qr5PgH6NKlel4
	croxUkTYSdleLVS3SNAp4mp3zxVJsfCwbHJT//4P+NpIvMQkIT72gixb7LBBnzR9ewGcShm1jc8
	6cL/3wR/lxVOa0NI9FtXGJCr4Zum83WHCMr8j53Ja4zxftfWucZ
X-Received: by 2002:a05:6122:46aa:b0:5f0:46f8:57eb with SMTP id
 71dfb90a1353d-5f053018eacmr2951847e0c.0.1796895897797; Thu, 10 Dec 2026
 01:44:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com> <875wx24tc9.fsf@bootlin.com>
In-Reply-To: <875wx24tc9.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:44:47 -0700
X-Gm-Features: Aa3M54pGxRsCvTXtNkhrMJAzLQRNtI5YgELuEqD-kpyZ0V2BHUBvAkqTuYNi8pg
Message-ID: <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > A spare-only read that ends partway through its last page can copy more
> > bytes than requested. Separately, OneNAND uses low bits of the main
> > data address to select spare bytes, so a read or write can start at the
> > wrong position within the spare area.
> >
> > Limit the last read to the bytes still requested. Take the spare
> > offset from the OOB request and have the bad-block marker writer pass
> > its offset there as well.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >
> > ---
> > James Hilliard (2):
> >       mtd: onenand: limit the last spare-area read to the remaining byt=
es
> >       mtd: onenand: take the spare-area column from the OOB request
> >
> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++--------------=
--------
> >  1 file changed, 40 insertions(+), 90 deletions(-)
> > ---
> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git =
mtd/next
> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
>
> Prerequisites are not relevant. The onenand patch set should be
> independent. Please base all your series on nand/next or mtd/next, not
> on your other series. Otherwise when I apply them it creates an absolute
> mess and a lot of conflicts. Order and pace the submissions if needed.

I based these two OneNAND patches directly on 4e5457fcbc14, which was
the tip of mtd/next when I posted them. Neither patch depends on the
mtdchar series or any other series.

I rechecked both patches from lore. They apply cleanly, in order, to
nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
other patches needed first.

>
> Thanks,
> Miqu=C3=A8l
