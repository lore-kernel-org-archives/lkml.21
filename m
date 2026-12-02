Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210140;
	b=3q3WWjJQWuI876dNEsaEBXjxZ9LTlUDffNrI463OUUDQKehceynb/on6hBfh/ZLGNyS4
	 GT3rbRN3ve8oZUb/tWaMEqnJoDqK/M7gsNGM3UE3bDsjBKCMZbxmoJjJ3wVpwAkHhIaJ0
	 geBi63QeowyxoD2I7cNVsAgpCoAsl93he0ZJlnO8PNskykWMxAsp63eqHwzYxY5o+ce2A
	 lpt6P7/vtjC8b2w7aFoE/knapsAe3ZiRICogzRVNDTenrP/gVRzKwsT/X6FsppLYzYb8J
	 DvaaCT7SUyOIU0w61Ku1+7Ls3xWahLUFkb4OHtmQwkIG8xAphXRO/BZJTlr4oq7lofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210140;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=;
	b=TcFKmDcvivuUl0ovEj2BgrGNH8AyciellQqWEA9YNYElNYaoBzbcJfGthKCTRobuVbuu
	 oxNjPToDVRGGIVJt5dDnVXuHlVizFPZXlVlHWLA/sGZfblNtVj7IS28VNK+6S6lrjT1bw
	 6Vd6CnpCNTA7Ql0ru3FEWNK82+8HmS2bTwUdXlkdW2PRS4UcauIqAhngksApGYZ/AICGU
	 CVeLy5dM5AnsY2CND4Py6gw/0Qj4f0qcAww+JvKO5s+ZvYuQiooTVWZoDwYmycrUJS8/3
	 DYX3wAy/5eJ2qAK8558uqibrXMISy7Qyd5n/zgqGVSmm8ZGvmDPAgZPoZEnXcT2WKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276A9606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8629ef48703so6944802a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:15:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210139; x=1796814939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=;
        b=FnQiRolbD+5gQYddBiJ3n19t97XXXbEc2rymgcVOP+h0MBpDJFeT+gGl7U9bRPPw3A
         ZmxTB4VGbXJFEyKaRoHlFCQj0el7IorN1rPDcx1yQvLi7sz2bk9WxO04Hk+xLkX0AspY
         3cPmuJeN7BUmwS+Dz8WaVqkF4ltg1bBq1vbiR+UbGdPxUbxi4jBep1WiEJXGEo43aYMT
         t856uhtg9n0OOsp5KnI7Fo4/fk9MYKm9xTOub+CPpDA9cSxkAU/0V6eEF4KTKeLlMCRB
         JzNi+NR8DNcDSAwC0mJNQE+TlTZG22lU/qyftJphtbhVqcdUzqOxb8SN48KEHBSynrre
         20fA==
X-Forwarded-Encrypted: i=1; AL+hErH09e1hxh8qfvrIpo/jxpSKTkME9nqJd4GhPs9iB0QFOj2gg4OFEmz19a8aMoGIwkVLBjFVBLoKpuGx3JU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wUdm7DTs/9+P0ugiMb8qF+GlrrSUZbXZTfMKIpJ4khvW/0AE7
	kvvqvQiybt90bVeFE/0P6WsIxlasbU3s412fsPZaY8+MMHzh6fRfX9n5ivYvSQiTWQ==
X-Gm-Gg: AZFdTZeK+m1eWX7G1tNMe0gAEAUL4y0ZFDBtwmVznG751iKqxE9s68V29hLS+avALbX
	tJCn2zZfD7r19yu0BT2VnP35aO555LYR2VU9F5UOBNyAw6libYwAzf6heh2GgE62KE0zBE3Gj19
	eKQMCLXdqIIj9ICHPu91zuXIonvYi9xvw+s1/cz/lUQZeiLGM1VhUdJjzXc42oEQ8DP+Hvs45Im
	SOHP+1pVHG4ZrBxCAg1khBaFZEe0w3iTLbJf55708IMqUzh4TpcGRtHnVO3mxaBMnx+OuJSYh5W
	xXbeBalIdgKufe1QnI0hX+jCYAf357/a8ombe6GTTLIsYW/fjJzs7emZRVMxpbJHvpkudPgziu1
	ioFepCM2T6Ce5K9u3clM7cPgWEnPrh2rls1pIgivKeVWW87D3gVQzyng7NZn+8e7ZPoHDWvc5LA
	LsmkHsMsQnr3g4wyIhiDdLbif+af7O/2NZrVhUf177daSqLMbdyikxG6mgyzI5Ls2+TDYI5Dilq
	0GFsVEunLkG+vXUjbT9wUyBPpj6HpZqXGTuVa200NpQUVxzUwwZuYRd3acDEwhgpCPIGms3e1KZ
	RLMXGvgx2MerVwLJcDsPjxjFmhNFadOUhD1RN5rKiUStFIgIw25Pr/CZ/oUvDwoL3HLoxTfr5P2
	XGhU9qBh4H4gluOtXHi2fmSs=
