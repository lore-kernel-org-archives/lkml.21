Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383195;
	b=A6W373JNYMC9DY+kP4Zd3Kl+p5LdxcX6SoPZH0hEdjJ3pb4hIhetskWZbQdN0bD6P1n+
	 ssp9ao6hEP1RfRXIm1vwEvTUUVM29QFxKv/gz0HGbtyr6KcOcpoDqfPua00UL/AvaPM1T
	 wLrEgHf5OeGoZueq+nhm1UJIuepP+lMdSCY5xlw2oGY7hc14s0xTXWi7QF0JuSOuxhBFx
	 6xJozh7RttuzrWz4XEVCADD7TxIIcTJGE0M0ZdTpQxg+H4X3o8hKiw1/79yOpVT6yipe/
	 krsLGo99Wgqc6id8P2YqgTPBVSlc/80gRFAHwVLGlPAY8FXK7f7lLW1ltmTTAZsFXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
	b=2aDYBSoglJFV/Lw2kBVi1+PD0gLMPo0KYx8hBfWkI90/iXRTRcnh+NGBpFrJLr8S/IQD
	 u8/uneQ43SzO4wPgLjkM+w91WjYA9ycxE9JU7KXeWdNYX0xUcnJwc6VtQp5CwmogRBiGB
	 KLfCovazNu5sZal4ib4HOTIXPIGw3G4LhLt0OWYxAOxXh7nZcc0iUlPT3+iLO47PFV03X
	 AgqCb5FrRCsMFsFMGYBxXp9F14mwsnTTKQex6AWVB1PP0SHvWVvjssCPiVzlavqnf7sj9
	 JmFPC9p0oEP8yohrqp3ZizNmZ1HV+XlcASwEO9PE7A6WmKf2tJ0nnN9qzkZUklaOY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeWCP3iy;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C5606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeWCP3iy
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c91e29ebaso621161885a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383194; x=1798987994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
        b=PeWCP3iyVz0RA+fgkyb6gMsHrQ7WjeOKCRjfYbzg3ZDvljoesh66dEmk229AuFZEdv
         6ZiCe/zo4s1tgf1zo6EG72EGtiFXXy3SvsRjTnyhYb6IvwN89vVahGji9bCQEVxQoq5s
         EWWCDn+ArVk8nA7MvcEXv/G0MzbJkF80S9dAb/K/pQMbAyNUuE0Qo6Dt+wNRwIJxhVbO
         a2OOXfua/bnkxzUjUfsgahrn50yLSUaRiAuvG5WmSCDlF1N8N3MfS2fehN5nSe1jHbaP
         y5LNRlyAc/sqUcqNVAGksrmxxLP7kUtfFfEs+TI8kAx4RRvJUXLXJFACw/c+lwOWVLtU
         raLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383194; x=1798987994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cG+agvTF8/8Ogyn0l0gxLINCsSVk78VyB3kNfgnyI0=;
        b=laYr7uZRFE6samaHDy1tYvXWpl4tPir3yh1xaGD3hLyfU8Hf5lgFEjgnX5hFOq4w23
         JJ+85jIG7UIBEsNzem3FaCLAV+iuxCDR11Y9VRsAsWWIuELmzexAWipBnnouIJxc/vq4
         546VMZWVh5ZItkF/fMmn2rdXRB9Y7YOYayIY0qwt5ZrL9plXBtyFeFOwud3qzV8kD43y
         H4P+UOfFtVqtz1nd7GFnoS64DE3BwbJu6x3GBynL8sxn5nurXB/lA0h+wDSzQTgSVKVC
         ma/sXFxJB2BwN8vl5hvJ62HvCH1/NQKspt+a+jlD0/oPxdRNpbGWVTh1BVx1oNEoiEAo
         tLrQ==
X-Forwarded-Encrypted: i=1; AL+hErE88RzIzmTOD9WOatST6BIzWh1cZgbu/QVlkixJjhLM7UeGCu9YsBL2tpLihfRdu46iUcw+AF09MksTLog=@vger.kernel.org
X-Gm-Message-State: AB4q+uELHOj+V3dtLLG1nW7GcfPOba31RCJ/8q+iVW+GmBI/dGea/K1W
	Qdr4iaA/POzFIlyPYczEsJRvGY6n0Ug5/jF+X9wSWJkrl9up8nr1iYJ9
