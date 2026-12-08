Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759827;
	b=KvYDhffQTw6c/1wlXymBYbxvFU3nw9yeMn2N2pRmA1WoK/HB6olDppgHngxldFI9/Hdf
	 v5XSqRfFSXEFPDlN05NMK9scL0fj7VgzOV2LJ58947BeYboYtiksLq5BF/nOAXBWGCSsG
	 jzjEN6wL1iEK/ImWz01Hl8zGNUxDoLF1FowuA1IzR2ULfdqL1lbRNKwel4qApOEwDeoz5
	 r0CW4F+iL5ddLWo/W2LRAEbd16QY27QU2YoxqKAdJNVt6RTmo8rIfzA6NnNHeS0poR3dv
	 tZ5XMbcyt4BmGDkbDoqRYohwrg4Nz3/s4BKZ2TL36Cn+J2MD4tKJuY5iQgPdeSzvPtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
	b=VxU/ovYj2q8CHdn3ku9oewcVYO4ueg4ryAaT/T9cnk6gOBG9ofXSigkoWCfUUxdqH/A8
	 Lu73j6rYpt8KwbC3Tl1yXcqov0uJIwMUgJHX2HkXw7OedIpGN4CUj35Qc3fe64IeExOS+
	 gd0E1e8RD7q9WuD4Sxb7qn1rnN33w20dAWWbH1NAhUp+JdZS4kQ66ssvMbW8T2VOyySOU
	 KBIKnrIN3GAMiVgMeoE6W0e9Q+Fc0K2/K4HVAAKnhGnKUu2bivVuie5tdPtshy0eIPQkd
	 Zv85O02u2nT3qKPEoS0WCcgvUTbcXhy7f1KBJWHtKUUTIH76qFfmIXhiceYBbC/wMNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PgN/c68X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC02B606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC02B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgN/c68X
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db35e7953so254898d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759826; cv=none;
        d=google.com; s=arc-20260327;
        b=O419J6waSH+REjyoYlOLanjcAxvktD+CHzWIAUkgtVSVwszMCMRxa9HX3ttFX1DJnK
         QrCfv06TJcIa+psYSkrYYrldJZmI+QUvT3TfMuL6FCSMlBhLKnJ6VFUpCZ2sSP24aYTb
         isdVDNS9Tp8hb3tQgpwtTRMY4IrNgM4zgUx+9octca5X3M8QaoCBLxbZEID3lJYN06SW
         YP/bM+lwwMY+5pf6kWB8EAYLpEyXEN4+C23ktUL+NVOzQekT/U05dt5nGFDHmcxBcvWJ
         E/+P6ibkBnH8fz2uIZmrQ/EMuQD7n17iCNiXKwPYNzT3LZJWuzNeijgi2GJnT39BMQDt
         Hrng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        fh=g4Ok/ef70xlUgXSEAkW9/1P+vVoT8T3cSDcD20BX2CM=;
        b=IXBAJqi5OWUn1p1iMXlcuzAC7gCGwmL90WTzRr2bYXALXXHi0pNQZPSKK/UfY8bWd3
         VX4R4vMAwCiuKaD//cGYSQ1bzlFRqnAtOeKlKzz+juVizb1UxmS45xZTQ0419FqE/V8m
         cgKc5OH3+BQkSl+AlW6wzWqrtXb3V8mlM9z3b5At2FJgIUDZMns7Eoix9jBtODfDY79h
         pSmNkSXjuYieLQJ6Qk+CMcWIDl0uxPx8use+BnkFBWZPJ2/TUtRbMkJIo5s4tdCJUo9v
         WDEKX2rotVKgO4GQ0rkAYBo23UcFNIlYv2iKDQx8whj/LlsZZiqEysDfruSy90bMF/kZ
         dIlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759826; x=1797364626; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=PgN/c68XCfrhsfKLUp78CLw3nPIePNUuGNdu3PzmoBkGa4XluMbCxige2u7zumhYWr
         zBUDWTBWlyhR+TYN8zQe6afC0DtZaQxHRDnqKC+er6VLb7evK1mZmcAMpa+WfOuN0gQe
         gUUMfc/Di9slLpmf+x++KwLcQQjmK2YUZEo+mGDe2g25jbHTQnEh339tFcrJ6tn5RWKa
         M3TbS4E2y4iWSIC8eghQKymisfHifbD2+zdbMA2nM3eO67nnDzDCEDUinH0zsDEZBn5B
         b9cXQHeHAU06+AaHy+8Rmt+KyQSQDZrLlGeS1m0f8Tv/lJxsfzbHzteNNZ2DvfoQ4/5T
         eJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759826; x=1797364626;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=D0g6xVcuNepsq67d3ULmARgaTv9an9vr798QPkFg2EwglQB/qrxHAiDIugmJH1jt0m
         r12j1S2kNeeFgxpuWXPN6CoBXiujMB0CaJoUJa8rhs0N+LqPEuK/oqzahD5boSu2R7F0
         vjaLKyV8KmV8L3N/hEqcXroEGfcr07PtIrgkzq5hQiTCN8XuGQKa3wtjiZbFbuUQew4Z
         tKk5mVNhGLcn1TpG+uvcwU5RY/WrvRChuTxoPeILG+cFAtj0yWuDeRONdrecbgxor+oh
         Iyg2eDVZYtEfxXPz0maD7kEPsf+hrhsD8rFBYoiV4MG7V76xmgfv2e/y2H60c+swLf+Y
         685g==
