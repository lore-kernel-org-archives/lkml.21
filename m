Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830293;
	b=fk/sj1tWOA+LVRNeGIFi4WnHNYbmTiXiElmKhP3HQ1S8bOOH3JGNx/g/htA0R1OlQOn5
	 5ImnlzwkKZvRZ2G2BrAO2LfzTxxLzHndz6wwtVH8Fjvu6PCT5KiaO7HIr+vDHnANkr/6T
	 Pl+L77XHAPlejLYsHwNeHVlH9yvZg4qchK5FJnZYeASIrsbyM0yh+1Iev0jY6FETqUIAQ
	 RFochq2OdsITDXuwUSWy63TEU1ujP7IobKsuCbmNeEgDW8rrlWXBwuUw4eTy9fx65VA0D
	 Sqz0wBPeby3GfaaooSvKTdWThJPlmgyLDFAGinQQKfZB+omVNYH+P65l5R21OPgO7Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830293;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9PWBuH8iPxzfJD9lZkvsBEuvUZ3y+XfR4lI9IVcQ0DM=;
	b=KUJKZTtayYubJuk2hvihE8MCsy4bVO04bvgShVVB01G3AVxULd/FEOzys1MSo+he4JPE
	 +GWQGFp/QzHuEZ3JQFkjIjwg110M46/zA9viVp/gSoO/hMtnbf0+3AE3hEwKhb79IvTSd
	 Fyrkbid2GM/AxY7HDyJc7KfufL8RynRGvJP++p7Tp1HNR7BkLWpWJmaMNZlY6rYQ7o6/L
	 VC7FjHftVQT5oC5M+uqVgzAWqkZNw6lozSISrUnZrEk5+yk8eUx7dRwZwuMtAOiZyLK41
	 hlSGl6/48SHyx3ueLJxWmAv8KcAT2FoXo0+l4vJX4Tk+kRsOO5pCUAq8s0s51sRrf1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIjii8tF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD13A606A330;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIjii8tF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796830293;
	b=xamcUDhgxlxEur95wH4HNRZ9YWJyDmvdB4sBWYAwCX/BwY+/1HniVEChngTIMe2NhaRO
	 ExOEEFOfoLZifO0V6tHg8bekLDduO+9bi4efTnbOg4KnXcKn91YRKSpW5VXwutz10jP8u
	 vpMMEzFhOHshGnC77g9RWW+cUQPha9K+Fxtti9JsYVa/87Ahvd/7OzQPTysCLyW6qiD0z
	 BV/aZmbOyL4YgBalivHIUZyoh0yflyZZIPuEuXFsCq4irMTMDnjV7ebRqHHgIzED1oE/r
	 tK0NQRLgFq9cAYBditq8L+Cmog+wBxPJpFGsfR05N3gYd8yxJwFFUnUKMuRbLPP7P3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830293;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9PWBuH8iPxzfJD9lZkvsBEuvUZ3y+XfR4lI9IVcQ0DM=;
	b=X8obLWFJWGieSv08tau1BDZaCsyF8HVhNVxiyXeGT6evNnxKvbfFQS7/UzME2zf8ogyW
	 5NQCfzUAFzJ/2bjBoCk1Z2aR/Uy0CDRjcVc2YNvuiJh3/pEy7GgRpSw+I45Z67EcbVjsr
	 r5GpeE6mutmy122wlCLwt7870nEqsLZu6B8QRLUgvP8jj1r9iyMyP6/aZm+WcHBV0rLSE
	 oeM9z7LvJQjvm3dGHaAyZu02492/zfhME8sJ5GfwBKhtPwU/SWCVXzjHI6jpAedMku4dB
	 hBJ06rha7Ww6249uEL2gIagMoCaA41BlXPzINDRqx7FSDURy0eH//2iqiRNNo/vnV0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C00C1F00936;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830293;
	bh=9PWBuH8iPxzfJD9lZkvsBEuvUZ3y+XfR4lI9IVcQ0DM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GIjii8tFJ/+2oMYH8xYU0jqfiYxzV7l5lqM1D5ifxVT4IKwHIlTBBgNvTCSme7wst
	 0vst6G5ruE0LWfAwAjt16OSilELNjy6LYfm8rDqrnTenGoqydl3B9gpuhQq5K4ujrJ
	 AbHj5OulKdcTyfRsQAZyyMHJm/rKL5NZK/eKvZbMcgwbUjIbsYywzW7Ay4hxnwsONO
	 isZLl4JsLYJXAVTDXvjWVRle+EiOgge4Ef/9MPIRQKEW+OXcHHb9PuFgdxNDTgf+Ht
	 IFCvr775Ff+/XAmhBhAU2xqpFOv8YjP+orqaZknBUF1wWcS2OU2CNrGYDulBm5H3gB
	 Ex4n+cYJ3nyjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80864519FE;
	Wed,  9 Dec 2026 15:31:32 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix PDMA transmit
 DMA bookkeeping
Date: Wed, 09 Dec 2026 15:31:29 +0000
Message-Id: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOTQ6CMBCFr0Jm7WhbhYIr72FYtGWEGgukRaIh3
 F0o0a3L9/flTRDIWwpwTibwNNpgu3YRYpeAaVRbE9pq0SCYyLhgObpBZoJhXzmFLQ34CyRXXBU
 6PRZawjLvPd3sK6KvsDSh3Mzw1Hcywwpda1oFQu1Va5rV2vCHiI/Rl792GxuGzr/j2ZFH8P9fI
 0eGuWQ8F5SeCpFdaqfsY286B+U8zx9GbavxAwEAAA==
X-Change-ID: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ho Jie Feng <hjf3108@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796830291; l=1841;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=EES7N4wcjITYoBNF+Vj6R9c/P8AkI95NG6ekHpU91ho=;
 b=zx+4E9fkEkjYyxfhPAvEI7wk7N8y1y7PXE8DZtwnXkjUc15mHMxo/LOWOGMCUL/VXWvecpZgF
 eVMW1hSgteMAT1CeWAT99ICd6ll09pKkYkfEIhvZXemgJEOCUWJF7iD
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

PDMA packs two buffers in one TX descriptor and completes descriptors
one at a time. Keep the skb until its last descriptor completes, match
each unmap with its original mapping and clear the saved lengths on
completion. The mapping-error unwind in the first patch is shared with
QDMA.

The third patch resets the software TX completion index when allocating
a PDMA ring. This lets the poll loop reclaim buffers from slot zero
after the interface is reopened.

These issues were found by code inspection while developing the MT7620
port. The driver object builds on little-endian MIPS and arm64 with W=1
and KCFLAGS=-Werror. A host test using the driver's PDMA setup and poll
code with mocked hardware reproduced the stale cursor and verified the
reset. Hardware testing of this standalone series is pending.

OpenAI Codex assisted with analysis, preparation and validation.

---
Changes in v2:
- Shorten the slot-zero DMA unmap calls in patch 1 to fit 80 columns.
- Add Ho Jie Feng's Reviewed-by to patches 1 and 2.
- Include my original PDMA completion-index reset as patch 3. Ho Jie
  Feng carried it in RT3883 v1 and offered to drop it from his v2.
- Link to v1: https://patch.msgid.link/20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
      net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
      net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 35 ++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 8 deletions(-)
---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


