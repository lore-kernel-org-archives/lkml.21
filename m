Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892262;
	b=b7XP9MN5aw1t9KS7gmYvDE8K0VHV9OEqJrErwoXSP3u/xY7AU9nEc6wtUIgBKTSiWpej
	 XAAiwgr43zsljyjOmpUBHObFKssV3U+PADaH97iRXt/txEOrAhG7DV5VnmrScKTATTUuk
	 KVDPM1IaV9ybuGz8xNIhevRrTqdm/0N0EaP8r0WmMV3FQuRDxszyJFmLwCyQvuR5s4Dig
	 0+SHC/OVjdTuJn5k3Bd01HXpEJlc1s9AATNSh7DdMZcUKLNE+LjjrPaxe4a1+n/189urp
	 Xun67I9bXu+Ckx5FvsVe3gNEnsCuvourraqCjW/6tdqm6NZnExl8rJM5RTlKHb9oifg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892262;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=D/MghqE4ip9lzidjESz7daXmDDRveGfQ1rSZVVb/dD4=;
	b=r88IMfO38sCoc++2Ger9WiKKnT38zvNpjkwL1SeH+K3fL5q4oV7LSCDI3S+AJw6616sN
	 A+9M22RBwQoEKLPUnO4uW7aXnUJ47z7Ld3KSK1KtzMGJzmLzGSBs/JRm3Av4o05/QtAbY
	 2gfPEoXhEk9Rc/CWfSs6LGdC46fAMK5JXWcnUOGPy/4HmYVYrVUFt4GI9BCO3xT+huh9j
	 vxjkkgs55l/W2rkna6USurSkOTGjtvrLVWCTFHDS6fiarYYnDhe9xSs8qvXLaXhDlPOED
	 hMF/k6hFBuaQr3fsIOZ14udpAy9s/ZK2N0ZDR0S9lk+mb6ZkSNabwa1M4CM1b5GDq5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz2voEPY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED98606A323;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz2voEPY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892261;
	b=OvWTcfs390n9r79DTv3ohw8KAJpEM9kEPLVwq3JsUZD9P8ND1jhIZO7M98Ei68K3fJJE
	 cBLorQ/HXgz7ec25BD1amuMO8tGB7Bej/QU42vawjC0M0TSF/J59VhM7TkSBufA4k2JBM
	 eNQdYg67E66BYVbgF6a3a/Nd46sH8RlUCg4Jk4vtORr5pUeZ+QDfUH1A9e4NohE6UNZUF
	 +yTTyCG2EBiyL71FzzzMxPofPtDKrciTLJ9ZxntO2Jcc9blFjcqXzr5g2KlHC4yzXYVC1
	 9ZJ1NcbCb3PMLh/yYdW3JS721ftuo6a0Wu9GfHm1v36o+fVfkbPz0D1hsDTcGxCgmFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892261;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D/MghqE4ip9lzidjESz7daXmDDRveGfQ1rSZVVb/dD4=;
	b=WaMX8QKu4tCWys7HMukKZS0Sm+aNkiEpwEsZvlmseroxEb/hAQZ+aoMquZiXtmSfDcm5
	 /xfyI+RnODYdWS5AGcZLHFlJPlMh99Y5V7KzwGiyB/wHRQjW4q+M+1oBzl1s6zvu819G5
	 HqvYSHZA2sav0bbkbjUmlpb/Be1rxXPfhld3HNhZ2bJJ3Qp+OyuxbmuB/Y+TnwSmka+Dr
	 nZx0jB4CWnmgOnYmvQg/aM3W0IFrwzTdbNMTvcY8zJGAOJvyyGQJfaUGHJK+iglq0UTlw
	 gk73CYNxPBJU9RYiRQzAbT7pPhgt9OEP5PvmC/yTktp3PUZwIQSLU4QyWP8Ob8Oxe/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D50661F00936;
	Thu, 10 Dec 2026 08:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892261;
	bh=D/MghqE4ip9lzidjESz7daXmDDRveGfQ1rSZVVb/dD4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Bz2voEPY+pUR0ZFncQ428T88yiWlMwWF3nG5mgPPfFUPHfvIqibb8oTpusRBDnJxm
	 8P2SFQl3+0jo7Kc7VzzO37ooxtaac4qjPECph3o+EsBfLn55JLFUxPAU0uI1st6zJk
	 C65ZLGO9nqfXVhr+gfOPTQJdmMg/4dIHfIy/mF7p1e5YmpgX6Z6BLJCIL6Wi9QJOow
	 ndbAc5bGsNZo3hxjewZhOk+poE31pT7+EbKYJ8KPcqiTcG9xPKNcLbmVjdKAc2PSYC
	 1MYykVc/GqsEK4160eyvIzWTWDAwhvxG+DUQtSFkRH8Ib5zGjnImRd5zyWMb89bkhb
	 wXDBoCgVdtoXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E94451EB7;
	Thu, 10 Dec 2026 08:44:20 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH wireless-next 0/5] wifi: mt76: mt792x: stop deferred work
 before a USB device is freed
