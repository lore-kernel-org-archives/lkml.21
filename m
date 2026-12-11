Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011517;
	b=t+Xt/wo1PPR+9gntHc9Oxhe09EGF9M7L/EuryvURyniiaKSn5CJp07GvGPVmdMMRnVWO
	 6L8TztuK6JplzfTdQcXldRrfuVtQ6H5vZe0EWblBfjChaKPwb3hIQYvYNnzuisioX1IYL
	 kJfbCHNT22BTC9BEU7Mri4NVqA8HcFQfO66NJLxLRhhzXT3sgOQ1TxCXIKS1YInfG7Lf4
	 jz/vl5nY+t07olID8kK9fJeShchAQzt6TVIOyiVqqPmTZCR/Go5JAb/u5Elfsu1WA72P3
	 VgoKwxdBlB/FtMhZHGrV/UH64lLRLUj3f3XKo9vASKu+IX/z58h8C95iEKkbQWqblFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4O+u31eVBBEH/d3HXVsr/GwGGwZb0GOlgyhZfO4oZEc=;
	b=4XNwlv3INb6VNAX3WhW8FoLKnGS/ZdNGXQcXcypLKle4ltolL2pQYbIyj+2ho1mnLbv+
	 Wa3WUONTOI4WfDoUBj5DMlP3Cw4E8j56PPpiER6TFgP2/dBLZefyeGD1XtiRMVwPQ9zKQ
	 +3ROdJSxP7WQrVdl1cX5cP2BRFtZpjsEABXtKg9vg7Chbtkc0lyUIuC8e3g6NcGMNMzRn
	 OyKGpnUsUsy0PqVQoSHL2fVGJPxK9HIJnhumu1Zq6UPCWwHZQy4T8/imkxcBkhSoG+IvP
	 raK+te+iJm65GwiQurBamAFUbx6n95l/QnTxzx35fC9HCpfKan2KXrI5L27GAUFjnnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BSbOdFAL;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0542C606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0542C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BSbOdFAL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso2337955e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011515; x=1797616315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4O+u31eVBBEH/d3HXVsr/GwGGwZb0GOlgyhZfO4oZEc=;
        b=BSbOdFALLuQURo7P0IaWKGTOjUzZl6t4kr7FKqGGah9lg+qtE1tEgyE6Z8Qq6ragcc
         yAVrL26NJ0KJHIyFKa+4MdSGaawYX7FU71zgXiHWsmunNKBeUkGgUH1XNeZ4V+/dpSS+
         g1cQ+aC90OU94UItf6w1wg+dveeNNsRKOZrXsJrkZ2ArHxQxTrAl8QirY8JEhJj5fMAw
         qYBv2mCQVPCZOSwgG5gX8oevEtCx+u+comOGnRZZFR7OJKtP84Sqs9YnV3TZembqWKgH
         UpkXzdG9IyjRgnpUjj38BytiZgje+eNIgHbpNMP41giRFe3kVDPciQjG+u3IfDjx9dQ1
         rzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011515; x=1797616315;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4O+u31eVBBEH/d3HXVsr/GwGGwZb0GOlgyhZfO4oZEc=;
        b=ITti3He7YvHmOZFudd/ChaC89n6wgbyELq0OVF184AdRhv1L4caO2vEdKNF5z4T+/y
         5T85XEAv+t0+8+T87tCeTvDEQmg21BQHeGEHJaduRGgMRA9vKtL0t/W5qiph63McVlWQ
         LG/gL+IW9GE/WV6jr/bRXqAAmPndUImCVvkg/fApVLy0XfJjdJmUpB0V1o2HqZOVR641
         pKn0Xt0w/EobC4WclzgoTnnafowRb2muCShhx1DC2tnzn8PTpFJL46ChyEresvQGRzlu
         oExhryQE1i4lriaMfsCtgXQjW9Luar/tkgzdXfIOy0prrMTcF08YfQpGKQUbNnWZpB3X
         dVSg==
X-Forwarded-Encrypted: i=1; AL+hErHWYiB1xIK4n+HQ/LAEpv83i+xhcGYA/tThUWMpmYTvo7SQJZmabAZ0T3IY9iSB8yK9QGTa3y3pHVLA8eE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YiBb/ammYKrTwsZYewh9GUGD47kvC4mjNQKO3p/lpROBOV6g4
	igsvuWb78fNW1tNCdy+AcYFlmwAMmFSv1tKjzSi3YnjT736ENbABriZfrUxTprC+jgE=
