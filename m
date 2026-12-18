Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588679;
	b=LdAG6AE1QaQ3GK+1RtRcznpdKvKlDehywedJW1c1hQ4A95R+Ysd1Yq0TX9sB+TqTVnJt
	 TP17yY35dvqRqqmVYxwhgsDUFf/T2UmY9E+MXrGtF4/+f1fW3wucJ+ZXwTLJLOcf+JZdQ
	 S9B6PABkVLhANhbEfyalCMDbO4soWNDCj1fho6OjzYD3Ko42AaGoXjj5TcShnDCnn0hJB
	 hRFqRKXRlaBNn41iZZAdwaUeF/+F+iVvyh9ob15W8B0wTgjvq+Wz6oVwEuwSq74HVYOaT
	 HVuIvrGbePDKPEnPTqHd9kf8+bfPBtalyIjYLwTkpkk3GO3JbJwgrKVTMrPstN1nJFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588679;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9B8b7DPPLyXHSOljdn77foVmKwVTYcSLXHwM2yoHmNo=;
	b=dN810eJ0wpGBIJ76nKZ6nNZM/sWFzE74asF/GAvVL6TtdPArz/Yvsa/cuRlPxEOiLOy5
	 JE6NqWfeW/BjpPjoXQQGX9r27LAe2Wc6w+H00D98mPSpnwVe54wc1r9gSKTZGOt6ukUZz
	 zvLhqV0p+9o+kpRxTX7p7ahUpomXvzciADUZbE9xQEq8QxlqFKnwWxTa7ff/gXm9UbFTd
	 qhNaWgwOaJ5D7PV7LjpAZ836MIBVKJRUfr8YnpRldE4Kvwh0zGUnyUESWxXpnnfPqJovC
	 HAyqZpreHZKaiVw4Tzo7IaGH0vq5oLh3dd7/3UBi+BOfcASDPcKRUD6wdZAu/Q2WEEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHvrVni4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8268F606A69D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHvrVni4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797588679;
	b=UYpxzo95IX7FPOXjOu8wZxYFBMeg+z71YHfQSbk3rMe30y1uhriix4k9aixDISxVD5WQ
	 zhc556mv9CFARyKrlJh44/lk7hxdOI0ZN0RAjbkNb29Ut4bGb5ss3ojvYxWPOOMFFfdAP
	 KQJxmFtO7oq2/O6JzCvcNGvC9kHPCTlli1ue4O4rdCv5XgG3AMFhyqwCwe/NmaJ/jFmYT
	 zfFvJUzIcdCHhLBVuOLEjrIDgeXnIUkDqE4jEPkqYyCYMfa6KdPgUWgWkK/Z1NSPOVTPY
	 VFll1auhZU/25RlP6PtBGKLSpqh00nA8wygDqrocdNLhPNKWFCQfhKQvJ6+pCOI8JVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797588679;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9B8b7DPPLyXHSOljdn77foVmKwVTYcSLXHwM2yoHmNo=;
	b=pv2xI7bKx7ViEBa1BH70evyPH2P9bp23BzdqxxE4mMgQmlSFrEha2DUa9vtWzJcUFCe3
	 7b/iKvZbUXDti1NhhT3OiduVBxf1aFynTwZLK+/tXLHfTWR4h1zDswkvlA6rojzCnwran
	 Pbxb42EYU+NUo7VZH9Rg8BljUOKokhEcDoGzxX3TPm0PmA1g0UkqeYarxtP7k/pRxpn49
	 6S+Ju4pzModCLK9ilzpi+GgF5cy13cIj5wO5HbAhqcsRhNskyQhavfEp6QzCvU4agRHyT
	 8jd9n9XJLmCgi4qSprja70zs1SrQEHRq0druufLbbaq4guFjyRlti/IjGkCGknHxfrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDABC1F00AEC;
	Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588679;
	bh=9B8b7DPPLyXHSOljdn77foVmKwVTYcSLXHwM2yoHmNo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AHvrVni4368vB5CecfczKspKz2dMbs1Gll1Ka+0/hkyKI0wFMug4eXb4EOGz2KGGD
	 fBdtxM/5eCZLI3k/XkrsyvgXB78IYhnQMfWdCvNMcgZtvGw4xErFPtFZhwrh/ZLVu1
	 clhDAcxxEFKQJptAuA3KVarbPGpyVldEeNVWUFEMrEYc3MgJDq3GUcKL5XgKuYQskd
	 sEKFscA9uzWKg86+wD5iig9Zcg40uJAaroCuUFIcuq/DWF18YjOLjf1qtyve/zxgLc
	 RoHQFZOkDJGrcAZbEnATfiQupbAufojWIdEnsEHLB5xrAzR0Oe5Nsn7i0BcDfH4bnb
	 Vn7gnp+c8Eujg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E11355204;
	Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] mtd: spi-nor: fix die handling for unexpected SFDP
 die layouts
Date: Fri, 18 Dec 2026 18:10:24 +0800
Message-Id: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJAGJWsC/x3MTQqAIBBA4avIrBvwpyK6SrQwHWs2KgoSRHdPW
 n6L9x6oVJgqrOKBQo0rp9hhBgHusvEkZN8NWupZabXgMWLNHFNBz46wGXSTX5S2cgzeQO9yocD
 3/9z29/0Apb/fU2MAAAA=
