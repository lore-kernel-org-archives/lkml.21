Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899065;
	b=Nmd8CvKwLgi3AiHKA9rllAPakCzoHq6/0gFG5UHk+iRhk08pfB2FJKaBoU+uD5EBrah3
	 PQcSmLV1gl+GZEnrlRgpDt3lE4WD40utkfSEytlATn+5WIr6QO04gePXtyXpOQDOOkTmh
	 4kl9pZWQ2P60lOm+w5QjEvjRt2Jn0rGWX7qd8p1AP2ZBCSRAhodhx5A65phT5KZF45vet
	 uKGBUhLhlGMhQYo7jT4JWdfcE0h3LdchIkbbq18bg+qlP55fP5b23mwHNbqxpaGbIKOpa
	 W4g7SdIbrc2DRLVaN939wytJOJXOTkqllcneNdUWAIEXRXnBmi9qKbOMWRLXlXupy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
	b=q/KQkoiJxV4Qs8n85tRaf1t+8GlCsL20tEnFLG1/zw1zSRpqBvFsx81p2EWm68fUXge4
	 HkvbdPDc0opMfw5Iig5DFBTb4BROhDSYb/4CXxBRkjT4VNSrgHhNJ5rY3ynxLKX4sqFqG
	 Iq2eCcZEvG2zuDiCcdzBFJqpvp4zJqyCx0v4ZMH2emCQ0+pUeBxHlZ5r1gUpynPABUUyx
	 QxZ4I29u4M/hMk9wzgvcChcD1fnj8xq82IcuAbZSE0UklTYKHfYr+cIHl1ad5W4Qo/6Km
	 E+ysIn17YKHTMzSL2BPi+mJdObwF6l99eUikCa8n1E7/ANGqo7UtU4AP/Uv0bD6Z4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhHAq0O7;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179F7606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179F7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhHAq0O7
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad099391dso842503eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899062; x=1797503862; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=hhHAq0O7Agh6rZPETeIiQU14kzuV4+7UNqRQdDgYqWNg6yEsejPE6Zc6vXcL+1EoD0
         rHaKM2EkGuX/im1ZHM2Pz06c6oMDi6OrhzUJ1kIf3zT+6njIICRBexIxAoEUmItp+YQg
         hcJcE3cNZ8U2jgY/a8xa7REu8/F2gOQWqw9L2g9HbYUGJO7WiXoGssQTaAEUwOeGqbD3
         jSq5NGk9VDZ97OoDKCxhD9Fmb3BcEtQQBKIG8pib7FGDywLhYEaBbp2T510LSK1frfsh
         Fo6ZvNQxwf41dyAVa0Vyn5E030npfMqLIlilh+C9xxshwCSWnj45P4Bm+7sE++3kJv+d
         Qeaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899062; x=1797503862;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=HNAjm+r3gEb+g2IijsZmIcAQv+IlDtjZ5Z5wzSDjMMxss+pz0EoI3tm52rPAF0Rd40
         9lHmK7o3OeW1QXOvlZLOPl7oq74blBSXkiagg3+7909GsHJscQLAsDhP9gGRKgM+AzOw
         3FNy3wLkET+YnC7wmm3BcQRxU3wwJlCXljD54JGf84eoLgUq7hPK8spQ0zDMrpa3rdZy
         MjsZF4ubKu/1OcaHcvgT+be26UGYRYbvUYzQVpYJZJ/3KDrP2fFqcXtW3RrXh6FQulg1
         ymZovYAs+dbkq1B8NyLM24yCkBkVPz+QMGsf9KulMVN1pCM9xiIYT0d+K0uNdSWmuzlT
         aRDQ==
X-Forwarded-Encrypted: i=1; AL+hErG7Qqu2rp8lGSN+TQlfVt/s87+/rl3YWafZmsd5TKiajcJsS2RvRefsRY5I7soJVDcvhX7soRdLh9NzVms=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xxw2PFRBhZeYdkGNW9nfspr8oUVuRxt9EBAg7eQxI0KbSIpBo
	oQPNmf3QxR42OE/9HRywUM6eo/YgV25MRT2t2VNDXAbet9l6iAZe4pUjwP2XcCPW
