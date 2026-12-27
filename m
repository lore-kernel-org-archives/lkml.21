Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348596;
	b=Z3U9EkcQn20P2fX2KNuf2nPX0MmiY0xhRj/MlbVSCTa7v5hAzFncd1zKm6Ra2tvM1+NV
	 YNaykfM9G1yVgp/nBkCc4i0SBpORzi++V/xfIy3WkeYFeOdIg5yxFrJpNwtWA1icYQaBn
	 lxOKLjbubWYknushEcXRt9XSazTXMR4FPg6RdMkzuk/NYtk6uK/zG83MckcPaoo3jQX9e
	 rVcd9JGElAipzhmAI0E8TLu7fOu1FjQf1jXrUhygU6fQ/m2gLZ3kb3TWOjCAtW5rIxIog
	 CueaX5AouLAuSBAmx7PRF29L85SZaLdSxE+YvXfPJIQPoRlK/SosvB/jkPP96xhTLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
	b=bt6tkDAHGayb1exBVo/2ZcNMu923CG69KTk49A7E3HXgnuO8KrQbXTHbWvxsrK/LueuO
	 CztdmDtuV/Rtpp/CaxdYm84ri5dBOr14lX3BOPBWo43ruDxfrCkosWGawVsPiZgMMrXhm
	 v/51ixKP1h81tTK94MaTSgdal6yRK2NflUv7kdroRiq9ZByO+vXa2pVjz9t4WhVrzRFS2
	 y+pJfogGitomhgcX7eRTWLolF0o72BdffUhe7OyAOpq6D2xpSEVzjWBVAxUkxq6eoJvcR
	 thna4kiGIvs3tMBXWXIVwyiRzppabjhnxU6MDfCLAHYlOXglkKB+bP9SwZkpaZz66dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TBHr/aOm";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA4F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBHr/aOm
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2661026a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348595; x=1798953395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
        b=TBHr/aOm4c/jEpqlAfs6Wk5KRJmMtkqAWrJ58ym5/46yINxh+gMp0isElOwoSD1WI2
         RCaDJoyMDV8fInzgWYt5FyazYswPRGQUbHaEOd90yrN4bbHumtTDyhOTZjMiMxt2N/wP
         lCF4HMQMyp0wsYT7XSYhv1JrC0UYk3nPcoRkCQaYy3/JVtS7AXUmhGglvBDPI9tTqSaA
         ptXo+JLZ89VKY2D8hKoOJ/1NAD89TBAkTfHIN+qQio8g6jpjZr/QfVJ7hK6WoYbNDJMv
         BEMZfLFmBCgY8QtKWqg1yMZ5NM6X8YHlVGnuXXTeWIEU+DZ+ZTbodphI9iePrmi7SM4f
         oHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348595; x=1798953395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
        b=CpamN2Kt4IR7QeosKddNwgUwjW9lWGZSs77c1onDuqCHWlbaFTCzQ8UJfKTTWLoLEn
         aOiWtSMa6L02KK+9QEgLyCGjz6fZXrq4NT0+In7rxF9vXA+MW/pIFPNqt3nAe1ebfGBn
         EDf0qemQs0So4WfbkTmLWAUQpeBViuldWiDLKUiyGY/ZoHyl8YUjSxnrNo4azy5J+bq2
         Dj/az5NPDYXiDuimyGVUW6af8UIu+R9BHVbD7XF9LsO4TI8WMSC4bUl1bXC3P59+Ul7I
         ZS33LhOg3bo5HZzBk/Y6Ql6hVjCFHfwSPN6yDAcdB7t2ZUekZ8peSKsB1Ng3Nk9LrCtD
         WsHA==
X-Forwarded-Encrypted: i=1; AL+hErGignhjMpNAsGi7VJetGStpD4CglaVTiCn9J1AkjoZvCA5TN1Grx1zwggYPcEQnjJ3b5dl4J/5ZYYHDkAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMrVvq1qXd9SmEzlKj1CPObzN9pjYjf+jzdrv/UG9x6KSMvLwt
	In5TeaqXezGNQXLZEFVjMTIEbrup4+Gibdu8JjQZqHhdiz/WkYwcTOsR
