Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266540;
	b=O9KhS+5EkVNn8fDzPIkQBU+FxkYkyfGTvPcgg4iprgT+bY/lQUqg7Vdwz7XxB3fh0Phq
	 fMHQ3OBCCxnRL9cFTBlRH8RCJcnH9yV3X0tM5GcCrKMHc/9VGLHxSgGiFQY5nS92IetYJ
	 EdxVS+iy+tK28uF/YMDWxsuowDIvBQj5s+ARzIOPcRPHJeepSTYLhJR9iGwvRiRc8WEDp
	 Tg3L4FJARBhDeH/NKcSZrLRnavfaSyr+3XKvV7aTaH4Okd6OLMGcuHX1V1Bm90Y5yncl0
	 ofPRrF9e5zzuNuEjTk0OEBG9Nyuid3DHx6YksNVAZ5jqmQehN0B+26j28CfdQTMH3Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84kBAaAYfcshEqXR9PS/fGH1Mf3FvIeG60jfIqGvQT0=;
	b=pzOSZF8vhlg4KDfXm6XvDK3mIUNzAaPdPFJ7pxYpmMShrTzBybvHDfZsqF4A9QZhkeZX
	 00k8+k60tOQGNGDt8MDgs2TIpeawptz1bh0QnZ8KDktJKhI8fTwmkFfg3C4RFdPjMEVTA
	 6cQAULbBQ5AxLAl2T1XEhQNWY0nu58qEuSXArk4up5wnWlrwP07eJgSrs5anv4gOIvWxN
	 EI3Ye8olce3gnKBtTFRuljGNWksTO9mlTgpGnXYdILHDgQAXTG57GEti/KXkwTneLiV1R
	 f4VhJegiW7D+vLs3GjmsGRi7idw8OgBknDd2zEhk9Cx8CKXp0anZdW1ZA+oFd0ZUsBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoFE5eM4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD18160A2636
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD18160A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoFE5eM4
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso4155847e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266538; cv=none;
        d=google.com; s=arc-20260327;
        b=aC83Bn7cgS/PGyOyleugV1ACC04CL67nNvvWp/sSksWJ0QwR9wdSxdkdt2XjA5qNOM
         ROV2U9QERXXq83x0EEsNZEA/fI7aaEgCbQ8ydAilDTyRojtT418owf3W30ws1fyFzhak
         j8xbIw03qDxoKJxVbJfvWEVzIIVmgrsEZn0YguqZxCppGU0beKM/9/sSmTzcX1QtKnJ6
         ru7wXxVir+SnZYi7NTgYMRTvu6yW8Quj7JZ8sQXjpI+u6GjIDiWt43lQMdAYiP3nOcSB
         vxabbxrSc37EK1wep8S7YoCL/6iNiAh7Ao1f/TKoHeYqcBH7Q+oCvihgQ4kZzLbML9BA
         utSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=84kBAaAYfcshEqXR9PS/fGH1Mf3FvIeG60jfIqGvQT0=;
        fh=7sRjsPFaqnG+exo/9GnXq6qh+MyXXGQIxt2UNIApXy0=;
        b=MDBHcz7R/ymOTxPfLJ7IR6NB2koHg4HAMuK+1Oy9BTfFw1DmyijjJ9/sjm/JxoEO0l
         KPLBux6BlfqyE5bcVx5SkKPj3CyMOjVSXunS5ixpnx3HGKMDM8FB2nFgKn5mg3pwfDO+
         AvdWl0Ey7gYh/F8mKsgjnmA+0G8rUCV5z4dVIvWUCEnGKjQxO67jE8ZTAI5HpcunjYcV
         NGVwnpFR73KqmCQFZcywMoxuaIeSwZyUpm3nzzVY5vQs9jl3bQjHRajBClhnlw3smre0
         okzYQmZq9BFyC2aKsoa3JvEeYVng5p4jtyIa2CuUTlqtkEydnTqN0+x/euVQ9NTUWvzJ
         ZsEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266538; x=1797871338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84kBAaAYfcshEqXR9PS/fGH1Mf3FvIeG60jfIqGvQT0=;
        b=WoFE5eM4u8AMQ2bqWt9yqaokqPC5PhwensoPxhMO0+3cdyvslW7BGTjwpDNJhwWD9E
         UEKDmEMzRiuhrj7lEtUf8gRbpuwApqhNi9GI5AooqFJMdgljN3D/bJYdwoI5ueiz5WQi
         SGaRSDWej3T3qlDM/DklfaiBid8wBkUpuFqbfujSMgOkK2nH0dI3Nl+grKTZHN1au+Rg
         pI1WExwZPbIer0dTyW8NUFRNE1w6jQkqO3kw8HO4k+c5EfywaZ/8ILyFfdYnHw414V48
         Pbzs6oJjHk1XjEj2b87abYJcZyAAPPR+08Aylnlsy3fX1YJXHc4rBzZeE1bt54dyH3+s
         avGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266538; x=1797871338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84kBAaAYfcshEqXR9PS/fGH1Mf3FvIeG60jfIqGvQT0=;
        b=swsZL2okJ9U8VLxgCizfGxvadcLcZvOskvUuLAgmMYKQ46VbVibr/3er16GKM2xXSs
         sg1A85jN97FtLD68F3zzTSkNwS/jcACwDzvNxeMyOkHKg5LUrLF4YM+83o+ufx+ak0Xj
         WWOCTuK7FDpSyKRhv8ZRy0ZG774ZXaCiq1kDksiNcneo//xFyqrb3Sqqw1dAXuZ2LyF4
         aDiBP0QHjkVZ3M5+fX6525PMhW+gkscIDYC+HQmGM/a6Ma7w1nYL8X/8fWZpN0lhs9dY
         2SsubP5Iv9ELm6urtJs9r87Q4lUSHGJQFBWjanxx9hD4WzZxVrmW7BRXpEwCp+IsflN6
         3H0Q==
