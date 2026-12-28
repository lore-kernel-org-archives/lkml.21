Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491687;
	b=Q+m3F1bEi9PXDfFk5MV0Da3uT8UFMPZQJs/b6Hxg9Mn6YPAeGxtOtk17gWSg9ZJTVy/p
	 uYoUSJxaWtH9z0h6LUhjCVbyDZ2JfZpUPnKNvV6/SLNML/WeOU7rxdTaCBNMVgnpvWMjb
	 kPhhcJZlzTuE29jz3wyYFZLw43Li4FtMFlHUWfzytn0fSmzXCBBh6Kicz7ZnehF6OS5Kj
	 BmYB4fTF711VJfvOxLLH7R/g0jLrSdJVAEdzEuJmS2BW5f1cVS2qZ4pMqhlN+i4fBQ2AV
	 OQB+KCyvuDLTHrkOI4Wa/15rTtl+7yG31XfVCshG2UTdv6wlO7pYWItVL7JyplAhkRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
	b=miYoc76RUSlPYEmtoR6vF5qvmAbMD2cuGe6Va+z9yHi6HGKx2dIdzlg171f4aWAOxdGV
	 vD3PYXF38qsaR02yQu4GeET/zuqvIP9t/xYosTKvLlZ/UWAWQ5jbTR40NsQWSrNd9MH4L
	 Xw0lqXJWxFSHUAe0wtaovNC3Jzn/43eInWhsuxp+dauHDf5b6j3nm3IZT2pkKdvFUGrLY
	 CtgKjkAcu61iOrqbDjI+2C3AngyzkDlKPl8P8GOsZDf0tYaZE9L8AMpTVlaBnXlT+s+XC
	 awzv8VISDAJbUEc+aVWCaRQjqTHezsxf8MPtQLBX3BkrCVIuQfO6+WCPJIU9D+5rC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBQdBVRO;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E0F606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E0F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBQdBVRO
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71e022635e7so2851236eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491686; x=1799096486; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=kBQdBVROL0GJD6eTYdiI1K0zfpi2qa/dHgOjuP33plA97xWM/XOMvWdtNaxRWQ4WKl
         DJF1w+V1tqhUZ7D0eOLFdXDWKGgZRmF8MW23+lyhgEK3oIoDcc80I87NUQVQmwn2tvMD
         tttPSRferBbLnr8eMENNrBUkvLuKdLLqLL7wuU2Zu968nT5ieoVOhHEwu14i97chsKWE
         TwPtrNOLsm3ORLwDGp1iyoIQIFmXITWvljbeZsyCazKBon30GRxhKUTb5bW7cD5wz7Mm
         xB9Ez16XdEbx7Cm+8crQax+xUY0JbF6190B7sN8gG45YvXCsPSv96tKqGvwL6u4yzDCr
         jgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491686; x=1799096486;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=AiiMlbGKjLmyVXzdZWyLHxKEPHISYdLKLOT0EANAId9OQSXif7W4Ps66Vuk/sFuZD7
         2yt1aCr+3AzhEozuQtwd9t4W/7x5DcO/nz7Y0HqPrT/FQLxSoJz5Ftjyn9wLIDtjP5w4
         ER842rb6U0JwYzBUTPKsL5XLJZC+2peLckqDzOxl+9qCctriA5wOacLQqCdmY1xsDJQI
         a35rv/oRFZDfb1iqxPYDfjBUFvQWsCgwXkYXhziMWIjAY/TiEo5noCAuMp01cR3HQtyR
         JW+PpPyrDPvxT+yCKItgcESkV0h97MfQI0wva7mFvdCrwXrX7lS7XuH+KjRGazuLAptC
         biZA==
X-Forwarded-Encrypted: i=1; AL+hErFcWL5FbtLvU+JL+fcMiqQrpeMkkNtOc2AXOR1a/HJ8Z0X4h7i8fAHY04lYmMx9eUheB8vUk1e+bZk0SfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvx2abMnYyQSafPv1vqxC4/oNTsyw31arIfPUyATUo+/Jo3aif
	y1sylZF0Z+6g5qUBO6S1aMiSSX0gGmSeapKAyVXAk2dCYKJWjKcwE3eM
