Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880038;
	b=puIThCIBrSU8cePoAluPEtUwOUlbEEEzbneEv0aSgft1VVRb6kKhT08HQ9aKpdUTrD58
	 XW9/JWMFAyjZ6F9FM/ItkBBNC+G4fHz2h6bAFUXZzvDodY0qPb2eLJlsGElnbeeYIeGa8
	 3Xrjbs21KQnC2a/cDh+OfRZSqnYHeVwWzAbNxrINPfH3m9SABpBFpu+ORXnL5rLvXdvw8
	 ZOvNzITwa7fXbKP2dliNyz5Y+jVRoHlMPCXNu1kBV2gfh5KrwrYejqbfqk1atlzTDnwIT
	 /DchVm7rL71wopSQ+aV49cum4yIhAZdTi7lq+HPlYDTrycNc7mqAIQsm3IOvqmwRh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
	b=sqSa9L6dK5tAZlsyhW1T2/0/oiio110jq5UJQ6s4qJxC2j3efNsE/iWXUwEsk3/Qax6F
	 m9ZFOgtz73ExpVp70zF6KwvZT6YpfnDJCl4LKnVd1wPNatWF20SaJwcMf7Ngh3uvRlM/M
	 ZatKbF6/B9jJiYnwWfeH7saSxUBw2X3iXyHuP6fo6nJNRkIPqN5mWp4b3F/pokBY+A/VD
	 Wq8xgzH1KGgxQNoQE8i9YJRtC2oHB8FICc8QNz0oJx1yVD0x54UsFSa0nB6L28TxGSx9G
	 wHPyCRMHJuO2AP8A4CTfnf+koYxyAourYEOnwuxO5PuLSbaCh6B//l1lg6pRh4G941w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p67uOIL1;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A14606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A14606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p67uOIL1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso3468314c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880037; x=1797484837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
        b=p67uOIL1PCIuuNGxpgPDJwaKLK896nkZ8VTrBPnfl5amNblwnhYermDWVtTlON9bLp
         QDCBZOOKsh36dXnGl6OAFd6uItDqt7V8V/VIUE6wv7WQRSBDWksIb/pp5T2Djlv/DuGm
         1H7be92lrPBTDzGBU3kSTHimT/Q0FiF0qQLRrNvf6CqFlrclLgZqrQKsfGdDdgoLu/BN
         jet3aXBm6cTcjNUelirt+wgyyZ05yNvMK2LiYZUcE4d17YEht7/9ZTf3M7h6UG2Warda
         ngAyNSIoFZkwHIkslFX/ETeWbVVczBffXuajZ0PB1T015DJQ5PqruXFoGvlM0snjba+z
         mkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880037; x=1797484837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
        b=zYI9AFLb9yqI3PrOyyzsaN7dfjKzhQ9yV0LJ8StHE+wZk21vXDVbe8W9XeqFFPMebG
         L2Oo5426nA8/LiBH7M4fYuqFmoGUJf+xdxEFs0dZMVU6eTTHUAtI2yH+ZqzdDqJe+fuB
         wGTIWQvuvAYuq/ZGjHhwEEeV1T8iHNazNYoY6EE7DYEbaKN/PYdRLmwoDK29e4mEnLPO
         OPnKRS+rNOjjwsjklsaa3NSoNauj0WsH0oliKcxjJZ0xhfrCvzDu80ExNeXARmotm18M
         721PSz0WH4GSxvxvzSwJdj6WRx1reR+fWF2JgEYuveImMQ5cqj2aN2sNBOjRGhX9HQcy
         49yg==
X-Forwarded-Encrypted: i=1; AL+hErEq2RUNM4M7xnoIgR8BSMLn6Tlqp/2zx68Zaks52dSeYlmYrs6QYDNMG4wgIKlCuolh5SDU31J1SZNb3X8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzsHYOoZ3cUTBTm6dcGptvkUNe0bea/vewXdp2KgjD+9I30YWW
	jGJi4rYA1+0KwgMm1EiSv94pFiOyi5zf1DVCA8qwTZJFTW9NmaN/Udd3
