Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243297;
	b=pOGDPQXjCSgSCab5+dBo8jRJt+oxY/U7d4e7l2jx/4tTROcAK2XzrQUGEGK7SELLYkM4
	 bRJIKLAMbdj6zso+JkFQvT38KB9Mcls30xXzE9+6VqAF52WAmHBkg/dbxEQYwoimwnQoH
	 u47cQCKB/BqrPhzLS7VH/EvDWmYZJyVyuAHzdj/3WlbNavwA0rwPdptbRvXJ75mF84sK5
	 nuxpAYaXyBWDN6NQ47Kyu7phQBnj10WSTw5ekOlfGyf88O9THsdoHbbqDZM4r14NQ0yh5
	 CiQ3EC8hrhGomG2z3gzplFUK4878L4uyQJ3i9nWydMjXmO7JrFgQu8DhF/0vhZylvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
	b=rxgdJkEWVvGqQlcqyOdx7L5FTXG+Q4Zaf7FWi1EzodFg9CkuLTqALlWvUI0E6xrMdCwb
	 ILXcXEALJeGOBhU87XKKjnkJ1ZjkO5FOw7Oj5sgZuDy9QOMbc2skQIxosZeh/dntG4ksw
	 RAhJ3pfi7G0tSPghmAiRPVyBPF+Kn1pLRKMzgoRwdS7ajzAMNOteB+0g5nwVGPt/OXUCs
	 1rynF+qLE0EFtwB3ypPcEnGpPDFCHjHmQ2OPyimdPDKMCoWQEd640hurPDqX4tlAij8WN
	 tPqhhgGyJnAEwOsp4brKhV8TEWVQDa3SYzDM6ikqv4yPz/Adk/u0LRcQCJlJXFrdAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEfd+out;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AF5606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AF5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEfd+out
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-502576c8b06so287703fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243296; x=1797848096; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=LEfd+outq9HdWtP+8DsA+yjuXOgTg0KZSI/pHU0v4co2b36AimE3B0WvgE9gil7nxY
         FYvO2sU8Gp17uZHEDXw6XJSQhqildDfYaYlTC9x9s+KDzW2Q5YAhC7j0M4BLTeO9cSrt
         KLw4nUzzOzdml4r6DtSjyzRtTNdapC6mmOQ/0h0gbUrW9+Gz5ktVJ022veQRmQ3O87Wi
         OjaIaFdwHTmffGckmtH9YK1bImGu0DVpz0z6sfZjWYjyln5ZxU3cPVGzfrRoAJXFrl/1
         UKesxAHnzcdyWZdVlDWt+jaCUwyaEM6YhiaQVr+w/QVJeXfBHyHsBBnNLYN7lz+WOYj/
         qGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243296; x=1797848096;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=s/G1ws+ZFMjy1nbtI+hsA42/H5eWAm/mt7Jf+D3iAFi5CsbCUXuMKB6kHx3ijqMunZ
         oy0HkzAtmRA0xjnEuNUm4qHHVPdjiYRSW7OTdCSAKFWP/fmIWmUZ5DnZtgedBV0APFAx
         DBapC/eQzi7B60Z62UqqCi6pr4GBFw0BiLnr9Ns3zxzg5ZRoSK1N2ey4BwU+21c5F9RN
         SbJ8A5310NxpgSePSDnpuITekcOyspTmXan41pIOdFQPoZHodAN03LpBBWOftH501GXW
         09yzBydSzn7Jaz1yKmwit+tGkYRa8Jquy9AQ6tA/PvdvhEjQLsx7ffd3pa9IyNeeuYTI
         Rh0Q==
X-Forwarded-Encrypted: i=1; AL+hErHRybNujUMatEgLSsUrfmT6sxGJaF3zZq+jueGCuIWQno07JZgJHqrnxOym830Xq1NNXAw6wnYh1jiw+Fs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/4FnrHW6QXXhRECuGNPWAfiBp1tvNJgt+S+OPPoQ+fjIyfIJ8
	SWcXqBCPaM+d78ecXHBl5g7tK1iCPGFLYDYdr6GIamvfkOMY5sFGH0HX
X-Gm-Gg: AZFdTZdPAceD231uQUc/ILXUrtZphW9UbUiGHfg4CswTpA6GbL16A8FbqqMbMzrO909
	sjp8Sr5qqbVFS5nbAOTssccD/YN44X9Vhc/tw6lqLtiIzJMRjaROFvg2h+QrpNntIYp/9Y66mMc
	mtSyQEJ6F0dvHSpcMyhQCw5gfu/KpMFXtan9C8F8cV3IybBKc2wgKq1kUTZtzZjToaKPcc9bs7h
	yP8m8J18H2l1bK6crzhOQA6rG7EXaZNKRxgel76EW8YsjGKYHgSF1TkQmNtGVi/uYWAvwUCV7wu
	6z2cxTDBwbkqTKcYYKnXxVh76nZ/kn7mqWtCiNVf8MgKotO8MFu1N8J0AgU3mchEak1y8q3w6H2
	PdVxLIayjdeajVSkd44rrOay3wnBigCM8Y5Qc5B5ozyD6qKvOpw/ry6gPFotUkW9O5ECRD5COiW
	aP1jk5ClZxOU41NTZx5AzlnQCbghEnH74kn+RIMdXOvBg5FoIdub4Uha2kl4QPo7lwfXNP6Zkjv
	A0heXNGyz7k0rrlfHNvMacFqKUXWinS1OC39WUrwB8E0gNRupzE7pv7oJ7mTNZlExtpPh1PCvbP
	rjHX28DyogVDB8yFfllVO9T9rTNnZs+8Cn4Uz7YWn7x9swJijJapc0xzJ2K9O1VnyO7jmYF4Yv6
	TpiU0d3bc+6LrBN3xu5VV3fnfcAekmom1tY3lKGRdVDVZGQDL3d15x3S+5sMaUx7agHfekRznag
	J7yPfVkag0wLaa16wUvapqSx5I58MZmzoR50C5spGH8Giw534Bbk8dfhDgLiCc2VOv1DsVlwUJy
	Jk=
X-Received: by 2002:a05:6820:f026:b0:71a:de33:922c with SMTP id 006d021491bc7-71c623a884emr6058322eaf.45.1797243295698;
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 14 Dec 2026 03:14:47 -0700
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8Xyuti8jB+qqvxH1QXgi0PrVwFbq
 aL8e7FTqWlWqcRmxOXMzOWcenAWfNok59TBar2dxijEU5Lqoxw7QLaNOqWYCkJIifyiBhvQuA4
 woNlNq23Bod4aCHYAtBJkFFWsJTU1WqaRMzsw9rR7vL5ddYS8gw4b+GfCwecSzcN1LFXSAwoOo
 EmOIcy+yfPOhuwD3Ah9NrkunxeVez3kvR2XU3692GZy7+xo8z1fFnViJodGOIXNaADv5d6pSZ7
 3ShQzjBmnVUYrUeKaIIK89EfZH37NXra3eyQ9DbF9kzDJNZMSlAGOta5aUZBSlbyuKcaiMrKUd
 VtLnG6Fj9aHyX3tO17J3u8f64wHI6aNanlVEaqKQzdI22cxyk5f6S2xfoRII7GKv8NAF4ZU+p7
 IbogUP0JkkVhQJggWBeWY3hP5L5Hih1rzSKxLUxbGSADR3hOLGyJ5KGMRiUKb+NttyQ37s8fL5
 fINhzJU1gsDAAA=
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
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 380 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 284 insertions(+), 174 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

