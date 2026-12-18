Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624971;
	b=tVMx9V+X8CCAQTEnMRV7zWcNOuHkMEW1LKAnA/EwvnJ7BE/gKr5P4gdmoJWdWu44T3ir
	 d8Wpjlg2U8d+EnSllx9yvawtHGG7mnpiSftOnrZKCrngVkPI/D8GuVOWV2zmh7Qek8mEh
	 VYmdrtoJaIj8rhBLkfs1oauT8OLHBazvdCAsnwcYDKqwAH/HO1GD0RVTQ4C/LrUROc4aT
	 CGiM1CF6/bEbnwAVdYMW64XNqIOP3ayNytcToYuZcvlQh39opOC5+MpCfISE/dKEtjl0L
	 L5l7fd40TrLjADP87KuzUUGkDhjxIbacH1uhkkNJWMVlQDkW8Ngg06woF3sp1TBU1Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624971;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h05UR0R4o8p9lIzJ6HEXpL83m2O3a3WJCBqENtdtDW0=;
	b=TKf0qWb++U9YXX0ZNZ/3GscOUmEYihmaNQPAx7pOBP7BAxxJxVzdSbFxR5n/aEWY5eFu
	 HiskDVYsBzY8XdMZhO2cQky6hkgNTetROFXIQ/6W7iDnGm6UfwPy2hwyzSjpcM9me0N7D
	 uVuSfOa4/A+OWSPfnNQ3VaIB9ZjHlY8p+D9cyNwMn5OzXFB5qt6RM7sITzEYqmzvLpynK
	 X7TjofiBwA9NTi1scxRg13qUFW21e8cYX42FIc9G2c6orYTmNEOT2Q09bm6VH8cqP2EBw
	 rbIplLtZPQPb/avV1tFDgQoiUcHZGHTPTTCbhO2Mb0KTk3XSX6BBWoK7ZR9i3qLix/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQpNiRrU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF31606A32D;
	Fri, 18 Dec 2026 20:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQpNiRrU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797624971;
	b=TsFHYqY7MDDxCVJpWCh2FlRFM0Lzf5JN6syj9IAImkgSjv6QNqIkvejVueXCvmGIGRRS
	 teIMvf0jTU1zo0iHoSPHbXKgEaI8Phy9WGX0VF0x4rXD0OWeNiX7gdS6bnVXvovr/hvv2
	 O11IGDkrbhaAnrHB2bi9EdB8gk0R8A09ln9hEXjAI0hRUCEOjjRbBkFHjm7DdTNpyUqGR
	 fQMl37Dl9rOWG8Hs+2Y0vV/GfexoMntYMDtHtfBjX6bwGANI76lVcOEaPQFMmqpurznPQ
	 V9MR2a1GLReEGEkDPX0Y2m2Ca8MgDIJrvcJZt5JHy9e9jY3r2njtX1t4/AzDSbfb3hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797624971;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h05UR0R4o8p9lIzJ6HEXpL83m2O3a3WJCBqENtdtDW0=;
	b=3nsr+w7oH8e5EFJmWQzMPmhFlK7zoxHyIKbOsc0NnarL931a63aIzg9voGIQ30uA7voy
	 EVqUPHiHEwZKCmZFd/jF35DbTdUUCs1JRawjqrCqUDg8dtDqTGBldbwfuvul0AaR0nqsa
	 6wa/IHfH7S3jmMa0s81lvwYfAbGU3/je9lN4EeOSIGir7/P9a6mPMM+J9yIW4mZD4j2LM
	 ipVT7d3JyEWkHEUXmlf8WsWJK4SLXMu3250GSdYNKJgGEFL7pdGfH2q+BE/duJ4SNNv9f
	 86glLMqiUqTAiUVTcY+ZCj59Flk/mGzljTpiskACkiIk1g0CFAND0lq3DwWUWCDXzBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98C601F000D9;
	Fri, 18 Dec 2026 20:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624971;
	bh=h05UR0R4o8p9lIzJ6HEXpL83m2O3a3WJCBqENtdtDW0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iQpNiRrU4VtIdRNefrXp4++QdGthVDSiZa91JGMIzapUJCB2BEJykXT2gEsHMvxYP
	 6Wc3LJKtaN2CFPVESwCWXuJAS794gNld5rDvgvMzty8RTc8pu05B8qEDv2fiVwG2AK
	 mShndYEbnLWOJdv1hVhsJFdEW5+EdU9Pvujie5gQMtEoFKoxtkLB/4Z4zupZkqrKXr
	 PVx6qMT1DOgYEJaFqjRzDMZbKboURGTTg1d6ezsdf31uWynskmjmHipIwo1pJ+DHgd
	 ms2MC5md93ntpMUJzv0UQe+fAJHpew2MgU1WqWPwKLPhlYXzfSnbsbrDbZRIHwuvM+
	 RDPhBWA9TVX4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF0B0554BD;
	Fri, 18 Dec 2026 20:16:09 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 15:16:10 -0500
