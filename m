Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732948;
	b=T7raBk7zhqRCBXbo2ytia7Py3pGiS7mwi+VKUIu6xPTHpGuRbmnOS4UGMWOoCmUwEbpm
	 FW+4CEiGE40NmkclcIdXzduxCc28JxzIAFA8PnhGjFz1kq6Ncy5PihXy7JgBktf84nm7c
	 atH0SDHEnR7VJKSdG85pOjrafXGP9nMkxqxux+wAJm7PRRiWVkhBRI1sS6k6KanNJvtQ5
	 JE1lrFpYLcOLqrF35mTpjq7svgI5gAZuvyK7tozg9P7rC1XjMp1VpkP0iRTG+CfsG/hKc
	 0zQOE57YzjXVx2swCZDqEceRol+iSJnRLmyHX1bjGbpWEpO0DF8aJUTl2XE0DxfS2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732948;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TpHzGncapNfmNvHYyvN+ArR4f6U6BYiiigNmO6ya7y4=;
	b=JZaHbZ4kCy0pDfQFq/ebKAeMJFI6aYjOB4d/sHVPTZska0FxAQgMoZUsGo9qDP4mXZ8P
	 TrKtJlY7BPosXlpLYP5Gn+V+u8v9TUY1MFdjSRvTC6aeLOTAX8kiEqRBqniDeehAAkYE+
	 +TtgXMV5/fKwBnlvf+Kcd/3Ffvon5HxixdJPA6t+g4d6UwLnIOdZlJ90n4HwPdHpZduUQ
	 nydGrqeTpGCVK6860xDd/Jtcqy9AihR0P6RwluJeWFNHrfYt1el6vmiIEfoy24+VUP++1
	 yIlawdlPf6jbx65FvSQMzdaXAOXPbJHnPJl2Q3JVe2e7ra4qDls0+QNt5EGhVNWCOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=Zw2cZLx6;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21DE606A31D;
	Tue,  8 Dec 2026 12:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=Zw2cZLx6
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: cd42e080-424f-416b-ac10-761a3c218944
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796732944;
	bh=ocgPyWEeZ5nqQt9WLkgXjnoWj8iicJ8xlxeDQM4O0pE=;
	h=From:To:Cc:Subject:Date:From;
	b=Zw2cZLx6q+A8KPTtg1yQWuWcVcfsa02Iy5uoXX3qI0oZXPKtj2e15cK9zgWZGqTO6
	 UxgQZfBh+KFiKRuoDNA2N1PCmb6kBuIKGVdJqFfpLLic7L7uuCc2vWthjt+ElzwR6f
	 pwGW5HO/g+Xcnvsxv0AXtH+1jTVrz3vIhsL86u82hszjxvOqJQYYHyqyyKgRITFv63
	 A/V9yU7GrzpaqlFiqQLs4g7k5KXWyOJhPExtxmClvKZqZ3ZJrsQiP4C51qOuLuTkAh
	 yLX0iVsjFtWcCtpYzqx64UiVYljnfSJFDJ2qXTv/kH74Da/LcAPl9nyezImU1t2rrx
	 yongIaMXlDWwg==
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Andre Eikmeyer <dev@deq.rocks>
Subject: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Tue,  8 Dec 2026 13:28:56 +0100
Message-ID: <20261208122902.176043-1-dev@deq.rocks>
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

This series adds AWDL support to brcmfmac, so Linux on the Apple T2 Macs
can send and receive files over AirDrop with Apple and latest Google or
Samsung devices.

On these Macs the Apple firmware runs AWDL itself. The host creates an
AWDL interface and sets its parameters, the firmware keeps the AWDL
schedule and carries the AWDL frames and data. Election, peer discovery
and AirDrop run in user space, which talks to the driver through vendor
commands and events of the Broadcom OUI. As discussed on v1, vendor
commands are the exception agreed for AWDL, so the vendor header
becomes ABI with this series.

The user space side is t2-drop, published under GPL license

  https://github.com/kaiT2en/KaiT2en-Fedora/tree/main/apps/t2-drop