Date: Thu, 10 Dec 2026 03:44:19 -0500
Message-Id: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMzQrCMBAGX6Xs2YUkpPXnVaSHNvmiKxJLtmqh9
 N2NehyGmZUURaB0alYqeInKI1ewu4bCdcgXsMTK5IzrrLOGR89RdOJD6lwy3vA+2nD0rRk8Wqr
 ZVJBk+S3P9JaCO1Q5Y5mp/2t9jjeE+bulbfsAHYxiy4MAAAA=
X-Change-ID: 20261210-b4-disp-8f62f040-7d1c9450a4e5
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Hao Zhang <hao.zhang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Rong Yan <rong.yan@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, Leon Yen <leon.yen@mediatek.com>, 
 linux-kernel@vger.kernel.org, Nelson Yu <nelson.yu@mediatek.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, 
 Devin Wittmayer <lucid_duck@justthetip.ca>, 
 Quan Zhou <quan.zhou@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=6734;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=g7LyrELHTLXqB0l+ShswlDIReoa3l08ztdfgKwumitA=;
 b=z6kYo8kbPyfBdek6BslJoSsZd1p+Wtmt6GPsB4t41r3QCuCpcyDOK7xCWLAMf288udwTj86cT
 +XMsk7ySvtUAxusRWpS1S+vSVzqw0F0aoY++vgfNnoMYEGbYJEJp05+
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

mt792xu_disconnect() can free the device while work that the driver
queued is still pending. This happens when an MT7921U adapter is
unbound or unplugged while its fw is hung or is sending events. The
result is a UAF, most often in the timer or workqueue code. I have no
report of this from hardware: all of it was seen on a software model of
the adapter (below).

1/5 to 4/5 each stop work that is still pending at the free; 5/5 is
not a UAF fix:

  1/5  the chip reset work, and mac_work, which a chip reset starts
       again
  2/5  the coredump work
  3/5  scan_work and the remain-on-channel (ROC) timer, both armed by
       MCU events (mt7921u only)
  4/5  the USB reset work, which a failed control request queues again
       after it was cancelled
  5/5  the 1 to 2 s wait that an unplug spends on a device that is gone

On removal, mt7921e and mt7921s already stop the work that 1/5 to 3/5
stop. 4/5 and 5/5 have no PCIe or SDIO counterpart. 3/5 uses
mcu_events_stopped, the event gate from commit c5e22045ee33. That
commit is in wireless-next only, so the series is based on
wireless-next.

Order: 2/5 needs 1/5. The coredump work ends by calling mt792x_reset(),
which queues reset_work, and 1/5 disables that work. 5/5 has no Fixes
tag and has to come after 2/5: on unplug, the wait that it skips hides
the UAF that 2/5 fixes (note under 5/5).

The model is a user-space MT7921U on raw_gadget and dummy_hcd, in a VM
with KASAN. Both modules carry small test changes. The tests use the
raw_gadget change: it makes raw_gadget drop an unanswered SETUP when the
next one arrives, so a request that the model ignores times out on
every try.

The model answers enough for mt7921u to load its fw, to register and
to run a chip reset. In a test it stops answering, or it sends events
that the driver did not ask for, one every 20 ms. Then the driver is
unbound or the device is unplugged. kprobes on the work functions check
that each test reached its work. The model and the test scripts are
available on request.

  test  the model, then the teardown        wireless-next 59b2054f5e1d
   1    no answer to MCU commands; unbind   UAF, mac_work
   2    the same, ifdown; unbind 8 s later  UAF, mac_work
   3    coredump events; unplug             no splat
   4    coredump events; unbind             UAF, coredump work
   5    scan done events; unplug            no splat
   6    scan done events; unbind            UAF, scan_work
   7    ROC grants; unplug                  UAF, roc_work
   8    ROC grants; unbind                  UAF, roc_work
   9    fw assert; unbind                   UAF, coredump work
  10    fw assert; unplug                   no splat
  11    WiFi CPU stopped; unbind            no splat
  12    UHW requests not answered; unbind   UAF, USB reset work (*)

  (*) only with a 3 s delay added to the work (note under 4/5)

