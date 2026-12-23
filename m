Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798041780;
	b=gTpS+LX9x4KcOnrgy7JV17GSlen3Nvv2BTaQQzS4MtLGI11bCroIwZ0e51rUAJtBNJs5
	 619NCQdKvOZVNICdB6Y0zwIe8m6W0o29bdE5GBRmnBm6MFcB36ER6yLFPQ95bbApqCIv3
	 rbjnTebaguz9Wb/CM6Fm7zv4he7h4lTDH4dpTJ48uO/3oLqy5t4M/lvyvk1EW0B+EjCUE
	 4MX2ieqOyTaCRnHMyMk3yE20PLlDn/MyDVEJ+ddVTS6WK5qfK4bU6Xl1sFX48QPCjHl2a
	 9zgzK1F84L5z+wAZW8OnaetlbIBFMcT7qaPdFT6LZbZQvk6T2WFxtNjMKVKBC3EXdNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041780;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7uXDwS7uks+lQLw133Sfg56WdE1Ro1Re0oKpiGetbM8=;
	b=NkQtoA51MLbOrHXw8Mna79aLMOZBKJAKUX+TxM7tq4S5qr3/2+LT1dcpizDzr24Lx9kj
	 65eHahYhat/yMySbBm2KyXPaLZLEYRnxKqDalf5e2qc+CfXlBb4q7sEuAg9hw75SS3S1h
	 F7yeC+JA6IoeAssOQksw0csIHbIUcPu1Vi4fD7iP9NcE9EqYQhBZQK0BpGnUIM73HCozz
	 pqzMLY5VFe4EgVUreVcyukcfUbOFNkkayhjg/jOmhfvkraS9xvD9/7cBhoU5frCIe+YGm
	 ONoIjGCAx8tumS3+Ymmqqem1VbWVl83atPFZ3Ir73RDLLwYuOzV+WB9+hg4g/lbxZFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JhKK/i74";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46762606A31A;
	Wed, 23 Dec 2026 16:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhKK/i74
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798041779;
	b=W0pOLUclZJS+OqYk1UOJSGehBHGYNsVdmlf4CopgPWLqF7/KyJWSZMDh6+ZpeQXqaJNc
	 fhoSwvvRWB99jypYk7jPKidfGltp52wrxKzVnX7o83Nl68KoyoZ8mCDoNkoaqzdmXpsVo
	 TRLQOjj8AIPlExrQyYEOJDrq4n9G/M7W8dauPf9Q1gHpinJ2Arq0PDjO/AApKrd+6It5x
	 tIshvBv/Fch/LDuf9wDJUsGpkJha4O3vCRwx7APvq3bSv14yPXTEf36zZ6b/fz86movsI
	 3UEr1Vj1P4rUMoCzoueozCVmm3ju7T7rjmqyw8wSfdWEY49nSW/B4CbvSr8mzxmv3yQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798041779;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7uXDwS7uks+lQLw133Sfg56WdE1Ro1Re0oKpiGetbM8=;
	b=l1WxQFTd2CxtMeTHesaXWeaov0Gtd4OFlBj7pG9yphetepxaPf8aB2hW6AnHP4kbBz01
	 07XnlCe5IBwEr9bgrupFj4fk88tvpBh8HJSj7+e9eZiEm0zH7w2ym+Zxt/DnqAauyJ6yn
	 QuEc7WBh/Jkb1BczFNYbsCY3Z778ODuU+5iqIxMPABb0kotcer6c4zy2zCyxOwQUHRioY
	 MFLEgCB9Qj2nY6PbREjDNDoz9jRcJp0iIMFZ67K805pMP+bvZTc4ba92BgM2u8rLFQ76v
	 hUGWyQeYzZMiZoIwsm90DWi6ylpCkNidBzRNh5QZsyaJObPVs4NBmK+Ynx3K43gAMSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1DE21F000D9;
	Wed, 23 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041779;
	bh=7uXDwS7uks+lQLw133Sfg56WdE1Ro1Re0oKpiGetbM8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JhKK/i74AOW1BpMxXdEKzrsMVq+9+yJSsHLAxBiX9E1uyIV/qlcWccoNV0T3HzKhl
	 lakyTMITmPirhNYn/ND2UHgAIher1e/FwxBeIUVtK6C7UDGltKOW4cgKgVYtLy1Eo+
	 Mrw2wHYz7LUIE7m8aCKouOuFX0lBjRlS8wIX1rpjBtgvL7Aj4E40T24/iGBD1IOgI5
	 SKO9kZWtiwspJKlij5WWDPWY2X4se6uISByEll3aOmb3IV6Am6N01tXrjv3KIpzBg5
	 e3kwEgiOxWvfxYpzIfzZAGdzIPLD0BLCFiZ58Qv5DI0Cxm2pMvnbd1AoJmoMeMkhMV
	 Ub+XBcmBoqNwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1CB3157050;
	Wed, 23 Dec 2026 16:02:58 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH wireless-next v3 0/2] wifi: mt7601u: add Access Point (AP)
 mode support
Date: Thu, 24 Dec 2026 00:02:55 +0800
Message-Id: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOQQ6CMBAF0KuYrq1ppwjoynsYF7QdpEZa0paKI
 dxdwA2Jcfkzef/PSAJ6g4GcdyPxmEwwzs5B7HdENZW9IzV6zgQY5BxYSdtY5Iz3tOpo6zRSxUV
 V1adaKq3JrDqPtRnWxit5GY9PDIFaHCK5fc+hlw9UcWldQGNCdP69fpD4yv6OJU4ZLY4yYzLXL
 FPi0nkXnT20uLYn2HgOvx5mLwAzDVCXAuTWT9P0AY/Q2pkPAQAA