Subject: [PATCH mt76] wifi: mt76: mt792x: queue at most one USB reset per
 binding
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
Message-Id: <20261218-b4-disp-32b7c47a-v1-1-2c556564de70@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvICJxep+ZfjQ1rhlMCeNG4L47
 +u2xzu428Ekqxicqx2yvNX0ORegUwXpFuaroI6FgWtuianD6HBUW7Dh6JPzAWNwXE8d90Q9lGz
 JMun2W17gsfoWhr+1V7xLWr83OI4PCzplZnoAAAA=
X-Change-ID: 20261218-b4-disp-32b7c47a-ba420f829119
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624969; l=6582;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=0sy7K27S9dRfRdm8mHen43mkwL3QWB87O8+0ToleyVo=;
 b=+L73ixKcEeeLTMAkCHYdkgtdIbFdVNzMyQWGUkCTW8c34SDkIX68zqJTfJmxnbpq+sLHkrjfe
 fK1debFL7Z1Bb2mmkdc4to7KWtZHLSOSWta7zk4SqxATwVlNiazygDF
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt792xu_reset_work() sets usb_reset_pending back to 0 after it queues
the USB reset, so a later mt792xu_queue_usb_reset() in the same binding
queues the work again. The chip reset's bus check makes two such calls
when its vendor request times out. If the work runs again while the USB
core is resetting the device, it queues that reset once more. Unbinding
does not cancel that reset. The device is reset a second time right
after its new probe, and so is the Bluetooth function of a combo device.

Leave the flag set until the next probe, and in the teardown, set it
before the work is disabled. Both callers of mt792xu_queue_usb_reset()
mark the bus hung first, and every later register access and MCU
command of the binding then returns at once. With or without this
patch, a reset that the USB core drops leaves the binding hung until
an unbind or a replug.

Fixes: d23353688dd0 ("wifi: mt76: mt792x: add common USB transport reset helpers")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup: a software model of the MT7921U (raw_gadget on dummy_hcd),
under KASAN and lockdep. The mt76 directory is from the mt76 tree
(github.com/nbd168/wireless, branch mt76) at 5b05cc15b1f4. It is built
as modules, with and without this patch, for a 7.4-rc5 kernel from
wireless-next at cf8d283d5db6.