To: pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, miquel.raynal@bootlin.com, vigneshr@ti.com, 
 tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797588639; l=4387;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=gib4h6Ptz6wMCCQVhUQ6PjbEIpKttIKt0rkMKPmgtIE=;
 b=jhgxRnXoBjQfYzePiJiwbrPyWOObhgwWK2PszlrIliCKv+VfS10KgrvFD/1p0IrnUTqR84a/0
 QmBhmZrIAV2DbUGobyY99kvGbrpfu5X709++TORYfalTd9lNulBHZnn
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Reply-To: ericyunlinchiang@gmail.com

These fix two cases where a die layout taken from SFDP is handled
wrongly:

1. sfdp: a multi-chip map listed before the SCCR map lost the offsets of
   the other dice.
2. core: die erase assumes equal, power-of-two dice. With three dice, a
   64 KiB erase at offset 0 erased the whole first die and kept going
   past the end of the flash; with a 96 MiB density and one die, a
   32 MiB erase issued 43 whole-chip erases on 32-bit and returned 0.

Changes in v3:
- v2 1/3 (spansion: 2 Gb die count) is dropped. Takahiro said they have
  no 2 Gb parts whose SFDP describes a single die, so the case it
  handled does not occur on their parts.
- Patch 1 (was 2/3): Takahiro's change replaces the v2 reordering:
  n_dice is set to 1 only when the SCCR map allocates vreg_offset. The
  v2 -EINVAL for a multi-chip map without an SCCR map is dropped:
  Takahiro said all the Spansion parts that rely on vreg_offset have a
  usable SCCR map. Subject changed.
- Patch 2 (was 3/3): Takahiro asked for the geometry check after SFDP
  parsing; it moved to spi_nor_late_init_params(), after all fixups,
  and sets SNOR_F_NO_DIE_ERASE. When the size divides evenly but not
  into power-of-two dice, a whole-chip erase now uses sector erase too
  (24576 4 KiB sector erases on the 96 MiB single-die table,
  instead of one chip erase).
- Rebased on spi-nor/next ded8be76c0fa.

v2: https://lore.kernel.org/r/20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com

Both need an SFDP table that does not describe the part as the
datasheet does. I do not know of a real part with such a table and have
no multi-die part, so this is not tested on hardware.

Testing: KUnit tests, not included here, that call the real
spi_nor_parse_sfdp(), spi_nor_scan() and mtd->_erase() behind a fake
spi-mem controller serving synthetic SFDP images, and log every erase
and read-any-register command. Run under QEMU (kunit.py) on x86_64 and
ARM32 with unwritten slab bytes poisoned, and the patch 1 tests also on
x86_64 with KMSAN:
- patch 1: S25 and S28 1 Gb tables with the multi-chip map listed before
  the SCCR map: before, die 1 was lost; after, both dice keep their
  SFDP offsets, as they do with the SCCR map first.
- patch 2: before, the erase command sequences in the list above;
  after, 16 or 8192 4 KiB sector erases for the partial requests,
  32768 for a whole three-die flash and 24576 for a whole 96 MiB
  single-die flash, none past the end. Two-die whole-chip and die-sized
  erases keep the die path.
- Left as is, and unchanged by the series: a multi-chip map without a
  usable SCCR map, and the case v2 1/3 handled (2 Gb table with the SCCR
  map only). Both still read an unwritten vreg_offset entry under
  KMSAN.
With 60 public SFDP dumps from the list archive (sha256 checked
against the posted value), 59 of them scanned (one has no JEDEC
ID), the series changes neither the parsed parameters nor the erase
command sequences (1698 erase requests), on x86_64 and ARM32.
drivers/mtd/spi-nor/ builds with W=1 after each commit on x86_64
(clang), ARM32 and arm64 (gcc) with no new warnings. I can send the
tests if they are wanted.

Not done: the volatile quad enable and octal DTR loops write registers
at the per-die offsets; that is from reading the code, not run.

Not fixed here: on 64-bit, a 4 GiB erase on an 8 GiB two-die table
still runs past the end, as before this series (the u32 length
truncation); that needs a separate patch.

Both problems were found and tested with an AI coding assistant
(Claude), which also drafted patch 2 and the tests; the fix in patch 1
(setting n_dice only when vreg_offset is allocated) was suggested by
Takahiro. I reviewed them and am submitting them; each commit says so.

---
Eric Yun Lin Chiang (2):
      mtd: spi-nor: sfdp: keep the multi-chip dice when the SCCR map comes later
      mtd: spi-nor: erase by die only when the dice split the flash evenly

 drivers/mtd/spi-nor/core.c    | 21 +++++++++++++++++++--
 drivers/mtd/spi-nor/core.h    |  1 +
 drivers/mtd/spi-nor/debugfs.c |  1 +
 drivers/mtd/spi-nor/sfdp.c    |  2 +-
 4 files changed, 22 insertions(+), 3 deletions(-)
---
base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
change-id: 20261218-b4-spinor-dice-v3-c5d812a04fd3

Best regards,
-- 
Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>


