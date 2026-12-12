Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052952;
	b=RRJbnuGGimTix+PZ9LuLNtNr2ChxrklHUa2cVEAMSh7xnKfjrRSsQfEuk6QyShfhtuwP
	 flFTDuwoP6xco/65UVIgbh/0amlb+vH8oOEDg/ZII3Eliqzk2OrdxIvPCA/9UvG2NUw4Q
	 u/RYEGtFjG3F9Z2LM6vnWkGz+x/emjTvkYrxzEqiJcqcvnKe4STtpUSSfu0k3OWSQaROc
	 FgDTyJk652BK1fG4Iz2gk+E6i8RrHPminhlwotO//Z55Led6A65Bg46P0HPwmlEhB8hU4
	 W7FjNCf3MXYpnkXv/keLSYToO1CKYuMswdUljaab/ZjOSSeLOruBXJvzol6dKK/COOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052952;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qBRJzlhoXFKLRXBkuz47V5CiLCpy+2wxyLsq0lyFAEM=;
	b=Q3uKznP2XAzQbT5j25kJ2Mbu+qnOxPC4p1gUo7KolWn4LaQTi1f8i89BpRsISWYWOlfy
	 debn91jP3UyfDoi0CI4EgwQlC6hBnjWq4Yxb9sDe/5+DAsVqhLmPBqmyzkZ2fcRQeIRJ0
	 23lk8Ikx77dEurQ/waSHGttRtHU5k/1b/BAYKzLnr6zMxUHDJ6SJmHQdIlsoenYg+MMep
	 c08sxAxPJ2FOIgmSFh/aY99COduVR2tT0dxubxEWMUjq4ajhDcs5sfcHHhOP7mMjTlaYu
	 HyuCY9dfRL1UJnqXY4fueU5ZIhEVKAEHv/s9F7y21gP0uWWxgEfpZWGiMylxvFVhcDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVsFkkQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A24606A31D;
	Sat, 12 Dec 2026 05:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVsFkkQM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797052951;
	b=qiNJBWm+FbU0CBPK5NDl9ILCjedhkaVsgs+T5HBnochnf0HnE+MiTmGgpylmY3YJ7WwA
	 ndH5yYAnzChZgQWU2uew9gQrFv15OeAlr+GTry0Jh8bqQ9S82Bf1ctni7seIUiG2zzb2p
	 p4NdUcGRqKV+iOJrt1CuJlpN4lxAVdymXvYzgEEICO2GJWlgRzIutpqyHBKX6RPehuHHL
	 4OVQEHLSv607P/F3grYDQfA0ojx03ikJT1qu9KcbySXvTuR1lnAC0vof8o3RsR9c1il9t
	 UHEQENVPYrfxxZmmUeEGqhA0I8HpZHfOJLE0tUQHSYEDD8WTCjdCLgtYKwqATXJN4Aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797052951;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qBRJzlhoXFKLRXBkuz47V5CiLCpy+2wxyLsq0lyFAEM=;
	b=kIdSNw52Rycf8hX6SJikXWPIlS90O/g4+GaboEe55XquYVm1kDwbEmqhZYTzbtfdNedk
	 C8zqsJY9HCKAXW8TPfOo3dmMKOt8KeRl/xr5KbRw7yZb4+uvFX3ArcjJEDnNOgVTsiYWg
	 IXKDz7vV7320rt/971vNzyfr5JLZklkjESkZ6N2wz2tiKH44Pm8GAaFOwJD7f5C1HJh5u
	 YMpFU6jRY8aSsosPQa0w5pwuPZih9QhN3xRCmjmtYXtE1TenQi0ExjPr0h6yDMXrrsOCb
	 hUYyskfVL5UO/PR0hfmlO2Ye7p8jFtvcWlS8OMQA+kWt1V8wnwiFDi/JIR+cgKisXGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9981F00936;
	Sat, 12 Dec 2026 05:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052951;
	bh=qBRJzlhoXFKLRXBkuz47V5CiLCpy+2wxyLsq0lyFAEM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BVsFkkQM16JQt+n1xLnk3obA6/5uSoTIeXJorOqOnNmFN5x4NAyCp6RRzg7GccT7M
	 CxFh1Z4eEyTy3Vd55WKj5nf7ktjYJX43VxlJ/c2+/0FqxS9qaOD8almPfICwkc36JT
	 N2funRHkHwJR1MoO10dVPuj0zYt/yPL/qx5d4TbQFMUlOQAdYJYqRiggDGIA+QE+8I
	 XLeB3BMXl/Qw47VFaI/xwgG/f/wV91eqS1Yhxaf26KJGJNQh3AI6p40dV8kWsKjaOA
	 JWGYrzjJB9KXgKfZaflm8LsjmE5QA2JJ6WOLW4+G97YyX+y9FB6vcHoLsOoRr/AEA4
	 ClBt3aJcFyJcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A61CF52C8C;
	Sat, 12 Dec 2026 05:22:30 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH wireless-next v2 0/2] wifi: mt7601u: add Access Point (AP)
 mode support
