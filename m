Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613756;
	b=1IcBann5beIcLQpS5BhgtN5H/r2CYg8uHqkHVY+Bm64KbTuNZibt0U6zKu9GkYmvIPhS
	 d5zhu6tZVkcNcr+aZCvmFCBtu8ax+fvWAzXhvpqRt/EY2F6D9sH/ZhwIkaqLKSagmtGWJ
	 0zGkMfHs/iVRCpfc1Kumcij1nPzRfju6vUcHhorhdTOyIM3rLVLCwBP3lnG7vEzOn2a+Z
	 WG+8Ve83QqenQWQpo4ia4Ok/DqCipQRHmFbQfd1EXchs407OClOcLmfDWLhB3Dcqff+VA
	 ifETRDtR8jZ0hrTNQWaWjJ7hpW8MJG70uEgww0U855vYSdH9rSFxjaU3Yl7bO7JDUzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
	b=uIE/T1ICx2A5f67SDEfUtNTOOTZeiaWssp2D9btoKEG4eyGpNj+VmJ7eHlsFKzl8bbXn
	 hbMbxn6eDcLsUpj+gZPDkfkpJGfNpSpYLpKAb/CrC8KNFsJa5cIcVND11ET+1t/XhVZP9
	 8eR5TRFzj0/ihr+DNgiAmoiNpIVHwW+6+UCPO6PCipQ82SFL4lw8CaOPITy+ietpIK7da
	 Ncw1wc2vQiK0wEDsOA8Jpb3c04b+NoQzSmXSqGlX2D98YwnvhmMtxLUofjOvMste8idQN
	 UsUpguf/lAAEAoHT7sdL6Yljt2Rf4ryOi1PF/sOe2CH4aukox1Ryr7pMAUA597Fbjng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E62oXrrC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CD0606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CD0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E62oXrrC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04bea9a93so17249235ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:09:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613755; cv=none;
        d=google.com; s=arc-20260327;
        b=SuHbl5oGuIBxXbC+N533bH9BNrPtGmmBy/0lMovhKXbRLX9sDVKS6ruf0NFxZ3tCGO
         4M1H9tRMW2u4vpdltAILqbXfNqS4RSxtzxkHcrVPC86A1/O13bOWWuI2Aci8IUoRFKuW
         XYWuCilNuCDgkYrwF95xicXGdMHwPDMqvw+EBNKvv9icO3lb1tAP5cJi4SDOPItAIbLs
         sRQoYtsnBZq/DusDJy2sjm2GpEd909SpE0I3i6zOIayzhZZ9/5/ZZAhRpnvK90KEKI+F
         tycX0cHQJIuLmeSspJOWxXM3EfVURwSTF2arO4xyxbmEZ7K1/ZavEYSWTbZ8ctXuNxR/
         jk/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        fh=PVdlfsiDupRW3Upmm0O4ivKOu1cUtivbkdKGiNtVa/8=;
        b=hluVsbrI1zx+E/BJa8tuXoeoadB/pPSl6uVGm2Zb/3d0u5XRAdWgj/d+pMdgc01sYr
         qmpZgZ4dF2n3frIEYWZak9+x5XGYWhsW/gpp8oMRWhnhZDYwxQIY51moIegvIfC9t5O7
         pYp0+6uaoO/dfBHZmiBwKLj0SdmI/3EBRDtnRR9++YFy5bUo4G3PZyl+8JV6utc2LGGi
         y3kOeqDMkgo4Zj2iTuWpGmMWkiFhXONGDq0rCuBNpusFLUbaSpMYnBrruHEDg9UZ97uL
         hse6fXPs0bQ6yx7BKJAxsQ/SKOkUVnHAx5pkdBjkcdglEBaFDxXX/2USmPF3yT3ZV6+L
         75tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613755; x=1798218555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=E62oXrrC7bINQh6+Cx8feLxZe7MsNUR/Cgns793UGu/q97VKdsz9seWU1tq9IRp57/
         gNsPdR3QR/UdyWsvyWoC2rNTmjhIxW0HkulYNqdxqVyWWqE4q7Ia5gUz4u9LLRCKljIz
         XjzXrWrZYaTE/d/CoXRqAo4INdB1RKk2y5buod7fTBrlYCMqgyp0SRVTSBc8jHnQGABI
         B8cPh7CYa1IZ166eovF0vdsHDb299Wrk/ypH+AoxMMjUC3ewwhQd3c9IHcthwnILIta/
         NEACzVzYljNKMQMY8eoRvbBmfgp7szTOibK8S2ovnnSHEQprvZ0jyQx8Qqh4hC59mZ5C
         hKKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613755; x=1798218555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=Dx6Yj5TEMPKCefU2rBSdUKU0enEvQ8aHCXvcJvEqJcx1CoGkWZqAUEi+kej/FPnndm
         bGXnbgOmBglhtPF11s5NTEziLJ+fxSQxT/EILuFT6psG7BSLDJAsSQDHs9Nf9S5sGf+q
         oLG691upWXbmFlgsdaWw0eosDPfPdqCFDgJRW6zbJaPGCZ+RzJrE/Pu3x5QvXtXJzK1s
         qHUFVLs378T+Mup/X78aAy1PggayidljQiCNy3eHPO+6nW5AkkWq2r9+iVB9AFZpH9zr
         rEARkx+jSjB4rE7iMje3A4FaNCwDeAgxObXjkBrG/HMymAa4WzgAeNEnjgxGzLTUKyj/
         5BEg==