X-Gm-Gg: AZFdTZds9xh+6dFxK2k64zAY1xpIjfGdGqu77WUCCToEp5p3oCXhhYpOeHQ6r8AJA9e
	sJZV4aPrumDt9pcuSTF9dl7CUECHbmGz7B5tUNYRVRfs0GKlMcUaH0yQKWMxw8QbiEg9QyJnlUS
	y5Rz13T2ckJ2ndQ/SedHAR8Hed6lwN4D3OPLfUT4XYf06wPepj9DX2l7fFiKyehAmas/bJmkTC2
	5rQQihmgN69PekD4sWipGqYl/NUBGRT4rrm1WOBUaBb64d0ds7Gycv4f6ou6kMrkFevI1uHstpO
	x5KNOxxaopJUvaysUkxBpIUc2f0+3o6Y35LNrMu6HO+uwEr3cTu0d3hjpS+m2H4aO4rMYWah5Iq
	nmFoit8bzj7Gzkdxtxvp12eBW0TsPFfRgnFv1diT1cmuoz2UP4xxyYAH9081jA9f0mg/w+yrEP+
	vHzlyJhDHNavQIKRdWsKiASGLeH/s1qfB4YfOp5YV/YPc0ZVvnp4dTDeiKkQvE0yfntS0aGjdOu
	PbKc1f/PPF8ty8Hg1gm/L4Bd/SycIycKzWYqM3DeQ9ygXhUOAXu8YuNMX8e1Ayyc6ZZYxAz9os4
	og3R65FxluLQ7nAyZwUZyOKGsgQ9gPp42sWphVDs1MTR/1lk45/9Q/yJutfRffWFw1AM1Drhdg=
	=
X-Received: by 2002:a05:600c:1da2:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bc277f0498mr76406465e9.0.1797011515321;
        Fri, 11 Dec 2026 09:51:55 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:51:54 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	nvdimm@lists.linux.dev,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Donald Hunter <donald.hunter@gmail.com>
Subject: [PATCH v6 00/21] drbd: DRBD 9 rework
Date: Fri, 11 Dec 2026 18:51:25 +0100
Message-ID: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in [0], this is the DRBD 9 rework series, for
for-7.x/drbd and linux-next, and later the block tree.

The in-tree driver is DRBD 8.4. Development has continued out of tree
as DRBD 9 [1] for more than ten years, and the two have diverged a long
way. This series brings the in-tree driver up to DRBD 9: multi-peer
replication, a transport abstraction with a TCP transport, the new
state machine and meta-data format, and an optional DRBD 8.4
compatibility layer. The patches are grouped by topic. Some of them are
large, because they replace most of a file.

Existing userspace keeps working. The "drbd" generic netlink family is
still served at version 1, with its serialization and UAPI header
unchanged, so every released drbd-utils works with this driver. DRBD 9
utilities use a new family, "drbd2", specified in YNL under
Documentation/netlink/specs/. Both families map onto the same core:
version-1 clients see single-peer semantics, and drbd2 exposes the
multi-peer model.

Most of this code has shipped in DRBD 9 releases for years, so
automated reviews such as sashiko also report findings in it. We fix
those out of tree first, where each fix can get a proper review instead
of being rushed into the next revision, and they reach this series with
a later sync. Findings in code that is new with this series are fixed
here directly.

The RDMA and load-balancing TCP transports will follow as separate
series.

The series is based on for-7.5/block.

Thanks,
Christoph

[0] https://lore.kernel.org/linux-next/899e0337-9642-4ca6-9050-aeab14fa22ef@kernel.dk/
[1] https://github.com/LINBIT/drbd
[2] https://lore.kernel.org/linux-block/20261111083505.3998706-1-christoph.boehmwalder@linbit.com/
[3] https://lore.kernel.org/linux-block/20261126145257.592085-1-christoph.boehmwalder@linbit.com/

v5: https://lore.kernel.org/linux-block/20261206233942.344522-1-christoph.boehmwalder@linbit.com/
v4: https://lore.kernel.org/linux-block/20261125153511.3060599-1-christoph.boehmwalder@linbit.com/
v3: https://lore.kernel.org/linux-block/20261110162646.3028472-1-christoph.boehmwalder@linbit.com/
v2: https://lore.kernel.org/linux-block/20261006154607.3936501-1-christoph.boehmwalder@linbit.com/

