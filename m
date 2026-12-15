Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375351;
	b=kyTJ038UdYrauteMt1Jsii5vanyJleYoiQ8XQHOrC1xkmwA5cn49l58a3mZa5tqxYkcb
	 BCLpe8hm+HAkNRM/nw8vvDV9szfs+Od+FpNjj2VZFPK6FsLD8eA96J25SogHmuXsnRTcT
	 +f8gtrIyM3aX51WYIYxWG3MiOwjwmlw5frD827p5jOgXKjs37KAZEkSZt073X1TXYxnle
	 jqhDsmPLG8wxDCxbb0263K0llSydo86N5fmHB6S6J/94qMRLNU7+txdO8LAt6u5C8L1/J
	 FLWlDXJBEE2Ij2soNZ2THM8JwZQBRFmhNZzziB6U/VfmNkqzo/3r+VvILB2TU8QvMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
	b=qxAp/HR5TWQ49KfB5OlOuHzXhWF2U6UYhs8CFW2CeYvDjBeJXTCqsDDUmOuarmyQaq7c
	 Gb0lcLoW52/gC+yiWEka0QMcHDz1kC6kqHSJOFK0AMDKzkXO0/oY8iPAAQYyo7Ley1df/
	 vQsPEJFgIM+N0zxvQMdAE4h29bHrg3MHULO0vwQ/LwVI0Wosi3y475/waY2xOFTH9TLq8
	 RYroeliIFMOp+N3WwOJaNfLKFbNCmLbAunopziamzQTBOz6Jr4fAeMQ+7PzfOV5nmCz+E
	 FNDc05z2fTShKkeLYfXjSuy4OIq1ay+Fb6uKV1624fc658+xDWDm6EAdrUCr+BNLnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUrgZefU;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636A3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUrgZefU
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-580417d2c44so823773b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375350; x=1797980150; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=uUrgZefUkV7T53yGIBKoxbj6KR5GMl56WTDpJuVdtUv0Egmy6rNDaLyDcMlV54hELE
         DAJnDSs8RZOcs1uF1NnJNYGv+qRzdDo2nrmO9Y3Lr8Y0fLSKxsxCynzkfCYA2iJeJvaz
         ba6Pgq0DuMfQHqkr8rU/fjod6EjoOc1VUtUiLpHMIK5evwahP3Pbw3TMXUVcP//bsWYm
         frlwr2bqhdJ0gB5//TMjgQK3EUAZ4uD11ikLQQA7oIuuUrR77H7mtHJ7YklfQ+jyxytf
         clyPrVG/cNx2hMxOQAOwFDCzLTjd5WMeNwyGJIX6itDpFIDxicm0Izc5pNyq6kLYRjnx
         jLZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375350; x=1797980150;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=BGyBR6BttsfzpL/twv+112ZWlI8GLlNGBgSXCv+5LjUNNM/PKOVi5JbbM0w83aF5sh
         sygygmEdFd8TWGfqSecVnEhZC7rZMYNW+Y7kGTJu6FggoZFQkLEcIE0N7M9CPpBSMkPj
         4J6rdMZqpRXV46jCqb9xFB57yhud/jC3VLY6S59B0RZKLrlcZi8kmegwvsmUehDd4oO7
         AisugdBN7CmFrKprab2QbeXkDNDYfy30lby7NkZlInESbpPRP9Fv4piS+QzEn20o4/qj
         HG5UQw9VeDUR49++ZOmz+6MIY3UrkfiHdamFhf0PWQLM2++eGClmXQR/MVA/P4B0rCHs
         5XMg==
X-Forwarded-Encrypted: i=1; AL+hErENv/+cjrpAM/lY69VcREyslKNrDPluxjsR7lQ67kWXaDRXGPe0WFjJVBCWc43Pi3ND4QpgEsSY4HR8qNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlLnQPhjc0gwLRS+yOhJ+nqdwdhwU0lfHL/u929OhFM6s50iWf
	VY/MrK6sMJ1R29GDBiHpRkGN1O/nc3lVmUM609o4Qinf8ghScG06lLxF
X-Gm-Gg: AZFdTZeID9gHmodPAVGGzjGL2oQxtvxsaJVEnnLi1WSGYn/jIs7y2gNtRh5J4ZC/l5q
	+hwhWeAQk8M+hUcIZ2HtNA+j4sg6vKmkScVYLzalUBpEuxtWfQyyocZYih20aClHH/779wmYH7V
	GUga25zSvStILunfzycxgBbPgh9mCXIi5asHECK8qitVF5IDvKxMyjhJZb/cpXQJEh0i35+SCyl
	6skxxQnIOki+ecG2ldfW05YHtWO6KRvo37GhgWC51jroDch8Wwe0LX3AJJ+blNCjxvOI5vrbS4C
	ZEkrwLCz/hFZ32KZh5JSdjo8qNWRITj28w/2X6d4I9734wjw6BK777ijZuESwPhYTRzssCPDq/z
	4F6vD1T1HXUjjkUbVQ8U3iO6FYJoJTgt38nUKY9vFRqwyiwvtidk0eoUJWi6me2Sw9IebcbLjNQ
	8jz4izJQc8/BSZFEmt92c8zSGM7JLYf8A+NlwXajJGdHa6UY/PeBFsATwhhYNq9/6wqaPfrMLhT
	0HO3EK8PZhO/YGtzzmdb4AiB9UadNm44jK9RpBrD0xlE8zWelFIkv5k29y7WLSzzEKDi9VY6wzK
	2gYFgRR4XmNOqwwv1aCWIMjElZv3JrvGpGrahw0Igb6s/p2uFKFzOr8y6t89XJ6hOr1xdZRn04g
	OT3s9n03xHXPcz2PP9YJ2OOS3HyZRIET40zjAIwJuqMpMc9W72xRNESL/fyhz7GzRxJNIg+3a0F
	gMNCnvHUfkO6pVpXqWa5M9K57r67E8qIY6MEH7uADb27JfVr8dUQEwy2U2LJULPyyYHyVqz5IUL
	sx/Cw==
X-Received: by 2002:a05:6808:150a:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5824257400dmr258752b6e.13.1797375349717;
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Tue, 15 Dec 2026 15:55:39 -0700
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz4qDMBAG8FeRnDtL/pioe+p7lB6SOKmzNboYK
 y3Fd9/YvcieujAwfDD8vnmyhBNhYp/Fk024UKJxyKE8FMx3drggUJszk1waIbiCdHOR5ryGkqC
 NFrzte2f9FXoKOFNEWAQ4IxrJDXeVCSxb3xMGur96TuffnKEv9POGbxcdpXmcHq9HFrHd/bczj
 4DSa8uNVoKX4XiJlvoPP0a2dS5ypwr9riqBQ3BVK3VdcRnqv6raq827qsqqapS2GHTdumavruv
 6A9eknpyYAQAA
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

 drivers/dma/sun4i-dma.c | 241 +++++++++++++++++++++++++-----------------------
 drivers/dma/virt-dma.h  |  28 +++++-
 2 files changed, 153 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