X-Forwarded-Encrypted: i=1; AL+hErHTxKW+X//ArNcaMckVIYM6kGNWDCQlpDKoPm3WJgDseGSB2vG00QQpcGetJNW2SY3ZWPif+XHHnPKxCxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEug9Fgc7iW+VXRKfGpPdmOdMOpXx/esz/my8GRgwqwyxsk4xLi
	gRaM3JcgU54nAW9LPpAFHkhz2M1O0dWROboZgM2loJ3z1PugmgRTy5fcp3ejcxnGSBLZvjMlcYa
	LL3zEHDOIDZvYTQl6Pq8JCsgxpPnI7KY=
X-Gm-Gg: AZFdTZdVve84bmal/ILip3gTaTf8JbFUIO1FyTX2w9RwokNiSwMLwCx1KUO0GlWpONT
	PyF6JawvQ/XCnFCAsM8e+beoW/buXqEb6WwtTzU7opvlUiDknP9XMacwwShZ8+3LGdnrsvY5vuY
	o1UWDvnuMVfnvnTA1HJ0QmGMep3+zCoN07LIlexJbuzu73yf+U3Ybl3Ri+nMep07kwsrNOpRmqK
	fOsVyEZiCWCOUL7YtRtR1RipL4TEdtRvbNoPJduEv98xjJ999DU2bENTDEgpf7oXiFvOKrcgyOq
	J4RLwmyh8JwwmvLyYVjv0tMpadyDWd30b4BCykf4DzrQN2PXJFrrjFcmlGNrWKtJEWFU/INQekX
	gDJ7iDoRK7WtXCeQSiHjq8SbBa3Fao9WhkrKdDAgClNHd5nrJIQHAHjlhwzehgEsRq/uAROi8L0
	zFzsnDfD5giJdjtKqavVexCoPSlCgUMs8b53dxzl1nRBrFGeiWyJrAOFammOEnFEsR7zzOcGQ=
X-Received: by 2002:a17:903:2a8e:b0:2f0:45a7:5d10 with SMTP id
 d9443c01a7336-2f548897a44mr54228685ad.8.1797613755399; Fri, 18 Dec 2026
 09:09:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218100350.1485761-1-stefano.r@variscite.com> <ayVVE-caCJdOhiLk@SMW015318>
In-Reply-To: <ayVVE-caCJdOhiLk@SMW015318>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Fri, 18 Dec 2026 18:08:58 +0100
X-Gm-Features: Aa3M54oNpRpOsTz5wFpQxjir3dWqkHBzpm6AZDG-LBfhBmEY9q2JnEa6F9Y8ZdM
Message-ID: <CAK+owogFSL_JbW=-YuEfF+XWbALa8EV+XbUOfOyRL-595cQwZA@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset
 GPIO polarity
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	natasha.k@variscite.com, Stefano Radaelli <stefano.r@variscite.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

>
> Is it critical for v7.5?
>
> Frank
>

Hi Frank,

Yes, please. This fixes a regression introduced in v7.4 by
commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing").

Without this fix, the TPM is held in reset and fails to probe,
making it completely unusable on the DART-MX95 with the Sonata
carrier board.

Thanks,
Stefano
