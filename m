Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009183;
	b=Uor8/cf+vIaba3yl3aHlwL7VSbismqPK4JZ/F9JldkA29nuXfR1jrzASessAvXKsK1xu
	 t2kzjArhRciMJh4sW8VxVymQr1oJXEtJutrbZc39R9e5tAyDINZo4fcUeOsTry/OoYaE7
	 Q4KYudj+JB6GUQJ0sFp3jYtyHmA6X7Yw8+ii9dI1EjhnfayaBBsQN9kjeetc3Lb6L6T8k
	 EYl18g1Aq+CF1Lii+2ZizUN7iyRrKqlgTZz+qpBSRZHVDfGvMZ7dAZPKhhVyZ+avQVOSu
	 gfsmxpoZavJlEWuww/rKMOYNI+4aq72CG6Vn+OykSAejoKPn3gwHVoNCHPTnm4F46oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009183;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=UlvxToMbl5rbxr6ekV84JKAqzNu6q2H3iBL/HJV0YdE=;
	b=0HRxhe6fZvMC7+G4kB06fDv9/c2Yo2SnbNb6P+agjVpeETi4XEyOg0vFF2KMhYT/4KWp
	 E9H9x+lNpOjZso1/yqqV9UwEfQiTapM1itRt7nSpTfhV4qP01afZY9HJwr/XUlIrcL3SB
	 SRf86ppXDQVbiphPF2qUINaJVzg2D1T3OFkFuKG9pDESxlGXabtExdZE/tMjFEWqzYcDo
	 2+8fBJhb7iaNXTKmb6h8ChFg218e/D1FcpQbh72pVZj70AZqosaPQWmFlYY230mbMvmG2
	 9Yd3zJO5ExsKFH8jh18OxSLM6L/uU76WdwktIyMEVIcMfdySm54fN0tDZNVO7odqy0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r3HpMDgz;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D986606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D986606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r3HpMDgz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 51ABFC0A281;
	Fri, 11 Dec 2026 17:13:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 43FD860223;
	Fri, 11 Dec 2026 17:12:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5EE7811ED0CE9;
	Fri, 11 Dec 2026 18:12:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797009177; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=UlvxToMbl5rbxr6ekV84JKAqzNu6q2H3iBL/HJV0YdE=;
	b=r3HpMDgzmSnh0m8UqXFJmzAkMwOe50PyixFRc5x/dMeyh8h0vhJ3mEhpiGVc8uooFkOyAF
	EVN7HhkNH30apJ9/VfqfK0pag8h7G+2kMGbl7AX5cWbJUUrRgwrBkKdX92pAOBcY8luc75
	qhzSNvgv38m8m11gAStTFh0M3ncB9cHOq+ZEveg/c8VFdq6b5mrMCsKZmc5amoF/NOmvMM
	/0uInHfn1vJ6JO5IhKP3RpRlfBRLpv1c1YrT2WvyLkY5tcnxD+ovq7502S7rzqXPl2QjpN
	CMnOioY2yTEhPvxllsT1H54sYEdhbTZDODnamM04oOI6D1fW6AphHtkLwLvcFQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH net-next v10 0/7] net: macb: implement ethtool set channels
 count operation
Date: Fri, 11 Dec 2026 18:12:26 +0100
Message-Id: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAPouHGsC/33RS27DIBAG4KtErEs1gHl11XtUXfAYGqTEroxlp
 Yp89xIvWlegLpl/5kMDd1JwzljIy+lOZlxzydNYDwyeTiSc3fiBNMdaIBy4AgGSXl3wtOBCH/G
 Il0KlTwpBJ8E1kDr3OWPKtx19I2PtHPG2kPeanHNZpvlrv21le/6PuzIKlBsUzionYhCvfpqWS
 x6fw3TdvZUfDMZ6Bq+GNVxZ4ViSKbSGOBqiZ4hqBKW81obF6E1rDEdD94yhGszHIQ0phRRca8g
 fgwFTPUM+doGAEMAb1LI11K/B+ruoasiI0kaLOgFvDX00TM/Qj3+JPgAkZZRLrWEOBh96hqmG1
 hCSQQmoYmvYo9F9U1sN8MLFiEEbo/4a27Z9A11ql7bfAgAA
