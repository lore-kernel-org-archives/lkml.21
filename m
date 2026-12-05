Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796448576;
	b=m9+720T5ExI/vZagFTRRNV9HxH2ciry7ngtHUSntKk5zy8RONwaYofqI64DTUOmvkQUX
	 9xpep9aiHr9j1UEsIlbnGdplgkhtqeFFtlsOGW5ubVYP+Cn/ptK9RczJd/MzXrg8DEZUy
	 49jXbj8/x0R1QYCo4Zq5/mdi4GS2cVtsQw025Hk9/S/BcLAYUBJvzlk0cqjY0cjrcmqL1
	 AasEzb2cyYxFqSuEXdT9ZlWKlXk7cMZc7z/6OKcA+NzaQQP9WQ6s6WD6U4X00DhHvT+G+
	 9gcVaseRfejDX4oYqDYGXQr7F7PAyetrTfvu77EFkBt+NWcJWy8GD+rScLi+wZ+Iz8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
	b=yVwSsR4teyy/ny0f2plQLcsZuJYu6h9ahhgToBjFFBJ+z3pcLyMIhoozuMuCsSNLHTX4
	 zapRSWCO26p91m08P/+p+x/DyKzk0oNcYPtyt23uV7ziYyPzymyHVpdn8XRwFuCcoqWcv
	 YeV2VkYmfgzS/iumElOOtRumZS/FH53pBBYfXsducdXQLK29fgTN/PvNth7dtnTrc8wzX
	 S2Z6jQN1VJ6gYXnOteJa30NmoJejn6FcnjA3M/oI6TWYb5zkRH2snmeKrY2tGSpf0/SCR
	 pAI0oXYj5eZ09UGXTIL/rchDlZSpZZkhMo7NsERdYdAXExncDUlDAqcX3zGkdXPov9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weHuv0ZB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E02606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weHuv0ZB
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92106d5371dso20317116d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796448575; cv=none;
        d=google.com; s=arc-20260327;
        b=bBWnc+06sRq0lrYkl93FRkcyuEDn0LXFgYnuk69wGCqyajsM9d8hMDzvMwyu6naBGR
         HZAhmq+657qij4CukD9PYmnlmAAd6zrxABriVXUqb3y9RMeyII/ie6kRdjkU/QEoSAU/
         WVp7FuDaqekNuQJkCfe/sX6TFMZ6XCLMLYFTp6M2jJTtRitT2EP1dOpifud9ZVtkB2nh
         o/FANca5uBXhO9T3eBC5N3wvyCkco5pmLUL9n6PwF3z5mg4YsjyVHcAnk2a/Tia7S4tt
         fwzUojLahpxSQoz8C2H2JQhMZL6Fzp2KfAs1DJDymmbPZLux5IzISXNT+PdYzYnaIe/Z
         Z1zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        fh=+3Tj6oBO+EZYcXodIny0W4U+ChNH3aAcT6RV6I96lMY=;
        b=Lu3TncANMdjzpsbFPUtfwNnVlveh19PvJiEQ26W7XBTLAWI5Ir1GRJuiiJLMnUn3Gw
         jBPEhwA1YBv91bLdt7+aQAA2a+Al6svA/A4pDwki/TLqNZvISWxSBhdDtYh4IkWAmufa
         QuiNT51cii3qN5fludIst6UXKc7qFmntN49fm+u5CiqMx3YM7eWq97EekUBA46AiM9wa
         CcZE+TVhC8pDmfjmC8RDKaf0DW9XTV4g9Edat1cqY4gAwHR6eXLa4bBQO47lBEB43Jas
         pgssSubPr6qtyuSgZS9idDEV890HDk/GJDQACUufPgUHlxreBivwdJ+Nb8rSoJjYm0Ov
         8bsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796448575; x=1797053375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        b=weHuv0ZBjNtb1o3HAL1s0rlzJO7tOr7SfNMxPTfWPpDlBeCfJ++Idp6q4RD6zaAO0P
         5AbuPo4ODy2qAmTernaAdTwCJkygo94l74HVu+x1Tqhs0nUpebxocYM5AtflwU7duvjZ
         gMJl4wXmOqRl9rjzrgbIIXXn+oY1o8OvdZJPaOzWmodswkI7nW0H1BS8/MFFpixFpg1W
         eZluAmtU5xLW4a9ww3/mgTjltssTeKERYiKhPiDWGDGNT4lF8AADB/ovYszM9DVhDvxD
         619Qal9pPlhNvKnVLLjBjyBgt6LUjFBFAVdEgpacGvHHf+C7McI+wsmg9ciB7Pq/gtch
         2kRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448575; x=1797053375;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        b=LakC1oeXA8Za7O9Od/Io0H9fKs78v0ruzJxPKPOA0MG4rRb1Fg6akLpUlf0R8OpsvV
         L4VQIoPaPfeUQ0wGf6Ua8qn7qZwfxT8jZ/KCi6wxUku77WC3XVYKjTMN5gqTKoH56Nat
         P205dkMNsQ6ihhArSZoA/P1qyMedODL0l1LhbJTppGayHeb3DkrXQ7GYOeiDSK+TxV3I
         w0b+eNyDCUDxneU+P0vywQy2R9jmSPBfq60Z0IlTGSIAESUl8uSiMQDABsYFQJI5DLbB
         abbDla09VuaLC+AisIRgTN2Y+VWf0CGA1DuLQFMdQBvzqLzBwFc6RkSbmVNPgSG6cxfk
         mZ1A==