X-Forwarded-Encrypted: i=1; AL+hErHWPqcbw8VfmitJ7MjkvULlXZGj8G0AtUa29+qg4zzqawK7k92uep2PMZu/LWt/4ShheRxkmreBxPp1cJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUpbOVynw6q4gPO6evpi2VRxaRnrHRu+3jcFcFSoFtqCoNlRVD
	ubA7n3VSgOZi2IM0qfkFsa7rXPAKjClZILpAqcCOvtM0QsB2/FyW9xJ/fAntAy1yNl1vzUTL+LJ
	st7aaE8GKrQLxUdLLmrfoQKxW0/NzsAg=
X-Gm-Gg: AZFdTZdsZge37hGCNKKwTFhxemiUKXR7oIcsf31n4xQ/bXPNvNLzQ/YwlsQK8yUuOqz
	CD9COlIlwPICoJuMvKnST1G6OOYE1oKqkE+B8ThQm/VEQbRC7RkjrRDXUqqEHc7TlZiw7r4SVfm
	aopyYEbM/XWDCJl21LGKu0M5zdqSyC2JRzOB2k6BqyPTgl1HTJ8yCpFsdFyaIKNQ6gLLdI8dOjw
	cPe1l5P+iMOnzs9pYhLxescgMfezG6oIir8UrAFjhHc0MxRNNk/qe+Pt2Wf/vAiw+6j3KZXLkTc
	+2WZqNs857vwAUyvRcJ7EBmDxCsGogYehVzJJc6lbtqPYTIElO1+d3sAmxhbEmVQSgPiiH9lW22
	5VfN1VdvqxBHkDSBcOo1vTV7u2/hiPJQQjBvVQRR1jagmp/KCwImp4dcRsjZUJQFBstoflEqNPC
	a/FImx4V6Hx/3fI+PkoKhqKQ9pRZPuh+A4j4Qi5L/49oBb0/Ga8C2DRA==
X-Received: by 2002:a05:6512:a83:b0:5c1:a403:618 with SMTP id
 2adb3069b0e04-5c51894f53bmr1605073e87.37.1797266537511; Mon, 14 Dec 2026
 08:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com> <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com>