X-Forwarded-Encrypted: i=1; AL+hErHh4QNdE0A7s2oP6FSzvWvmi4gNHB+srau6/9yWA1ZhSkkp5sPGAn1SA2cu0RpJ1E/2JNdwEbq6zJwDZRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiN9bD4BU4vvRrHL2L/d6a7iatagBfxIEh3WagNybT+hTb184N
	Bss9JMSs99ApIAhXUAMN0Ms3sMequJgPFxajA0w0Vx2V8RHPoQG8LxlsDCow0hOORTSsOjIc1+R
	w3wMqQH0gQ7MSmwYf9bHRwonkQNrGGPE=
X-Gm-Gg: AZFdTZdK7kXglvzVx4/ep7t+87Hegf62iCY9SPdE1N+YAY/x8mNX9C/erl1yYPfzCKl
	P8/uQIkJeeKqXrOrBo+B+F1bzX6A5ymTEat3l/zDM978qG/FxEDAuGERwwb2mBIso3GVV6m1x20
	yOaVf6QftszI9iWoUYuTHVMA8Hnq5akmT6pH9NNPQ5RdT/OWZt7FCFKiZMOAWuMgVPJ0jQ1wFPM
	Mcjn2pxVH0bhwFuZyiSsZGQ7UNPhuXwr5zsRTu24dwCTDQy6cuZpJ/HIoTvYX5R7hrbfmU26B83
	jYugWJDwWqmvoW6ZSBxfJy4lkxWMP4mP/Xe+EspBO7qaAJIr6jVFFl/5zliczGuaGM686M5Z2LB
	3fR1FWWEgDGCuzUXldizIsuiqEur1sY8C18fHYTVE9yN/V/IstIi2qGMANFUbbn23ocCA64mze/
	fSwrZYxAdwD2z31xOUbq8HRdk/xWoUgd0SlwDAWCONu2HYjDM0msRPl92zlXcq7dTorozdiowG7
	dnKH+9vRynrAeUBUHCQ
X-Received: by 2002:a05:690e:11c7:b0:67b:e062:2983 with SMTP id
 956f58d0204a3-6802da7638cmr62676d50.27.1796759825870; Tue, 08 Dec 2026
 11:57:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:57:04 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:57:04 -0800
X-Gm-Features: Aa3M54rM2TpV_fGGnz_lbbdk-XGvmrI4Wrw0Qjl_jAchCEgw39JbECaK65MBZVo
Message-ID: <CAKb52UTMk-AeLoKq6X_djXhuOdn0sTL=aTg5oE9gTm+maRXWrg@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Jie Feng,

> I can drop this from my patch series in v2.

Thanks for reviewing both patches and for carrying the index reset in
your RT3883 v1. I'll include my original PDMA TX completion index fix
as patch 3/3 in v2 for net. Please drop it from your RT3883 v2.

Thanks,
Gleb


On Tue, 08 Dec 2026 09:49:20 -0800, Jie Feng <hjf3108@gmail.com> wrote:
> On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
> <devnull+dormancygrace.gmail.com@kernel.org> wrote:
> >
> > PDMA packs two buffers in one TX descriptor. Keep the skb until its
> > last descriptor completes, match each DMA mapping with its unmap call,
> > and clear the saved lengths so ring teardown skips completed mappings.
> > The first patch also corrects the shared mapping-error unwind, which is
> > used by QDMA as well.
> >
> > These issues were identified by code inspection while developing the
> > MT7620 port. With these two patches applied to net at 06fe740f7bec,
> > mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> > and arm64. The standalone pair has not been run on hardware. Earlier
> > WE826 tests covered a larger MT7620 integration tree, including active
> > teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> > or DMA mapping failure injection is claimed here.
> >
> > Codex assisted with analysis, preparation and validation.
> >
> > ---
> > Gleb Pesin (2):
> >       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
> >       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
>
> You might want to send this in too:
> https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
>
> I can drop this from my patch series in v2.
>
> >  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
> >  1 file changed, 25 insertions(+), 7 deletions(-)
> > ---
> > base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> > change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
> >
> > Best regards,
> > --
> > Gleb Pesin <dormancygrace@gmail.com>
> >
> >