X-Change-ID: 20260305-macb-set-channels-5bf6e07f3270
To: Conor Dooley <conor.dooley@microchip.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, 
 Kevin Hao <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicolai Buchwitz <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vineeth Karumanchi <vineeth.karumanchi@amd.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add support for changing the active number of queues.
Tested on Mobileye EyeQ5.

If the interface is running, use context swapping to realloc rings on
the fly. To avoid introducing bugs with stale ENST config, we first fix
how ENST config gets applied.

The series starts with fixes to the Tx ring shuffle done at link-up.
The set_channels context swap also shuffles the Tx rings if it fails,
which is how those bugs got noticed.

One pretty significant change to our context swapping implementation:
the set_channels callback needs to be able to fail in the context
swapping window. If it failed, then we keep using the old context and
don't reconfigure HW. From its standpoint, it got disabled then
re-enabled with no change to its rings.

I tried *not fixing* TAPRIO/ENST but that was hard, so instead
set_channels is prefaced with a commit reworking how ENST works. We now
handle close/open and refuse set_channels if a queue-to-be-disabled had
an ENST schedule attached.

Same thing for shuffling: we use it for context swap failure so we start
by fixing some bugs. They are sent here (in net-next) because they have
not been reported or reproduced by anyone.

Have a nice day,
Thanks,
Théo

---
Changes in v10:
- New patches 1-4: fix the Tx ring shuffle done at link-up, which the
  set_channels context swap also does on failure. Thanks Nicolai.
  - Patch 1: prep work, no functional change.
  - Patch 2: reclaim sent frames before shuffling; else a frame already
    transmitted can land in slot 0 and stall Tx.
  - Patch 3: shuffle empty Tx rings too; slot 0 could be a stale
    non-first buffer with a freed buffer.
  - Patch 4: write TSTART at link-up so pending frames get sent.
- Patch 5 (cached ENST config):
  - Take Reviewed-by: Nicolai.
- Patch 6 (set_channels implementation):
  - Write TSTART after re-enabling TE at context swap end, as a failed
    swap keeps the old rings and their pending frames.
- Rebase onto latest net-next/main (9cecd5856d2c); nothing to report.
- CC Simon Horman + Kevin Hao + Richard Cochran.
- Link to v9: https://patch.msgid.link/20261127-macb-set-channels-v9-0-0b3addec7886@bootlin.com

Changes in v9:
- Patch 1 (cached ENST config):
  - Instead of dropping the cached ENST config on link-up with a
    different speed, we instead ignore it. Hopefully we'll restore our
    previous speed and be able to respect our qdisc again. This means
    bp->enst is now only modified by TC_SETUP_QDISC_TAPRIO operations.
  - I did *not* take Reviewed-by: Nicolai from v7 (which I had forgotten
    on v8) because the patch changed substantially.
- Patch 2 (set_channels implementation):
  - Improve the [PATCH 2/3] commit message to explain the changes made to
    the context swap implementation.
  - Read bp->enst under bp->mac_cfg_lock mutex. This requires moving the
    mutex responsibility from the swap helper functions to the caller
    because in set_channels, the lock section is longer than the swap.
- Patch 3 (SRAM segments distribution):
  - Prompt Sashiko, below the commit fold line, to avoid the same false
    positive report again.
  - Take Reviewed-by: Nicolai from v7 which I had forgotten.
- Link to v8: https://patch.msgid.link/20261124-macb-set-channels-v8-0-770cf8e50e6d@bootlin.com