Tested on a MacBookPro15,1 (BCM4364, firmware 9.30.514.0.32.5.94) with
a MacBook Air M4 as peer. AirDrop in both directions with varying file
sizes up to 2GB.
v3 runs on the BCM4364 and BCM4377 machines of the T2 Linux community.

Changes in v4:
- Rebase on wireless-next
- Patch 3: no new AWDL interface while the interface event of an
  abandoned create can still arrive
- Patch 5: the removal work takes over an AWDL_STOP accepted before it,
  so user space gets a single AWDL_STOPPED. Add Arend's Ack
- All patches except 3 are acknowledged by Arend

Changes in v3:
- awdl.c and awdl.h are ISC
- Patch 3: keep the abandoned AWDL interface until its late event is
  claimed, and take an interface event that arrives right after the
  timeout instead of failing
- Patch 5: remove an AWDL interface the firmware removed on its own from
  a work item with RTNL and the wiphy mutex. Then send AWDL_STOPPED.
  Answer a START dropped before system sleep with -ECANCELED. Document
  that SET_SYNC fails with -EBADE while the firmware does not know a new
  master yet
- All patches except 3 and 5 are acknowledged by Arend

Changes in v2:
- Drop v1 patch 1, wireless-next matches the firmware capabilities as
  whole words already
- Rebase on wireless-next, patches 1, 2 and 4 have Arend's Ack
- Patch 3: remove an AWDL interface that shows up after the interface
  event timed out, tie the network device to the wiphy device in sysfs
  and keep its name, keep the AWDL address out of the ARP offload table
  of the primary interface, kernel-doc for the return values
- Patch 4: add the AWDL header in brcmf_netdev_start_xmit(), so tx and
  rx count the bytes of the Ethernet frame, kernel-doc. The MTU stays at
  1500, the firmware takes full size frames with the added header
- Patch 5: document where the parameter tables come from and the
  firmware versions they are used with, fail AWDL_START when awdl,
  awdl_config or slot_bss are rejected, return firmware errors from
  SET_FRAMES and SET_SYNC, a quirk in feature.c instead of the chip
  check, reject AWDL_STOP while a start is queued, AWDL_STOPPED with
  -ENOLINK when the firmware removes the interface, UNSPEC first in the
  vendor events
- Patch 6: abstract event codes for the AWDL events, mapped and
  registered by the WCC vendor module, log dropped events

v3: https://lore.kernel.org/all/20261127124104.233236-1-dev@deq.rocks/
v2: https://lore.kernel.org/all/20261125190254.176055-1-dev@deq.rocks/
v1: https://lore.kernel.org/all/20261104151547.70333-1-dev@deq.rocks/

Andre Eikmeyer (6):
  wifi: brcmfmac: move the interface_create definitions to fwil_types.h
  wifi: brcmfmac: detect AWDL support of the firmware
  wifi: brcmfmac: create and remove the AWDL interface
  wifi: brcmfmac: add the AWDL data path
  wifi: brcmfmac: add vendor commands for AWDL
  wifi: brcmfmac: pass AWDL frames and role changes to user space

 .../broadcom/brcm80211/brcmfmac/Makefile      |    3 +-
 .../broadcom/brcm80211/brcmfmac/awdl.c        | 1174 +++++++++++++++++
 .../broadcom/brcm80211/brcmfmac/awdl.h        |  124 ++
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   49 +-
 .../broadcom/brcm80211/brcmfmac/core.c        |   82 +-
 .../broadcom/brcm80211/brcmfmac/core.h        |    7 +
 .../broadcom/brcm80211/brcmfmac/feature.c     |   32 +
 .../broadcom/brcm80211/brcmfmac/feature.h     |    8 +-
 .../broadcom/brcm80211/brcmfmac/fweh.c        |   19 +
 .../broadcom/brcm80211/brcmfmac/fweh.h        |    7 +-
 .../broadcom/brcm80211/brcmfmac/fwil_types.h  |   46 +
 .../broadcom/brcm80211/brcmfmac/vendor.c      |   90 ++
 .../broadcom/brcm80211/brcmfmac/vendor.h      |  109 ++
 .../broadcom/brcm80211/brcmfmac/wcc/core.c    |   39 +
 14 files changed, 1735 insertions(+), 54 deletions(-)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.h


base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.56.1

