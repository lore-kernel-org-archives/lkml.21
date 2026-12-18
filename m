Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576619;
	b=RLX6ZGLpzDOGmV14VxhtRdPRLTKFkRFkjRgUfzgiwGFeIvuN/kO3r/hSdWfXB6uPAB7q
	 oqs/jdnP1oaMscEenboYoICBBkVQNX0guDl29UMJl3I9ttM6vxvcF6XGCoAsR2ZIvhhOs
	 iAQ8W+F+604bJOipvnsPJ2FcgRyZLHgt5rzTuuhfTRTWlTGZUhx6xLxh9dgyb0vC6V2BX
	 WvJfQc7YGDQuJ+cW+wunFA+fN5UdvkHz/u6pQCO/WoSSC6TIwWejWKoSisItOj171TTRB
	 9FOKwftcIsJs4ykvoMFdXevlW74a+q5tqHcAkLDdxMYwTEc2Uf8IvEcoevVWGZnA19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576619;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mTYsI22NccaRHrRhni6K8esswhEevyUhv0mFoVcMH6Y=;
	b=SN4QZxplK5AguVez4ABCBVjV10Y10KHMcqWMwsyss17McK8/2YJz6EJg5migRcWxLhxG
	 wAeUGmp7Vu2ybPH6a85U69rPAj5DOxOl3PKRBtUvnVEO8qScVN7QQ7ie+1d+odkeQTNf1
	 oNERpZGVuKO74uaWSbjXuOQXr/X42318FlMU1u4pboXP+QUI4jMoWv4SaorjCQ2VQf4j1
	 1VBkRTPbm4aF4+q0pv33ykT3P++Wdg9hl2xl1ND5XpfN/pZpWTpnTMVnKC5STQNpNS/st
	 AhPEvadYL+R1gtuYmcfMPD5Rcr+UDaTx7Q4eaqvX/P6W0KgtDJNQQBg9e2Osah7vsPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Evqw9Yrw;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BB0606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BB0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Evqw9Yrw
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id DF5B360004C1;
	Fri, 18 Dec 2026 07:50:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V4iYRAxh8CTT; Fri, 18 Dec 2026 07:50:08 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id 6FBB86000098;
	Fri, 18 Dec 2026 07:50:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 6FBB86000098
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576608;
	bh=mTYsI22NccaRHrRhni6K8esswhEevyUhv0mFoVcMH6Y=;
	h=From:To:Cc:Subject:Date:From;
	b=Evqw9Yrw8wjOcrPyXDvUc7eS1IqqahBTvgLuzKCJ2R3qukImfcNiQqDtWHQ1NMy80
	 IjYO9bC7QLYKtSp54OgTtHwgyRM3NaOBuKVEAOx4hvtGUss64alkIsgrLfNsdduiHt
	 eIwaVyMYH8Sozn1nq84rjxHK1NAZbe7dfgLqPxUhG9y9UAjwc3HPUYnMbYyp1acKiL
	 UruPETlrz5U9ZtwLuy1ivrSJsKdUvKBm5soYgc7IJgjaadZcZSjcmL/EsGACXB7CpW
	 bS7CyuzO8WnMk3jzsNZPZTLKRFckRKJatoXaEp0Ffa6b/oolwJ7rKSMdabMSuHNbxw
	 nxrJiMtciKGuw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 8DDD41800079;
	Fri, 18 Dec 2026 14:50:07 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 00/11] Add support for NXP P3H2x4x I3C hub driver
Date: Fri, 18 Dec 2026 12:19:53 +0530
Message-Id: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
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

This series adds the MFD parent, regulator and hub drivers for NXP's
four-port and eight-port P3H2x4x I3C hubs. With an I3C host, the hub driver
exposes downstream I3C ports as virtual controllers. SMBus ports appear as
I2C adapters with either an I2C or an I3C host.

The I3C core helpers, DT binding and generic hub support from v20
(patches 1-3 and 6) are already in mainline. This series is rebased onto
v7.4-rc7.

This revision addresses the review feedback from Frank Li and Lee Jones, as
well as the issues reported by Sashiko against v23.

The series has grown from 5 to 11 patches to separate the generic I3C core
fixes, supporting infrastructure and hub-specific changes.

Patches 1-3 fix existing defects in the generic I3C core and are
independent of the NXP-specific hub driver. Patches 4-5 introduce the
supporting core infrastructure used by the generic hub changes in patches
6-7.

Downstream ENTDAA discovery is forwarded to the physical parent controller,
while the corresponding firmware descriptions belong to the virtual
controllers. As a result, the parent could not match the discovered PID
against the firmware description, associate the firmware node or honour the
preferred dynamic address.

Addressing this requires publishing the downstream ENTDAA boardinfo on the
parent before discovery. Two existing generic I3C core issues were
identified while implementing this: incorrect firmware node reference
ownership and releasing address slots that a device had not acquired. These
are fixed separately, followed by a shared firmware parser and an API for
describing ENTDAA devices to the controller responsible for their
discovery.

Following Frank's feedback, downstream address reservations are now
established during the Device Tree scan rather than during device
attachment. Reservations belong to the hub independently of device
descriptor lifetime and are retained across attach failures and detach.

SETDASA and SETAASA addresses are treated as hard reservations, while
ENTDAA addresses are treated as preferences. All target ports are scanned
before virtual controller registration, which can trigger DAA on the shared
parent bus. Hard reservations are released only after successful downstream
port isolation.