Changes in v8:
- Reset BQL for all queues at swap end and at close. The minimal amount
  of work would be to reset only the active queues, but let's be safe
  about it. A bug here is a forever stale that will never resolve, not
  even on close+open.
- Shuffle the TX ring on swap failure. The HW resets its cursors
  automatically, so we must bring TX SKBs to the start of the ring
  before restarting the TX engine.
- Fix a stale comment in gem_sram_distribute_segments().
- Rebased onto latest net-next/main (c2621b518b38); nothing to report.
- Link to v7: https://patch.msgid.link/20261118-macb-set-channels-v7-0-2dbc00f686af@bootlin.com

Changes in v7:
- Patch 1 (new ENST patch):
   - Preface the series by a patch fixing TAPRIO ENST config across
     interface flap and context swap operations.
   - It does so by storing a cached ENST config in bp and restoring it
     on context swap and link-up. Previously we could only write the
     ENST registers on TAPRIO callbacks.
- Patch 2 (ethtool set_channels implementation):
   - Fix context swap rollback: if the window failed (set_channels is the
     first context swap that can fail), then we need to *not* write HW
     ring cursors and *not* reset DQL.
   - macb_interrupt(): avoid NULL ptr deref when reading bp->ctx fields.
   - macb_poll_controller(): avoid bp->ctx NULL ptr deref by using
     bp->configured_num_queues rather than bp->ctx->num_queues.
   - gem_get_rx_ring_count(): use bp->configured_num_queues rather than
     bp->max_num_queues.
   - at91ether_open(): assign `bp->ctx->num_queues = 1` to avoid breaking
     shared code that iterates on queues (suspend PM ops mostly).
- Patch 3 (Tx SRAM segment distribution):
   - DCFG6 register has 4 bits to tell us the # of segments, not 3.
   - The config of the # of segments per queue is 3 bits (not 2): fix
     distribution algorithm to allow going up to the limit. I don't
     know of any hardware on which this could have an incidence.
   - SRAM segment distribution is also done at context swap end, for
     this new set_channels callback.
- Rebase onto latest net-next/main (d6816d9a93b6); tiny conflict inside
  macb_config caps.
- Link to v6: https://patch.msgid.link/20261113-macb-set-channels-v6-0-5de59d9e7f02@bootlin.com

Changes in v6:
- Rebase onto latest net-next/main (573af8015529). This means rebasing
  onto context swapping, which is now used on set_channels requests.
- Move the QUEUE_DISABLE caps patch out into a separate series.
  https://lore.kernel.org/netdev/20261113-macb-caps-v1-0-42e0984b2f09@bootlin.com/
- Drop kunit tests. Thanks Jakub.
- Fix the TAPRIO gate test if qdisc is destroyed while the interface is
  down (because bp->taprio_gated_queues was stall in that case).
  Thanks Nicolai.
- Link to v5: https://patch.msgid.link/20261016-macb-set-channels-v5-0-90ce0c0b8e75@bootlin.com

Changes in v5:
- New patch: add missing MACB_CAPS_QUEUE_DISABLE to 3 compatibles based
  on publicly available datasheets. That means they can benefit from
  the set_channels implementation.
- set_channels patch:
  - Refuse set_channels if it disables a queue with active TAPRIO.
  - Use TBQP.QUEUE_DISABLE bit to also disable transmit; previously we
    only disabled the receive engine.
  - Migrate code to newly introduced macb_queue_isr_clear() helper.
  - Adapt to newly introduced macb_quiesce_start(), where we want to
    synchronize_irq() on all queues, even the disabled ones.
  - IRQ handler now self-disarms on disabled queues.
  - Drop `old_count` unused stack variable.
  - Only allow TAPRIO rules on active queues.
  - Fix comments style and text in macb_set_channels(); in particular
    mention we'll use context-swapping once it is available.