X-Forwarded-Encrypted: i=1; AL+hErFzmAeDZFzmFC3A8EcuwEPpAWcXBlp4NmpNHvi+U4J7rCHhsOSy35z/p0wnGbVxEJPxtrvLiWYv2YmqTL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWfvH8Px2TRPcxAzEQn2aHcRJXFCwx4vijP/g9S16GVLBxiX1r
	CrIzdL7ZmnzTgEWZlxH+x86PSyYP9tjgELZXqSnp54H7bH1IGhsj9OBMwhdkix/dcP3HDnEpJ4X
	JelA6D2jCX8FXDqeLPZ9t9H9/9bCDpiMsQA==
X-Gm-Gg: AZFdTZe+wzll/n5MicPFr3ZcMhcYZcAW5j3UXP5A6ifBhF/DfAxr89lcwsB2zm0zG4d
	PkK33z4fI4mekCA0By0MKMoRK/0qzWwUMqSJ2NpKpl3f0Lz6g3xFVnG21itdFC9hCvEG4lq20RM
	1AbDRiBOm4BG+mesVAFsJ2f++CCeGdE8oAMql4euel/Jw0vkWP8qSWjgf2F+zs5ramJ/f9g2H4U
	RXgXd2J8neO4OTB0R+HHP2phTVU9GFGClTsOepaxu23EnjpzloeiMoMkNa55n3QC0AzI7EdznCb
	6ty8yisEk79S9fVp3UL7PM7hEifn8rt2WisD3HzMd5ROG/PfV0QmhilTkpJHF1Jvpe+0o/GxwdD
	N4at07lH38xWCOCSSPGZ8q4l9jVREjfQgEzU=
X-Received: by 2002:a05:6214:4108:b0:920:f523:a79d with SMTP id
 6a1803df08f44-921e24683abmr61338106d6.12.1796448574782; Fri, 04 Dec 2026
 21:29:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 21:29:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 21:29:10 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Fri, 4 Dec 2026 21:29:34 -0800
X-Gm-Features: Aa3M54pBxECXCLs8J2aAYBBpbV--qOM4jzt_vRRDjdie6WpN8vcY9RL8-Pq8OBk
Message-ID: <CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com>
Subject: [BUG] Raspberry Pi 4: recurring CH340G bulk-IN STALL (-EPIPE) and RX
 stops on 6.18.65
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting a recurring USB serial receive failure on a Raspberry
Pi 4 running Raspberry Pi OS (kernel 6.18.65+rpt-rpi-v8), with a
CH340G (1a86:7523, ch341 driver, 115200 baud, 8N1), behind the
internal VIA USB hub (VL805 firmware 000138c0).

On 2026-12-05 at 01:57:42 (UTC+02:00), the kernel reported:
ch341-uart ttyUSB0: usb_serial_generic_read_bulk_callback - urb stopped: -32

The xHCI trace shows two consecutive Transfer Events with status
'Stall Error', slot 2, ep 5, followed by Reset Endpoint events for
Bulk IN. usbmon recorded endpoint 0x82, status -32 (EPIPE). The
receive stream recovers after restarting the userspace serial bridge,
but the error recurs at irregular intervals.

Replacing a PL2303 adapter with the CH340G, updating the kernel from
6.18.60 to 6.18.65 and moving to another physical USB port did not
eliminate the failures. USB autosuspend is disabled for the adapter.
No Raspberry Pi undervoltage was recorded, and the ESP32 continued
running through an earlier incident. Electrical transients have not
been ruled out.

The symptoms appear related to raspberrypi/linux issues #5211 and
#2406 and the proposed generic bulk-IN stall recovery patch v2 (1
September 2026):
https://lists.openwall.net/linux-kernel/2026/09/01/481

Could you please investigate the recurring STALL and the generic USB
serial RX recovery behavior after -EPIPE, advise whether an upstream
fix is being developed, and consider a stable backport when a safe fix
is available? I understand that the original cause of the STALL has
not yet been established and that the recovery patch has an
outstanding synchronization concern.

The serial link is part of a heating monitoring system, so a supported
fix would be preferable to an experimental kernel module.

Thank you.