X-Received: by 2002:a05:6830:442c:b0:862:b3fd:327f with SMTP id 46e09a7af769-863157869a3mr45241617a34.19.1796210139123;
        Wed, 02 Dec 2026 03:15:39 -0800 (PST)
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com. [209.85.160.51])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863c11a7b3esm6845128a34.13.2026.12.02.03.15.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:15:38 -0800 (PST)
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so5026391fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:15:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHidfLMAG4jeEZSQGRhHvOvAShsvogXEoeAv2Bm80ckuB89spWLQyf4yR27nFv+Zj76YS+/cfib/6rCpBE=@vger.kernel.org
X-Received: by 2002:a05:6870:160f:b0:49a:84fb:a67e with SMTP id
 586e51a60fabf-4bc81aa22e7mr39413360fac.19.1796210137977; Wed, 02 Dec 2026
 03:15:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260930160629.1822-1-fourdollars@debian.org> <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
In-Reply-To: <20261001041301.GC176164@black.igk.intel.com>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 19:15:25 +0800
X-Gmail-Original-Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
X-Gm-Features: Aa3M54qQo66rodlWvfc49TTXDscE7i_vReiZDtPO5EXoPvyvpBvPD5blLKPr6Es
Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

On Thu, Oct 1, 2026 at 12:13=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
>
> Hi,
>
> On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > loses power during system sleep and powers up with the controller held
> > in reset. Because the device lacks ACPI companion objects or MFD
> > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > restore the private register context across S3 resume.
>
> Hmm, how is that possible? The LPSS is a single PCI device that only the
> the LPSS MFD driver binds to. I don't think it is any different in Apple
> platforms than any other regular PC platforms in that sense. What does
> lspci -vv show on this system?

On MacBook8,1 (Broadwell / Intel Wildcat Point-LP PCH), the Serial IO
controllers are exposed as separate PCI functions under 00:15.x rather
than a single multifunction MFD device handled by intel-lpss-pci:

- 00:15.0 [8086:9ce0]: Wildcat Point-LP Serial IO DMA Controller (dw_dmac_p=
ci)
- 00:15.2 [8086:9ce2]: Wildcat Point-LP Serial IO I2C Controller #1
- 00:15.4 [8086:9ce6]: Wildcat Point-LP Serial IO GSPI Controller #1
(pxa2xx_spi_pci)
- 00:15.5 [8086:9ce3]: Wildcat Point-LP Serial IO UART Controller #0 (8250_=
lpss)

Relevant `lspci -vvnn` excerpt for 00:15.0 and 00:15.4:

00:15.0 DMA controller [0801]: Intel Corporation Wildcat Point-LP
Serial IO DMA Controller [8086:9ce0] (rev 03) (prog-if 02 [EISA DMA])
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO DMA
Controller [8086:9ce0]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin B routed to IRQ 20
    IOMMU group: 3
    Region 0: Memory at c181c000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: dw_dmac_pci
    Kernel modules: dw_dmac_pci

00:15.4 Serial bus controller [0c80]: Intel Corporation Wildcat
Point-LP Serial IO GSPI Controller #1 [8086:9ce6] (rev 03)
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO GSPI
Controller #1 [8086:9ce6]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin C routed to IRQ 21
    IOMMU group: 3
    Region 0: Memory at c181a000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: pxa2xx_spi_pci
    Kernel modules: spi_pxa2xx_pci

The full `lspci -vvnn` output from this system is available at:
https://raw.githubusercontent.com/fourdollars/MacBook8-1/refs/heads/main/ls=
pci-vvnn.txt

Best regards,
Shih-Yuan Lee
