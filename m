Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375577;
	b=o/0miPWDPAzAIYZhAHrIPl0ku0vfWOXkl7Ce2eUqh/ILEWCg7GRFTjbMSVhawF00qhQ+
	 Up/UDZBX5y310sH+TcqtCUx54XIryJ8GMwsEZhvdPcaDYrN5GL4uMMdKJM2HzeBlNUGRo
	 QobNh8UR6e5XTABDdt48ugctrQXxaBzLQ3rxd7mAFTwlbc8Cpr5Q9FqSqha85svQZZ5AL
	 3l1xOUknVNUDWswkqBoXCjML4SJxsa2/CWTGuA4pg7JCwByTYH6TtVPsDu8KhD5kb1UA1
	 6Cm37f2WguqpWUJJ7CBDfdGSJJDpGsQj3EhSodMgq9QAYo4jjSzTuPrd1DkTviWDMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375577;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=IFv8p/Lh1sJGAmEd42FA4KP8hdl2aM3lSZlMqDO9ozo=;
	b=1rYMmuo7RcYjLDA3SMIZk07gMTy8yWnzFixftmsw8MRKqqXOY5zlg3OMztK/G0w5Glte
	 7CDb24LDgZnlgMqLlgxkVJOyDNA6vWi1zvRjHWC4Y6PjX/Nue3tP5LXXVlBU0jxMUXkLZ
	 GgV3daXFbJmAq1CQrMseM/ai4U8zmuI0RXfPQX6XdtmxbxhmpiNNUFNIB/uevbJCsl7J4
	 qQI55RkHn/S+XElbD/OSverwvqD8IQgIwL1QJs/nwHlygAX7dtiBhWYBjRZUUMVvLZxM5
	 9D7H4kvHfQe7MEbciX73rPh8Bk3S9+MpJKWyAFL2mnbDx2DT5y9yge5+LGt8vKQTvjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaJHab83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B49606A322;
	Fri,  4 Dec 2026 09:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaJHab83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDA21F00897;
	Fri,  4 Dec 2026 09:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375576;
	bh=IFv8p/Lh1sJGAmEd42FA4KP8hdl2aM3lSZlMqDO9ozo=;
	h=Date:From:To:Subject;
	b=ZaJHab835BtXPprBcJ49Ferk6Xjx0/MolGT6kFlSfkhqwT0tCQG34PosMt6ufEhGu
	 Viap2oatg3+Yw7Ke3rx4zPC05IzGK6p/QMFDUchGrxLOxA3aA/H6FJRmhKVnLFs57F
	 quHxM8imsWPaH0f4OHrzd1W+gUg2VH/YkxGqSojBhnBYa71u2f376OEs2spST9yyRh
	 i1pqMIdo6PG4RmuqKG9IDlxSTZrMnF8PKULC7ugrbZ0kMabBOc3YFivgNZHUxZHMht
	 U4GAUPvL6lyQGreKdZ096bodErytCkDzyUaVH5J5tni4zkGXpU/2YgIXlsAD5O/xND
	 /D2MVkDnrHiFA==
Date: Fri, 4 Dec 2026 01:12:54 -0800
From: Drew Fustini <fustini@kernel.org>
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Kanak Shilledar <kanak.shilledar@axis.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [GIT PULL] RISC-V T-HEAD devicetree changes for v7.5
Message-ID: <axKEFpB4qD-ReMkS@thelio>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-dt-for-v7.5

for you to fetch changes up to 7d750d5e30d6d260a74e00b0d681c9658e2c8655:

  MAINTAINERS: matches th1520 in filenames for RISC-V THEAD SoC (2026-11-28 04:02:18 -0800)

----------------------------------------------------------------
T-HEAD device tree changes for v7.5

Updates for the TH1520 SoC and its boards:
- Add the MISC subsystem clock controller node
- Clean up th1520.dtsi and the BeagleV Ahead and Lichee Pi 4A device
  trees with dt-check-style

The binding for the MISC clock controller is shared with the clk tree.

Also update MAINTAINERS: match th1520 in filenames with an N: entry

----------------------------------------------------------------
Drew Fustini (1):
      Merge branch 'thead-dt-bindings-for-v7.5' into thead-dt-for-next

Icenowy Zheng (3):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      riscv: dts: thead: add device tree node for MISC clock controller
      MAINTAINERS: matches th1520 in filenames for RISC-V THEAD SoC

Kanak Shilledar (4):
      riscv: dts: thead: beaglev-ahead: Cleanup with dt-check-style
      riscv: dts: thead: th1520: Cleanup with dt-check-style
      riscv: dts: thead: th1520-lichee-module-4a: Cleanup with dt-check-style
      riscv: dts: thead: th1520-lichee-pi-4a: Cleanup with dt-check-style

 .../bindings/clock/thead,th1520-clk-ap.yaml        |   5 +-
 MAINTAINERS                                        |  21 +---
 arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts | 119 ++++++++++---------
 .../boot/dts/thead/th1520-lichee-module-4a.dtsi    |  56 ++++-----
 arch/riscv/boot/dts/thead/th1520-lichee-pi-4a.dts  |  90 ++++++++-------
 arch/riscv/boot/dts/thead/th1520.dtsi              | 127 +++++++++++++--------
 include/dt-bindings/clock/thead,th1520-clk-ap.h    |  10 ++
 7 files changed, 236 insertions(+), 192 deletions(-)
