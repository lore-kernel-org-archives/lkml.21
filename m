Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638983;
	b=Az9Na5aJbDFCEKcD6oYeXg6Ps4t+1A5dwYSkQq0qhOpOQZ7k6hs8TNhhEg2O96ssvOOG
	 7wm/fewpgaAXt4I8OcUsPkBxtIqhTaDWi/CJxOzT6JRiNxxZ0BUwvzN8d9SmFLb//N5wg
	 vvEt37utSkkJ27Hdur/jss/eGPRbJk7dG2zJnBlc2vRv2lBjLdaTlG5EQ/euOo2mh31kv
	 D5NPep/hvzxV4kRI1a1eq3B2iHH9yY35tsiJACnLt3RZ5DbQF/gKRBmSxq0PyKn0tAg2A
	 eALdbQD5VXmGRYAdA/c32kGvKL/FgkGIZz5TBjRe4LAV4wgwflsAF05rvPnt2u1bP9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
	b=jSPUYjl6lFhhr9ZGmRu2yC1U0sDOtRrKVVFt+xk6U+quuC5oy4lzRZJ/BFL36MEbbq06
	 B4UNpd+EwNT4pObsnmLcJpKtD2Qd1ok20eN0c6SRjUXv0+cfz5eNIQfFHEZZ7Zo3TbeXU
	 u33re0inmt4d4d72mt4ElfrqKu/Cwn8xyi5uFfr8vXdJZSIEPRT4HLRKToqm7YSe/o9JU
	 EDRTNBXYoSBtsmA3hQedCulguWAqloDsvV6UUAFwkxP+I1lVb37zzbs4dUtkjwtGp8Wi8
	 tJLXagfu9dPezYTrRErAlJTikw2Jjp4VSqryj2uTyKfRJ/VIlMkubJqrn3+FhERsoJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arBzqPuP;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BFC606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BFC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arBzqPuP
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so3189304c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638982; x=1798243782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
        b=arBzqPuPCjyce9aaQSe6yZDj3wALrNmh5TeE5PSioIZFqqF6UWgiVVEltHrZkxVQqP
         iEe7p9HyOVckv2nuH3k1m9chNE0kVGlVIh1QHIZDOTukuHL7unNkQy2GbSbEVpxn4+Y2
         RgQ4r5qtirgnj8zS7lQA0UArf3D4euGQzvXesQESsC2bDCEcz5WgZnAU2VzMTC33PV1n
         IYPZrdY0fsmsS1T955JIwtUOo5yhibggoK7SeHDmuG6uktJiNrOuJK8a5j0frif2JaKL
         dFwGDcEoCiMNJAwrg1ubdEllCOmbLPv+82MwWxJgAUSPAbkSX5Gr32fdy41rUTVD5zMQ
         JhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638982; x=1798243782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
        b=KiRMGeDLTQSB8NVyNJhnAbkd2TUaqoeJryLtHJQ1RRKbX7M4M3BzZ+xqaTz5FvMBRu
         wcT6aGyIpArtWH7LVd4t4qhdbpYlqV2NBwsgksVaxWQXkvD9IuOfqj2yWpRyMeSKt0v8
         RRsMl6Se4jqebfnnYuycTAu1Uelg+92c5S0WqFpSxT4lpkKitqrcCZ/A6k+h9bs7004u
         e2vu1FY+NUiDHbsJN7XZsywPPBI2keCi1U2Q5QNSZwrlKCc3lClAlk+OfH/UYe8e4S64
         rZ8kwq0opwrlAGQHTZMwFNlK31wiFYcJI13yy/bi/Kk3kdFglASIGvqS7DY49mvm3kUZ
         zkSQ==
X-Forwarded-Encrypted: i=1; AL+hErEjVLjkT4jBjFmBdPNQeqSCodSIWWm2wDN1An2TZ2LqrkknDg8E/F/bKaoqPGniE2DIqUf15IstzB8Dzgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzjWptxBVI84XWQ+B+idzjS4/To3xtLP91U/VpG+ZjxeM3tmVV
	sQggGkgrMi+URn0QwYJFjdfuWfP/0/GMEOqxgy7bKcgyLNJR9cE6dxy9x9qzi0moqCg=
