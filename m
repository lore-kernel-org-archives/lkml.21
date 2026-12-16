Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382210;
	b=CUCC1Eu1a9GE2rare9GhQrcFXy6xKr/+neTIWks9yPJMv7aBkVIiIhN0rPnVSjSp3haY
	 UIAuc2Je/N8sjQulN7Z+u4Ypq1fpGXqziP3msBujPFU7hCXI2HKWu+L3xZMX8BVUPKd+1
	 2CDqIANQbD3WaszTKPCgi0i2ho/2iKU2eRqjYlK/Hn3uPmESltU3ItZOj3dCyCwMSRL26
	 M5rvAmcQrsxlT92QDBZ7uW17+p42fJp+896Qiuc6OLa0PMfhJmRY3twF2ytchTCFBDCLy
	 W818NA8gVECypX1e4545rFiQIgGVkCHdggX77kBW02LW7X8NSxqFSq59ova12Q6DaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
	b=vne6mMREd5F1glNnlYwW9dhWYQjjECrSbFfpF6QHBBn2EY/UtG2Zaa7F4PKoZSwJyWZu
	 5SsCFAdO/ecaEn03NkDv1zPpjVEQfRX4LqZLgPZuJ6eOPo0OZ723wr4Wut1gLitwpcwyS
	 wngqCvrf15unFKfI7/jUybTHn5b9QGHyTu7g0GlrYZg4Zoy6aWLoJRjp5bmsDPD6K7a9r
	 aFUNE/jfevmxySN2jEVYJWIX5VDtGdFZ5r90jmUA5J1Pe2UzNdLHbGbBqW2BKX6XZJn+0
	 vtwQQ/6eu4srgQRNOh3/UJRNYCVjObDrv0sXcX46CmiJByHOBFuAo5q3sj1klOeDGwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TO8sUS/k";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2472A606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2472A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TO8sUS/k
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4f5baa543baso926346fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382209; x=1797987009; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=TO8sUS/kceEJliEvCg3LTFpkmRsed/WuGVRxACplVlqAFL1WvHZ6vKDUReUavVvZvS
         5iB4GZMOYJF/tJIcuHuxwpvCwylcxM5d/m3tFXsvM7GMqwKMQmp7YYJ3hPFSMZ4bNokJ
         TRAuy3z67I6Ws+FRAUMPyoRUF0HABVu1ZhXXYzZ7+cJsY1f0yZ0TIpL4TSfm6sxbcAGQ
         tvIkmB+BsQJp0Aw8tuTJUn8tDm/9g0mnHIqhu5quE6YyfyUrit00jBOBiBy/zjxXLucP
         Nnp8zDxw5cENQdnWuEoY4vjOSGBEUfzxwcbFI654RU41kE30DcXdnabrXyZONDdK8bIf
         diLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382209; x=1797987009;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=t9exFNiS5QaB94sAjciqyW0BZpfQCLsWo+eU3VNG3xkTAbnd56cCYcb9aXZR187LgV
         eVIIrKNR7u88ectceQ4x9hS1iDoUGdA+IYaRCnzY33za6QYY2Nphpq60MF6R91nATtg8
         rDQIjpZb+3fNLJ9JkbbSqfnmwmuCIKQUcIJb2QtfcuWyC0qBUPhymcB+VQlpew61HmZC
         NohRJMwts8Hr3Q50U2Mj6X5BSrgKUMjZtyqPRnQbU8ouxzEzO4OOY9MqUBFsOe5Sgj0l
         TQeuJTB8BWn9ff+AJWmkmILjA/OFuxoqTJOFfHR4eeDBFJjlFSK7or+A66RivzPLgVuv
         duow==
X-Forwarded-Encrypted: i=1; AL+hErEo4MsGirr8h/Z6iVPE2syQGP4DIhisxHzQBlvITy0DjSuvSNvtUYWxK4tq3ow0POiRImHPm0h8GB3b3bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzZLd0iofCocxihlHWgCcIYO4GUygRKQq7z9sg+4IxKx57lD80
	o2LTVrVqkCPp+KCc+GP7qzc9dDH0y6MrAcaTgNYgldUEsltgL6thfJ9R1Q8P922Z+uU=
