Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416193;
	b=XIOHAW3tDhMPnbFKcw0AFGoE/X+gRagdh59GHMgzOS9ZPLmEvk7opYFSofUcYZvP7kg+
	 CCwQ9NCHto7H2C0LFEkC9K5nAkafTcZIY15ypVlVO4MxTcR/T7RzAaYH487w03laElcr7
	 /aRXeWOKofwXDLWtPrV2aWuLIXtazn8984AUZFyAr9NFhW1OrCSrYDKn4TtdbYYQBYkl7
	 jzS1MwLoifw5RE7wqhu8V8XbPsimCmNSQY2ftFK4odrZxz4VjJ/O1FE8TsfHIP+h/6z2V
	 GKUUEvCE7wftlOo/j6gFU249v0ukDKs9XWMsFok8ZgyyhzOKJWUCTdZGT9vWkiTaIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
	b=lxgCuC5DNvsxXPLFBag2H0EDdN8BzCZpL7eJezUBpsPFkLrJfNKwK3znfmibVbLr2pMC
	 NeBx/ceztS2GAjXrD2GAr5Ptjoc4yLl6tJSee+eAq1JezADomvjEBNl2ZiEQcSg5qqqB0
	 y8bcLnWAShusqda/6fyTtbtm18lZd6B9cQN/APS1uR5Zk2AUGHN6FSrE/DsVqdX17P6O+
	 8nD8YCwrLDE/nXHbZrW0xI1t+Wfb3nYdYs3MOU0Eod/tHxBRHLUdGuatKTg8ThrtNkqaG
	 VnC8wu0R3QJI2Hg7gkBrS532J6+dighvtvgC6WSrdrbvGZlwgYCsUyXst9P2McNIuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/+CLix/";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB59B606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB59B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/+CLix/
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb9fa383c0so823792a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416192; x=1799020992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
        b=L/+CLix/zExb/ReTBtyy4sC3fyHkOfLKTsPTXYZ54kljqsRRnJ2c98CEQtMtSr8q37
         xkvg68JbKTAfv0/3My6xevUB+g1fWjA3H7WeJQX+eAauN211cM6EzsEc6NXNwidvuZjt
         ZZYY/bUYlJKaOVq8jTWH+6RjlOIQ9Kx1HLvh+pvjBtw39fxr/HsOvrriOH33QDdOOYR2
         VL2LSWOWXHOcfq2d9ykYqVyL179UFDUu2nN5j2SywfWIVQhu5opeauFQZzDtS12DEmcm
         fRMHsMUz8pf/L9vbiI2J1oQFgIDHANK5YKJ5ByO9UcRiJCX81wn8LZBaSFqtToFiJy3K
         2MdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416192; x=1799020992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jZw4VB5pp2TP6eyDk9ruuFeUymP87HaVX7r9f7FhO4=;
        b=Ne0QfycjHUNMUTCLM1/NojCpwLSyi92MhG9nxbea1/A19zqQf5CvCZ2sBdMZYaumIO
         VQx0akU9dsdgW06P6nLpe2C5UO2VvnTXlI7oIgKTYHz8jarN8rV2i0965ZCAgrzaUiWB
         hMosUu1/RgFI/+zrzO6kJLjDgVuIu6BCsMuXJxsefOhuD+QG5nBfGqCtbd7pES4A1558
         qYZhNnV93Kp+RCA8Lg+Q4Jpj8KpE6Mgx20AA4CqyBkpHIszrLpC/wu6u5kkwYO35QvlB
         8iga2sBiG1zhyQaF+Xh3EbPt7MhUKcyTUSRnO3ngiWIkfMHsOQ2SL3MgGhShfEVYWyz6
         k7eA==
X-Forwarded-Encrypted: i=1; AL+hErHheKz2w87QtqFUJFWgHmniJonCZvCdbUR5tT7mWBdJXJA/Qa0O6FdwA4enzh91SBIPaO+tORySC7cOfoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7MjQNb/GgfWgL0jD4FbYIETRByrmM7l3HKkgJP1ayQtRYn8hw
	5iMYWVoerZdHfvfL//6nI15swsSSsmLy7w6m9hyusl/f6s5JJP4wOyVW