- Distribute SRAM segments patch:
  - Introduce GEM_TXQSEGALLOC_MASK(q) and use field_prep|get() macros.
  - Introduce capability for this feature, as many publicly available
    GEM datasheets don't document the registers.
  - Remove upper register support. Lower register is enough to handle 8
    queues, which is the max we support.
  - Add edge case kunit for num_segments=128.
  - Introduce static_assert(MACB_MAX_QUEUES == 8) in
    gem_sram_distribute_segments() to signal that code will need
    updating if/when the constant changes.
- Update To/Cc list: drop Nicolas and Claudiu, add Conor and Nicolai.
- Rebase onto latest net-next/main (6b3e73774815).
- Link to v4: https://patch.msgid.link/20260317-macb-set-channels-v4-0-1bd4f4ffcfca@bootlin.com

Changes in v4:
- macb_set_channels(): drop `count == old_count` check, it is redundant
  with both netlink and ioctl codepaths. See early returns in
  ethnl_set_channels() and ethtool_set_channels(). Discussion @ V2.
- Rebase to latest net-next (8737d7194d6d); nothing to report.
- Link to v3: https://patch.msgid.link/20260313-macb-set-channels-v3-0-c66b7781ddb8@bootlin.com

Changes in v3:
- Makefile: fix compilation of kunit tests. This bug was hidden before
  because everything was builtin so it ended up linked together anyway.
  Now macb.o is the amalgation of macb_{main,ptp,utils}.o and
  macb_test.o is the amalgation of macb_{kunit,utils}.o.
- Kconfig CONFIG_MACB_KUNIT_TEST entry:
  - Turn into tristate; no good reason to restrict to bool.
  - Drop "depends on MACB". We do not need to compile the full MACB
    driver to test gem_sram_distribute_segments().
- Add usual MODULE_*() macros to macb_kunit.c.
- Drop unused init value of `ret` in macb_set_channels().
- Rebase to latest net-next; nothing to report.
- Link to v2: https://patch.msgid.link/20260311-macb-set-channels-v2-0-982693a1f5fc@bootlin.com

Changes in v2:
- Move gem_sram_distribute_segments() from macb_main.c to macb_utils.c
  and kunit tests from macb_main.c to macb_kunit.c.
- macb_set_channels():
  - Add comment about MACB_CAPS_QUEUE_DISABLE.
  - Refuse operation if netif_running(), with code comment.
  - Drop useless sanity checks on ch->{combined,rx,tx}_count.
- Add help text to CONFIG_MACB_KUNIT_TEST.
- Fix `checkpatch --max-line-length=80` warnings.
- Rebase onto latest net-next; nothing to report.
- Link to v1: https://lore.kernel.org/r/20260305-macb-set-channels-v1-0-28e3a96a3dc3@bootlin.com

To: Conor Dooley <conor.dooley@microchip.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: David S. Miller <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Russell King <linux@armlinux.org.uk>
To: Simon Horman <horms@kernel.org>
To: Kevin Hao <haokexin@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>
Cc: Paolo Valerio <pvalerio@redhat.com>
Cc: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Benoît Monin <benoit.monin@bootlin.com>
Cc: Tawfik Bayouk <tawfik.bayouk@mobileye.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

---
Théo Lebrun (7):
      net: macb: move macb_tx_complete() ahead
      net: macb: reclaim Tx frames before shuffles
      net: macb: shuffle empty Tx rings
      net: macb: trigger transmit at link-up
      net: macb: cache ENST config across link down/up
      net: macb: implement ethtool_ops.get|set_channels()
      net: macb: distribute evenly Tx SRAM segments

 drivers/net/ethernet/cadence/macb.h      |  66 ++-
 drivers/net/ethernet/cadence/macb_main.c | 833 +++++++++++++++++++------------
 2 files changed, 569 insertions(+), 330 deletions(-)
---
base-commit: 9cecd5856d2c3dae5f6b1b0b45fabdbf4ed256e2
change-id: 20260305-macb-set-channels-5bf6e07f3270

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

