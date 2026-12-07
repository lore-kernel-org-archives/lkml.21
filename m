Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681474;
	b=RxNA5vsS9UyA1AVr56ROLBZ0PR+teBMjQmsaSvLBXbJeWS4z1weq/vKKLzBIkX1DIMt4
	 m5nvEFZmn1GBYm483wiwpghFP8zu6gD4ZUfq6qqmafvCzwpDeb+6oqoc7nxZ3GbWzv/+3
	 hQ/wYQ7PrTSh0fDcawyipXgI5S3Yo/cyLyPZxmyzOqzzTyv0Ru8kdCwdijMxYuzH3i91d
	 kPYsz+3kl06h9ftdrj5OQDEDz7cQVML42OAa2sP/8fCP0LL8iKu/8HkxW/4ZRG8jT8IQI
	 Fj5KBGGY37C6VLHQMkZ+mMCE4tDVsl/Kr5bqNpp/Cqx3dJog8ntDYMGRSVQgOoiuPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
	b=rr1RdFSs+MBQEWj87yW1yDN8iV+lJOnKS0sZ/etu/D88zxPyu1Zo2KJIoL9Csg4oysEY
	 2Ti9929GMDGOuUFGDyQ4PUCZHP/hWDKDuB3/orRQ+K00Li5YeuEFMi4NKQm/p8nohGFxu
	 webJMtms7YkBhOvOpULoUEZg53m6iJrSImxe/rUVjbAUN7MBuImHy7avW7sNHyWJ7JFsx
	 ut8pqxDcqUbGslMkLJCY0v/dCtxT5e3qL6lv8GRLiVsUSGIx6JAARTQMymYZN1ZLaPUTj
	 0HcjFE3LRdhShf5Z0usust4qC0qqKUTyS0hjseCJpnXAZNMvveZHC9PUMeJ7H0QuEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It1aQ9Ff;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3292A606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3292A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It1aQ9Ff
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86298f9267fso2301405a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681473; x=1797286273; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=It1aQ9FfGqeHzWvLMLY2oAOQkabMnOOIZ8L5/o9dsr+9G5OWC0EQEQihUZLkd2D6HW
         c+2vlgFNlckoiJ1txKOiidMe3LWFK/d71D7dFYiQkXAE+ULnVHDb8DaXFT5/ZpedtjqG
         J2VilEP1ruRhk4XrUaa4cHbrglN0hSa04b0MtbufmqHs/CbJH30zw2pd9k5YqoDOPiO8
         sP+EIgEqYcBAYY+CX7Fu9Ip/TL7/D1bszf7YS+5AiqHSHdGuuxB2zxjBHuoOdcSP87Sv
         zYccYj5qSKksvl0foUG8emGMT7E9tLLLDRkyJnSM0TY4ED4p7S+CWX/7deR4yHvdfPpl
         +Cnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681473; x=1797286273;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=lWkl0JYMbig2IDiLIlhSJZbozRp+LixL5NPDtMaY6jjOTZ2b96ew+enhSQjQhfE4EH
         zqN1u6+WH1J4yDRnglMM+YKdou4+4LYeDIhkTorUgmAFPMvdc6qinszMfBC/fzgqlK3/
         6+GwcUTBjxLdPdyip4DMlOp9/S0IRMvv7PCDA009CaRvHb+LKp82unUUWvXUFKDJrX2F
         XhBHe1Sdv4UCO3tGs+45J+b2AoJOs0L7cy15+gpqo43Ern+oqnRaoeARibUGuGKcTpXR
         FKu/K0gN47FeLCKP7VpkjjLGqWiOfC37UiUWsfLJdMU3p8vtWg3RX/4+4L6ch62G9BBF
         LntA==
X-Forwarded-Encrypted: i=1; AL+hErH0KfM+cVZegXjfxhhRaeGYs1aTKzgAIgqSRRfiVnv7RhahHVs5YyFzvoW+uehimYLpQYNrjx1xtnbrduI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mHwWlaRSzKTv3ETLLR/Bo9JIF++mHVhS3MpA9N1xwFsuwX+A5
	NnqxJ2LF745gOuVQajFpBOrhXUxIPCX5BHyImOG7+0BRuh1OMuiHmW04