X-Gm-Gg: AZFdTZdWVLCyZj4MK9dSmMT6FUgDuhgMYLLaUzxhqzyNdjPnSHNKlO68ilwYnEn3tLq
	nXWO7gBTHItamRNfdKWgHhMFKA49QIJRynQ3cu8WjbK/ddvsnPcxHw2woPQThrV9MVFHzyEUffO
	gh8Us22RwY3GUVRM2R3HhK79h+EyN2W35i+/Zx5w6C/MfCIBw2JanUMSylCfPhYEQrbzugsMs2p
	VkZwuJHbhs1ANeTfBBtCchAJFwJSk/eA7uIOowiwhl7ICo0mm946ON8VGrAZbrXrEKzrF8LrKGG
	ZxCLK+2JMI+OxbvJTkHqJK1c/EPCd63/9la9sn+w1Tcgj9L8uxfmFwVdcK/A1Bo3E0O267t4Bt1
	RrB5Fqg4e80xXSzTpuxG7sxNXA3D0PyKVC140lqwPUr1TzKWG13RUydbtBUwYqFAfX/wBU0ziUY
	XVYy1iVrHyMf9mjsD5wVvxlvFDFKQGO14dDA2mzXN6nsfb+R9XOtD7qGsuWHYAPMwqPdBOhSE9w
	AsguExllqq6FumFvziAVEGB+xA2F3aYg7EpsriLhBA/V9knUcI4kx5dzc/+c1b6UZO3s10unSvK
	bTpsit6hh9ZmF1Mh8ofXtpb/meIxT46M9Ja6xQkTplyye2v6jAp405BZkg==
X-Received: by 2002:a17:90b:5286:b0:3bb:7487:6387 with SMTP id 98e67ed59e1d1-3bbbaebb5cfmr12725570a91.4.1798348594919;
        Sat, 26 Dec 2026 21:16:34 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm32468769a91.3.2026.12.26.21.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:16:34 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Steven Toth <stoth@linuxtv.org>,
	Devin Heitmueller <dheitmueller@kernellabs.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx23885: Add composite input to the HVR-1255 model 22111
Date: Sat, 26 Dec 2026 23:16:30 -0600
Message-ID: <20261227051630.8301-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The HVR-1255 profile for subsystem 0070:2259 exposes only television
and S-Video. On model 22111 rev E2F5, the supplied Hauppauge adapter
also accepts composite video through the S-Video socket.

Use the composite route and audio mux from the other HVR-1255 profile.
Append Composite1 at index 2 to preserve S-Video at index 1 for
applications that select inputs by number.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
Tested on a Hauppauge 22111 rev E2F5 with the supplied adapter
matching Hauppauge part 6021095. I tested only this revision.

On Arch Linux 7.3.11-zen1-2-zen with the distribution cx25840 and
card 36 autodetected, I verified the input indices with v4l2-ctl and
switched from S-Video to composite and back. All four composite starts
captured 16 frames each of an NTSC-M chart at 720x480 YUYV. The chart
matched the generic HVR-1255 composite route. Audio was not tested.
The AV core firmware was unavailable.

Default v4l2-compliance 1.32.0 output was byte-for-byte identical on
separate fresh boots with the unmodified and patched bridge builds:
48 tests, 45 succeeded, 3 failed, 19 warnings. Both runs failed
VIDIOC_G/S_FREQUENCY, VIDIOC_G/S/ENUMINPUT and VIDIOC_G/S_AUDIO.
The input check stopped at tuner input 0, so I verified input 2
separately as described above.

I used ChatGPT and Codex to help prepare the patch, commit message
and validation scripts. I reviewed and tested the change on my
hardware.

 drivers/media/pci/cx23885/cx23885-cards.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/pci/cx23885/cx23885-cards.c b/drivers/media/pci/cx23885/cx23885-cards.c
index 95a8470..83263ed 100644
--- a/drivers/media/pci/cx23885/cx23885-cards.c
+++ b/drivers/media/pci/cx23885/cx23885-cards.c
@@ -361,6 +361,12 @@ struct cx23885_board cx23885_boards[] = {
 					CX25840_VIN8_CH1 |
 					CX25840_SVIDEO_ON,
 			.amux   = CX25840_AUDIO7,
+		}, {
+			.type   = CX23885_VMUX_COMPOSITE1,
+			.vmux   =	CX25840_VIN7_CH3 |
+					CX25840_VIN4_CH2 |
+					CX25840_VIN6_CH1,
+			.amux   = CX25840_AUDIO7,
 		} },
 	},
 	[CX23885_BOARD_HAUPPAUGE_HVR1210] = {

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