X-Gm-Gg: AZFdTZcsRkHiktU3OaM0y3On8WpJfN6wYs77Ek33T+fUnSrAgcShfuhN9KLjiIiMGYR
	yMMvqP4oNxkoD4kv6xP3qVbNMF9TnkwXxam4h62JIzxverxSqUFyIMVIaL8Vq7qFqKXmf81MnOz
	Sh1gR2Zx1A/zbbcMrKFZ2r/YV4eqR8/J9WiFMWRO5tYDJDjRY7UwmO4X2HOZZNqb9MoyvMEIpBf
	tcCcUzB2j2mQiN8wwmPftbo1dAmQLsFFIrJnMDZgCDq+Blc46aC4JcJbd5WNTxNOL1lGWo1EQYT
	kK9BeBTtFmf+USHrY0Gi+Fzm0Xe8tvWdnG+WHGMd5vtCJoqH6/+ZXzXkTP+l4XxIJT4jwsCFHt0
	3WyFi/U8ufx2WSZeP9zqcXy+7Ac7l6V/qvL1kkguJUBTAH0u8FqNB05vL0tNkktdK0LFWxzyBRT
	s5ZNsSuM8BB/dH3PO8U4GNi3lJI254g9UT3iTnLnfb6SlOFYt+rdz2CHudhkj9pA2MUnj6C+Ooy
	MwNOw3rSnXTHpchvmR7fncbOFdri0IbFEKAPlW+NzlqaZaCEtoNuvYUmUaNpn+PsAwFvDCfvfHg
	kJ+PXdH/VcsfVCy33KPZFcKoJ5OxSNoQ2rw9ojxe0kNbj2dcuOlDb/S7PpPJblugCT5NnoV62u/
	JqxUMI/owp3p3nOt3r1aCzBoMg7cI3mE9M/WpB+jsRzCW7ojufCu2Znst8JRYIpVBNUvO4yrkJf
	WdFJ64
X-Received: by 2002:a17:90b:4c92:b0:3b9:a80e:6c45 with SMTP id 98e67ed59e1d1-3bbbb9d8e2fmr24168324a91.5.1798416192003;
        Sun, 27 Dec 2026 16:03:12 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:10 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 0/7] docs/zh_TW: process: add translations of 7 more documents
Date: Mon, 28 Dec 2026 08:02:52 +0800
Message-ID: <20261228000300.3179771-1-chenyou910331@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds zh_TW translations for seven more process/ documents
that had no Traditional Chinese version:

  - botching-up-ioctls.rst
  - adding-syscalls.rst
  - backporting.rst
  - debugging/userspace_debugging_guide.rst
  - debugging/driver_development_debugging_guide.rst
  - debugging/kgdb.rst
  - debugging/media_specific_debugging_guide.rst

Each patch also moves the new file from the TODOList into the toctree of
process/index.rst or process/debugging/index.rst, in the same position
as in the English index.

The series is based on Weijie's branch that combines my previous two
series ("resync translations with the English originals" and "add
translations of 13 documents"):

  https://github.com/kernel-zh/linux-zh-next/tree/yuan/combine-two-series-with-tweaks

since both indexes are touched there as well.

Cross references point to the zh_TW translations where they exist; links
to sections of documents that are not translated yet still point to the
English text.  Two places differ from the English original on purpose,
and the commit messages explain them:

  - The kernel-doc directives in driver_development_debugging_guide.rst
    and kgdb.rst are replaced by the names of the source files, as other
    translations do, so the same functions are not declared twice.
  - The DebugFS prerequisite in driver_development_debugging_guide.rst
    has unbalanced backquotes in the English text; the translation
    writes it as two literals.

While translating I noticed a few problems in the English originals.
The translations keep them as they are; I can send separate fixes if
that is welcome:

  - adding-syscalls.rst: "exeveat" should be "execveat".
  - backporting.rst: "-strategy=recursive" should be
    "--strategy=recursive".
  - debugging/userspace_debugging_guide.rst: "/sys/debug/kernel/"
    should be "/sys/kernel/debug/".
  - debugging/kgdb.rst: "drivers/8250.c" and "kernel/kgdb.c" no longer
    exist.

The maintainer handbooks under process/ (maintainer-soc.rst and friends)
are the last part of process/ and will follow separately.

Chen-Yu Yeh (7):
  docs/zh_TW: process: add botching-up-ioctls.rst translation
  docs/zh_TW: process: add adding-syscalls.rst translation
  docs/zh_TW: process: add backporting.rst translation
  docs/zh_TW: process: add userspace_debugging_guide.rst translation
  docs/zh_TW: process: add driver_development_debugging_guide.rst
    translation
  docs/zh_TW: process: add kgdb.rst translation
  docs/zh_TW: process: add media_specific_debugging_guide.rst
    translation

 .../zh_TW/process/adding-syscalls.rst         | 570 +++++++++++++
 .../zh_TW/process/backporting.rst             | 484 +++++++++++
 .../zh_TW/process/botching-up-ioctls.rst      | 187 +++++
 .../driver_development_debugging_guide.rst    | 213 +++++
 .../zh_TW/process/debugging/index.rst         |  23 +-
 .../zh_TW/process/debugging/kgdb.rst          | 792 ++++++++++++++++++
 .../media_specific_debugging_guide.rst        | 180 ++++
 .../debugging/userspace_debugging_guide.rst   | 260 ++++++
 .../translations/zh_TW/process/index.rst      |   9 +-
 9 files changed, 2700 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/adding-syscalls.rst
 create mode 100644 Documentation/translations/zh_TW/process/backporting.rst
 create mode 100644 Documentation/translations/zh_TW/process/botching-up-ioctls.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/driver_development_debugging_guide.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/kgdb.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/media_specific_debugging_guide.rst
 create mode 100644 Documentation/translations/zh_TW/process/debugging/userspace_debugging_guide.rst


base-commit: c6a423b512571a2fe82c376dc10bff016d30e038
-- 
2.43.0