X-Gm-Gg: AZFdTZd4/f2vngqAXe6vVFrwRfMhRNdyh+g8KFIFLMvEGc3KQ019EfrMB4VLy/yuU5s
	/1USZQJxAlSj+X379WxnF/msQHBdDJm/auZTiK1APVQfMVoo6naqCiOxd+TQSxiykYca3NXFudb
	bvhjFAKzM2QbwJiRYj/nJVE4zJnhmwNQ/yJUxVOYbcK0kIMyapLxfogj11P2BvmA7EpNQSxLOOb
	agGggbmrGb3BT6XWgwwLWsAcbnWNIl08FxGWodLTtE8KrffE7EhxqjA+3GBpWQAi7u/dNaXGxl3
	yhaRfnKwmaXdSpJmvukQKQgHNJJnvRZtAJlniuXsUf289cFO7jeVwagNPJUvNd/6d0hjbv6vR/Q
	Qerd9VO1Wc/GHc1+fNo5vHsQPKiyLdLUY2SRdpZzCEw6k9Zu7MURWf6eQegkce6ed6TcoV+CvQ4
	aapb3jaJh4ywSAfqMBFbLrOgNNv+PdBOKVfezNwuir/m8SPce9susCUMNy5bykCyhVncHcYSYh6
	ZhtbND31Dlos5LQVNCtZinbLfGGvKQBo1AGYCbi/8y503YYg+MwfnObHdb6oKN9EcSLxuF37PEi
	wa+9uf0KN9/5MdDOoJkktBatFiEEN4F508QY/7P38b/isCj0r5g1fNhxaamWzKY9RA6Q7UnxYAd
	90G9jodn8P1VblyxjyfXlPQxBXohPYEgQ2W1DRohcdkqxfYPKJitmZ5mBL7lTOLiqssOR642f2H
	Fd29J7cnK/fU/cn49X842STzDJmhSY8dbsHY2BTtWBl6CaPOq+RBXZGrDyjuaRd6qeozCDejPgV
	gWe
X-Received: by 2002:a05:6820:809:b0:71b:bfdc:456e with SMTP id 006d021491bc7-73ac8738cf9mr15792112eaf.85.1798491686350;
        Mon, 28 Dec 2026 13:01:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Mon, 28 Dec 2026 14:00:56 -0700
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOzUrEMBQF4FcZsjaS/zSz8j3ERX5uZq42rbS1K
 EPf3XRcWLuqEAgHLt85NzLCgDCS8+lGBphxxL6rwTycSLz67gIUU81EMGE4Z5KOH6HgVL9OIU3
 F0+jbNvj4RlvMMGEBOnMaDHeCGRasyaRa7wNk/Lz3PL/85Aq9QpxWfL244jj1w9d9yMzXu/921
 sepitozoyVnKj9disf2MfaFrJ2z2KhcH1UFZTQHm4RuLBO52atyq7qjqqyqdFJ7yLpJwe1V9au
 K41tVVcFyr0H7xjm1V/VWPbxVV9VmY5NzRij2Z+uyLN/Afb7jRAIAAA==
X-Change-ID: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On Allwinner sun4i DMA controllers, a cyclic callback can still be
running when the driver frees its descriptor. Reusing a physical
channel can let an interrupt from the previous transfer complete a new
one or disable its interrupts. Queued-transfer residue can also include
the active transfer's hardware byte count. Terminating one transfer can
leave another virtual channel waiting for a physical channel idle.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch and wakes waiters after termination.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v6:
- Ignore stale half-transfer status for contracts without half interrupts.
- Dispatch channels waiting on a physical slot freed by termination.
- Link to v5: https://patch.msgid.link/20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com

Changes in v5:
- Document the retained descriptor's list requirement.
- Ignore masked IRQ status on both interrupt passes.
- Retry waiters only after a channel in their pool becomes available.
- Link to v4: https://patch.msgid.link/20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com

Changes in v4:
- Correct queued-transfer residue and cache cyclic residue before
  adding the interrupt-side virtual-channel lock.
- Batch completed-channel retirement and avoid claiming idle channels
  during redispatch.
- Track waiting channels so the IRQ handler can skip unrelated virtual
  channel locks.
- Reclaim non-cyclic descriptors at termination; defer only the active
  cyclic descriptor to avoid accumulation across repeated aborts.
- Rename the helper to vchan_terminate_engine_owned_descriptors()
  to describe which descriptors it retires (Frank Li).
- Split the READ_ONCE()/WRITE_ONCE() changes and the IRQ locking
  changes into separate patches (Frank Li).
- Rebase on dmaengine/fixes.
- Link to v3: https://patch.msgid.link/20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com

Changes in v3:
- Leave prepared descriptors with the client during termination so they
  can still be submitted after synchronization, following Frank's review:
  https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/
- Link to v2: https://patch.msgid.link/20261115-submit-sun4i-dma-callback-lifetime-v1-v2-0-fb7d258702f8@gmail.com

Changes in v2:
- Add a shared virt-dma descriptor-retirement helper before the sun4i
  fix, following Frank's review.
- Retain all collected descriptors until synchronization, avoiding
  provider-specific cyclic checks and preserving repeated termination.
- Retire pending IRQ state before physical-channel reuse and acknowledge
  events under the owning virtual channel's lock in a separate fix.
- Link to v1: https://patch.msgid.link/20261103-submit-sun4i-dma-callback-lifetime-v1-v1-1-4c5a0653104f@gmail.com

---
James Hilliard (8):
      dmaengine: virt-dma: share callback-safe descriptor retirement
      dmaengine: sun4i: mark lockless accesses to the physical channel owner
      dmaengine: sun4i: keep active byte count out of queued residue
      dmaengine: sun4i: cache cyclic residue outside the channel lock
      dmaengine: sun4i: serialize IRQ handling with channel termination
      dmaengine: sun4i: retain cyclic descriptors until callbacks drain
      dmaengine: sun4i: retire interrupt state before channel reuse
      dmaengine: sun4i: limit IRQ redispatch to channels needing service

 drivers/dma/sun4i-dma.c | 274 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 187 insertions(+), 117 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