By reading, the window on the unpatched tree is narrow: the work has
to run between the bus check's two calls, which are a few instructions
and one dev_warn() apart. So the runs use two lab delays, the same in
both trees. One is 1.5 s in mt792xu_reset_on_bus_error(), between the
failed bus check and its own call; it widens that window. The other is
2 s at the start of mt7921u_disconnect(), so that the second run of
the work comes before the unbind disables it. The 2 s delay stands in
for btusb's disconnect on a combo device. The driver stays bound to
the model for 15 s. Then the model stops answering the next chip-id
read, all ten tries of it. A chip reset is started through debugfs at
once. That read is the chip reset's bus check. The run goes on
for 60 s after the chip reset is started, about 57 s after the bus
check's vendor request times out.

  unpatched, with the delays:
    the work runs again while the first reset is in progress: two
    queued resets, two device resets, two probes. The second reset
    starts as the probe that the first reset caused returns, 0.03 s
    after that probe began; no kernel report

  with this patch, with the delays:
    one queued reset, one device reset, one probe, and no reset in the
    50 s after that probe; no kernel report

  control, the model answers every request, both trees with the
  delays:
    the bus check passes, no reset is queued, the chip reset ends the
    same way in both trees; no kernel report

  unpatched, without the delays:
    one queued reset, one device reset, one probe (the window was not
    hit in this run); no kernel report

The same run, with the same delays, on top of v1 of the
mt792x-usb -EPROTO series as posted [1], without this patch: two
resets, as above. No kernel report.

The USB core skips a queued reset while the interface is unbinding or
unbound. The second reset is not skipped: it runs after the first
reset, once the driver is bound again.

How the USB core drops the reset (by reading, not run):
__usb_queue_reset_device() skips the reset when
usb_lock_device_for_reset() fails: -EBUSY after 1 s without the
device lock, -EHOSTUNREACH for a suspended device, -EINTR for an
interface that is being unbound. A system sleep that starts right
after the work ran is one way for that to happen: the work is on a
freezable workqueue, and the USB core's reset work is not. Nothing asks
for the reset again, with or without this patch, because every register
access and MCU command of the binding stops at the hung bus first.

In the mt76 tree, commit bc015c3f6723 ("wifi: mt76: mt792x: disable
the USB reset work before the device is freed") already stops a request
that fails after mt792xu_reset_work_cleanup() from queueing the work.
This patch is on top of that commit. In the teardown, this patch sets
the flag before the work is disabled, instead of clearing it after, so
nothing clears the flag for the rest of the binding.

The Fixes tag names the commit that added the clear in
mt792xu_reset_work(). At that commit, nothing queued the work. The
bus check's two calls came with e137e5fd245c ("wifi: mt76: mt792x: stop
USB register access after bus hang"), which made a vendor request that
times out queue the reset.

Not tested: a real adapter, mt7925u (the code is common to both), a
32-bit kernel, and a second interface of the device (the 2 s delay
stands in for btusb's disconnect).

[1] https://lore.kernel.org/all/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me/
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 32ab9139527d..024d0989caa8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -28,10 +28,14 @@ static void mt792xu_reset_work(struct work_struct *work)
 		container_of(work, struct mt792x_dev, usb_reset_work);
 	struct usb_interface *usb_intf = to_usb_interface(dev->mt76.dev);
 
+	/* usb_reset_pending stays set: the device is reset at most once for
+	 * each binding. The USB core does not cancel the interface's reset
+	 * when the driver is unbound, so a second request could reset the
+	 * device that is probed next. The next probe starts with the flag
+	 * clear.
+	 */
 	if (usb_intf && usb_get_intfdata(usb_intf) == dev)
 		usb_queue_reset_device(usb_intf);
-
-	atomic_set(&dev->usb_reset_pending, 0);
 }
 
 static void mt792xu_queue_usb_reset(struct mt792x_dev *dev, int err)
@@ -115,8 +119,8 @@ void mt792xu_reset_work_cleanup(struct mt792x_dev *dev)
 	/* Every caller is tearing the device down. A control request that
 	 * fails from here on must not queue the work again.
 	 */
+	atomic_set(&dev->usb_reset_pending, 1);
 	disable_work_sync(&dev->usb_reset_work);
-	atomic_set(&dev->usb_reset_pending, 0);
 }
 EXPORT_SYMBOL_GPL(mt792xu_reset_work_cleanup);
 

---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261218-b4-disp-32b7c47a-ba420f829119

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


