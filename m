Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904304;
	b=Wb2tzOjGVTsfMSn1ZSdgWS7oxleFTGX+h81gALj8xxGm6QpmCP9aZuZSa6oOEIcIWzT6
	 +rW22gLNNbxHmQhiI9HzEftIjikk22IRsKsB/kClrvpDseTLqWeT4oJJZyASOWf0UW9mg
	 BS+1NPEs1oCzT7vXXcmw3p/Z+RzW0hWXJ1Is9sficZZqqEciBmNx8xn7iKoLbGhxNloQH
	 pxREN4KHU2CZLM5fIjViXxhP7Jq56wK2uiOkuee/K1O6SY0axYJ5RhA1PjXiVgGIkXU9G
	 X2KAdfuF3U2UOgGPfSJZma6QcjnmO38cr9CNyDWIpDY1cJsdb/NRH7rrJSNxCJMmYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
	b=yif+AMyADM1OHa/xht/ASxOf1rIItgDPObGnWo0zKi/GJNhhzgQPoLlBaOiCrFqQzdUd
	 kG/h7jbwEvomWAGGLc0vof0GxSlGhYkMxC7vyVyEEFKnwsMQyAZIxSs1jZ2+9Sixv7EBo
	 or3asc+j5etW42FHJSI5ZYRyENCc2R89MgFS1LmBtCRl2x4lsyIJao3VYDqAkj5Ft3IXz
	 LT3UNJVP+ESHtZmFIiWOg4lcLBBRSMoHbBP/E0aeHbp2OpuNRxNg5e8baJtW+GlrST9YH
	 VjMpw3/feJDeFAB/meTKz8Xnsfy898zKCG78nB5HI2WZoCy4R5XlIXqECr0tIFvR6Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHdtFCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C2B606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHdtFCk
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38751528506so367204eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904303; cv=none;
        d=google.com; s=arc-20260327;
        b=O41MGTqEaws8br3uHc4WVjnhmtUDqUz0bESpvygMvATOJA+CPpozwki4XP2AEjYnE9
         RDBaTWOxYki7Ly231GdF6Z8w3+Fe+yLrJeHvrJZcXjuuRtgdmCvvhHpDSJ2nUs1PnZtc
         KxFa2Bx577UdR3/py7nDS9MVO5QwnCCrEFwalTp/EJMHhSCP9M8TlAe9R5KE9lOBC0LH
         nGwdM8xnkVElP4fbxksVJ7n3lYyYyPYBpa2zdxJJsMLu5jDJ/VnoM4QuHvKxfoyC41iU
         Pwxq647aeubghosehX2b0p2tysXnAf0WCSaUB7pj/srg98jl9l6OEdLtvpR/uOTFiXVT
         l4Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        fh=gEnZNaRYC0jCzuPJXvePU+eSyG8pwmc4yKk3PbzjIrs=;
        b=ZtUFPi+ElHdWTks1VgH47OHRjA1h+u9wUgkEavW36ntF1JIl11cl3MeqP2n1wG8ztF
         9lLMT6pcWFO6aehqJQSarNHpy9gFChib7loHPd3+kKgg7OfzTDjBg+NKkSDZKpQt6YzJ
         1oyWw5+GV6b3yFlSeabfTBU6mvJg/cPkID0W0jkT06GKLT9ndC7Q/CMnTwM6OxkoJyGb
         fB6mcqUf3LUGmlPC85zJJDClaOx7CenGBlm6d8g0XZyZ8HzAOZjXLpwbZXfN2U8XHrmW
         breqM1CORQFxAzwquxpY61tDXaPXeVueHYExhNkXGI8Emwmfe4zM1AHilG7Lru9sCrUR
         mi/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904303; x=1797509103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        b=eFHdtFCkwgvGJGcPot4A+ez66nXIIvht5p6TI3zNqjRFGFIAuqO3+9f6WMtQRfTFKD
         8/V9Fw7fLp3fe/NGOIHsjFSbjjyijZ/BQcSXtV6o/xdp6WO+S8lT2jz+2hD0f0I1tuYf
         jrhCWIrx5D6Pu0rgRr/dFxT3l9pC9AQj3BXi5xduQotctSwddWYJNWFnVKVvAFh5aYin
         aChOyRLc/9+lFCmVtzEeNA6pauAOHHub/qM9mwiC0jpZZBdQDZk6/Zp/D2NEx5x4w0SP
         NaIvzxeWiou0bMJlva74PMGco7hXdx2C8sY5tGs9KuHw/xJmu8Eow1vyxwmqI08zToT4
         5qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904303; x=1797509103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        b=QRpPNh9kbki6LZNZE+pYl+pq0KvGe7YDixcw+4Qa4uFmhbQ6Zgid7jP+3N5ybCQEp+
         8dcvNXTl+a1hTBnA0b5jz/J4fJW0Ejqxbf3qcy7LMWqEvpw0WpUZNZGJ8fS9byswhM29
         qcErJsct08H0xWT4dTqn+fu5F6RItHft9TrEn9yrG7BAsp8ddSOwarG1tzoyktYSdC3r
         j/oezv4KmxUsuIgAEiolttSdmuGQ8OyhPYI2IkPK9ZT8NY8E+76NCi5LW+rEqkQSU+UD
         s9ZTkr4J5VtqdCa6k+NwjL0/vrIgKv+Sj7KVUEHlcLAodaJVc5zo5WvkFXpiAjPlQpJX
         v0ow==