In-Reply-To: <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Tue, 15 Dec 2026 01:42:01 +0900
X-Gm-Features: Aa3M54oOmWWK1xMmVdO4chcDNsVCFNdIRrrdYoyzwRJn9HbfCG7HXKFBvxuWmQs
Message-ID: <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ansuelsmth@gmail.com, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=8814=E6=97=A5(=E6=9C=88) 21:04 Paolo Abeni <pabeni@re=
dhat.com>:
>
> On 12/13/26 07:15, Tomasz Figa wrote:
> > 2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashiko=
@kernel.org>:
> >>
> >> Thank you for your contribution! Sashiko AI review found 2 potential
> >> issue(s) to consider.
> >>
> >> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >>
> >> If you believe none of the issues are legitimate, please reply to each
> >> issue of Medium severity or higher and explain why the AI is wrong.
> >> If any of them are legitimate and you plan to respin, please let patch=
work
> >> know by including "pw-bot: cr" as a separate line at the end of your r=
eply
> >> (one such reply per series is enough).
> >>
> >> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> >> - [Low] The patch fixes a long-standing, user-visible bug, but the com=
mit
> >>    message has no Fixes: tag and no stable Cc.
> >>
> >> --
> >>
> >> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
> >>
> >> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> >> BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
> >> mask. It also moves the fixed offset of 2 out of the argument expressi=
on
> >> to address a checkpatch warning.
> >>
> >>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.=
h
> >>> index 9563388930325..c33871f63cb28 100644
> >>> --- a/drivers/net/dsa/qca/qca8k.h
> >>> +++ b/drivers/net/dsa/qca/qca8k.h
> >>> @@ -174,7 +174,7 @@
> >>>
> >>>   /* EEE control registers */
> >>>   #define QCA8K_REG_EEE_CTRL                           0x100
> >>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i + =
1) * 2)
> >>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2 +=
 (_i) * 2)
> >>
> >> [Severity: Low]
> >> Should this patch have a Fixes: tag and go to net?
> >>
> >> The old definition has not changed since the driver was first added:
> >>
> >> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family=
")
> >>
> >> qca8k_set_mac_eee() uses the macro value directly as a mask:
> >>
> >>          u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
> >>          ...
> >>          if (eee->eee_enabled)
> >>                  reg |=3D lpi_en;
> >>          else
> >>                  reg &=3D ~lpi_en;
> >>
> >> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. Non=
e
> >> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> >> --set-eee has never set the real per-port LPI bits on any kernel that =
has
> >> this driver.
> >>
> >> Without a Fixes: tag, stable trees may not pick up the fix.
> >
> > Fair enough, happy to resend with a Fixes: tag if needed.
>
> Since this was broken from day-1, the patch basically enables a feature a=
nd
> is IMHO net-next material. Tag not needed.

That works for me too.

>
> >>
> >> [Severity: Medium]
> >> What happens with this macro for port 0 and port 6?
> >>
> >> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_C=
TRL
> >> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes port=
s
> >> with no internal PHY.
> >>
> >> The vendor layout appears to define per-PHY-port LPI bits only for por=
ts
> >> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
> >> BIT(14) as LPI enables.
> >>
> >> These ports can reach this path. qca8k_switch_ops sets:
> >>
> >>          .support_eee            =3D dsa_supports_eee,
> >>          .set_mac_eee            =3D qca8k_set_mac_eee,
> >>
> >> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
> >> does not implement mac_enable_tx_lpi, so the only thing
> >> dsa_user_set_eee() checks before calling set_mac_eee is whether the po=
rt
> >> has a phydev:
> >>
> >> net/dsa/user.c:dsa_user_set_eee() {
> >>          ...
> >>          if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
> >>                  /* Port's PHY and MAC both need to be EEE capable */
> >>                  if (!dev->phydev)
> >>                          return -ENODEV;
> >>                  ...
> >>                  ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
> >>          ...
> >> }
> >>
> >> Take a user port on port 6 (or port 0) that has an external SGMII/RGMI=
I
> >
> > Given that those are CPU ports, is that even possible?
> >
> > In any case, I think that should be a separate patch adding a bound
> > check to qca8k_set_mac_eee(), if really necessary.
> I agree that should be a separate patch.

If I'm reading the code correctly, port 0 is always a CPU port, but
port 6 could indeed be paired with an external PHY. Do you want me to
send a follow-up patch to address that? I wouldn't be able to test it
because both are CPU ports on my device.

Given that the QCA8K_REG_EEE_CTRL register seems to actually configure
the internal PHY behavior, I suppose the right implementation would be
to:
 - implement .support_eee() to return dsa_port_is_user()
 - change .set_mac_eee() to bail out without an error for ports 0 and >=3D =
6.

Although it would be good if someone more familiar with this switch
than I could comment.

Best,
Tomasz