The hub also tracks the dynamic address from the last successful parent
attach or reattach and restores the previous parent-facing descriptor
information if reattach fails.

Reservation propagation across stacked hubs is deferred, as discussed with
Frank during the v23 review.

Testing:

Tested on FRDM-i.MX93 with a P3H2x4x hub and downstream I3C
temperature sensors.

- SETDASA and ENTDAA enumeration, including preferred dynamic address
  assignment via SETNEWDA.
- ENTDAA with no preferred address and with a preferred address reserved
  for another device.
- Address slot cleanup following an injected discovery failure, verifying
  that unrelated reservations remain intact.
- Software reservation handling for SETAASA devices without
  assigned-address, including reservation retention following an injected
  parent attach failure.
- Reattach address mismatch rejection and parent-facing descriptor rollback
  through fault injection.
- Hub unbind/rebind and current_master/hotjoin sysfs access.

The SETAASA tests verify software reservation handling rather than physical
address adoption by a SETAASA target. The reattach failure tests verify
software descriptor handling rather than recovery from a partial hardware
update.

Changes in v24:
- Add six new patches (1-5 and 7):
  - Fix NULL cur_master dereferences in sysfs (patch 1).
  - Fix firmware node reference ownership (patch 2).
  - Track address slots acquired by each device (patch 3).
  - Separate firmware parsing from bus validation (patch 4).
  - Introduce an API for describing ENTDAA devices to another
    controller (patch 5).
  - Forward downstream ENTDAA boardinfo to the parent (patch 7).
  - Rework downstream address reservations, including SETAASA handling,
    reservation lifetime and parent-facing descriptor rollback (patch 6).
- Address Lee Jones's MFD review comments (patch 8).
- Adapt the NXP hub driver to the revised reservation lifecycle (patch 10).
- Regulator and SMBus slave patches remain unchanged apart from the
  rebase (patches 9 and 11).
- Rebase onto v7.4-rc7.

Previous posting (v23):
https://lore.kernel.org/linux-i3c/20261129090506.101213-1-lakshay.piplani@nxp.com/

Previously merged upstream patches from v20:

[1/8] I3C core hub support
https://git.kernel.org/i3c/c/9d60a0eafae1

[2/8] I3C controller-only operations
https://git.kernel.org/i3c/c/8d0008260c32

[3/8] NXP P3H2x4x Device Tree binding
https://git.kernel.org/i3c/c/58c018414635

[6/8] Generic I3C hub support
https://git.kernel.org/i3c/c/b0cfe49a2e3b

Aman Kumar Pandey (3):
  mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub and on-die regulator
  regulator: p3h2x4x: Add driver for on-die regulators in NXP P3H2x4x
    i3c hub
  i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C hub functionality

Lakshay Piplani (8):
  i3c: master: Fix NULL cur_master dereferences in sysfs
  i3c: master: Fix firmware node reference ownership
  i3c: master: Track device address slot ownership
  i3c: master: Separate firmware parsing from bus validation
  i3c: master: Allow describing a device another controller discovers
  i3c: hub: Fix downstream address reservations on parent bus
  i3c: hub: Describe downstream ENTDAA devices to the parent
  i3c: hub: p3h2x4x: Add SMBus slave mode support

 MAINTAINERS                                   |   6 +
 drivers/i3c/Kconfig                           |   1 +
 drivers/i3c/Makefile                          |   1 +
 drivers/i3c/hub.c                             | 879 ++++++++++++++++--
 drivers/i3c/hub/Kconfig                       |  11 +
 drivers/i3c/hub/Makefile                      |   4 +
 drivers/i3c/hub/p3h2840_i3c_hub.h             | 358 +++++++
 drivers/i3c/hub/p3h2840_i3c_hub_common.c      | 437 +++++++++
 drivers/i3c/hub/p3h2840_i3c_hub_i3c.c         | 263 ++++++
 drivers/i3c/hub/p3h2840_i3c_hub_smbus.c       | 685 ++++++++++++++
 drivers/i3c/internals.h                       |   6 +
 drivers/i3c/master.c                          | 425 +++++++--
 drivers/mfd/Kconfig                           |  13 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/p3h2840.c                         | 148 +++
 drivers/regulator/Kconfig                     |  10 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/p3h2840_i3c_hub_regulator.c | 289 ++++++
 include/linux/i3c/device.h                    |   2 +
 include/linux/i3c/hub.h                       |  17 +
 include/linux/i3c/master.h                    |  14 +
 include/linux/mfd/p3h2840.h                   |  41 +
 22 files changed, 3484 insertions(+), 128 deletions(-)
 create mode 100644 drivers/i3c/hub/Kconfig
 create mode 100644 drivers/i3c/hub/Makefile
 create mode 100644 drivers/i3c/hub/p3h2840_i3c_hub.h
 create mode 100644 drivers/i3c/hub/p3h2840_i3c_hub_common.c
 create mode 100644 drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
 create mode 100644 drivers/i3c/hub/p3h2840_i3c_hub_smbus.c
 create mode 100644 drivers/mfd/p3h2840.c
 create mode 100644 drivers/regulator/p3h2840_i3c_hub_regulator.c
 create mode 100644 include/linux/mfd/p3h2840.h

-- 
2.25.1

