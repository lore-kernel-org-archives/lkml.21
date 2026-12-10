Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935536;
	b=4u2+cA/DK59uzJI44rp1mL+e2YLdPcDq1ST2rwPtzFgusgGgBNzKoiplz5mGVEtrwBh5
	 rhxUAnUw1OiFaRu/60zzlP/lJgKL4TvVMu9Zk+Y0rzqcLxMSPnDcw1b7Z+yS4xMlt8jMC
	 mB+rtSnB12tU1urWLeJyq8IJuvwKDQaGjOduh0gLUDDbMdfAljJo3SS/EDqaYxRielqr1
	 LQ36UHT6FSMQSIonmhV3+E+fMNSdTTK7p9+nkmHhDsTZoqy3/sz7BkmbabqZpgfhQsNmN
	 9gxIkVs8ACm4yGCIx7l5+G57WIMu0p2y8F2imtCZ3/UYm4lr2zUYpwwZkOZ31NfRiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935536;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56D0pyGbYjr7quOss4BBfNN1VC2ZCKVTTiUlGmKz5Tc=;
	b=J9pwFDvqMopAIOZUYW5DLMC43QiOVP6P+rAxHMSewHAW3pANwRsxdBNytOWjXHSKjUos
	 kmWAtmoOx6eP6cVs49A56p0Q4evO795/PvTklb/FH2Ex3lRzZirnAhJhsaiE0hvRmxIku
	 KNEkYiqRGdsFTaFq1vDMmIdsjLfqClbuK9IDXa4iAux0CN9DyrLTEXIALcVtMQ4cYGSnx
	 +SvSYOJN42aHqW9kpFNkrJML8KKx9MCP5JdoblR/06/pWekBlme0mBs0Vju43Vk1XlD82
	 Q/Odxms7tJZYRB4Dot/n2/BDRCkIT8LsOI46RngIWWOa5eT+YzBcEI2VTK/m6ThyKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXRLtQtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C97606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXRLtQtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36BEE1F00A11
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935536;
	bh=56D0pyGbYjr7quOss4BBfNN1VC2ZCKVTTiUlGmKz5Tc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GXRLtQtlXYdo5YJxsMK+Tc7D8MJIS4qW62UjkAlurIG7BD7cbFIc3vKMT3oWGLsBS
	 kGEqlIC6xAvqoAAwMMgG6MCmT17O4IFiwLyDUgby1xqbihaeWIUZ5+3wBmNiHBIs8X
	 8vodu+G2/YPT2YZmCyOIXT1qsX+6IFD/2Ea8KTOwhLXu85VrPOPDie6oT+JD7EoMjY
	 OxI++Hqp93WFE9L93G2SrqYWO6KbkxilM3HiVE0ilTGH6LwMUutmIRfcLOq+chWNfB
	 dvCSdk0AjcrS0O0zkwZ+JT1Gicu8XSkSqmnJOwVFxI3qWg1YQ1tqV/iMyFSdPPbldD
	 Dhmf55TQFMWzg==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so107522e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:45:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHG+U88R6ff/NfJ9znj4X5MTPqmzTlQvEPhNx0bwVPyeX5HLAvdKGFzqNNznK+5Tv9XVJBgxDRNwpsKM1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfimnoEQINi0nOYZaB2uA1CgwwK2FNVijuzIHQUxcam1gj0IiE
	WrvShQuNZuI5YDQ42lGrcEn6qFz6kVxXVfxM4H69ScODnwKsBQ2z8EdtkTA3acHtgiy5T46uod2
	76P1sDQS+oaAcFkHBTsPrsOCv8BAw2W8=
X-Received: by 2002:a05:6512:b94:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c50552ac61mr94724e87.22.1796935535028; Thu, 10 Dec 2026
 12:45:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210120417.2190495-1-lee@kernel.org> <20261210120417.2190495-10-lee@kernel.org>
In-Reply-To: <20261210120417.2190495-10-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:45:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLnqC45UYJCWxH6VbJr-H-sG=QVeA49p=izJ2d4rUWQYbw@mail.gmail.com>
X-Gm-Features: Aa3M54rKjiSLoinqBZHE7EjQ5pQwog6Ts_yodaR2YTml0iMtG0tSkf1cIR3RvL0
Message-ID: <CAD++jLnqC45UYJCWxH6VbJr-H-sG=QVeA49p=izJ2d4rUWQYbw@mail.gmail.com>
Subject: Re: [PATCH v2 09/10] mtd: rawnand: fsmc: Remove unreachable DMA support
To: Lee Jones <lee@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Vipin Kumar <vipin.kumar@st.com>, 
	Boris Brezillon <bbrezillon@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:05=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> Since commit a1b1e1d5bdfe ("mtd: nand: fsmc: finally remove
> fsmc_nand_platform_data"), nothing assigns host->mode, leaving it
> permanently zero-initialised.  Because USE_DMA_ACCESS is 1, all DMA
> channel allocation, teardown, and transfer paths (including dma_xfer()
> and its buggy timeout handling) are unreachable dead code.
>
> Remove the unused DMA support, struct fields, helper functions, and
> header includes.
>
> Fixes: a1b1e1d5bdfe ("mtd: nand: fsmc: finally remove fsmc_nand_platform_=
data")
> Closes: https://sashiko.dev/#/bug/linux-d6a37497-5e14-4d6e-93be-d59017c83=
7c9
> Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

Good riddance,
Reviewed-by: Linus Walleij <linusw@kernel.org>

I think this can be done properly, but it can certainly be done based on
good device tree support in that case and the FSMC bindings are
a textfile and does not even include DMA channels.

Yours,
Linus Walleij

Yours,
Linus Walleij
