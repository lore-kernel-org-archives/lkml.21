Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939690;
	b=sGynHubAMha08/ADSuwxbBN9tXFTHHmx6tlSoXkCeJj7+MIWjOk4POMfJkXPzgRwXg8O
	 JzwBgjc0kEOL7yRUodNyI2e6w3BK+RfU++YN2+J9Jng5tq5kZ8eBuxCndJRJd6UvC4InU
	 hQ8lMePW0H5uN7dG4Wb+lhizCvHmyZqyJJRX8W/8mlWPu2BQ8qIUHSyUhAO2NdBczz61G
	 PyCHMJBOxuDz887S94jFDChYqJ+gFqc9eKGGntazGhLKeqyLxDLHgOro0bDwYY5a9nxnd
	 rTU5hPSsoBqiee5otU6/Lw1UF3YDhq4V/6vcpw5ROZfzSfvbhNFVXjhkXpPRQQbHp7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
	b=Glt6S0Jgeglb0VMam8j77LyFpDpF5QhPSH4TqcHiR5Im2qCVkViUEB98X+Lth/SHBoVr
	 psoZrT4JxSLJPnOENAQ6Wnu8LlaVCUWRvfN95l/M2IU8D/nCUb7mi7WIrfskou6ZMecmh
	 vrf+8kwRH5Hf51j+AMRTDHMykmFriVtLWzorn3hjtgvUAUKyveDGAEvpjwMxUKgkxcVfl
	 o3rgaJmp/6Zt5lCU7p/s4nKXYZ5gQylWe1wZbyig1ZIpIqGuXwxTboQoxr1nIo97rZBEp
	 f8JULixammOpF6tN5oiSUuOiw3Mqzjj4L40zqlS0HJbOUTP+5ycz97YAb2V5fcpHcyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVUExNI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9998606A69D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9998606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVUExNI1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5574685e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939688; cv=none;
        d=google.com; s=arc-20260327;
        b=IsTzWkOmsu2NM6mSM1CizBzFuwm9/xLLtwZhCSBvYktcO3/Pvof2BwzwC0LwT5KRoh
         bbi1tFOXez/MJMCtox3kbpPZOOh/AoIf6OP6KWrfu7oUM5UVTV0S680KuKkKorfq3MnI
         cIPrq2tf5Fm5MPJ9CR0TWy302ohvBjFlufQkjqHv5YrJDV3K/PEc48jGgZ2t/oHATTkh
         lcppB9YxTaFgkTIWfd/LeE7SOISfLnC7lABKJFzJ2PH+8toD6QcbRHt7vZb0mrDtnIe1
         zgqIdJ5Sr/oGejrWdjFa2+QZnGDdRYrArwU160vYKbd9y32nvT/Hp1RFbwKsnI18MKP1
         siig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        fh=dS1h+ppEOnPZn5OWSY0Au07v0THqHB5zSkV3Ve349a4=;
        b=e31+d5N37JZWMV5UH7xoTfLABRshvDHvV3DfX7Hh0vY9jlAM5Vdpn6QDHgmH86XDkp
         fVNIxmIPMSz6FjJVTVuvTS7ICNyDGbzOtFCbnepjuB0vTmwSZxVmFjEdLYteretbTsKL
         q59Vu+i9MIFDZRpChlsRRoYQHucV7Ft9jZRDRwyBLcot+2vDgFVCQbPZjFsLm677/yKs
         3OYmsHHaz9vBXcQ0bX/9NmUWM2hQr4Sz7YIos2Fi//aKYEPubWYlmiuu+GLRNoIRHwFO
         gljsgivkrr7lspIrsOYLEWIwEW6e8v4HiNJQP1x3WPnoWpLe8S4gHCaclLhnu9z9w2tr
         Sndg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939688; x=1798544488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=pVUExNI1cAJ/RLKTTs2PdcnwHCoFD+hNWXeIgbJIf/KmH/o1KOenIssYNvEx2uO/Cj
         ZufbH4qJSPBNu3TvQaFRwLNddVgfz9EJvIpFntviIgGhDLXV9IiGR2m3LllENlz9KssV
         n+A6YuxIt9mcqoHcu3f+xwY6qfQg/V3x97k7mqTOfuw5hYxD7M2b5aPJzd92Iy5338Ku
         6AJVfUH97dgGJACI0MkkkXPAgcap5ucSuFcCwvGawDAjwvbms3lxcTZjRqUHm7l7BK4b
         HyO7wkuB79r2gx/pindchH0/JQUh7qu252NkLa5hYK2e1I14kZMTyhTyUlXeEOWfmYjU
         ofzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939688; x=1798544488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=1XxEuJ4fJCxAuMWUYPtIoyhYLLc2KyDZZIHeXzeZJbubzGqUBuPto+dm11AEDM/laF
         8/HAs4gI010pmoqWK6i9MfHeNZCrhFc0WoY5cvpKf9r2gjAOep4ZAyw1+nQGWQVWgi+U
         f+emzZkava14p+bcP2/ELov/TxjVwOS+5lV4Pac0J/JSy0oFQihyp/dMYgL0MX9pUcVk
         AZqZtdWFCxxsM90Wsvh/zDn3iBkZ1+08DVR/tj4BNSOz2/qBpwlhstj8p0oOh7hRu/md
         7C4/VRarx3Z75b1OpRPZdDaAtrjT5cBZ6VnjASunhzUePaUmS9zHLnUWgTI+3D2hh6ge
         yWkQ==
