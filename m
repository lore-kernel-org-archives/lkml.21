Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041381;
	b=HDqJZeFpKXY5/LLNJ30PCvMJ5VQYovA6Yo+Ao1NzwSsXr8ullJON+ahrk6pb0rch4MXn
	 J7WbO7d6DVnH/rtTggSCRm3ndwCxbD/zl8yG8JH9/T8YgdWjPPf/Zz7fPt4U83BYwa7xT
	 Nzpirdv21bplyUUoQH7iSfcYNH40iByrRcRn4kol6gYF7YyKKFWCoK0Qdhdq5SS7abrID
	 7ITeAf+lQFLfJJdzCZjUfxhuzdB8xgeqpiHbkqScTTpAiVupVtPOLBCDt3JFowrBVHN6v
	 FIwBnJ+UYojl+GCo1zh6JiCQq7VyO48uPFXnrqbw5S7j2VI+d8Ut7AWPosfY4rZhcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041381;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=31v2tYiux7Jqm2yKJykp0S9kSRicyAKktStB85IG2wM=;
	b=HuZDbtMoCSpsoxsF3638EmKoO4L/i0HhI+3lI0eZck2Gm/0urJ9+MwP1oT8nY17IONIB
	 Djps5XOQVbrajT5hW7WwGrCSkb+/L8PyN25JWwCdvfT6FzYJPC38orkKwJCSE4cLTty8V
	 OqSsjORHB03lyxouwAww1u48g2qL1CL7QDLirxsPURKBkyWYQoBxO2HzlK0Xe8DkNLkLf
	 Efkuplajv/ev6+kAgfHf5Yh98eRjFxjo4ULEncDeK980lXXfnK1+vaIynl/DN5x4EtlSg
	 bzaZLLgDjG8j6kCq8V5d4P7o/NcuiRYorIHSK2J5LVyv/jEDYov+72KN70huTSdpYsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=YVovpYz+;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=HB7dGmg9;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F11606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=YVovpYz+;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=HB7dGmg9
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=31v2tYiux7Jqm2yKJykp0S9
	kSRicyAKktStB85IG2wM=; b=YVovpYz+bAi24w1qfY+StPs4ojRjeDEFk7obCnffD1QGfJVfKD
	VVAlcc/gwwnRDI76kUaQ0Hl7ccuItYPiydDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=31v2tYiux7Jqm2yKJykp0S9
	kSRicyAKktStB85IG2wM=; b=HB7dGmg9Gvm68MbU43Co8mSpxpRBW7Ch9/4JCJAVjdmGuB7WOu
	3cr0fXlsKvyc73fTYGXP7YV3BAttljzUSbDZRD7ipCS97jDYNDyDDFRf7iNapNzhOrA6YArPv8i
	QA1Ga0MYwVGHvW7RqEiIJF0M+kQQ6ufOWuSKpgHmdJPmfJpDkv8nQXMCMWbbz+Ao0jcajNvCW5k
	xBBjx4bSW0Z7QhWoFJ4gAR0Dju7JEkZl0vzVz/ZAuHo3k3IkghNuV7YDP/LxCHlX71PGfi6fG36
	OfnEMMIGFQbFcB8NaQfUxh4m1FtA0Pj8iULPKrEs/GzaJSKfBCkHuQiYDW7vMWIaooQ==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH v2 0/3] w1: w1_therm and ds2482: shorter bus locking, bulk read on every bus
Date: Wed, 23 Dec 2026 16:56:14 +0100
Message-ID: <20261223155619.577569-1-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three patches for a DS2482-800 with many slaves. I use one on a Raspberry
Pi for home automation: 54 slaves on 8 channels, most of them DS2413 which
have to be polled often, next to 16 temperature sensors.

Patch 1 fixes a regression since v6.5: reading an externally powered
sensor blocks the whole bus for the conversion, 750 ms at 12 bits.

Patch 2 fixes therm_bulk_read, which exists on one bus master only. The
file can also stay behind when the sensors go away, and opening it after
w1_therm has been unloaded crashes the kernel.

Patch 3 is an optimization of ds2482, independent of the other two. It
drops the channel selection before every byte.

Changes in v2:
 - Patch 1: changelog only. Explain the effect beyond the timing, and
   that the bus was released for these sensors since 2011.
 - Patch 2: replace the list of masters and the new mutex with a look at
   the slaves of the master, 29 lines added and 17 removed instead of
   109/22. Add the steps to reproduce the crash and the oops to the
   changelog.
 - Patch 3: unchanged.

v1: https://lore.kernel.org/all/20261223113848.371527-1-manio@skyboo.net/

Testing:

 - Hardware: patch 3 and an earlier version of patch 2 run on a Raspberry
   Pi Model B, backported to 5.10.88. The numbers in the changelog of
   patch 3 come from there. That kernel doesn't have the regression fixed
   by patch 1.

 - This series has not been run on real hardware on a current kernel. It
   was tested on mainline in QEMU (x86_64, KASAN and lockdep enabled) with
   a test module emulating a DS2482-800 with 16 slaves, before and after
   the patches: parasite powered sensors with strong_pullup=0, parallel
   reads on all channels, chip resets, slaves added and removed during a
   bulk conversion, unloading the modules, and the steps to reproduce the
   crash. No conversion was disturbed and there were no KASAN or lockdep
   reports with the patches.

 - Parasite powered sensors with strong_pullup=1 were not tested. Patch 1
   doesn't change that case.

Use of tools: the patches, the changelogs, the emulator and this cover
letter were written with Claude Code (claude-opus-5-6, and claude-opus-5-5
for v2). I described the problems seen on my system and asked for fixes,
for a faster ds2482 at the same I2C clock, and for a port to mainline. I
ran the tests on the Raspberry Pi, the assistant ran the ones in QEMU.

Mariusz Białończyk (3):
  w1: w1_therm: release the bus while an externally powered sensor
    converts
  w1: w1_therm: create therm_bulk_read on every bus master with sensors
  w1: ds2482: don't select the channel again for every byte

 drivers/w1/masters/ds2482.c  | 42 ++++++++++++++++++++--------
 drivers/w1/slaves/w1_therm.c | 54 +++++++++++++++++++++++-------------
 2 files changed, 66 insertions(+), 30 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