X-Change-ID: 20261208-mt7601u-ap-mode-c13aaf9fbcdd
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798041777; l=4078;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=ikYSSfOLuVZPabVISlqG0Je7JCd/TJKUOWzAbQPq+Cc=;
 b=pMqH/ZkXs4mYhANDXhJ30s+WVnqIbX67Gd3fKRJ0L7548o1ttDr6KHRg1zdRyh6CThsfdS12m
 qq6jNx2Yy1RABwB6+NPm/ZRvMA3VOVrFpFzryCMinaT8rINC1Az2IJk
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me

This series enables native single-interface mac80211 Access Point (AP)
mode support for MediaTek/Ralink MT7601U USB Wi-Fi adapters.

Patch 1/2 fixes a long-standing bug in mt7601u_mac_config_tsf(), where
the computed MT_BEACON_TIME_CFG register value was never written back
to hardware when enabling the TSF timer, selects STA sync mode
(SYNC_MODE = 1), clamps the beacon interval to the 16-bit 1/16 TU
register limit (4095 TU), and prevents BSS_CHANGED_BEACON_INT from
re-enabling TSF on unassociated STA interfaces.

Patch 2/2 implements single-VIF AP mode:
- Exposes BIT(NL80211_IFTYPE_AP) in wiphy->interface_modes.
- Programs MT_MAC_BSSID_DW0/DW1 for AP interfaces and configures
  free-running AP TSF sync mode (SYNC_MODE = 3) and hardware beacon TX
  in MT_BEACON_TIME_CFG.
- Builds struct mt76_txwi and uploads 4-byte-aligned beacon templates
  to MT_BEACON_BASE SRAM using a raw endian-safe MCU burst write while
  suppressing redundant USB writes when beacon content is unchanged.
- Updates TIM beacons on demand via .set_tim using
  ieee80211_beacon_get_template() instead of periodic USB polling, with
  race-free work teardown and SRAM TXWI cleanup on disable.
- Sets MT_TXWI_FLAGS_TS on outgoing Probe Response and Beacon frames
  and routes software-encrypted frames (such as AP_VLAN group traffic)
  through the keyless monitor WCID to avoid hardware double encryption.

Tested on:
- Hardware: 148f:7601 (ASIC 76010001, MAC 76010500, firmware mt7601u.bin)
- Kernel: Linux 7.2 / 7.3 (x86_64), compiled cleanly with W=1
- Userspace: hostapd (WPA2-PSK AES-CCMP) + dnsmasq
- Clients: up to 4 simultaneous clients (Android, iOS, Windows) under
  sustained multi-GB traffic

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
Changes in v3:
- Patch 1/2: guard BSS_CHANGED_BEACON_INT on non-zero BSSID and positive
  beacon_int so unassociated STA interfaces do not re-enable TSF after
  suspend/resume; reject interval <= 0, clamp interval to 4095 TU
  (MT_BEACON_TIME_CFG_INTVAL limit), and skip writes on ~0U USB read
  errors.
- Patch 2/2: replace periodic 100 ms ap_beacon_work polling and dead
  ieee80211_get_buffered_bc() loop with event-driven .set_tim using
  ieee80211_beacon_get_template() (keeping dtim_count stable and
  avoiding TBTT drift, USB contention, and direct mt7601u_tx() calls).
- Patch 2/2: add endian-safe mt7601u_burst_write_raw() returning USB/MCU
  errors, check ~0U register reads, update last_beacon_len only after
  successful SRAM writes, and abort beacon TX enable if initial beacon
  upload fails.
- Patch 2/2: program MT_MAC_BSSID_DW0/DW1 for AP interfaces, set
  MT_TXWI_FLAGS_TS on Probe Response frames, zero-allocate mon_wcid, and
  route software-encrypted protected frames (including AP_VLAN group
  traffic) through mon_wcid to prevent hardware double encryption.
- Link to v2: https://patch.msgid.link/20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me

Changes in v2:
- Document new struct mt7601u_dev fields in kernel-doc (mt7601u.h) to
  resolve kdoc CI warnings.
- Wrap two 81-column lines in mac.c and main.c to stay within 80 columns.
- Include all get_maintainer.pl and blamed_fixes recipients in Cc.
- Link to v1: https://patch.msgid.link/20261208-mt7601u-ap-mode-v1-0-75b40b6d04c3@proton.me

---
Veltos-Core (2):
      wifi: mt7601u: write MT_BEACON_TIME_CFG on TSF enable
      wifi: mt7601u: add Access Point (AP) mode support

 drivers/net/wireless/mediatek/mt7601u/init.c    |  12 +-
 drivers/net/wireless/mediatek/mt7601u/mac.c     | 176 +++++++++++++++++++++++-
 drivers/net/wireless/mediatek/mt7601u/main.c    |  78 ++++++++++-
 drivers/net/wireless/mediatek/mt7601u/mcu.c     |  38 +++++
 drivers/net/wireless/mediatek/mt7601u/mt7601u.h |  23 +++-
 drivers/net/wireless/mediatek/mt7601u/tx.c      |  19 ++-
 6 files changed, 330 insertions(+), 16 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261208-mt7601u-ap-mode-c13aaf9fbcdd

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