X-Gm-Gg: AZFdTZdIZ2mZUBHIXied6MtIaR3LKolLKRQtvchWjo4Y//W9BRyoz9deAAGeqHoq78h
	Y6HKtMaaWJOsykelmbQ70yqSkBdjzRr5i6JxHkXh689YB9beAtxhOkqC0WJi45dgEIT/Z5aQXls
	ISAuJ4rT/FS9xJDEFC7io6muweZd8Sj/v5TiUCWuTmj4+ZwFGLU1x7Fyadj/SXiQ6rv43q1D/8k
	+H0kDLnq+Z4oTrVcTPmgkMuad/EXGRp+z1a0DBZsj8Ht5/6GLP7IV1Li5mCsd5z7D8Kr/Ryzrxo
	7ut0hhE7fdickPlDod1KFJzf/tbZU5rSwnmO5PNNyrh4r6R5hmFuw0pwA98DZN6LdcqyY5un3eP
	ZNPaWe+UTXnqm5mSI0RWw+O6ke6vWCCo5Sz1/1SbQP9dA8egKM9w/b720KSVfUxlWXahwd1Iv2L
	pKgGHsSe9Q+9X8HsO232jAWjwfFpuFp1jKMvF0MCXSAaVvta0Nao1yZIoeupt6mOMo0Grl0h0CN
	Id6XrXc7KvpYxS0JfIWtzcAPcMDzy1hPtm12TcqjxM2ZFxFsR0sKzKs+unEWoqEuxn1v6H/Hoj4
	GQD+aswpE7GblwpvFSPv3Cfn1Fk3RgKBn4S9EWo6I3bvSn7URAtaP2QeUWzbS8i7U2zotqpSldp
	3Fpz+LskO3iu74kHvVmlNbcROw6FfqpB/Z54xG3l6hfAO/sQG3HsT
X-Received: by 2002:a05:620a:28c7:b0:93e:dc30:6acc with SMTP id af79cd13be357-95629264375mr2980025585a.11.1798383193983;
        Sun, 27 Dec 2026 06:53:13 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:53:13 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 0/2] of: Drop the bin_attribute from struct property
Date: Sun, 27 Dec 2026 09:53:10 -0500
Message-ID: <20261227145312.71222-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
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

struct property embeds a struct bin_attribute for the file that the
property has in /sys/firmware/devicetree. That is 72 of the 112 bytes
of a property on 64-bit, for every property of every node, in memory
that is allocated at boot and never freed. The attribute says nothing
that the property does not say itself: name, length, value.

What stood in the way of removing it is that sysfs has no file without
an attribute. Patch 1 adds one: a read-only binary file that is
described by a pointer of its owner, with one read function per
kobj_type. Patch 2 uses it for the properties and drops the
bin_attribute, and the copy of the name of the file that was kept to
remove it.

Why a new kind of file in sysfs for one user: because that user has
tens of thousands of files, where the others have a handful per object,
and a smaller bin_attribute would still be one per file. The changelog
of patch 1 has the alternatives that were looked at.

Nothing changes for user space: names, modes, sizes and contents of the
files are the same. Checked for the 17659 files of the fourth tree
below, which is the one that the changelogs quote.

Memory saved, measured on arm64 (QEMU virt, defconfig without modules,
Debian 13) with the devicetree of a device hung below the one of the
machine. It is what is reserved at boot for the unflattened tree plus
the pages of the kmalloc-8 to kmalloc-64 caches, where the names of the
files were, with and without the series; the same difference for a boot
without the tree of the device is subtracted. Properties are counted as
the kernel has them, with the name that it adds to every node:

  devicetree                         nodes  properties     saved
  OnePlus, SM8850                     5732       38111  3492 KiB
  Samsung Galaxy S23 Ultra (SM8550)   5340       32538  2912 KiB
  OnePlus, SM8750                     4101       19823  1708 KiB
  OnePlus 12R (SM8550)                3591       17351  1488 KiB
  Google Pixel 9 (Tensor G4)          2320       16891  1460 KiB
  Google Pixel 8 Pro (Tensor G3)      2255       16341  1408 KiB

The trees are built from the sources that the vendors publish, base
tree plus the overlay of the device. The two biggest ones needed
MAX_FDT_SIZE raised to boot under QEMU, which doubles the size of a
tree that it is given. Systems that boot with ACPI have no such files
and gain nothing.

This depends on "of: Fixes for the sysfs side of the devicetree" [1].
Patch 1 is for sysfs and patch 2 for the devicetree. If the new sysfs
interface is acceptable, it may be easiest to take both through the
devicetree tree with an Ack for patch 1. I will rebase and resend after
v7.5-rc1 if that helps.

An RFC posted at the same time, "of: Create the sysfs files of
properties on demand", goes further and creates the files only when
they are looked up. This series does not depend on it.

[1] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest passes (471 tests)
- a test module (not part of this) changes properties and nodes on
  request; a script compares what user space sees after each step with
  the kernel without the series: no difference
- the same module changing a node in a loop while readers list and read
  it, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and kmemleak: 4.6 million
  changes in 5 minutes, no reports
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, also with the name taken; then 10 % of
  all allocations of readers failed at random. Only -ENOMEM comes back,
  no oops, no leak, and afterwards the tree in sysfs is complete.

Pengfei Zhang (2):
  sysfs: add private binary files
  of: Drop the bin_attribute from struct property

 drivers/of/kobj.c       |  54 +++++++++++--------
 fs/sysfs/file.c         | 112 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/of.h      |   3 --
 include/linux/sysfs.h   |  36 +++++++++++++
 5 files changed, 175 insertions(+), 31 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 9874e45f9ce0114c0d8247f52a99c5dbdb77b9e7
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
-- 
2.47.3

