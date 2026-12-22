Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950726;
	b=G1mbMJXkrn/Flp+uSKWEGV6Q3iXDz8KRharOeJAWJZMvl+9ws/7LSdJPxw/AdV98qrw0
	 Ek7H9sVWHnNri02+8OAs/dKtIw/Nlspkhy/7/+1OyLS1uqIiQl/8nsgIln7V6OPqsHhKU
	 aJvypUP7jr/lBSRvagujm4BJ3AlMC2BhVmK3UPb2YS4t4bZsbizVMgJQPWLQ3w9U2JwPv
	 Z2UBR4jvrLUNdzzleKiFQhy38rkM/IcL/m0FTnqI3sPnN8nLnaRPfYBcebDmZ9mG1y9y8
	 9KNEkyxXDR0oe7kbMz7M2FSxPTzbxsvNCXA5hQoMgUh6dGq8d7EN+Z5obEE75cjJ99Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
	b=ZuyAQ9dVrw+cH27eRgNuWZPATS9MlrdAP/auH3ElHdg6IrcJKcvWnbBM0gZQKK+a4nYB
	 UDI4H6VV1b/CCHM5jveoWz1fiVZWpIZeWfCLy7vlG7FAsIDUf38ROeEdFMwkYSyl7rm+x
	 UxjAFWcFmcGSt67CRvkzuI95MCVndFDI2JHdvwOMum0xcuNMRlKWoJmlv27wk1CdJpLZv
	 n5JXyy48nI4l7UhTUfXiINGFBw3yMQVsdrqYMYVixomezJAj14gLbfvUAvpd2huJkDazN
	 28hFWrhWPKGyRYSH8MkZykEc2iDJcovzuY+15CJU9EIR2IQvvQXtOcn0ZUyUBf+RreQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287C4606A693
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287C4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b921092397so957187b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950725; cv=none;
        d=google.com; s=arc-20260327;
        b=T2ZlOGXHx9EzKf/NZN1qBIb1bl2VIs/d5aFgq6ZQqVwTG4lJgRErp/TYJ1uBlOLIwA
         OPm+jgKnCH1fPX+Lpif5JYWHPAdkSa9YYac+EIKlcnamPw9lYiSVFQLCaDrRX8iAA1M7
         WTpAR2jka5jiefJfTjUA9AwpWJSAkJXQStYA3XnfJzLR/9uHY7CXLTPxU2tjMKFa5YfM
         /bD0e5t+Ob/sfuyrrNCV+R4F57+vyI6B8gEPuzUDPE7Q+lMdPOXNMZyS+itUcUnp2tUb
         BlGXxRSvIWknHhEG+I7CMs01wNXE7PgdEPn2AJ0Su/stHhnF7IswBgktUmWdwBH10oJU
         za/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        fh=xigt9v9rjJRNcT6dN8nY2G/0EvHop9EkMuiMSWAxWio=;
        b=FDjujgulfKIUoGgOal4q5dBDxb1Bm1TskgWisQHs0UHFo43WrBXfUUHBDHYdATCePJ
         at0cem66iqx5IIL4H35X9L9v69TzSTmhRKXTgKJqCpLKK6NPAQ51ZLGTbh5JFbyhZUpW
         HXY/iMU5/QV9S7+TOoocUKe+SljnKJcMYSXC9qGKs0YSYPkI2/wA8Vv25sJ+Dz21sDNH
         jQFvccBnSASzhusu01hmN+NSePFpjzbELeQyN6ZpO3E76yvDTXKcUswseC07/XeMVCs8
         NeHfU95aFHFnwds94yKLXgfFfPprNgZk9Vkhw+tq4EwS2QDFT4I+2fRZbrsDayegKZpk
         J+Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950725; x=1798555525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=suPl98RzEKVkvWk1kvQYuXWqZdY0R1vdREVVRHdEZrUlVLjMi2Mc2KeGORS6QBbhqg
         wR1+8qtkMdvyIA2aHFApox0Gzb4tee9icMtIk0Em/ZOr6jJhof+TjEqy3dgbj069+zy1
         YcxeqkwV30crDqF/gbV4jVjH7XMMAp5Xsgyf7v3KxBkgzQHdsBf8EG5maBNZiitx2drV
         /pSRbzPTEwgjLIwF2deSeCUDkLfYuEVage3NUtvuHYTmjd4KbqdlAh7RPcNzzyNnOLlE
         3dCElTkGO2nwdtZNZVgjAbkJBSCm1XJA8XamyUZdIMp61viHnsErsMW9g93FF+RTivrD
         hbJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950725; x=1798555525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=z5YnCMG+7PVJCMBzrrAplmhPpDk9SMsDYTXrVjaNzLmtqhmlwI08NrOPLafdHsOYBY
         cdX1imYB1WnyBbGvPgtJdTVngfjOuhZTesNJY2R0JmzkrXLFqXT4j+vNwFocqE9gMYV0
         8y5Yl0Z8nLhE7eJG9GVGkUXY3+BA4955N5ELqfuit8sK3P8MbL4E5H08LGv9Tf7veW9Y
         7Y8G2kMWd9X7+vtm9+ye+4urLyuXiKn6+ksAQ8LuWINliyxkIch1LFFjamtopWwYGjv5
         bATQl/ojTPVfxWlUtT/W5tIF2mlfwVKaVHkf1QN63yrXqP3erfavjVt2a7C6uhVhKdev
         Xc5g==
