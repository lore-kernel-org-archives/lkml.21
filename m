Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664998;
	b=OkiB0vR9GJUQQdwJP06Oxz8mYDsctOOCtUGz/DRG1iMSyqRrvUwP4o39IueexirBzhSz
	 dZPrEe8+Gh/AEbYqn+pYWjxdpyetXRAh6jpXlnzEZ4os0sKEFSDylqTAgMHMvXBQNRg2q
	 v+YRAFbmhItU3EOHXNz/Z4fXL4vPoBKJo26cs5O3pXG03Ff+q69GYFuNaKZGc79h4kI2c
	 NBvLNiWpCQldTPxBXtx0Ea5IXLPowjKecTpsHzni5HQ7PtToO/gPS5QwOHbueU4Yc3TD9
	 cTPXufckF7VJvsNefdDc/F5Xr5BUnkgTK31RWKLNf7h02KsPCVS90+ugeWffd+p47sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
	b=WcatpgiXHDmrXv59/iC8bpFCC+uzUVdgn1zUIXdBKr1o15Wlogtr3BVo13TvTr87I/Ty
	 ug4JEDUyooM9MoNEWntWX01teCALQdu4730Zri4w+W8iBS1NtbZrIzBTlmjRIQTUB+NPS
	 FHD4Oyv9zy8DbMnkssWlhazFC+ZzHtFrncmCjGosZ1aUXBsb3ZyWZikYnN/hgHWy+NZrQ
	 QS1yvM96L5Iy4+MoLhdMria3ZGY0VG8bCRv7b82GHY3KyrR2awkzgqReYl4lp3HDHAYSC
	 X1jzl6vTcJitPeq4LEOphqIj4+cV1EzS9CI74FMB6BLC9qBxouCtk5n1fpozMXE0oZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpH4Akcz;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5445606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5445606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpH4Akcz
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8643d4fae53so1037717a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664997; x=1798269797; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=WpH4AkczvzpzlLtdoutfO2OIWMydnC0aWKcuwzz75Y+Hz8FrzvCp/6Lkqe43cHj1Vo
         aoK/Hmf5jVs59vkSlFM4J55Q0CXTUHSw0yGVH9zsMoNBwketJAsT+aNSYaYgDtmxZPE3
         gRMR6d3rf1+0MNb0+NLVk44prxJg5Ur0yWKLi7CLyjjBI+SRbtMx1aX63r6nZNA8BnCu
         /+ChAfgjTcQdAShBby1THgkrlN6xlr8nmr9Ju2Nv0Vv7bG/ioEYhnUhxI7TWWhh6SKWd
         8v/C7LPjpkoieiEjIKZT0h4u2etpTZ/SfyFXy56oBFebtDcVeB8l2v54Q60pdQcMwL/X
         hV1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664997; x=1798269797;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=pmmi3YFSlsqBm13USWYv3x53diWBeIqJNRoVur8NG7cU+GZyhrsSmacKxw92wDTDiA
         Jox23fG+yjxkkm5Rchthvzy96rQTcAp8tWwGWIXTH0qqpl+O5N2PLarv2Z4haBMYic/j
         8g0hdX8YtamLGyBsGbEHheHlCc+xnq+A68pSJoOKVJ3vbsUjQfx11jrUsUa+1eqY5aYl
         PL28eA+FlTnLW2I2U1ScoIX1h/Gebs+4Ov1/pdg1fwYQaTu+obEgIt5n5y16y2j5lrvb
         t00H5p1aMDe07RivqV1iCovqV7Da2aflAJxxxwm8tml2VOKnRnnG16ovL3uFFupw2MB7
         Avcg==
X-Forwarded-Encrypted: i=1; AL+hErGzfoH4X+KbOLLUMrOu5HeC61MvdT0qR41CG410KkUGWOxDMKA2EuSh6Ps0eEqO+NIDxTM72bf3J2+fX10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfE2j0hIEnme+0Z8RId83/ETsVAmFvg8+/DfevSwStzKce0Ej8
	3Xe8xTbU8x2t0NYFjKzFyN73zTYLpAP2GGhbW2joNBuJnxAc6fzdMvjI
X-Gm-Gg: AZFdTZcZIjAN2D6E6u4u/edhoFDA+J44ycTJUk4+WZskT7ghV3AD4+3Aj9HohfkKtuS
	5ngnOC/4AhGi6kTaqlmKhxXSuOFXdaQj8MZZ1yFgCKfjMRED69q/9RCrglDWdln9AuC+y0yan/m
	HTRfCvzKcP4Q5oos8VPEjOQ0L5A5anhVBEcHXOYp/+eg25pHOsyaxLDOuoNAMc+ptNLjk/4yYbR
	q8hoAVTLUB3UMWSVIlpL4BmRYKRYk+8oIRabWdpTcg2OxrxrRtYZFfffLwWj9gyM1e+yW+evuop
	o9dOWpTRzwR4ONTOst46DTAhhtH+9qE7ZHPfw8WGVxjxvWc6MktvkeJeS/OXyVC2d5PLRFdNsgO
	Rj5wS/4KA2e+QwHFAZiT009aa8oug6Q8ugq/Y7FVmJvy1+WNtjTFXDbOzC7QJcu6hfWB5TxxJBZ
	e+SdtdFFXjygpeBjR0pOZFpsjbaNge4QXlYeDljad7YRv1SudGgcJXxQ7PKQoParKButTu8o2DM
	u3pJoyPumAKwsHVx3Ae+WYwWj2vQz5OAgki0grOGEheRq0WKzSdz9pNX3utfoKAxyEVuEzqru2W
	WIOaeMpMQSeQlA4I5FwA2wM/no1IhX7gokj2Hb8FR/v6vOGbRtYLM4eJVF2pmjkPprZ2IheMW+U
	yoWtCVYdNP3rNd+H41dYJ5lCwnrj2xHHnwJg0GtpMDy95k8vf8lvYh+HagkRfdrTpFdC30pqMf5
	JrAe0l+8OHXudIHYYn1NCGdFVY1oV3K9Bajv3lRmQHfYiqO8Wux/LPlZqYC4T2p9vKb5dGk0ElK
	Is=
X-Received: by 2002:a05:6830:3149:b0:864:5046:a412 with SMTP id 46e09a7af769-8664e5a36dcmr373500a34.10.1797664996682;
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 19 Dec 2026 00:23:05 -0700
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz0rEMBAG8FdZcnYk/9t48j3EQ5JOdkebVppal
 KXvbroeLHuqMDB8MPy+ubKCE2FhT6crm3ChQuNQg3k4sXjxwxmBupqZ5NIKwRWUz5BprmvQBF3
 2EH3fBx/foaeEM2WERUCwwklueWhsYtX6mDDR163n5fU3V+gN47zh28WFyjxO37dHFrHd/bezj
 gAdjefWKMF1ej5nT/1jHDPbOhe5U4U5qkrgkELTSdM2XKb2XlV71R1VVVWVU8ZjMm0X3L2q/1R
 5/FddVWyEN2h865zeq+u6/gBe3lyF7gEAAA==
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
the active transfer's hardware byte count.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch to completed channels and those waiting
for a physical channel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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

 drivers/dma/sun4i-dma.c | 256 ++++++++++++++++++++++++++----------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 170 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