X-Gm-Gg: AZFdTZcFKll8pcJ8ZVpFWPy3nRsfQ/ag3WWZKxqtYXE/LPrx4Scj9klCsBjr2WzNA/y
	FWqZzovBwKS8tUwKvot2HjUbIceKUZxJMAIRchuwp7gLPqCAw2SpGHm7TlpC7/fZpWdT/B4NlZc
	d3SyAQz/QSh/b+W8e/p+JpMSee68PYRTcUyUAzIMqnxePXg1hohCmrDA3gsnYwluLHLVWAF5ZJR
	73GSW3Ms1zSQ/hSdoGA0oCHsdzwxFfHjbYh9aO93BxcVAKdHhgydhaAGslbEPPV3WDut1CceJCm
	UOU+y/RMgix0fchoVtnFy7jbFv+fsGUzX3818lAl4tfz7AFVOXYPOUGDHLWH8kleiQPGihoaQY+
	n24WP13bMCFbe4ttNS0cyZ6r8xT1A+dpaPD6faDtgMMzg7fPIJ7YmKQ3kBjAkFYTcWZxwmkYaEq
	1/FA5yxdB7Fe2RpwcAB0HEfxNKo9C1cSGCdhDPgQSMsJNWCzjFldfN/HLqlxMsMdm+IbZJVFqFS
	4QjVM79DLbUlReN7lNskM3w0Blmnnpy0IuvPzF4THpRGt2TSfyXdjGpjnLnbIO6CgyavVDqeSR0
	tCgiE+dIs3sUp/2MNDGeHvOWi2W/vKqvi8vmYeb4QA+lbK3pg5VYgyhui2kqPfiUdK6Gh2oJ2O5
	bnQ==
X-Received: by 2002:a05:7300:4f26:b0:384:b001:4350 with SMTP id 5a478bee46e88-389bc5418famr4635352eec.24.1796880037028;
        Wed, 09 Dec 2026 21:20:37 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:36 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 0/4] platform/x86: hp-wmi: Enable OMEN 16-am0xxx (8D2F) thermal and fan support
Date: Thu, 10 Dec 2026 10:49:39 +0530
Message-ID: <20261210051943.20472-1-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds platform_profile and hwmon fan support for the HP OMEN
Gaming Laptop 16-am0xxx (DMI board 8D2F, Intel Core Ultra 7 255H, BIOS
F.13, EC 75.54).

DSDT inspection and bare-metal testing on 8D2F showed that the Victus S
/ OMEN v1 commands are supported (EC0.HPCM at 0x95, GPU thermal modes
GM21/GM22, and fan commands GM2D/GM2E/GM26/GM27/GM2F), alongside three
board-level quirks verified with controlled hardware tests:

1. no_power_limit_reset: calling HPWMI_SET_POWER_LIMITS_QUERY (0x29)
   with HP_POWER_LIMIT_DEFAULT (0x00) when unplugging AC in performance
   mode zeroes intel-rapl:0 PL1/PL2 to 0 W and pins CPU cores to 400 MHz
   even after reconnecting AC. (Note: David William Richmond
   Davies-Jones proposed an equivalent no_power_limit_reset flag for
   board 88D2 in <20261122234351.278694-2-david@exultantmonkey.co.uk>,
   not yet in for-next; included here as patch 1/4 so this series
   applies cleanly standalone on for-next.)
2. fan_auto_speed = 0xff: GM2E writes SRP1/SRP2 (EC 0x34/0x35) directly.
   While EC 0x63 is armed, writing 0x00 freezes fans at 0 RPM up to
   102 C and omitting 0x2E leaves the previous manual RPM latched; 0xff
   immediately hands control back to the EC thermal curve.
3. profile_keepalive: GM10 (0x10) arms a 120s countdown in EC 0x63,
   after which EC silently reverts EC 0x95 to 0x00 and clears EC 0x62.
   Following maintainer feedback on generic board-driven keepalive,
   re-applying non-balanced profiles every 90s (and on resume) preserves
   EC 0x95 and EC 0x62 cleanly across >165s.

Prepared with assistance from an AI coding assistant; all firmware
findings, patches, and hardware tests were verified on board 8D2F by the
author.

Megh Rana (4):
  platform/x86: hp-wmi: Allow boards to skip the power limit refresh
  platform/x86: hp-wmi: Allow boards to override automatic fan target
  platform/x86: hp-wmi: Add periodic thermal profile keepalive
  platform/x86: hp-wmi: Add support for OMEN 16-am0xxx (8D2F)

 drivers/platform/x86/hp/hp-wmi.c | 103 ++++++++++++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