X-Forwarded-Encrypted: i=1; AL+hErG2vIfTPz7z/WiY5pyGMoNYPlq7YS7b853I+R/OTUHnCJ1wom/XAWoAh+Bi+0Uyj+svwItq/054VCN0yTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+GkZtdoUVljueDLXyO7nHNKQrTz7+VzMp8RM5klfb8m6TklY4
	unY2IbWwURknto0WriUsZjXiECZDzWgSdWfuwllNrYlLHS+89viBMqlWU+Lp9H+25C0AVmlTx/e
	IhJz+i9rx8wIj1IDf94aQtt2jmzMg92E=
X-Gm-Gg: AZFdTZfl0PM17w7bnTDy+PIMo2xIaw154SJZ29n00tPkhMh0YZjh5Yj4igZHu+RCNIm
	ttLb45vX1nBzDrHnlcfJwaN0BFvDiyaDBFlzlYuXv6fuauNYhYjaXG7LAxQZ8EdDyOC3qROQqeO
	t5+xvUir3jPvYJEk5fiEzVGcu9RBIZUVEu7+/U1TptcF7NU00knDq7uxK2Lcj5WYhgfb8j+EN1I
	xccy6KGGItN1W7xcQjyouPf4sLilSQ1702G4/l/AtZpjVmkewfxquqEcdFTdwJPdgqrvHcgyMZT
	iT45ZtdgndVljNMkNPEEcZ9kKYt4F8ZrbnLalzg2F0x6F4ITOsio22nDBNjplPfHpjxNTA+RkJh
	4Ch13FOdC35Yc5iSp+UO+9l4e0FetNKmEHU4bYn0QcW3x9bHYEBIas/21nAc=
X-Received: by 2002:a05:690c:3481:b0:8b9:228f:15d9 with SMTP id
 00721157ae682-8b9228f1829mr1990277b3.13.1797950724905; Tue, 22 Dec 2026
 06:45:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179792726131.28453.10068065467947831204.b4-review@b4>
In-Reply-To: <179792726131.28453.10068065467947831204.b4-review@b4>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 22:45:13 +0800
X-Gm-Features: Aa3M54qJ5yvoALA16kXVSbKlO3keV7amwfMu23qjof6aQXrRtEtccZCnB56SYpw
Message-ID: <CAAwbnpfhoL-grZtE+zy1CDPj2J7sduSutBhPC5kJwzqK+X3QbA@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: Gilad Ben Yakov <giladben@amazon.com>
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:14=E2=80=AFPM Gilad Ben Yakov <giladben@amazon.co=
m> wrote:
>
> > The device control register has only four bits for a reset reason, but
> > RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports =
a
> > normal reset to the device instead of an error.
> >
> > Map reasons that do not fit the device field to the existing generic
> > reset reason. This retains a distinct driver-side reason while avoiding
> > an incorrect normal reset report, without inventing a device protocol
> > value.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descripto=
rs consistency")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/et=
hernet/amazon/ena/ena_com.c
> > index 9b14cddf4432..9f644f29fe66 100644
> > --- a/drivers/net/ethernet/amazon/ena/ena_com.c
> > +++ b/drivers/net/ethernet/amazon/ena/ena_com.c
> > @@ -2381,6 +2381,11 @@ int ena_com_dev_reset(struct ena_com_dev *ena_de=
v,
> >               return -EINVAL;
> >       }
> >
> > +     /* The device reset reason field is only four bits wide. */
> > +     if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
> > +                         ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
> > +             reset_reason =3D ENA_REGS_RESET_GENERIC;
> > +
> >       /* start reset */
> >       reset_val =3D ENA_REGS_DEV_CTL_DEV_RESET_MASK;
> >       reset_val |=3D (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHI=
FT) &
>
> Hi Haocheng, Yihe,
>
> Thanks for the report and the patch.
>
> Agreed, this is a real issue. Reason 16 is shifted out of the mask, so
> the device receives 0 (normal reset).
>
> The device does have a way to carry reasons above 15: an extended reason
> field, advertised through a device capability. We already handle this in
> our out-of-tree driver. The driver splits the reason into two parts and
> writes the upper part to the extended field when the device advertises
> the capability. Only when the device does not advertise it does the
> driver fall back to ENA_REGS_RESET_GENERIC. The change is in our public
> amzn-drivers repository:
>
>   https://github.com/amzn/amzn-drivers/commit/7975b2ed3235b243d6d012c3ee4=
9ce28f1a18381
>
> With this patch, reason 16 is always reported as GENERIC, so the device
> never learns the real reason, even on devices that could carry it.
>
> Thank you for catching this and for sending a patch. We would prefer to
> fix it with the complete encoding instead of the GENERIC fallback, so
> that the device receives the real reason when it supports it. We are
> preparing that change for upstream and will send it soon
>
> Gilad
>
> --
> Gilad Ben Yakov <giladben@amazon.com>

That makes sense. Using the extended reason field when supported is
definitely a better
solution than falling back to GENERIC, as it preserves the actual reset rea=
son.

We'll leave this to your upcoming upstream change.

Thanks for the clarification and for working on the complete fix.

Best,
Haocheng, Yihe