Date: Sat, 12 Dec 2026 13:22:27 +0800
Message-Id: <20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOyw6CMBREf4Xctde0BUFd+R+GRR8XqZGWtAUxh
 H8XcO1yMjlnZoZIwVKEazZDoNFG690axCED3Ur3ILRmzSCYKLlgZ+xSVTI+oOyx84ZQ81zK5tI
 obQysVB+osdNuvMPbBnpRjOhoSlD/6jioJ+m0WTegtTH58NkfjHzH/o6NHBlWJ1UwVRpW6PzWB
 5+8O3YE9bIsX8AlGODPAAAA
X-Change-ID: 20261208-mt7601u-ap-mode-c13aaf9fbcdd
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797052949; l=2330;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=63bVI53nKYtkCmMbfVP8IflAL5/v0uM7wn8xpoNyixE=;
 b=5VXcuQeCsb1UWH/0i030+IxzxNgH0DU49YeDYAU8+OLDSmaWaZhsBSbJfJwiEsrh2BgMMwOrd
 E/C6kM35FG8DaRfrEsoilwfuFvAty73CnVSRe1SIasO7+du9cNRe10o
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
to hardware when enabling the TSF timer, and selects STA sync mode
(SYNC_MODE = 1) for the existing STA path.

Patch 2/2 implements single-VIF AP mode:
- Exposes BIT(NL80211_IFTYPE_AP) in wiphy->interface_modes.
- Configures free-running AP TSF sync mode (SYNC_MODE = 3) and hardware
  beacon TX in MT_BEACON_TIME_CFG.
- Builds struct mt76_txwi and uploads 4-byte-aligned beacons to
  MT_BEACON_BASE SRAM while suppressing redundant USB writes when the
  beacon payload has not changed.
- Periodically refreshes TIM beacons and drains bounded buffered
  broadcast/multicast frames only while AP stations are associated,
  with race-free work teardown and SRAM TXWI cleanup on disable.

Tested on:
- Hardware: 148f:7601 (ASIC 76010001, MAC 76010500, firmware mt7601u.bin)
- Kernel: Linux 7.2 / 7.3 (x86_64), compiled cleanly with W=1
- Userspace: hostapd (WPA2-PSK AES-CCMP) + dnsmasq
- Clients: up to 4 simultaneous clients (Android, iOS, Windows) under
  sustained multi-GB traffic

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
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

 drivers/net/wireless/mediatek/mt7601u/init.c    |   4 +-
 drivers/net/wireless/mediatek/mt7601u/mac.c     | 165 +++++++++++++++++++++++-
 drivers/net/wireless/mediatek/mt7601u/main.c    |  79 +++++++++++-
 drivers/net/wireless/mediatek/mt7601u/mt7601u.h |  25 +++-
 4 files changed, 262 insertions(+), 11 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261208-mt7601u-ap-mode-c13aaf9fbcdd

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