X-Gm-Gg: AZFdTZdE9g3pqBBD6pBOLUvavu9MbxQcL/slfwAnxLCU81v0l7x1SC9DXUE6qaNqcsu
	AQ9ysZwW9c/o/LLJbCy3V6jiRUnlN+IBeF5mVfvmfhDf5UnnF2ayz5rQ23FiiG0gJz41cgs0lpQ
	9E1aBXGMmr/JHtIN14IqOXweYkm9hLWU7Mov2pTLEPSy3ldM4kNF6vuLdc6dxpnstRPcSx1L3as
	ld3EIwLwIHWDDqRxP41YcCTzv7J5M1tBZQsTthXZrjk3UlEUjrsKAEWgUEO7+3O+xMa3IAO0qXq
	HfYmyaYECU/8KpzW4GIYOlT1Itsxob5qb2YitNd0Yjf7ZZxIR8tfPOIhdfivB9pjhk1DNw2yio+
	u5vPJYu2E8y+JlB/yrhFf4NGSYqCMFDBb6mo+mhQdtsfDE1FJCzY4+9FYqLY+hcXhvsrEShHL36
	14pTZdXI9CYK1NA4aDscv8wOrDv0miYmI/qDTxCBmFJw2uw+RUh8aIJHe3pt68SSgQyFtuI/ZX8
	8DO6mQCSLrX77WIn0uL2aa2N1qt1z0ti55K7Uhais+6R/dC4qq1is9D1zAynF/SRc3jr3Ap2m1l
	VToR9kHFtKhnQ0o4biIQFX3EREoxigLrxFpX9BEsWj+Tz+YJqAKKlk2bKas5j2YuyHEUS5uNJyj
	VkHOWGI8fOeD1is8L3zaj4OPeDOAiNznoaFc6Qj10I5SsJNxkIQoU32yaMxu96EDOIkeoc7ald7
	kV7lKSCYEcCxau0HVrxFyio3nypjQCZP6y6HT0CqmLugLOEWu0/rU4G9vDsZN95w77E3INzSfo+
	PBgGVVzFHv3qLuDUvN6/lA8Eg==
X-Received: by 2002:a05:6870:1430:b0:4ad:95cd:49c9 with SMTP id 586e51a60fabf-508c41e9c73mr1496908fac.25.1797382209056;
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/6] nvmem: disconnect layout cells on unbind
Date: Tue, 15 Dec 2026 17:50:01 -0700
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW7DIBAG4FexOJeY3cup71H1YGBIaL2kQKxUV
 d692KlUK724EpcRo29+hi8UIXiIqC2+UIDZRz+NuaieCmRO3XgE7G2uESNMUUorHC968AmP8wA
 DPodp9hYC7r2D5AfAM8VOM80tbZgzHcrOOYDz13XGy+u9zsgbmLTAPx0BPi55eLq3Id1FwCkAt
 MUppXNsy/Lo0+Edwgj9YQrH8nzRZTRD2fvxci3vF0tPGYMffbnmO+S6cFPAI1zTMmhlzTTkF7S
 F4pqpupNCV0wJTrSivFPUWSprZmvNCFgH3KIl9MnHNIXPdU8zXTP+YyX5EMyN01bUNWVaPh+Hz
 veHHGXVZ7YVmz0iy2KdN8zBSEdr8yjyjcjIHpFnUTKuKFGSCcIeRfErMrLr1SKLTeUq6VwHoOy
 jKDci3ZVRZlEZR7iwlXD8zx7VVhR7RLWINn++cKapqNuKt9vtG4VkkbIhAwAA
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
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

Patch 1 drains provider I/O if registration fails after the device is
published. It can be applied independently. Patches 2-5 track cell
ownership and lifetime so the core can remove just the layout's cells
on unbind or probe failure. Patch 6 relies on that cleanup to propagate
cell registration errors from the U-Boot environment parser.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Rebase on nvmem/for-next, which no longer needs Sasha's build fix.
- Drop the sysfs read bounds fix, now covered by 2bdbc3500fe9.
- Recheck the provider for lookup-table cells and defer missing cells
  while initial registration is incomplete.
- Link to v6: https://patch.msgid.link/20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com

Changes in v6:
- Defer OF cell lookup if the provider disconnects between matching
  the provider and looking up the cell.
- Document the layout helper's node reference ownership and context.
- Pack the cell reference count and disconnect flag into existing
  padding on 64-bit systems.
- Link to v5: https://patch.msgid.link/20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com

Changes in v5:
- Remove layout cells without another SRCU grace period once the
  provider's disconnection has drained all readers.
- Remove nvmem_add_cells_from_dt(), whose only external user now calls
  the layout helper, and a redundant forward declaration.
- Link to v4: https://patch.msgid.link/20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com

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
James Hilliard (6):
      nvmem: disconnect published devices before registration rollback
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 397 ++++++++++++++++++++++-------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 298 insertions(+), 177 deletions(-)
---
base-commit: 63b268a54b726430b613a61fd1582d8b20edfe3d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