X-Forwarded-Encrypted: i=1; AL+hErE1PFYY44sNLLr/lXlhtjcNVoI2ryKB70VTMesaBSrGAt9AulMXdv4ahxta+YuhYAxMwmAV0oy1bYE1/K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyfyuHro8wKMcp87oKKQyDet0sTizNqGPYRVIxwllcDkoje8Kz
	LmGH+k0q/D4ktzFlF4n66zaH0v0DwWm5/URwdnGJsny3DLN2yoFUmF8WXzUa6Q/ZdXiLajB/vWs
	iJ3tF2dIad3MsiZjBQwAQKnFR4exC88s=
X-Gm-Gg: AZFdTZeHOwuWruh3v9MTO/VR8yGSxnO38unGI49z4TDwDnZLEZEd2fKgqi3izQLRCCC
	QMnbIEeA7Z3VYtuhZLdnn6FUoxoBvqhF1KSXzC51VPDVcEPdUzy52XdefeeLAgVia+W0HCU2Tln
	AC147MKrs3aNwAIhbBnHBs9G3HOCekrCGmbDWHzV3CfP1yRfUJaQh8DBuUaX/p31/BN7Uejs73T
	V5Fa3++O52UioT9aGCRgF9tPUyohmEIBH3yDocykH0eMdjKUylvn56waIbJAh/Sjhco6an2rFQ0
	9pZUX2LJPQWwK8Zy8osjJb9VACirWTXGKC0/EhenYOxqEWHhGvFyT423maIKHgBWAFy9/WPIOn1
	calISe/WpTNnhDWuf7AoWHgBJX+GcSnotlwEksHTBZMvVPYqjCi5upv+P2F2ptj0baEdoodITK5
	dyFmtCHsy93ICs+03RcbMgAK6FzxcWlpNXVCiPJb9tfPAUKXvsxuB/MAIHvXhNIUV+ypkRFb+ZO
	IsDCsh3qw==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdcf8bb3e6mr36954145e9.31.1797939687788; Tue, 22 Dec 2026
 03:41:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 11:41:00 +0000