X-Gm-Gg: AZFdTZf8nO/ojWeN+fYJyOLDKqcmZz1TUmR1QwMKru3Gs2fKCM59V3sOua2s9MwwMk4
	BpiByK2Q6TtcsbImapYFmfc+efeL0lAP0ThejDLE1ZPCuF3q4RBur8/UJHmkEa33OzwoqwdDFue
	QgDHzIkpAWa0v2F4FRLYsUJZTtqnnwTRW6OWZRBVWF8iI8QqPtHX+sawwJ5SKJ2TkRQQ81a1t49
	GCaZaMNO59WhOSZ0ulmVekt8Jpdi4738PtYYcmlco67vB0En63ij9tBDtqULH0rxLuTAwY+mu4f
	W0mR/NpVwWo4GYZrVVyqYa1SLfsluDV6utR7CpfWr8PZtoRemWWNur4L0vPuj9+1sM7LKxKqq6Q
	twZ2KBkr/S04veKXmMvo4RzGwEYzTuKpjqAHCPXD2eqPg5kDfeApuOnmbEpGk5eVFY/N7qjocXv
	mINJjItYc7DL1jniOJRMQgUC3GH7VEn8/aeDyvc9HbsGt+opwNpyX7+e4Kt+G7fpjXGb6UmozhK
	vKoux/Cxs9EWFE3L4sWwz1qqKeSOczYEOQUZWG99OEKq7BnPCX5+tJ9Mh8Apv4qg+zoL6pHNgV+
	KxrZINC1fr6hyis7v/EG8+mwNStRUXmBk5h8zbqZghQrtskvSI+jnT2LYw1g7RMMlZB3oZsq5VC
	Ou8tL5rZxFUOyfzEMhynKdc/WQ3bMQjn54yBlW8FltoGSBiUABd5uustqqKLhfFzMoERDnwWj5k
	R7p7t82SOlrBHhWGIR8xHduW4TjiGWBbqVgQ/WLKDTj5pyPJsRjAPVjZA=
X-Received: by 2002:a05:6830:71aa:b0:862:9239:b5f4 with SMTP id 46e09a7af769-863f8a468e5mr11545861a34.28.1796681473017;
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 07 Dec 2026 15:11:00 -0700
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRzW6EIBSFX8W4LvLnf5pm3qPpAvCitKIW0Ewzm
 XcvOk066WqasDnh8p1zLpfUgzPg0za5pA424808RZE/JakaxNQDMl3UKSOspJRWyK/SmoCmzYJ
 Fi5s304FDo9EQjAW0UaQlk7yjDdNKpJGzONDmfHi8vt10hLyDCjv4Z8LB5xrNw20slcIDCg6gT
 YYQFt9i3JuQfYCbYMxm1+Nlldgri0czrWd8u9hnsHdmMvjIl0Wd6NmhCc5hN7LgvTg6tcnzUYk
 RTgjPWZ2xuqxIQxFFXvhBjKdfs5f97RFJzTa2bxMucsWFAKkhJ0rVXVnQSlZ50zBCylqLSjRdI
 0i6Fx6MD7P7Ona80aPfP9YZD0FcadnldU2ZLE69FWbMYpSDvrF7YvMIkUViHX+Hgyo0rdVfIr8
 jMvIIkUdiwXhJSVmwnLB74vV6/QZ6QfzSZwIAAA==
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

A layout can be unbound while a consumer still holds one of its cells.
Remove the layout's cells from lookup and drain accesses before its
callbacks go away. Existing handles then return -ENODEV, provider cells
remain accessible, and the layout can bind again.

The registration rollback and sysfs read bounds fixes can each be picked
independently. The remaining patches keep provider cell files available
across layout changes and retire cells published by a failed layout
probe. The U-Boot environment parser can then propagate a cell
registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Rebase on nvmem/for-next and drop the four applied provider fixes.
- Build the per-cell sysfs files on Bartosz's devres removal [0]; each
  cell now owns its attribute instead of the provider's arrays.
- Depend on Sasha's removal of the leftover kfree(ops) [1], which
  nvmem/for-next needs to build.
- Put the independent registration fix first and mark fixes for stable.
- Remove only the layout's files on unbind or failed probe; keep provider
  files in place. Propagate U-Boot environment parser errors after adding
  partial-probe cleanup.
- Bound sysfs reads before publishing late provider cells. Leave the
  explicit module-owner override with its MTD consumer.
- Link to v3: https://patch.msgid.link/20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com

[0] https://lore.kernel.org/all/20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com/
[1] https://lore.kernel.org/all/20261203003428.2867091-1-sashal@kernel.org/

Changes in v3:
- Correct the Fixes tag in patch 4 to point to the commit that
  disconnected provider writes but kept the write-protect GPIO held.
- Link to v2: https://patch.msgid.link/20261119-submit-nvmem-provider-lifetime-v1-v2-0-8fca3ec5f18c@gmail.com

Changes in v2:
- Use one SRCU read-side section per register or cell access, including
  keepout traversal, partial-byte writes and cell post-processing.
- Use device_set_of_node_from_dev() when inheriting the provider's OF
  node, following Bartosz's review.
- Use an SRCU notifier chain so listeners can register another provider
  while a cell notification is in progress.
- Check cell publication against disconnection under the list lock and
  drain cell-add notifications before reporting provider removal.
- Simplify error unwinding in sysfs cell creation and layout registration.
- Link to v1: https://patch.msgid.link/20261117-submit-nvmem-provider-lifetime-v1-v1-0-3cfbd48812b5@gmail.com

---
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 362 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  11 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  13 +-
 8 files changed, 275 insertions(+), 165 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