X-Forwarded-Encrypted: i=1; AL+hErEQ/Y1DHLf3NJJkeeAwv6c40/b4kPFHOF12g8UuTgQrVoWAeduEc7ZZuWGnuTM8zLs8fyAw97z2EGea5Bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuUwBSl5PQPy1JLvX3BU2BAv3c772uUPHtwXoQP+lRxDGbbEzd
	uJV46e9vPdjQSuPR0NP7v75oCJ1Slc/za370tiCnfLjWoUi2mcEy2iMBY2DU03mCF4ijeeyC218
	B6j1v9Vzro3+t/wAVXYtJ+RquxkLhHuA=
X-Gm-Gg: AZFdTZcnpjgitE5vWpVveQbdhea6tLW0dV5eaqQYyqr8evnX9JiqHLpseSPRt01A/hj
	uC0olBbJjUnESPS88t2K6lQ7MfQS6eKchTRWLx8ooSHx6L2VTymULlECVfhxMi0Z/kk3NHLPZEK
	5Q2HzAdeLG8Ghf30Ok5W8SyvxT3CyAlURfk82QmeldsBluiv3NrMKNiRd7yZH5ENLp/LxiNj1U4
	4EULVcmXE3Lmd9NUdizEcB0RBQWkNyM9RLZ0ldqJOvmwI1OYTEayxxL/Y7QVFaJZrMQWYUAZWSU
	l5L03Op4wjdi4lfhOpxFcBqGVrQ4LMtkfcS3x8Z1qFYapY871/lIB51hCchmMHX4ku8OdoIrcJE
	bXWKlHiZeEIkldtCx+pV7cyN8/WFh2Bi1+m559IVjF/CbisehsXktcOwn/KE2+senxww3K3sOMS
	us1KMPqXy/aTJbqcbrjlla3CA=
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id
 5a478bee46e88-389c33c166fmr6318144eec.0.1796904303358; Thu, 10 Dec 2026
 04:05:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
 <MA9PR03MB6724385A7275912DAC333B1EB4934B2@MA9PR03MB672438.eurprd03.prod.outlook.com>
 <874iculnw7.fsf@bootlin.com>
In-Reply-To: <874iculnw7.fsf@bootlin.com>
From: "Naresh G. Solanki" <naresh.solanki.2011@gmail.com>
Date: Thu, 10 Dec 2026 17:34:50 +0530
X-Gm-Features: Aa3M54qtvc1s6NdNBw2tuaYIBSbo9gEJ-h4jpXSvuQk7db5Y4iAanb5VcxI1fw4
Message-ID: <CAB-+3=DkEqJHZ2LPMJ78f9xwdC690rT_UjzC2-UC5o1E_ZmUCw@mail.gmail.com>
Subject: Re: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro.Kuwano@infineon.com, pratyush@kernel.org, mwalle@kernel.org, 
	richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Takahiro, Miquel,