X-Gm-Features: Aa3M54rOv1o3nMEpg0c5ej34iWX3NXR01o10BbVZEYlMkqKREm8x6oPBaxHCDvA
Message-ID: <CA+V-a8vCrag88r37Oqj73CUAE+TpS4NMJREVYkv_a-9bZBEVuw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] soc: renesas: Add address extension support for RZ/V2H
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Sep 9, 2026 at 8:37=E2=80=AFPM Prabhakar <prabhakar.csengg@gmail.co=
m> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> This series adds support for the SYS_AOF (Address Offset Function)
> address extension mechanism on RZ/V2H, and enables it for the SDHI
> internal DMAC so SD/eMMC DMA buffers are no longer confined to the
> low 4 GiB of physical memory.
>
> Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> RZ/V2H contains bus masters (SDHI, USB, GBETH, VCD, DSI, LCDC, ISP,
> DMAC, ...) that can only generate a 32-bit address on their own
> bus. The SYS controller's SYS_AOFn registers let bits [31:30] of the
> address such a master issues select one of four independently
> configurable 6-bit fields; the selected field supplies the
> corresponding upper bits ([34:30] or [35:30]) actually driven onto
> the AXI interconnect, with bits [29:0] passed straight through. This
> splits each master's native 4 GiB space into four relocatable 1 GiB
> windows, letting it reach a 35-bit (DDR0/DDR1) or 36-bit (+PCIe0/
> PCIe1) physical address space. See RZ/V2H Group Hardware User's
> Manual, Figure 1.7-2 and Sections 1.7.3.2 and 4.3.3.2.88-90,
> reproduced here in text form:
>
>                      +--------------------+
>                      |       Master       |
>                      |  32-bit address    |
>                      |      [31:0]        |
>                      +----------+---------+
>                                 |
>               +-----------------+-------------------+
>               | bits [31:30]                        | bits [29:0]
>               | select field                        | passed through
>               v                                     |
>     +---------------------------------+             |
>     |         SYS_AOFn register       |             |
>     |  +------+------+------+------+  |             |
>     |  | Reg3 | Reg2 | Reg1 | Reg0 |  |             |
>     |  |  11  |  10  |  01  |  00  |  |             |
>     |  +--+---+--+---+--+---+--+---+  |             |
>     +-----|------|------|------|------+             |
>           +------+------+------+ supplies           |
>                      |    [35:30] or [34:30]        |
>                      v                              v
>               +-------------------------------------+
>               |          AXI interconnect           |
>               |        35- or 36-bit address        |
>               +--------------------+----------------+
>                                    |
>                                    v
>      +-----------------------------------------------------+
>      |               Physical address space                |
>      |  F_FFFF_FFFFh +-----------------------------------+ |
>      |               |          PCIe1 - 23 GiB           | |
>      |  A_4000_0000h +-----------------------------------+ |
>      |               |          PCIe0 - 24 GiB           | |
>      |  4_4000_0000h +-----------------------------------+ |
>      |               |           DDR1 - 8 GiB            | |
>      |  2_4000_0000h +-----------------------------------+ |
>      |               |           DDR0 - 8 GiB            | |
>      |  0_4000_0000h +-----------------------------------+ |
>      |               |  SRAM, peripheral, xSPI - 1 GiB   | |
>      |  0_0000_0000h +-----------------------------------+ |
>      +-----------------------------------------------------+
>
>      Four 1 GiB windows, each independently redirectable to
>      any 1 GiB-aligned target above; 35-bit-limited masters
>      must keep bit [5] of every field clear (1.7.3.2.1).
>
> In case the image isnt formatted correctly please refer the link
> https://raw.githubusercontent.com/prabhakarlad/img/refs/heads/main/Screen=
shot%202026-08-12%20162004.png
>
> Without this, SDHI (and other masters in the same category) are
> limited to buffers in the low 4 GiB.
>
> Approach
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Rather than hardcoding SYS_AOFn programming per board, this series
> derives it from the devicetree dma-ranges property already used to
> describe DMA address translation:
>
>  - Patch 1 adds generic AOF parsing/programming infrastructure to
>    the rz-sysc driver. Each SoC lists its AOF-capable masters as
>    (MMIO base, SYS_AOFn index, address width) tuples; at probe time,
>    the driver walks "simple-bus" wrapper nodes carrying a dma-ranges
>    property, matches the wrapped device against that table by MMIO
>    base, and programs the corresponding SYS_AOFn fields directly
>    from the dma-ranges translation. Devices with status =3D "disabled"
>    are skipped. Malformed or out-of-range entries (misaligned,
>    exceeding the master's own 4 GiB space, or requiring bit [5] on a
>    35-bit-limited master) are rejected.
>
>  - Patch 2 moves the SDHI nodes in r9a09g057.dtsi into per-instance
>    simple-bus wrapper nodes with a default, no-op (DDR0-targeting)
>    dma-ranges -- no functional change for boards that don't further
>    override it.
>
>  - Patch 3 demonstrates a non-default window on the RZ/V2H EVK:
>    SDHI1's dma-ranges is pointed at an 8-12 GiB DDR1 window, backed
>    by a restricted-dma-pool reserved-memory region so buffers handed
>    to SDHI1 are guaranteed to physically land inside the range the
>    programmed SYS_AOF17 fields can actually reach.
>
> Boards that do not override an SDHI instance's dma-ranges see no
> functional change: the default wrapper mapping added in patch 3 is
> an identity remap onto DDR0's native address.
>
> Trade-offs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> - Attaching a restricted-dma-pool to a device makes every DMA transfer
> for that device bounce unconditionally (is_swiotlb_force_bounce()),
> regardless of whether the buffer's physical address would otherwise
> have been directly usable.
> - Each master will require a restricted-dma-pool.
>
> Testing
> =3D=3D=3D=3D=3D=3D=3D
>
> Tested on the RZ/V2H EVK (r9a09g057h44-rzv2h-evk) with SDHI1 remapped
> to an 8-12 GiB DDR1 window, running repeated large-file dd read/write
> and mmc_test against an SD card, with no functional errors observed.
> While running mmc_test a loss of ~4% was seen for read/write tests as
> the mmc_test module allocated the memory using GFP_DMA flag.
>
> This series does not yet cover the remaining AOF-capable masters
> (USB, GBETH, VCD/DSI/LCDC/ISP, DMAC channels).
>
> Request for feedback
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> The ~4% loss above comes from restricted-dma-pool's unconditional
> bounce policy (is_swiotlb_force_bounce()): every SDHI transfer is
> copied through the pool, even when the source buffer's physical
> address would already have been usable without any copy at all.
> This is a direct consequence of using restricted-dma-pool as the
> correctness mechanism for a device whose real addressing constraint
> doesn't map onto the flat dma_mask/dma-ranges model the generic DMA
> layer otherwise assumes.
>
> Before optimizing this further, I'd like inputs on whether
> restricted-dma-pool is the right tool here. Suggestions and pointers
> to prior art for similar SoC address-extension/aperture hardware would
> be very welcome.
>
Gentle ping.

Cheers,
Prabhakar
