Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025944;
	b=iQ2Rxg30/VMjZIv6KUjm9tk1K18Vf+lhGY779vEmj55/wmT+OyZwEyDQ5fXj4TMrfoiK
	 hso2e5Qlhrtr4HpdjDOLsqW+QMI3Il5QDhWCx03GRcXT04r/BEuW+y01DN1teMxCKy+F2
	 H+c9DsNPxj3jB10Ao1Cb0qBl75VbzlM8rv9jmH8jRPIgkp3gjR9SIabvAtqFs5HCbAu1y
	 wU1vtZu8MWFXQ2XRhv3lHvIXwto+dlaN0iDqSs/KJz/WnQ+rY6AzIQNvZyx77tXPjes4R
	 WcG25ntNkz8qKaYdlM4ZRE9pTeC4HSC8UjWfQbK50miipZ+Kyg9cBkgmPe2OWzkyOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iKRrwj7ZtAq5xUqqEF8oaEtbqwsoNHpH+ntmeW0wN6Q=;
	b=jEp2I/GdzrEFqjWIsZW0BGUc7O2T1TCUG0b4hUwrcEiTJ5nOC8QEIi0LCxR2UGXoQ+sw
	 bZNkut0EWuGp9yuWHYdDSWisMD2DbqqphEMUr9XTTCAans5Phb/NDJZxFI56HcX6W2xHe
	 5HGFQL4RjwMkkfd79je9sbw4ZOCo3HPZzIerXZULGftTa7DR6/vcZZxeEFdMJ8vjBh6f8
	 dWNQG1vgbKD9JJuyOSaMU1FJ87X06d6zaDMoffgRm0oe/FGB9an2xArDESVzRquOyuhP2
	 PVitlCeyVNIceMNARTJPBbW6+bLiGFsqJWmYl+Mu2cbRGiq18yD/FMbbpx34s72RXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b="Zj/a82Ep";
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b="DeL/W8oM";
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFE2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=Zj/a82Ep;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=DeL/W8oM
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025928; bh=iKRrwj7ZtAq5xUqqEF8oaEt
	bqwsoNHpH+ntmeW0wN6Q=; b=Zj/a82EptMWGNKjkWIM04QvNcPIxb4QdT5SfRMKEUc6F4FCA/2
	S0ywwlKmph76hIRkFttk52BsD0zRu9Y58NDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025928; bh=iKRrwj7ZtAq5xUqqEF8oaEt
	bqwsoNHpH+ntmeW0wN6Q=; b=DeL/W8oMJWxxjc5csgxukk/I00371qnxi8al+eCe64b+daamgr
	JI/uKozxjdGFN+fOY0Zndhmc/KQmOx7HBpPe39Pcp5efo/MvhQexiD5uz05bvDzNqV/UqXlt1fh
	GPi6zjvGmzigGa66yonI0g1qwzKa1PlS2yLIz8FKkF9liSYsbuwdXxYsLKsxlYWPIR7mNpZFbwN
	7S1YbRJLTyypKHIQkUJlOtqzVfcvi4Sfc0s8eV+fUJnoIaMn9NV9RWb0tJQOuZTCoUkFfZd6b00
	Z9DyBqG0s/migTMXm8MTt5XIvSa/nufYe8ucm9GhET287PnZPuvYWJq/esAQB5jJFeQ==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH 0/3] w1: w1_therm and ds2482: shorter bus locking, bulk read on every bus
Date: Wed, 23 Dec 2026 12:38:44 +0100
Message-ID: <20261223113848.371527-1-manio@skyboo.net>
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

Patch 1 fixes a regression: reading an externally powered sensor blocks
the whole bus for the conversion, 750 ms at 12 bits.

Patch 2 fixes therm_bulk_read, which exists on one bus master only. The
file can also stay behind when the sensors go away, and opening it after
w1_therm has been unloaded crashes the kernel.

Patch 3 is an optimization of ds2482, independent of the other two. It
drops the channel selection before every byte.

Testing:

 - Hardware: patches 2 and 3 run on a Raspberry Pi Model B, backported to
   5.10.88. The numbers in their changelogs come from there. That kernel
   doesn't have the regression fixed by patch 1.

 - This series has not been run on real hardware on a current kernel. It
   was tested in QEMU (x86_64, KASAN and lockdep enabled) with a test
   module emulating a DS2482-800 with 16 slaves, before and after the
   patches. That covered parasite powered sensors with strong_pullup=0,
   parallel reads on all channels, chip resets, slaves added and removed
   during a bulk conversion, and unloading the modules. No conversion was
   disturbed and there were no KASAN or lockdep reports.

 - The crash described in patch 2 was reproduced, and the fix verified, in
   the same setup on 6.18.70.

 - Parasite powered sensors with strong_pullup=1 were not tested. Patch 1
   doesn't change that case. I have all DS18B20 with external Vcc.

Use of tools: the patches, the changelogs, the emulator and this cover
letter were written with Claude Code (claude-opus-5-6). I described the
problems seen on my system (switch changes being missed while the sensors
are read, therm_bulk_read present on one bus only) and asked for fixes, for
a faster ds2482 at the same I2C clock, and for a port to mainline. I ran
the tests on the Raspberry Pi, the assistant ran the ones in QEMU.

Mariusz Białończyk (3):
  w1: w1_therm: release the bus while an externally powered sensor
    converts
  w1: w1_therm: create therm_bulk_read on every bus master with sensors
  w1: ds2482: don't select the channel again for every byte

 drivers/w1/masters/ds2482.c  |  42 ++++++++---
 drivers/w1/slaves/w1_therm.c | 139 +++++++++++++++++++++++++++++------
 2 files changed, 146 insertions(+), 35 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3

