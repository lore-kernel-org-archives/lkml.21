Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449776;
	b=VRmD1jz0VbgO/zOtadAJYbX+gkZIymQr/u2TrBCT7zXDITnaVnTaS+aX2uBPvehwCGT1
	 LYNppGfIZ7m968S0oM5TXrJUFFbFsHg8Cca1ELQrW4s8Zp4U8w/A2f4aIGfzYqs7esfg0
	 xUWi655o4twRSQenKtFItIqjWU1KKnc5b5h7Pm57s8KGHNCM8O6q1fAdjdF+jHxMAazC8
	 a0Zc/ajfxSLugZRpo2J3S8f1aj2sfNAWwj58aonJ6RkhBO8R4IVpPnGuQnd4IWhlT9K7Q
	 /7YWa92IQiD7ZvBuTp59z26AgkBNs6Eoj6YI7Tg0F3VQoTwX7wXjpXIztl9f+5F9cZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
	b=4z/I9QCnyNW34+dcdf2D9m4BNL3Xr1MY2xt584eSsJc7bTyns6H97TesqqHhVJXIuhA8
	 1oPu5kw/p/1xAii3Lqa85nbuRkAbHBj6ynCHmrXfc/8KBKyyYQzSfVP8BuGgJZ+WrV3Mj
	 jeNwJ1evks68YsUOX6sT459PxqlvHCbDPJU0A6dTWCDF15Nzp9nhoihaHVKVqznc9GNA8
	 eJ0sx6nsEi8kqc386BnAh2D3Aedu6p9Pi/D/aK3uKr0wGCqHW0RQgTOQtTgomMr6Rc9fW
	 FJpdaFJp2eJAGWAhyug8XKn14lAFWhiFK8hRC1Gcs1yVHur/4b9P2yI4k9NjHBos4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8a64BOK;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0645606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0645606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8a64BOK
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862a5b64755so922802a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449774; x=1797054574; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=t8a64BOKt8E9DBkYUmc3gd5Cq2o2wk4Cqq5oXULPB1Po4kRgdtrF33NkPKHIgHpA61
         Bo9kcYfs2ViMEHmuuJqxYaz1JFraoe4NlKUUHqT5VQuXiM4cxyv6xryq4zbnnArSbEjv
         wyV4wsWYcBSwXkHeVK562DXp+GQql8nkhXbUc/jvKCGTIaELJjduJyQFv/RVEicGsra6
         Iqm3PgkK8gLMG3dHaf9hgbL2XudfjFxMOMkw5xnZ7TgK5SqoAGxgMYskin1GW8KXfl8l
         VDJXp0t5kWpLJUAX9HdbMMWIfNV572dlYp2qRIMhhafHhUrLTpVioUPQ1UifaGeCtJvG
         nhew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449774; x=1797054574;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=s6MZx6hemLJjLs22FqM0RFXKXAXkyRnkT3knbQ8B+F1itmCp15TltGVTc4s95smuT9
         Q+3wAa5x3B4OI9cAIum3vQJftXqh3ouJ61eWEe/cwnXYdAL7nXom43BI3aqinhvmn74u
         NNzGf00gd6w4dqe5wnmmSPZTbqB3pn9Ydyq6k0CrL6wKGmv8jpKuge7EdmdPRRRC1L/q
         ulWchUHJF6lmj6ICqMPxb0WNBO8vmv4YM6wciOYFsfdvSt1Hpr1IhFKBMxdgt0vkZdfY
         /stFsv7npV2LJOiSh2xopsUzy+1OTR+k1qX0truBkOWvSfxYK80/3gVxd8kI3u5zWolx
         ZenQ==
X-Forwarded-Encrypted: i=1; AL+hErFs8SrgKEKkSXOB0G2V/6xzwF/76EstXgbUB8jpL10o5suA+Y+/OOi6FVz/riwgmS9YYT6UVx9vqjdsQn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j6SjQ/9TczrpH6AS0ma2J2wLo0FR1D35A+2iSoS4SGW9twZyc
	b621sgwRiNZPI18mM8+jh99BA67snLkkhlvcUCCemJTeEFp1Tive4vij
X-Gm-Gg: AZFdTZfyYsWFeualgOwHUi3/LCJWC+sCLPtHbRdja8XZ5G0rd/uTfhMbi1BZdZTQuFO
	x6HsihVA4Tp+CzTj2hAFhheIXUqB9jIec/g8tG6ZIfEjv/3h4I9gFraIZ7uykNglvO/LZb64BJd
	zmJvjfmO0iEQnIqDdHOFMkjww+y9yylhsNFggtEkOgJQAglBF2AvclgVWldsWFtJanL1b26OaAu
	krPpV+yHgIl1mnflHXtMpLIReCAwME613xrKfb0GYNMEIe4GVCeliIQcxokWASNVofHJlse7jaE
	9wh41F4o46SO9WODYrmpAgKFQiuPNGDASQfnbuY10bpX7DkcOjxouI1RM/KJ/kCfKXCxFol/W90
	EM6PHvipkQaC94V+WtT+99+eIb2dCfRlTk8XwmmVU0++2tD4T2DK0YQscHH3EnGHGfTr+AVMOvE
	hRoSfqnVUxEVvYnWbUgiEMlZVtd2CsRYJGtm4CuazJxt6NEaDyyuy6qmsoozuUW+9QT2HFTge01
	5ilTBIBA0Abwy+rgcPaSfPRM/5fkYlXzCoHHm7d6HhzZGt/TBJpAZgWj/5KxKObWU7vAgMvj++w
	BLf178vhgZI0Ykv/CTuPxWSz0Ho1RzFl96n5DaCgc+423J2J3Xa6PtUHjuXcC7n2F62VJADFo2z
	xiq2W3TKR3OzWTsSzjXHBiuk3l57z9ZaC5y1y6CQGxcoTfPVY709gr6CTgdDF+wjUWm5kWSPQM0
	A0IwFzG/wnQ3/N7m/ihZeVZpLsS2Fc/xDtLZkF2lGrLTo9tPD38xqwfA4Y+k0CQZ27G/LIwV1D1
	qkk
X-Received: by 2002:a05:6830:2b10:b0:81c:4784:a5e2 with SMTP id 46e09a7af769-863f89e1a04mr5668768a34.6.1796449774585;
        Fri, 04 Dec 2026 21:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/5] mtd: docg3: fix spare-area transfers and ECC reporting
Date: Fri, 04 Dec 2026 22:49:26 -0700
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw6DMAxEr4K8rlUSUH9XqbrIx4ArkVRxipAQd
 29CF168mXneQCgxCTyaDRItLBxDAXVqwE0mjITsC4Nu9UXptkf52pkz+ujGDmO0OPBKgovCzjh
 F6q6H21VD8T+Jjq7oz9efi/wml+vDurBGCG0ywU01mrM/1wu0Ztj3H+kSxUmcAAAA
X-Change-ID: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
AUTO read can return ECC bytes instead of those free bytes; an OOB-only
write of all eight free bytes is rejected. A later page write can also
pick up stale spare bytes instead of the bytes supplied by its caller.

Use the selected OOB layout for reads and writes. Retire staged bytes
after a successful program of their page or erase of their block pair.
On full-page reads, correct BCH errors in the buffer containing the
affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 266 +++++++++++++++++++++-----------------------
 1 file changed, 128 insertions(+), 138 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

