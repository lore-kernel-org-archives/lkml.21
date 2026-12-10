Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899208;
	b=U7fPd7tBc28uuUOifhX2AB13PzY0OmYNsF30+2rsshDpKNLoGPmK9GSQvaKNlx6Xgyh6
	 xjI3EvrvsywU41/JdpfrWPxIU9IdyVCCCBcjMz2oFMAJ47YgNoGyvjpRxhFTJb3wDo+bs
	 IvTzmFfpRcdQqg/AO5HefZ2S2vINuXH99Gj1XJX2MFB+Odad+tp7OaMxm0/jsXNomNNIC
	 iuMmlpyhIQN4bRy5pfP0U1FDagrLmB+7cdcr+pDf57oVPgyuYq26x0VzD0xovlN8hh6BW
	 uL4dNt58Kys0x/ahI6eKJL8tuaydrhw4OqpVIFtkA1MvkUKD+IMH9wp0NYz9S6nssOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NNJTN3sjWeyJCmM35Heo8CGx0zw4j9Cmk4Ku/uZUm1A=;
	b=c3LuOp/Bcc6UiHL8V6DgWSgZ6asOsVKEE78AAWb8N9gePZF3NLiLklyp5GkhzOsSd77f
	 o/7bf+x+nJWMPpgQ31F4MabBfls3EnHXPwxT9yz7wYRwGg2QmI+xv+h7BpIU6Tva4gC37
	 3OK0jA/P3ak20MwjJbNis1OvmjPt7Phd6CYwZngCLr9k6TLv1EhqVva/3fziApZrcs9wO
	 DhxYAZBW//fWvIPV6VSRJw1vo/Pl9Vjck9yYkaxLviO6FT4jHqGmnuAXVQm1FX1nQe509
	 5CxxIokP6leaFkWHn6PAPq7/NJRX09bxW2vVFfFoTyEZcYQnnwekAYfzB1L6DiKqnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JZbRp2Pv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF2B606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF2B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JZbRp2Pv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899205;
	bh=MzoWb0AhcfXwyMMowrIVSsLFZ4kmdWLs0UPap7kXmBU=;
	h=From:To:Cc:Subject:Date:From;
	b=JZbRp2PvC1UyY09yrXun4yiU2cPbiXvtdyqTE5Ut8YlVkkemxJjOk5Wp9iFs+/a4K
	 3ABz3FMYBDG6lmkfC1POoH9CkE9JT2HD525JI83/NhaXsnd2myW6U6Ofh73sGHPIi5
	 UV3Hj6J7DWyQRgfHlfNXnDImsFZocV+68ZUrYT9ZzScTrsh53IpDrjw2kyh3SfZJ/N
	 mfkWiT4pUH8mKgZJ+UjCMfoR2IBl8UbhpbCx0kkSksCr5fbA1K8AB+dXg0Dhnu1jM6
	 SLHw+ccwbArSvobPLUT3EY5OzX0CjWAuKkuo8CsVuDYe2YScz3TvpUrlFeKAmdQ+6c
	 CAJsbcpF9iU2Q==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 30D6517E005A;
	Thu, 10 Dec 2026 11:40:05 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com
Subject: [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and improvements for RCS
Date: Thu, 10 Dec 2026 11:34:37 +0100
Message-ID: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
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

This series performs a couple of fixes in the MediaTek SPMI 2.0
controller driver.

Specifically, first of all, the bank register offset for the RCS
interrupt was incorrectly calculated and would miss two interrupt
bits (which never got fired in the tested platform - so that was
caught by proof-reading the driver while doing other changes) due
to a typo (7->8);

Moreover, as MediaTek discovered, the SWINF channel was set up only
after registering the SPMI buses, producing R/W over a 0x0 register
offset, which obviously failed: this resolves a race condition that
would produce a read timeout if-and-only-if the devices register as
fast as they should (heh, just immediately after the driver probes).

As for the only improvement in this series, that converts the RCS
interrupt handling from chained to nested, which allowed to also
use threaded interrupts both in this driver and in drivers of the
devices registered on this bus, which greatly reduces the blocking
time in ISR in some specific cases (specifically, in the MT6685 clock
IC drivers, which are not yet upstreamed at this point in time).

This was tested on MT8186/88/89/95 and... of course, also on the
target platforms that can actually make use of those: MT8196/MT8894.

AngeloGioacchino Del Regno (2):
  spmi: mtk-pmif: Fix bank register offset calculation for RCS irq
  spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler

Chris Chen (1):
  spmi: mtk-pmif: Set up the SWINF channel before adding the buses

 drivers/spmi/spmi-mtk-pmif.c | 63 +++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 26 deletions(-)

-- 
2.56.1

