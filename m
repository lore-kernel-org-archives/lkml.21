Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710469;
	b=efaSoj2JqRaePC9euJCH/q9VgUyM2Y2C4IaREGD/pFx5jNYU7hdt4wb6yn0YiDEOQYAO
	 GwQjJLLci0cVsI9IFujK+/kdm384E/esnM1TLSAZ+HNrGTaxozkfKcfryJdTxP8X4UjSb
	 oDb6VG+CFk2qX5dZNHOnCRCQhrO7DRc8v8vJ1Tkd2fquPqSwt8WSs7UBmnprV6umtK9Mw
	 s0LDYrz2te62jqghYF4Hk4H4rCdyHVey5QQGXSr93vevdM7LHhf1GW1DuVvCKV57uiIk6
	 MPDTT91PFuWHL2Hk1rRjUD6nyh5PxrdYkMeA+Vf4x6casnUsudYRtyce7eqbQs3rEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710469;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=1kaX2lmVRra6gtjH9W31vffgG3kfnceFscEd5BW3eS8=;
	b=fDyzjV5tD8YFUl6g7o7J8FSK70GTZm1wNDfQIJdI+EzN3BFdyBikjP41UlxDKfIUmDxU
	 Qd5ldSK4e19nGnU5v4wqMMWcOqL9aAeDtPEaGdxiIKJdY8MjtewEtehzZlTSMer0kB/TZ
	 OJScRfXWLSaeklCPLIA6Z2zjPtgrcoyWhYId9c/BaqoBZqxrntYyqhbZaGLTTEQSQyJQB
	 dzqvWiIDk6PZat/BAiWX4frdBash1cSskOTk8rx8RqkZ4zFIYZOgg6wuH0O5jo5/3JseW
	 Nn2Y+EJ8EHpeeC6PlkkZzVqp7Dwejcq7i6Z3hvpGjinAbVe9+8lEYQo3+POkqko4/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cCGdAtSd;
	arc=none smtp.remote-ip=62.149.156.147
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3B1606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3B1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cCGdAtSd
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jCl0xwck0ct6mjCl0xe4rD; Thu, 31 Dec 2026 10:47:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798710458; bh=86trHPfJGy7b896ppuj0IlqJrnJdyXIn0nRsCJQRgyk=;
	h=From:To:Subject:Date:MIME-Version;
	b=cCGdAtSd9eiZDup8SHAD7WDpH+IS6wxgsB/JshB3PgTqJsZJj5zUHeGq1gctcP11u
	 BEE15C4PK5iYgdLbS3z1Uwp1b6exwX/BFF7erYMvQJZ7k8Fx9IbTsgZluukFzHOosn
	 2jgHB4TSaOwXUyrtfNhSQyB/6G6zF1B/Sh+rJfDvfx5sKlKmcQ4VEPt0ZLcIiBww41
	 e712USFny92hQ/cF3TGp0FlkEHUPJKSbDvNyEOSD9NSfQG0nJcDj0IZgOSBV/UUuQA
	 8vpgicHm6AB9PEFzK+vO7vb2CLazzosApJEUa/B3VyfbOljsYqQgOWhviCE/xzJjb2
	 kKPYkC+mr3GOQ==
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
Subject: [PATCH v2 0/3] clk: rockchip: px30: limit the input rate of the fractional dividers
Date: Thu, 31 Dec 2026 10:47:34 +0100
Message-ID: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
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
X-CMAE-Envelope: MS4xfHY2rI0+JP48ZFPbDYZgK/jRkZYl3z6b0WEy85oDIPFo4ZApY5pyLvldhUKQvY0kH7uHj9+SZL0QmM481XKf66ZMKQat1p9itAZFGj4crrJF+d1sgN//
 ZFl3Ce+u+qUQ0/0TaeUBkcXOYiFQcRlQFNjKMqhIDm6/gw31mrSJQBcle0WeH/ZPC6qaHdCykEh+eJsPvi9mUMzaw8U0eH7NsID9NNGG2bcrNCFN7wz5uso4
 8EkzMPEW4UQYADKSrKfK+p2/k+DCST0uxjP0BgRKM3YXorXFCmHHO5qB85GW5iumS50fOKWI0yucDK6maOAmEd4i5dN2DwllrP2LA3gbSksCfTExjHLEjHkW
 SchT5US9at83UyAwQucW4QEzfj7ZQoxwNi6VbBn6faIkA9wigQ1j5kmEH1C8rbZan2cp7Xf+Gw+aXS732TpvSxZpbDMHu7vHV7ADnMyS+1rozTfO6XufzhXo
 qNFdSEQjUg4SQjIBdiqD2THZiRiQ5pfzbFvqvWzwag6af4tFGUFL7+HdKLKVXnZxIY9bix8bcpf+50DY0qCnyVXpbrOTWRt6/kIXAyvRDtjaD2G52/luM882
 6MlahYLxV6IrGrQrD7tvcE/2yyBqA7XgzMGrzW+4Hekz3tKBFJ2kNRfOBnOu8sM71Ji4Gfc8c5i5pjlepzE7ut78

The PX30 fractional dividers do not work with 1200 MHz at their input, which
breaks some UART rates. This lets the Rockchip clock driver limit that rate
and sets the limit for the PX30.

Rockchip and Jagan Teki sent patches for this in 2019 and 2020, which were
not merged. Patch 2 is a rework of those:
https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com

I did all the tests on a PX30 Mini EVB, with v1. Patch 1 is new and only build
tested, it does not change the rates used in those tests.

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

The board ran Linux 7.3.10 with the v1 patches. On rockchip/for-next they are
only build tested. The other UARTs, I2S0, I2S2 and PDM get the same limit
but are not tested.

Changes in v2:
- new patch 1: handle a requested rate higher than the input rate of the
  divider (Sashiko)
- patches 2 and 3: no changes
- v1: https://lore.kernel.org/r/20261230233053.3819208-1-giulio.benetti@benettiengineering.com

Finley Xiao (1):
  clk: rockchip: allow to limit the input rate of fractional dividers

Giulio Benetti (2):
  clk: rockchip: don't ask a fractional divider for more than its input
    rate
  clk: rockchip: px30: limit the input rate of the fractional dividers

 drivers/clk/rockchip/clk-px30.c | 45 +++++++++++++++++----------------
 drivers/clk/rockchip/clk.c      | 29 ++++++++++++++++++---
 drivers/clk/rockchip/clk.h      | 21 +++++++++++++++
 3 files changed, 69 insertions(+), 26 deletions(-)

-- 
2.47.3

