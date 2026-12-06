Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585723;
	b=bcxD+xANIm45olGkSGLkDsG/HON/ptmropUJhkP+cfdlMUeUf9GVCN77rKIdmsm7eqZu
	 Mo6EPvczm5Sa/AkuC8WyQqr58B3wSZN3SGgOn43ZWel2VbgOYxiiWTfbgqApg81bJWZZ5
	 yxycz6mXnO/R3H8J7B85cS98mzREKRp+cosOhgDWfdcTyyVpwEIqj4HnSik5gnlBxo9JH
	 Xq6oQbyQAVWBSVDW65fIGTIaDFdGNicG6CaHCUacZu1vYLiKBshVWoypjmv8GPn+q2R2O
	 jIZMvclylcH/69A49cIEs5J/QnDXLQsVYi0nB6R+7olMaNu5f2C90+O66VJEQr73BvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
	b=oxoRC5IyWv3+LGZjt/SapPmZrDVyqrHA5K97h3VBKQ0nvLf4V62EvPWHtGT7ZAi+/xhD
	 htbxgq37t2ORWtc+IvaFP/zJI7IK6fWTCuYSw7G3Rm7bCHyu4GgbwCXVyKhdjRtEXj0Ta
	 dOypH6+ZHFxq6uGF4YuERgvkKixFQ9Y1aTJbjMS85Xr/4PlQk2pQU44CHH1KsnU2nP4yK
	 PRB5mYQJT7Ri8rvbeUCOvF63QFDAYCXt9m9qurvz4Ckc3X6A2KfS5n/xBhvjGQY5wWAoy
	 5oDDfHaSutaItodviNmeM5HWDG2XSkwOdjFXkohUNJQTh4akxBD8USHRkTct1KI0uaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED8606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EED8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso30364865e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585721; x=1797190521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=IUMN5TXx/Jr/vgsnScs1wtG3BWLxV8OocepOTh5MKJY6xbp0//aKPn2m8f2BNDDg6C
         fIEQGMvPLS16KRN3xYdVQdcDXXELN0PEYfVFseOHqUOthNjnufPWYxko0tK8zIov6C4F
         +1G1aEP6uPLWQTVz8I4W3qo6DahNNAmsnvv7r0UjGNxNM2s20VG2ryWJ3iE95i8Qzse/
         HtKbhlyJIWL8zcyEIu3zvoveE73S5JagCSgDbLb0FKPSJBhnO/+X5rVYmTtc5SVuhhtN
         kkkFKhWJlLR0tpZsiwnCyvR7Chef+vUGi3b5e1JnyIydj+eFNh6/q4XBTCsx3KEhu8Kz
         UiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585721; x=1797190521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=N5QgHgyZ2JqD6RBpFkisgzgzr93jD+LTxX9IRCc3y5O9byC3Nmlvu7i7mw3+uq98P4
         +e7XYZqFHBjOUDhWG85mP5ZSybHz2NkxTHz39Pz7w2x2dMMDbi0/f/IC4uIQ+2sEIVdX
         6A6uSGM2kA7x5/xZO9Emucam+ekX9tsvmTa3WtNaS37eGAX+dDWSxh/cZ29XS8nGQS8s
         K1e89CEHHreLLMyurTqN1HMY2BOW1NNLWhQVby3DLyVi08PViTdTt7c8Gm3iAHzOUTO6
         QWNEpLIaOapDp3BBU7v42iFmlxzBymniELqAmVR2/sKoVC/BH+BnVvt5+YJ88Z62ow2s
         RfQg==
X-Forwarded-Encrypted: i=1; AL+hErHsCunKwj4ECNDCyxPi7qMbh8jTYtn0ps5gjtnbC/lNHWje/UJ3bxK9Fxi2mYsk5ULP2Iz7i9DSKSpQ1mM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D2lW1keTk70eFuNPMx1pWhQJGM7jLB9C1bSZ4moTkdxccNnZi
	iOi7Nc8FRJp7RxjdYiY5vZpOuDBKPDegzAy0jFHW4lHG/i6o6FxpygQS
X-Gm-Gg: AZFdTZdQ6PduxSVHAapxULTulOhbYoC73eIuhX0wvfJPjflZXfixUUK95yZwK61zzFp
	ytc4c4a6Xzi4JbnmYYeeFP5CfQFGM37FVOWNmMNCzXpZezoi9Jfnfj3vl7EQ+YJrV8Q0wuDalkz
	5TBnL5C3PP7Sca5xJ+JWnYiCKAavmke42ELuOxyRuNkKapYndPKwObGwynqAqTomuxci9bz+zwB
	8aI2AOEDpEvT/XYDPfhChwb2z0qK9ZZW1rh2jH7fQ1ebsbUfldlQ8gZz7ciz/VKEMkAo9FZ7/MO
	T3rGKn40RlxNsCm6zm7PVzarY3bhTXlFAAH5XPZirsGVNHmCQ7gdNdumE3YyUTW1rQljWrXWL+v
	meajklqRUeCEHhasXI5fqPMbTENawspu0RKNdtiM35X1GIP8XLJ3gL9Em2cs3haa2lDs+aHj4z/
	+q+jKv8kiolQHq7N0fB0ex0Rkipu6x9aTyZinOzxIO5zr3tV+8thVSuLBrrdkiALzPZxBURCjyv
	U1vU5dvWdLjPLf+NHtY+hLZ973Ti3pUZ+UbYiniUc/fGnP3o8F31TMC/zEkLhffNM2qIrfq7NxD
	IhYOGndaSMMvFJLI1X1UXpQRzg==
X-Received: by 2002:a05:600c:6306:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bbeb8b9319mr161143455e9.22.1796585721446;
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12617021f8f.6.2026.12.06.11.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 20:35:14 +0100
Message-ID: <20261206193516.136771-1-wafgo01@gmail.com>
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, other register layout).
So I made a new driver and share only unimac.h, like genet and
bcm4908_enet do. Only one RX and one TX ring, no Broadcom tag yet.

Tested on the WAN port of RT-AX56U with a local DTS node: ping with
small and 1500 byte frames, oversized frames, MTU change, link down/up,
MAC address from NVMEM. The DTS node comes with the board series when
this binding is accepted.

Changes since RFC v1:
- binding: all six interrupts with names, fix the example (Jie Feng)
- RX: check length, SOP/EOP and error bits from the status block, drop
  truncated oversized frames (Jie Feng)
- add ndo_change_mtu, ndo_get_stats64, ndo_set_rx_mode (promisc only)
- reset UniMAC before stopping TDMA, a pause frame can stall it (Jie Feng)
- fix interrupt ack ordering, mask all INTRL2 banks, IRQ_NONE if idle
- NET_SKB_PAD headroom, max frame length includes FCS
- remove tx_lock, use netif_txq_maybe_stop()/netif_txq_completed_wake()
- named register fields, fix RXCHK/MISC_CNTL masks, error path in
  hw_init
- TX NAPI: no completion with budget 0, dma_rmb() after index reads

ethtool -C (coalescing) I would like to add in a follow-up.

The vendor driver is only available as binary objects, I used Ghidra
to understand the DMA setup and the RX status block.

Thanks to Florian Fainelli, Jie Feng and the Sashiko review.

v1: https://lore.kernel.org/all/20261204143652.386911-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   81 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1143 +++++++++++++++++
 5 files changed, 1245 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.56.1