Thanks for the reviews.

On Thu, Dec 3, 2026 at 2:52=E2=80=AFPM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> On 03/12/2026 at 06:40:40 GMT, <Takahiro.Kuwano@infineon.com> wrote:
>
> > Hi,
> >
> >> The s25fl064k entry also matches the Winbond W25Q64, which has the sam=
e
> >> ID. Both protect blocks with the BP0-2 and TB bits of the status
> >> register. Commit 3b1fba74306b ("mtd: spi-nor: winbond: W25Q64JV-Q/N:
> >> Fill locking information") set SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB on
> >> the winbond w25q64 entry, but that entry is never used for this ID, as
> >> the spansion table is searched first. Set both flags on the s25fl064k
> >> entry too.
> >
> > Why don't we remove the redundant entry?
> > We need to keep "s25fl064k" name as it is in spi_nor_dev_ids[].
> >
> >>
> >> Without SPI_NOR_HAS_LOCK the block protection is never cleared, so on =
a
> >> W25Q64 that ships fully protected, erases and writes silently fail.
> >>
> >> Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
>
> Yes, that is true and I documented it in my previous series. I actually
> commented out the Spansion part for the tests I conducted otherwise that
> entry was indeed picked-up instead. I found no time to cover this
> problem yet.
I'll do that in v2: remove the s25fl064k entry from spansion_nor_parts[]
so that ef4017 matches the winbond w25q64 entry, and keep "s25fl064k" in
spi_nor_dev_ids[]. DTs that use the name without "jedec,spi-nor", like
ls1021a-twr.dts, keep probing: spi_nor_match_name() then finds no
entry, and spi_nor_get_flash_info() falls back to the JEDEC ID, which
picks w25q64.
>
> >> @@ -1065,6 +1065,7 @@ static const struct flash_info spansion_nor_part=
s[] =3D {
> >>                 .id =3D SNOR_ID(0xef, 0x40, 0x17),
> >>                 .name =3D "s25fl064k",
> >>                 .size =3D SZ_8M,
> >> +               .flags =3D SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
> >
> > Do we also need to add HAS_CMP and QUAD_PP?
>
> I don't think the Spansion entry supports CMP. For Quad PP, it does not
> matter much since the extra gain is small.
According to the S25FL064K data sheet [1], it has both:

- Figure 6.2: Status Register-2 is SUS, CMP, LB3, LB2, LB1, (R), QE,
  SRP1 (S15-S8), so CMP is S14, bit 6 of SR2. Section 6.1.6 describes
  it, and Tables 6.2 and 6.3 give the protected areas for CMP=3D0 and
  CMP=3D1.
- Figure 6.1: Status Register-1 has BP0-2 in S2-S4, TB in S5 and SEC
  in S6.
- Section 7.18: Quad Page Program (32h).
- Tables 7.1 and 7.2: manufacturer ID EFh, JEDEC ID 4017h.

This is the layout the w25q64 entry describes, so its flags
(SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP)
are correct for the S25FL064K too, and dropping the spansion entry
should be safe for it as well. Takahiro, please correct me if a later
revision of the data sheet differs.

On Quad PP, section 7.18 agrees with Miquel: at higher clock rates the
page program time dominates, so 32h gains little.

One visible change: the spi-nor sysfs files will report the part as
winbond/w25q64 instead of spansion/s25fl064k. I'll mention that in the
v2 commit message.

[1] Spansion S25FL064K data sheet, publication number S25FL064K_00,
    revision 03, July 13, 2011. I couldn't find it on infineon.com; a
    copy is linked from https://dtsheet.com/model/3255399

Thanks,
Naresh
>
> Thanks,
> Miqu=C3=A8l



--=20
Best regards,
Naresh G. Solanki