X-Gm-Gg: AZFdTZeTng8x1iFBEwECwDpM+u2HLAyCfqtT/SQHmnJ5JrYdSThrQ5st3g/7m84d0M9
	PofYOfkP0+/x1dbV1AsdoBgaQMHvSWa/1/rPbkFDF2M1RBdvNjeO9/GlOJR1NixDmVKELA9lc2C
	o1g9NOFFotKa7u1dJ+2JPsuVVr/I8X7Rs3MVmQ1rFM1EEWaA/6x4ADReTpxSNyHmJx36Vr0AkGa
	L7Jb0N8VXKezjPa4mzSqPoSrsOjR7pl9sv0SLaVejWFqReCYt9sng/RB+ISLzK5Pw8uiFbj6pmC
	pMfh1zmdnT+cdK2g/vHvf9E/4xAmT6nlSWbnIzJbJvwazLqRGAJbltSyEF+ebUJL+hQmFhCFANs
	BvM//H7s6vNNgloFFw6bF403jDY3GzySIs51gs8rVZNm/8k32rm+ZmpGleGt7QCzNiCfHNWAXbc
	by8onCcukMAX1FgqlkYpbNcnHdhthYNvs0XpbAjApkkRRXwoHV12WfYUNSGHvEfmLc5vhjX3ix8
	xz8Sd9cu8j5slxtUlLwvsgVS3ST6f5ijqddF7x/JR1ODUN7wWwXubpAz9U2GnROB0mi426HjRYM
	i/zFWLX+UJuv7LiusU9oKXiI0ImjLbx/xlCs0mVmC+eq6FgWH8O/C8bwF3lif36eudHCmV6rJ8X
	zms++r0f0Ov35PbRycalmAeW9nzj4/R7zGRS81utI1BHjVPqQjjIXI50PQI/TJXMP2Psa9aa4Hj
	QYutB3FlFWw/62MtKIAVaIoIecr2jyERXrWZrYUGXHLwpj0mCJov/cW4WrZfyUPAVQ8INoG1Gfu
	ngv5YrlTQ2KASwbkYMnNkY+
X-Received: by 2002:a05:6820:161f:b0:70d:9063:1ff3 with SMTP id 006d021491bc7-71c2928d7eamr4378071eaf.0.1796899062029;
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/7] nvmem: disconnect layout cells on unbind
Date: Thu, 10 Dec 2026 03:37:34 -0700
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8ViXWxefqqq8h9VF4AvDq1fBWyli
 vLvxU6lRFmlEpsRlzMzlzPy4Cx41CRn5GC13k5jFPlLgvRRjh1g20aNGGEFpbTEflGDDXhcBxj
 w7KbVtuBwbw0EOwBeKTaKKd7SmhktUeTMDow97R7vH1cdIZ+gwwb+m3DwvUTzcB1DSnrAwQE0y
 TGE2TdZ1tmQfoEboU8n12XzojKvh6y343LKrhfbTOadHW2250ujTszk8AinsBkN4L3cOzXJ616
 JEU4IF6xKWVWUpKaYYi/9UfaHm9nb9naPpKchtm8SLoXmUoIyIIjWVVvktFSlqGtGSFEZWcq6r
 SVBW+Gj9WFyP/uOV7r3+8c64yGYa6NaUVWUqfzQDdL2aYyy01d2T6yfIbJIrOLvcNC5oZV+JPI
 7IiPPEHkk5owXlBQ5E4Q9EsWNyMhTrUUk1qUpc2MkQNHeEy+Xyy96HhgcuQIAAA==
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

The first two fixes can be picked independently: one drains provider I/O
on registration failure, and the other bounds sysfs reads to the cell
length. The later patches handle cells retained across layout unbind,
keep provider cell files available, and retire cells published by a
failed layout probe. The U-Boot environment parser can then propagate a
cell registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 366 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 274 insertions(+), 170 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

