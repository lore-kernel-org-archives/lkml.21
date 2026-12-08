Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722596;
	b=ywvoH7rdpmLiwiSbb7jS+ceG418xqxo39gu9er2Jp//U67gEUVp+qPTRDvebHM4fkdFt
	 S4YaBhLl1+SFyEAVg/oHIl5cC9Xqfk+xfN7BtLsBmn4XSmndLUBWfSlKvi9zyDhGRGlbR
	 9sAY/NC52cWKcgE/z0S1ryZgh7Rr9ahQSrd7pxGlEDrPhoKDwUIoSiEWu834j2v6HLnVL
	 oYXXBsiGGC1pXpfXyYyE/38fOJLzj7JOPUVAFohaZraHzqTJpzrYh48/ZoRxCggNvlE/1
	 JDrcg8SL9KssVR2QOlfZyArMbsYz42ZJO7PQeTdWErBLZsmnRjidsN8y55U9EiJpr+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722596;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZW5LLeO+tjZv21tE6AGZtgWZ3p3alVXNLW/CIoha4iM=;
	b=XhXu6AVhTE5iKEYoK+QsQlP8mW0jfghDkouEmVeBnXF673qhRPExjJginagnyGvI/fri
	 aIurFAjhrVVw8X6hvADRvveb+cnHEhBEkS+Y50q7bvQJ0MTeSlxKpEpuPDmkB7ADJmpoj
	 bEQ46q8Ga2N28sTmSJEuC6nL+T0cLrARTT+dRnBMEQaHupu00Sbd1EnjfzqfgcVywhmZh
	 0S5/qZDKifmj2/24xGyVAtVD8EZPue56NcCn2TSoIz0in+2/qcaIns7lKn/TUGBxTKPWp
	 o7PNO6qjsjUb4146lEO5Dl3Q41pHXWJtFCcVs4npIm3puFQqqhf8VnS9llYuEzQ+RKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koDRysCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E04F606A31D;
	Tue,  8 Dec 2026 09:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koDRysCz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796722595;
	b=D8Q4PipenuhbMeH6UbmoqsiDyVOi4ts8hqWjKjdHCPyt2NxMLMdEvg+8e9lZUbJRchBj
	 h72l8T39auN5f57BTBwmlh635OdUFn0akSRdMA9v7u70h7Y+uuCe6oIa0nxToMDCcnrrA
	 unHsSWTXyHGkC4dELS7pBcZYChEf0Y4ZBZZFN0hP1DXwTcqMqof1MXizYYolK/IFCcJun
	 RLscdxET+Rn8Ey8Hq9TXtG7NqGcdVlLBExSuO/kPp51aXZxUCYMMIBiCuesHHCJoV4THS
	 p90bXB5TYDgOXQpHOK32ccZoWASuXE5LHRQF8NKU8sceJk7N7ReTWEBAOXSDAqFgaxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722595;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZW5LLeO+tjZv21tE6AGZtgWZ3p3alVXNLW/CIoha4iM=;
	b=I122vcKdi5y3PMYftjHwOXejSO8XaUesPvx16gZ2AUJRASNHpxJlpBl6wFUdjQvekyeH
	 oEVl3aclcfczkfKsZPfaLtcgrsbEt2nHMiHEJZknlOBOsYxValDb1VS1tUHpr/Q9WfasW
	 6sliF/CkhdTJ1UsYXzvG5+g3WsYpqFhEW48+kC1TrvD+0qR06+QrtmbTw54+V+LVEBbe7
	 z+DLkhB3lCB+dlX23Plj0m3q5V1iBmg9E5EdMPzHmWi32qGXXR5DkEK5HgaisSnTUqsS0
	 38+D0XNo0dlOQZLqKYTDBxyOe3FOY/+uCLzSG250ssQNBDX4ncIE0jvqEUjP9N//Cmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ACCB1F00936;
	Tue,  8 Dec 2026 09:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722595;
	bh=ZW5LLeO+tjZv21tE6AGZtgWZ3p3alVXNLW/CIoha4iM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=koDRysCz6oF6K/UTomg2FbH0L+nbzQs0eykhC4dqaSYGHO6NycPecqoxWnGOV7p/e
	 eX9ZknL9pObnSOQFh9HXX+BPeBDXh2efc1Pij+pxsY2wP53/a0nKRzyUJq8EOWpJmX
	 p6z2jQOT9HOp6EnonCVj7jvF6GNuEm7T+6Iu31TCPGjWr+nUaGFtVExEoqiPx6SMka
	 OrDOEKF4BdXXdldJiZniPvP0xzE+vxFH7u9dg/QfTEpshZk5sMPuOChre5F+V0qhuJ
	 Spz3uXSe1V33VBHRf7lfsc/mEjlXySTm68u72PNeOC0E37X4D70oMxb7Bl4memz8ho
	 E75sYvrT3iAug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD09651259;
	Tue,  8 Dec 2026 09:36:34 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Subject: [PATCH wireless-next 0/2] wifi: mt7601u: add Access Point (AP)
 mode support
Date: Tue, 08 Dec 2026 17:36:30 +0800
Message-Id: <20261208-mt7601u-ap-mode-v1-0-75b40b6d04c3@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMzQrCMBAGX6Xs2YWkQv15FfGQJl90xaYlm2qh9
 N2NehyGmZUUWaB0blbKeInKmCrYXUP+7tINLKEytabtbGuOPJRDZ+zMbuJhDGBv987FU+x9CFS
 rKSPK8jte6C0ZT6hywlLo+tc69w/48r3Stn0A/ruMRIIAAAA=
X-Change-ID: 20261208-mt7601u-ap-mode-c13aaf9fbcdd
To: Jakub Kicinski <kuba@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796722594; l=1936;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=bgWTPZjYSOQLE5eBLEAZ0xJKXdvKuaFbuNjZFsFaVrw=;
 b=PHRua2Iby/szTaszNPnC0nZmDkO1+Oi05F6PHGKmU1po9Sf2IW6x6ARicC9xqTrsV+PvYVTv7
 GJfzxYdibxcAox0PRVCciEgqMjFYTTVLsf6zVV8hv9YpGwrqnD0TCYm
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
- Kernel: Linux 7.2 (x86_64), compiled cleanly with W=1
- Userspace: hostapd (WPA2-PSK AES-CCMP) + dnsmasq
- Clients: simultaneous Android and iOS clients under sustained traffic

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
Veltos-Core (2):
      wifi: mt7601u: write MT_BEACON_TIME_CFG on TSF enable
      wifi: mt7601u: add Access Point (AP) mode support

 drivers/net/wireless/mediatek/mt7601u/init.c    |   4 +-
 drivers/net/wireless/mediatek/mt7601u/mac.c     | 162 +++++++++++++++++++++++-
 drivers/net/wireless/mediatek/mt7601u/main.c    |  78 +++++++++++-
 drivers/net/wireless/mediatek/mt7601u/mt7601u.h |  17 ++-
 4 files changed, 250 insertions(+), 11 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261208-mt7601u-ap-mode-c13aaf9fbcdd

Best regards,
--  
Veltos-Core <veltoscore@proton.me>