Each row is one run on each kernel: wireless-next, 1/5 to 4/5, and all
five patches (not test 12). Tests 4, 6, 8 and 9 were also repeated
without the series and with 1/5 to 4/5 (12, 8, 8 and 12 runs each) for
the page pool counts below. KASAN reports only once per boot and the
repeats share a boot, so they count pages and warnings only. In 9 and 10
(fw assert) the model sends coredump events. It stops answering MCU
commands and the normal register read and write requests. It still
answers the UHW requests that the WFSYS reset sends (mt792xu_uhw_rr(),
mt792xu_uhw_wr()). In 11 it sends no events and stops answering MCU
commands and every vendor request, UHW requests too.

No test gives a KASAN report with 1/5 to 4/5 (tests 1 to 12) or with all
five patches (tests 1 to 11). The only splat still seen is the "rx urb
mismatch" WARNING counted below; test 9 printed it with all five
patches. In the unplug tests (3, 5, 7 and 10), the WFSYS reset in
mt792xu_cleanup() starts with the wait that 5/5 skips. The reset returns
about 0.06 s after the "USB disconnect" line with all five patches, and
2.03 to 2.07 s after it with 1/5 to 4/5. Test 12 needs a test-only delay
in the driver and was not run with all five patches.

Without the series, the unbind tests that queue event skbs (4, 6 and 9)
leak them. Their pages, from an rx page pool, stay in flight:
page_pool_release_retry() reports 1 to 263 pages in 30 of 40 runs. By
test: 12 of 12 for test 4, 6 of 8 for test 6, 12 of 12 for test 9, and 0
of 8 for test 8, where no event is queued. With 1/5 to 4/5: 0 of 40. In
the same runs, mt76u_complete_rx() prints its "rx urb mismatch" WARNING
in 5 of the 40 with 1/5 to 4/5 (1 run of test 4, 4 runs of test 9) and
in 5 of the 40 without (5 runs of test 9).

One cost, from 1/5: in test 1 the unbind takes 6.1 s instead of 3.5 s
(note under 1/5).

Not changed by this series: on removal, mt7925u does not cancel
scan_work (mt7925u_disconnect() cancels only nan_deferred_work).
mt7925 has no event gate, so scan done events can arm scan_work until
mt792xu_cleanup() on unbind, as in test 6. The mt7925 ROC timer is less
exposed: a grant arms it only for a ROC that the driver requested. By
inspection, not run.

1/5, 2/5, 4/5 and 5/5 are in code that mt7925u shares. That code was
built for mt7925u and not run: the model is an MT7921U.

Earlier work: Viktor Pashaiev posted "wifi: mt76: harden mt792x USB
disconnect and prevent abort_roc deadlock" on 27 Sep [1]. It also
describes reset_work being queued again before the free, and guards
against it with MT76_REMOVED checks; 1/5 disables the work. In the
deadlock that it describes, mac_work holds dev->mt76.mutex while
mt76_unregister_device() runs. 1/5 disables mac_work before that call,
but I did not test the deadlock, and this series does not change
mt7921_abort_roc(). Viktor's patch got no reply and is not applied.

[1] https://lore.kernel.org/linux-wireless/20260927180415.1498019-1-w.paszajew@gmail.com/

---
Bryam Vargas (5):
      wifi: mt76: mt792x: disable reset_work and mac_work before USB unregister
      wifi: mt76: mt792x: cancel the coredump work on USB disconnect
      wifi: mt76: mt7921u: stop scan_work and the ROC timer before unregister
      wifi: mt76: mt792x: disable the USB reset work before the device is freed
      wifi: mt76: mt792x: do not wait for UDMA idle on a device that is gone

 drivers/net/wireless/mediatek/mt76/mt7921/usb.c | 24 +++++++++++++++++-
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 33 +++++++++++++++++++------
 2 files changed, 49 insertions(+), 8 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261210-b4-disp-8f62f040-7d1c9450a4e5

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