X-Gm-Gg: AZFdTZdlV3WVOk2Vxnzv7dJP9iNwyzF00g1p3IwuG1a8cy4005z/sMHUFsfrG3rXRAY
	gdK1DghMDh3ZbpYoFrBHPTiHsqcvC3gTzjdT7aqu1EB+aFjoC7kXcXDbE/tmJuM8kaINasa4U5h
	Tro0rYRU3wfEmzJj5qNjSTHob2oHsNP2hlzmPABrlLpxFYkeXgoL0snR+ILDFJyJUi3/FhL5Cm9
	IdGa6sPS7u9Z+LRICdbHAZ3L5ZaYuFFMlOAaU9sSW1xtOk9H+wbVO2A99AyqsK2hhb6AoBJNJ55
	5T8mJlrXTetL8lJwv8QjDouNdJWw+tebBYKC/4j17fcciCQnZ5Q/W3SfrzPyOl7AYNexo/sjDRf
	nP367nhV/ageV5I0jitsj98n4nmS9ciEhS9kJ+7evWP6roteBVcy1Rz+3DG7cgzB2a5HN0DI1sz
	p5sCbqcNI8sF27aC5zCfK9rbf1r0KpzIQa2KC/6yStG4GLHeWzuwafYEdxLaG5H5AzOdWiA12qh
	0Z73trugDLXd85Oj8DwAHE5C+dRpJUz6qHxIFIGfVDFgBogjX3jQ73d+0HHSJNDbIqR7ogHIdna
	K1tw9OaD9i5iVrtI0jYiWPSNMpfyJTmikUJjC3bSUdv/Fs+FHmFVbnup8CJr1ZUSsE52k4r0k8Y
	BjFTt/D8fX8I=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1c1506ba29fmr330874c88.21.1797638981604;
        Fri, 18 Dec 2026 16:09:41 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:41 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 0/2] fbdev: tdfxfb: Preserve strap bits when booting and enable Banshee
Date: Sat, 19 Dec 2026 09:09:22 +0900
Message-ID: <20261219000924.53230-1-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Hello everyone,

I tested tdfxfb with a Voodoo Banshee (16 MiB SGRAM) as a secondary card
on a UEFI machine where the card's video BIOS does not run. Enabling the
existing BIOS OEM config table boot path for Banshee revealed that the
card was reported with 8 MiB of SGRAM instead of 16 MiB.

The reason is that the BIOS OEM config table does not carry the board's
hardware strap bits (physical resistors on the PCB), so writing the table
values directly overwrites the latched memory and PCI straps.

This two-patch series:
1) Preserves the hardware strap bits in DRAMINIT0, DRAMINIT1 and MISCINIT1
   when booting from the BIOS config table, and masks them when checking
   whether the card is already booted.
2) Enables BIOS-table booting for unbooted Voodoo Banshee cards.

Tested on real hardware (Voodoo Banshee PCI, 16 MiB SGRAM, Linux Mint x64,
kernel 6.14):
- Stock tdfxfb: card unbooted, /dev/fb1 readback mismatched.
- Patch 2 only: card booted, but detected VRAM dropped to 8192K.
- Both patches: card booted with full 16384K VRAM preserved, full 16 MiB
  /dev/fb1 write/readback passed, RGB565 output and fbcon on tty2 verified,
  and module reload no longer re-boots the already-initialized card.

Clemens Zangl (2):
  fbdev: tdfxfb: Keep the strap bits when booting a card
  fbdev: tdfxfb: Boot unbooted Banshee cards too

 drivers/video/fbdev/tdfxfb.c | 36 +++++++++++++++++++++++++++++-------
 include/video/tdfx.h         |  1 +
 2 files changed, 30 insertions(+), 7 deletions(-)

-- 
2.56.0
