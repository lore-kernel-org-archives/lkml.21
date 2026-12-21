Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839992;
	b=bLIFgxb08cXDEM9ewyvwxFswLhtuN3RNoCnDyqDTb+hiA2vJ+Z1pJJuFcBc4TL65lhl+
	 8Bg0v6+i4MhgY5I9ROhrVuzmKvQ9CJ2vLJqnNZl48U6XwOLnzCJkjTEMtrsf9D65fT5mi
	 +1Lt4dLESWmUDZ4zL8D14HUB6z/MT8wPrC22+LZC/MhL4uQ0tww3hmWA8RqYmBAjEaCjy
	 2oZIQvcxB9T/Pdcwsf3uSMPqNWIXuzbANE4zij0MTotJw1hNlG/rObmBhN5+tJKfP5zAV
	 VGakGAkKjR22zDP34PluIUPX/cWfaOkquKbm7k3kI+7WWXRhqL5Ygq2drFmDZ7zmd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
	b=5M8IT+3o82g9R33vLI3zrkjzPiUH2C3MRzbW4CMmuoKD02GIuMZiRveqhcMm0+tkZ+5Y
	 wwBz05/lEpa2PZzKyC4GYG6BlNhh8CUbYUuiSm2cAX2RjmdDa4FXRwpsvBSc6sn2lXvQZ
	 kunH1rntzpFNlItgZufPkCK9gMrDF6spGXDJiEQA5HeRkolNFs7MNtgswiZ1L6Z6Cm3bp
	 JUdbo7Amt0HYBa33ughCpf3W2SQAuT68T20Knthsc1QQepYZU2vUGPR1iebtstBJ/gRRC
	 fXMV+RyJYjOICPvfOCOosR8DBN7LoC+uGRLqNLhoK/Odj2nqU9ACNW9/Ssc/sB/XXew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myDeE7fs;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39884606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39884606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myDeE7fs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so23272975e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839990; x=1798444790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=myDeE7fszgcyaDFD0T7KavZ662n0Ury8ELNczXeJy9/BGsEk6R5gvWVUEfE6NtUltH
         8iML94mWeIZe6KRxEbWEFcBfxfU7EMDcAtRET7Yn+wMq+xarthMcbA7VK/8xd+uscbwq
         2mQYYvTy5uHGGl44HDBY8nS9KxahRAu/px5hmhgkoG849tKbXttHMg94bxxE7h5nnXzs
         Vz9G7in03HS/f2kp40Ru0vDsd/CE4WHCDlKZ4A+0YxNnU61bm1yY0NFOAv6Yek/KdTy9
         tBzSy15HbM9pZp6EsrBH0SFrXYav7wUZjSrCusNsUrf8IO2BU45KoGAe95S17gl3wBLl
         Wr4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839990; x=1798444790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYNP0Se8AxK5pgOkisYD1dibRPGqSK6f2C3SSwaDZ5c=;
        b=gN3Phu+5FSI2vf4so5NvHfBFaQiVHI3PjGiFxwEApDrYCETZRcMa2/clMUYCL8216t
         oVX0nNUVXAShmTdIq9UhfPyKYAmdoqKpDnpYsUjzUueeG+wFgbI+r/rJvqrSrzW1Roq1
         54wZwfyPFoJkoF2qJYMcg+RKr1fGyhJTlBfGwY9Y8QbooqOnY4UPjy1eMhqObzu90rqS
         7IZ5bKe2FMIMf48+tb42r6VG48x04/WViNCRe7oAXBAOdPUuzFEIb14ZUamImd/oWXd8
         /Z9Qfrzjk+MZiWQgOECo3tCw8pcNfAXX2UZw48ohsFGk5pRMRr8f9BL54naX8W4xK6Vu
         OfpA==
X-Forwarded-Encrypted: i=1; AL+hErEdacw4gafZSLZtcuDQ0nvdTUDiqnBawasn/5pOYUftFq+Fb1M3MxDmG/5H2ShtHnvb424A4HZtQmgJLVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uECC8WvtR9MdKEVd/0hH87I+6G0NI+qR2x92EGh7XvLjLJTakc+
	hmbXOdsZDeY8L8jZwDuYKNKdREV1Hnzev5CBMjuAlYy74RUBd55k86Nq
X-Gm-Gg: AZFdTZeiKEraro9kaI4oyzcm10l0ypA7E6tne6RGtdeSBr1qsNNjuAdN19HV/N604Tk
	WqVcyZkZsiP6JbOp76nS6vQ0qtL9DvL8AWkoKtl/4bDMMuh+KZoVFvE+/Gm9EQw5eeadxvw1s6w
	JaMO1KxUDmN+c6TRNW4mn0P+d2a0bstIhLzz3DZQwhkPRAGPfb+J0RzeKDX5/qlLROZRiMz/3Mw
	6dyNBdaz66Akak2EPTYwzq57eYtarJChjWmjMb558qmUUmUk61toQXHjQPJXiiGBCpT6ZxXUTPo
	dyJALl4hGobcJJiarUzOsF9MVFmIV9N6aDeyKo9Nm+w0hxTMJa3dbysC9ItxBSzc1/QQeGzG8Ns
	MGecY8tCkBz2o9y/od655e59djRPrS5cRCpgiuMADivMWtsaDtU1xMm1ohh+tK+o7N4J5WTcSiw
	UWaWpH3TtXyqKsn2lAOLNmI5ddXXoYiXb8EikmUMBYTl/YN/se6K0Wgij40f058UXqR+T+o/S0o
	fBEArKiMMa1BfnHCKltfqzP/RnmCK60Ln75kEj7McfPjJPDBXSElqAEvOPxMfWyh5nQ7QkWuKc8
	GW/fApnr0zVUwLZld5cINTbeWsCkRk1mAAOFQg0IN7c=
