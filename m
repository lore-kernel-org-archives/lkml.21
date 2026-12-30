Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673464;
	b=PuWtO6Vg1dJ4xULrpx5K8ciU6M5gyDuCUe5hhij2v8k0R9QE1XlGIiPAANNDdtULpIRp
	 yYDIG0pS6icvRsl9JOWm2Byj8R+82PwgIbiBVc5CI0/gYPaQUS5bO4eQ27KNYvizqniXO
	 dUibIAyJcuZo0U+HAlFJS2bJpz2nv3mvJl+JosZZZ0dfgQP4qf4ruzyxpydd0Dvblc/kP
	 ujYcPVxIZ0UAmejDHXVqOzO9RE+UL8O6hHQLWLI5hed1nBJRXWJ2Z7rOtzSneYbZVREZk
	 ZJBPphtM1ayqfTFYm8sqWQZAewNbXQKnA5mnqAWGSquZrGDmGH11VNeAswsvoaLOT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673464;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=OUK3R3U4iDl1im2gs9Fpi1EC2qSNqCS5uRE2MZVQZm0=;
	b=UgV2Y7KgX7ryY4kbYlStslRIyIiCS7/avZyT6T5fYDddJpHMQdclrESdeYIWwk8l+YKo
	 hppbRsy81msa8AQFx/fmerC3wQ1RItk2Tqo1tilpfxW8Q0Y0PK3Gx7FwfBpUyum18Om2I
	 bL3xb6SztB7UDgWRJL79dp9nLDijPdKjpvU8kmoLsrZyLi+jTEAzg6boQk78T6Cb187wq
	 dWIisWV6gP2+pYqQ/6P0mb/FIaaq5CIaW36PYToiKLSK/t8kqS+96SRm7GcgS2HoqjkA3
	 QIfn4zvJD2RdpMqDXMZAzuJ1s07om8Rjm8wKYB+w3ppTduJZml24/QXPJj+CMhH+SBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H2coGr4W;
	arc=none smtp.remote-ip=62.149.158.217
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A374606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A374606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H2coGr4W
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id j389xsGhfLOpzj389xLoTJ; Thu, 31 Dec 2026 00:30:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798673453; bh=rQ8tyw9Iq8XOlRYhat3CBQZtTN/dsu3wx0+c8mW1WhI=;
	h=From:To:Subject:Date:MIME-Version;
	b=H2coGr4Wb7vbtqFjJ0nEWOtAwffsizPZFoqHlcPFtcI2VBW1L3HHRZ1cREDMq2wkz
	 I6AJmEcndKqdMaxIr0XFDGh+eHHFrJ7lwO/PyoK5basPUcfbynQTOw7V4cHqSd3z6X
	 RqZHrQP365FLh2QGRy26G+ljr+df95WPj1XowYNNFCFxlTlr3XdUxxSgr0FchduJ6M
	 KvRi5AzVe7wmPBvWz7SgCZttvny2rEdkluP0hK/+zGkEaaiidnsLSvnmuwN9wbwx9u
	 BcMF2XxH2nrMNHRQKxXGowgXDjtTKDw9GRMRIKplqON7PGnJXVa9yJyePxV/FeLot2
	 ptVC1UFquaKiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH 0/2] clk: rockchip: px30: limit the input rate of the fractional dividers
Date: Thu, 31 Dec 2026 00:30:50 +0100
Message-ID: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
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
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfMJGzRZMjxBHEk8Ndin83pJ7FuE0PK0AtSiq4Tqu7W3QzJRbB3URFD9dol4Pmy3XTOMCZUqZidgWF75L2UA0Jmo+REGMzfTGuLhQ70Fv/g4kEAn9QyZR
 mibI7+bSgdJFPruWX33MW+j+8LwbITWX1HNtVX7MeCvzwRT/ZqztD/4Ihu3zeuk+4BIcSvKnqpHMt6vE+Ic0sXU++wbC8Y0vLx4fx0E6RTumtbX0/3Kuv9xj
 2PqTWEBMA5ahg4KFiJfOdCl5GeZh/ucmTigoXKnQNQyd+sJmiU4tOAFppAH0v3At2A+o9GXxV+y3gZPYW+r2uTcZc1SrRQYLq9UPeCCc84pxce6uJznTBrEL
 l1o1MMPMeZ3Zuta2zMgNiVd0DIdZvtzIkBJaVSqd/Vyzdd2MxhL6SAKVXdNu1GObPeyDADhIdBbY8cYIGYgGPfgzUdFlTnVMMRO+DspweuiWqbB3zTMcUges
 RhyAY9lb/AWcDhUO5qigzAzQGNiapvzaZYeeEeTd5uJh46J4V9XRthkWrMnHSmWmRhId3zSsTDer3fmqejtEsbFejOgdGV986MDmek9QFmuh28z38ePHdvJm
 QmlFg7e4jKB4wlxoc4X3uPdq/HUcRjolC09H5vUxE7reeKzZf5d1wuaH9ky+LwVIbvO237ueMavelLgaHtxsq28H

The PX30 fractional dividers do not work with 1200 MHz at their input, which
breaks some UART rates. This lets the Rockchip clock driver limit that rate
and sets the limit for the PX30.

Rockchip and Jagan Teki sent patches for this in 2019 and 2020, which were
not merged. Patch 1 is a rework of those:
https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com

I did all the tests on a PX30 Mini EVB.

Bluetooth, BCM43430A1 on uart1:
- Problem: at 921600, 1000000, 1500000 and 2000000 baud the controller did
  not answer after the speed change, at 460800 baud the firmware download
  failed. 115200 and 3000000 baud worked.
- Cause: at the failing speeds the uart clock came from the fractional
  divider with 1200 MHz at its input. At 1500000 baud the same 24 MHz worked
  when made from 48 MHz. 3000000 baud does not use the fractional divider.
- Fix: with the input limited to 600 MHz all the speeds work, 20 runs out of
  20 in different orders, 13 of them with 600 MHz at the input.

Audio, RK809 codec on I2S1:
- I2S1 has the same kind of divider, so it gets the same limit. I did not
  see a failure there without the patches. With them, playback runs at 44.1
  and 48 kHz with 600 MHz at the input of the divider.

The board ran Linux 7.3.10 with these patches. On rockchip/for-next they are
only build tested. The other UARTs, I2S0, I2S2 and PDM get the same limit
but are not tested.

Finley Xiao (1):
  clk: rockchip: allow to limit the input rate of fractional dividers

Giulio Benetti (1):
  clk: rockchip: px30: limit the input rate of the fractional dividers

 drivers/clk/rockchip/clk-px30.c | 45 +++++++++++++++++----------------
 drivers/clk/rockchip/clk.c      | 25 +++++++++++++++---
 drivers/clk/rockchip/clk.h      | 21 +++++++++++++++
 3 files changed, 65 insertions(+), 26 deletions(-)

-- 
2.47.3