Changes since v5:
- Rebased onto the current for-7.5/block, which now has five more
  in-tree DRBD fixes [4]. This series replaces the code they fix. Three
  of the bugs do not exist in DRBD 9; the other two (the compressed
  bitmap bounds check and the timers of a deleted volume) are fixed in
  the DRBD 9 code here as well
- Folded in the four follow-up fixes that were applied on top of v5 [5]
- Fixed an RCU use-after-free of the resync plan when c-plan-ahead is
  changed during a resync, the DRBD 9 version of a bug reported against
  the in-tree driver [6]

[4] https://lore.kernel.org/linux-block/20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com/
[5] https://lore.kernel.org/linux-block/20261209113331.1837009-1-christoph.boehmwalder@linbit.com/
[6] https://lore.kernel.org/linux-block/20260922150104.156635-1-18983559317@163.com/

Changes since v4:
- Fixed the warnings the kernel test robot reported for v4, and the
  problems the sashiko review found in code that is new with this
  series; sparse and smatch now report nothing for drivers/block/drbd/
- Rebased onto the current for-7.5/block. It now has four in-tree DRBD
  fixes [3], which this series replaces: DRBD 9 does not have the bugs
  they fix
- Synced with the current out-of-tree state

Changes since v3:
- Fixed the problems that the kernel test robot and the sashiko review
  found in v3 in code that is new with this series, mostly in the
  version-1 netlink compatibility layer and the drbd2 family: among
  others, string attributes longer than their buffer, the 8.4 peer slot
  and history UUIDs in 8.4 meta-data, the peer commands before the
  first connect, the resource-name filter of the drbd2 resource dump,
  and the notification error paths
- Fixed the link failures with NET_HANDSHAKE=n and with BLK_DEV_DRBD=y
  and DEV_DAX_PMEM=m: TLS for the TCP transport is now its own option,
  BLK_DEV_DRBD_TCP_TLS, which a new patch allows to enable
  NET_HANDSHAKE; the DAX meta-data code now depends on FS_DAX instead
  of the device-dax driver
- The link failure with CRYPTO=n is in the current in-tree DRBD as
  well; it is fixed by a separate patch [2]. This series applies with
  and without it
- Dropped drbd_transport_template.c, which did not compile and was not
  built
- Removed the userspace branches of the #ifdef __KERNEL__ blocks in
  the protocol and meta-data headers
- Fixed kernel-doc warnings
- Synced with the current out-of-tree state

Changes since v2:
- Rebased onto for-7.5/block; v2 no longer applied
- Kept the in-tree DRBD changes that went into v7.4: the explicit
  linux/umh.h include and the conversion to sk_set_nospace()
- Synced with the current out-of-tree state