X-Received: by 2002:a05:600c:1993:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdbb06cademr53986105e9.8.1797839990269;
        Sun, 20 Dec 2026 23:59:50 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc30a8da2sm60935725e9.0.2026.12.20.23.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:59:49 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 08:59:00 +0100
Message-ID: <20261221075900.222907-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128191906.37151-1-dev@deq.rocks>
References: <20261128191906.37151-1-dev@deq.rocks>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andre, Arend,

I can reproduce the FW HALT on my MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94 FWID 01-68d7ff80), although it doesn't happen on every
load.

I think there's a race between the two doorbells at init. With v3 minus
2/5 I got 6 halts in 9 loads. Moving the host ready doorbell (DB1) before
the first buffer posts (DB0) got me through 12 loads without a single
halt, without any chip-specific checks.

Here are the numbers. This is brcm80211 from wireless-next 18d0bedbb5f0
built out of tree for 7.3.6, testing module load only.

                                                     loads  FW HALT
  base, no series (DB1 in brcmf_pcie_preinit())        3       2
  v3 without 2/5 (same DB1)                            9       6
  v3 as posted (no DB1 at init on the BCM4364)         3       0
  DB1 moved before brcmf_attach(), no chip check      12       0
  no DB1 at init when HOSTRDY is negotiated            1       0

When it fails I get this on the firmware console:

  TRAP 4(29fee8): pc 16e2b8, lr 16e2a5, sp 29ff40, cpsr 60000193, spsr 60000033
  dfsr 80d, dfar 0

D2H_MB_DATA is 0x10000009. I also measured the time between the first
DB0 and DB1 on the host side (56-188 us), but couldn't see any difference
between successful and failed loads.

I had a look at the RAM portion of the firmware image (base 0x160000).
The first doorbell of either kind does the host init (0x167b80), reading
the common rings and host_cap from the shared area.

The interesting bit is that the wlan thread processes a snapshot of the
interrupt status and checks DB1 before DB0. So if both bits are set by
the time it gets around to handling them, DB1 does the host init and DB0
is handled normally.

If the firmware has already processed DB0 by then, DB1 is taken as an
actual host ready. With inband DW negotiated the DB1 handler (0x167f0c)
tail-calls the deep sleep state machine in ROM (0x192a4) with the same
event as DW deassert. That is where the halt comes from: the trap is the
halt routine (0x16e298, a deliberate store to 0), and the return address
on the trap stack is 0x192e9, inside that ROM routine. What I can't see
without the ROM is which check fails there. Without inband DW the handler
checks the in-D3 flag instead.

In brcmfmac we ring DB0 from brcmf_proto_msgbuf_attach() when posting
buffers, so by the time we ring DB1 in brcmf_pcie_preinit() we've
already rung DB0.

bcmdhd does it the other way around. It rings DB1 in dhd_prot_init()
right after setting up the common rings, before posting any buffers.
The macOS driver doesn't seem to ring DB1 at init at all, only when
coming out of D3 after D0_INFORM, going by the HOSTRDY shared flag
alone.

I tried doing what bcmdhd does. This is the fourth row above, on top
of v3 without 2/5:

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -1888,7 +1888,6 @@ static int brcmf_pcie_preinit(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	brcmf_pcie_intr_enable(buspub->devinfo);
-	brcmf_pcie_hostready(buspub->devinfo);
 
 	return 0;
 }
@@ -2844,6 +2843,13 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 			goto fail;
 	}
 
+	/*
+	 * Ring host ready before msgbuf attach posts any buffers.
+	 * Some firmware can halt if it has already processed the
+	 * first H2D doorbell 0 by the time it sees host ready.
+	 */
+	brcmf_pcie_hostready(devinfo);
+
 	/* hook the commonrings in the bus structure. */
 	for (i = 0; i < BRCMF_NROF_COMMON_MSGRINGS; i++)
 		bus->msgbuf->commonrings[i] =

One thing to note is that interrupts are still enabled in preinit,
so we're now ringing DB1 with interrupts disabled.

I also tried one S3 suspend/resume cycle with this change. The dongle
lost its firmware, brcmfmac reloaded it and reassociated in 4 s. That
reload is included in the 12 above. I haven't tried S3 with the other
variants.

I only have the BCM4364 B3 here, so I don't know whether the BCM4355
hits the same race or why the BCM4377 seems to be fine with the late
DB1.

Andre, could you give this a try on the BCM4377 and BCM4355?

Arend, would you be OK with moving the host ready doorbell here instead
of adding a chip check?

Thanks,
Ignacio
