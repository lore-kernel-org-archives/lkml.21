Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242347;
	b=Db1Cnj9ifg0qqUY+ErdAym7vSm3mjC2DUIEUcQqXAkvY4I42l2Ry7ReORTA0Hq1D1fsp
	 el5J+LiPZE/++l1wEoSC61i5EFfVcbIsR2GPlBQp9rWM/7ujOgP5zN3FhrBsUYAE/YH2d
	 Cg7mJLEb2ZwjMXeYw880wizJUgkHUEfdc/YgOLikdtac3yDGAkkPUygbob3XK4Hxm9q8K
	 WQLrQ1O38Wx6wmkm3TLkld5QurA468sMDZ2gvJBOkrK8nuNh9FVBgEWqWZ/9TGg9nFJfP
	 MFhHDQ0JfUjBy73WbjwbaY7hecsp3ncOmhpb54WZ4/B9GBgSBDk1nGGyXnpw4dqrxoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242347;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5aKCK6AYb3kh3YuG+5AKRwkgNjduwmk3oMdnHrKGrXU=;
	b=3VWK4Lm/k2hLZ12/caXLrJbt8M0jCPsskF9PSpU1r++6ccjqUEghFrN81gXu/rh3dK3B
	 joQp4unNaOdh0UZfCpyc064+RQGDc/bxCYhkWP72bo1/bPv/Wb8BxN0tgBWdefFxtMm5C
	 TRVvNlz064aZkH12Dx3In52fNiNs9kmdnDZ4rsKOd6pb90SPxXsXP6BGxt8UQj4IWP/UI
	 1kw64QFPv+sViAqpeVlu88Jtnu4QylkuOoUusauIwVP6OuSCPHzb1s3deCSzcZ30MfTAY
	 a/PphcP+UkPOXI6Z2jOU2xxo9VzvjDrfqMYd63dgtYip59pd65HK1jBEmzooikVzgCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0YoZLNG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8435606A32E;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0YoZLNG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242347;
	b=trff0GTs/jOozLdG+dgyZnZFMd0YTZo7GKvmPhl52m2WnFS6koVMoMicHZWWi1lDQWMM
	 K0qiQMtEoIZOxcBnfNdQSu/H6RNglVyc7xJo6oIxYMXNAzXH5ce5kEXWMKyIF5dAqKMoa
	 mKPFmwtmL0js7f9ZPWKsbPZOFVhy1HwSeZkGDuy6YWiwvA6SM5Xs0Vtc/j70mDjFIbzyT
	 +Er+e5pVZDYOciVUXHrSX/RPCFu+wSoPL/i793xG0SHfGo069sVJA7xx2/4cW3RRWxedN
	 G6Db6keR3azJv/EZyA8gK3qffzJHHz5o/UYV3BAbout98fadpXsCNPyHMS/w9Sg8LaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242347;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5aKCK6AYb3kh3YuG+5AKRwkgNjduwmk3oMdnHrKGrXU=;
	b=d0/5aA2LYGlXyYECvlTMLGJZwLWL0N8tmSR5XQkCndmTolnbj+hTK3/6cfmkCYPw9I0o
	 4EeUJL/fvRDFe5qaHXb3zdnZo/pMPL3gfY7neakQ46a1GBF1t1vL8AZ5JgkuqGPhY3oqZ
	 seHVfBZYX8zflrMoY9ue88kJ20EPCmpWdeTbBvsxlTsmFMHYYwocl+3lMpCPHWJnt6xl8
	 0XNc0UFODLs7zStSMYuguCganFbdBdA4uQeN2QOppVfJH7RWB6ZZ8M8RHHclTt4nE+RL2
	 WRLjbyxTcDl+jCCqzJ3OVrZojYJ9gjsmzegfLHH8niy2DVHBhqwu5YVvvOgl+vF/oAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1D391F01563;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242347;
	bh=5aKCK6AYb3kh3YuG+5AKRwkgNjduwmk3oMdnHrKGrXU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=A0YoZLNGoazpBU26SmpIVKmHCWtd6O7KP2cfABmbUQKFg28g19z0KhTyjF+Tt/wAx
	 d8frvWwnltbMcDNdyMELMU/ALbuL6XmRp2eNERtp91fhgUZyRDMGSI2eL6vjC/LJSS
	 C/kauFMqLHIqzJtxRcKG79WQqrZcJUBTjPceZMWUB24rtXvIpmiJatqn1NGDw6VwqM
	 YdH7DWAgVYZ5YWIhrSN5LTZQhWLOgBthRpqHASidq4Ngs+k2+42F+lwWLUDhAd3XeQ
	 zXaahx/wqX3oBdHYiWC3XTMoYne9GGkc2BOkYMElqwaT1WxjHdmMhpxplCjXT+kkpa
	 CsKq+7QHpv8DA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3216453AD1;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 0/6] clocksource: Add a T-HEAD C900 ACLINT supervisor timer
 compare driver
Date: Mon, 14 Dec 2026 17:58:57 +0800
Message-Id: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAOG9H2sC/x3MPQqAMAxA4atIZgNtWkS8ijj4k2oGqzQigvTuF
 sdveO8F5SSs0FUvJL5F5YgFtq5g3sa4MspSDGSosWQ9Th51JeMJ9ZKdExIHP7nWGWcNlOxMHOT
 5l/2Q8wdaYFlfYgAAAA==
X-Change-ID: 20261214-b4-sg2042-stimer-2ef4b3830310
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
Cc: Chen Wang <unicorn_wang@outlook.com>, 
 Inochi Amaoto <inochiama@outlook.com>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=1582;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=WC+Dwx4GCZLQS1riuprVwVnHe4VVWo38i6+5bsaM0Kk=;
 b=F9MSubeIEwViZMzPo0aQZhIJgmsz3Sbs8Mt7TWQip7Lc6lEcI0Q9q/V6Anj5upukb6SvboJFv
 AlsIlPgbVzYAugxLSgnvxskEPr57J+Udcmo74SQjlc4HLmH1ecD97kO
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

The T-HEAD C900 CLINT has a memory-mapped supervisor timer compare
register for each hart. Add a clock event driver for it, so that SG2042,
which has no Sstc, can program timer events without an SBI call.
Firmware must set CLINTEE and allow supervisor access to the registers.

Tested on Milk-V Pioneer v1.3.

---
Han Gao (6):
      riscv: dts: sophgo: sg2042: Fix the size of the ACLINT MTIMER registers
      dt-bindings: timer: Add T-HEAD C900 ACLINT supervisor timer compare registers
      clocksource/drivers/timer-riscv: Mark the clock event device as per-CPU
      clocksource/drivers/timer-riscv: Let another driver handle the timer interrupt
      clocksource/drivers/thead-c900-stimer: Add the supervisor timer compare driver
      riscv: dts: sophgo: sg2042: Add ACLINT supervisor timer compare registers

 .../bindings/timer/thead,c900-aclint-stimer.yaml   |  58 ++++++
 arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi        | 176 ++++++++++++++--
 drivers/clocksource/Kconfig                        |  10 +
 drivers/clocksource/Makefile                       |   1 +
 drivers/clocksource/timer-riscv.c                  |  35 +++-
 drivers/clocksource/timer-thead-c900-stimer.c      | 221 +++++++++++++++++++++
 include/clocksource/timer-riscv.h                  |   1 +
 include/linux/cpuhotplug.h                         |   1 +
 8 files changed, 485 insertions(+), 18 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-b4-sg2042-stimer-2ef4b3830310

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