Christoph Böhmwalder (21):
  drbd: mark as BROKEN during DRBD 9 rework
  drbd: extend wire protocol definitions for DRBD 9
  drbd: introduce DRBD 9 on-disk metadata format
  drbd: add transport layer abstraction
  drbd: add TCP transport implementation
  net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
  drbd: add DAX/PMEM support for metadata access
  drbd: add optional compatibility layer for DRBD 8.4
  drbd: add application/resync IO synchronization documentation
  drbd: rework sender for DRBD 9 multi-peer
  drbd: replace per-device state model with multi-peer data structures
  drbd: rewrite state machine for DRBD 9 multi-peer clusters
  drbd: rework activity log and bitmap for multi-peer replication
  drbd: rework request processing for DRBD 9 multi-peer IO
  drbd: rework module core for DRBD 9 transport and multi-peer
  drbd: rework receiver for DRBD 9 transport and multi-peer protocol
  drbd: rework the netlink core for DRBD 9
  drbd: serve the "drbd" genl family at version 1 for existing userspace
  drbd: add the "drbd2" genl family
  drbd: update monitoring interfaces for multi-peer topology
  drbd: remove BROKEN for DRBD

 .../application-resync-synchronization.rst    |   208 +
 .../admin-guide/blockdev/drbd/index.rst       |     1 +
 Documentation/netlink/specs/drbd2.yaml        |  2605 +++
 drivers/block/drbd/Kconfig                    |    63 +
 drivers/block/drbd/Makefile                   |     9 +-
 drivers/block/drbd/drbd2_nl_gen.c             |   811 +
 drivers/block/drbd/drbd2_nl_gen.h             |   113 +
 drivers/block/drbd/drbd_actlog.c              |  1515 +-
 drivers/block/drbd/drbd_bitmap.c              |  2144 +-
 drivers/block/drbd/drbd_config.h              |    46 +-
 drivers/block/drbd/drbd_dax_pmem.c            |   175 +
 drivers/block/drbd/drbd_dax_pmem.h            |    43 +
 drivers/block/drbd/drbd_debugfs.c             |  1767 +-
 drivers/block/drbd/drbd_debugfs.h             |     2 +
 drivers/block/drbd/drbd_int.h                 |  4111 +++-
 drivers/block/drbd/drbd_interval.c            |    39 +-
 drivers/block/drbd/drbd_interval.h            |   130 +-
 drivers/block/drbd/drbd_legacy_84.c           |   653 +
 drivers/block/drbd/drbd_legacy_84.h           |   129 +
 drivers/block/drbd/drbd_main.c                |  7244 +++++--
 drivers/block/drbd/drbd_meta_data.h           |   163 +
 drivers/block/drbd/drbd_nl.c                  | 10455 ++++++---
 drivers/block/drbd/drbd_nl.h                  |   416 +
 drivers/block/drbd/drbd_nl_84.c               |  4066 ++++
 drivers/block/drbd/drbd_nl_defaults.c         |   168 +
 drivers/block/drbd/drbd_nl_drbd2.c            |  2675 +++
 drivers/block/drbd/drbd_nl_types.h            |   402 +
 drivers/block/drbd/drbd_polymorph_printk.h    |    42 +-
 drivers/block/drbd/drbd_proc.c                |   327 +-
 drivers/block/drbd/drbd_protocol.h            |   621 +-
 drivers/block/drbd/drbd_receiver.c            | 18012 ++++++++++++----
 drivers/block/drbd/drbd_req.c                 |  3248 ++-
 drivers/block/drbd/drbd_req.h                 |   343 +-
 drivers/block/drbd/drbd_sender.c              |  4664 +++-
 drivers/block/drbd/drbd_state.c               |  9262 ++++++--
 drivers/block/drbd/drbd_state.h               |   338 +-
 drivers/block/drbd/drbd_state_change.h        |    80 +-
 drivers/block/drbd/drbd_strings.c             |   103 +-
 drivers/block/drbd/drbd_strings.h             |     4 +-
 drivers/block/drbd/drbd_transport.c           |   550 +
 drivers/block/drbd/drbd_transport.h           |   447 +
 drivers/block/drbd/drbd_transport_tcp.c       |  1828 ++
 drivers/block/drbd/drbd_vli.h                 |     6 +-
 include/uapi/linux/drbd.h                     |   305 +-
 include/uapi/linux/drbd2.h                    |  1039 +
 include/uapi/linux/drbd_limits.h              |   138 +-
 net/Kconfig                                   |     2 +-
 47 files changed, 64256 insertions(+), 17256 deletions(-)
 create mode 100644 Documentation/admin-guide/blockdev/drbd/application-resync-synchronization.rst
 create mode 100644 Documentation/netlink/specs/drbd2.yaml
 create mode 100644 drivers/block/drbd/drbd2_nl_gen.c
 create mode 100644 drivers/block/drbd/drbd2_nl_gen.h
 create mode 100644 drivers/block/drbd/drbd_dax_pmem.c
 create mode 100644 drivers/block/drbd/drbd_dax_pmem.h
 create mode 100644 drivers/block/drbd/drbd_legacy_84.c
 create mode 100644 drivers/block/drbd/drbd_legacy_84.h
 create mode 100644 drivers/block/drbd/drbd_meta_data.h
 create mode 100644 drivers/block/drbd/drbd_nl.h
 create mode 100644 drivers/block/drbd/drbd_nl_84.c
 create mode 100644 drivers/block/drbd/drbd_nl_defaults.c
 create mode 100644 drivers/block/drbd/drbd_nl_drbd2.c
 create mode 100644 drivers/block/drbd/drbd_nl_types.h
 create mode 100644 drivers/block/drbd/drbd_transport.c
 create mode 100644 drivers/block/drbd/drbd_transport.h
 create mode 100644 drivers/block/drbd/drbd_transport_tcp.c
 create mode 100644 include/uapi/linux/drbd2.h


base-commit: ac7f407c599c188600caccd98ea2c22233bfd7b0
-- 
2.56.0

