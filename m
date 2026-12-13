Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169734;
	b=mwz4emRZEdaQC0Eud9iN7Q4d625HNP7P9+7obEB7xJr05idgw2+s/I7+l4vE4ZdtVUXY
	 GjH6wSld/vAR/KNPLnvZ2Nmli3IAdSqwzcSxmiVaK+b2lIelh6AxAlsM6IcoV7q416Gdy
	 11funMVzcogsG8L0q/U5OZieFr89P4Ky3763j32cPgLuKiaj9WIYBpLFw7GkYqOXb2VRU
	 TKSZEhmmQtUkU4k2S8lYaOIDVZhJt3TvHXL1Urzf+Qh1ybru188v82+njQ6t+pvVjQbjO
	 JmGWliNDz3ld7Aaq1LObU1RUwF0xvwVLFNW3JKdGk53DPzafcVBSDjHTv62wQ5j13UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169734;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Dl2YwMZVEuFt1io3sNF1993582h1erZG5FlSqokjWQ4=;
	b=i2IGwwwo0ndulMuChxHYY/pxk0GHpI98uq5Zc5q2IpRsaYbq1vNXnLtRaGXHeBdhPxA3
	 4CRPN9ClDj2H56YTkVU2idhva6A2MAoMmQ/FMqzGaXc4f5LDU1+C0EIYx8LQL4RjmCEEV
	 GZvg81DiLEdA0GcLMiSbFZUpwLnuhGvH6OOoNxzqpb/pbEK8zccy1XlsMIBeXktwM0kdD
	 neTUxMvm0HDP8Q6N4R75dDn+fR/sOC9piXgdbQ7jiDog+Vyj0eMAK/+Mq4YWFSjZIDgJD
	 WTTYbBndMjPAKsx7XR44jyL6cs/h/0LgkzW/dAa8nTYtsYJDo9iQpiE1XmysTuQ0ncg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHka521f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263CB606A327;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHka521f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169733;
	b=r+98O1B/CFk9UfOAbpxhk151+ubN2R0xLU1Puu+g3AYh5h38djZ2+oege67jQFmOzYsf
	 kUufxpJedbxag0rb1RO8CB+B5jkttISrzMo8vGTpNbCwxlnSC4qKkwBccS+w/iFiRKf4u
	 ROjcN6wyJFLR6K0NKePLFncLlEH0nYG8WggO1CL8EcHABNWQO12/tIsNosSMnVCa3GjMf
	 dOjuFVVgas7Y0ju7kns5AaEfiIbm5h+FysBjLPtKzAvP2StN8bxTzOKcoIfbGD7fYUUhh
	 x0EugDfYuaIr/stRQd7vV36d0a26CELrDrEHRGmC0QuR8R8iAbpxW8nSDkcOYCPEUlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169733;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Dl2YwMZVEuFt1io3sNF1993582h1erZG5FlSqokjWQ4=;
	b=FHc5497U6cbo0PUDfz0SQzWFZrJNbOOrl09KQjn7b8Eua9dYB/GB9WGrq6A6GrzN8GBE
	 MMTt50IWeNTM7DugK5PjOFScmBUnh6kfwohnzFU1OeX9RRr37zQTqhuTYqRlMkrZ5Ywje
	 Xr4BjJw8YGPajNqoc1zMOKtDKQpA7N1gU/uad9ZFPPsvkLoDbCiDUuCNnQVjoHuOHwQa3
	 ampTfgbSl7fL/Fi3kWjjRjLUz+Y0d+xf1ZWCPm2ndF7aCkIJspXD8Q1ASx26NanNR5o3b
	 bHM+S8fcrZsV4AZkXM7XNdPwXZK9X2wZtq+0EMp3qVDbapIkEAGE0pTsjwtbzcAiwiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BE231F01562;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169733;
	bh=Dl2YwMZVEuFt1io3sNF1993582h1erZG5FlSqokjWQ4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VHka521fQ0ihizPokiyIidlfw+yJ848UN/GWcXvsk9IQ6hb0CP02Ujj7q3G1OQ09i
	 hF/2TyQQJN3awZj5Pzp1w8pt+6HDBFS2P/2ZJzdixuopz99zdlYA3nIx0TyhJa7RxD
	 5OsKk/ggxIc9gGZPfM7HlV8LI88wR6u7wg4QGEkc1SaPeUCjfwHfWraxqleJH66VkE
	 7vfl4aeZMXUImS3Dcc0B8iMA9CUwOJZcXAgrrj3iz2Q9MbKIj3pcfr0TK8G6jyP/ZY
	 64F3vwiMpUWFY+F2+4uFxAJJKnaG2o98d3Stry1bn5oINt16Z1XBTrKZzCWdWIfr8R
	 QGWFASfyArTLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61AAE534D7;
	Sun, 13 Dec 2026 13:48:52 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH wireless 0/6] wifi: mt76: usb: keep RX alive when a buffer
 or a submit fails
Date: Sun, 13 Dec 2026 08:48:51 -0500
Message-Id: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swtJGlrjr4gHk6y6IrVkqy2U/
 rtRj8Mws0K5CCsOzYrCb1F5DhXsrkG6nYcrk+TKcMZ11tmWoqcsOlJOnQ9t7yiYuPfGRzahR83
 GwhdZfssjZin8YFWc/kZf8c5p+h6xbR/iwznOfgAAAA==
X-Change-ID: 20261213-b4-disp-dc649372-90b8404be097
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Peter Chiu <chui-hao.chiu@mediatek.com>, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org, 
 linux-wireless@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=3525;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=+KC4uhlIpRvRCasG6/tOdGAWU1Gknrez8BFuAPELUoU=;
 b=p3vCNbqopG4gvWK/lGNb2BK9M1FmBrM7y/so2yhkidCL7VFht5z+oyrwlyZqJffNMNvu7cnlZ
 AgPDwoSFMWtCo7why+aWzO6nMgq2x7qP62HABrvfa3+wUt4zjE+fcKp
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

On 11 Dec an MT7921AU adapter took down the machine it was in (v7.3.7,
disable_usb_sg=1). The log has "rx urb mismatch", an MCU timeout 3.4 s
later and the chip reset. 2.6 s after that there is a DMAR fault on the
xHCI and a NULL pointer read in the mt76-usb RX path, in the NAPI
thread.

The log fits a single failed RX buffer allocation: the URB is left
without a buffer and is not submitted again, the queue dies when the
ring gets back to that URB's slot, and the reset then submits the URB
with a NULL buffer. The software model below goes through the same
steps. 2/6 fixes that. Reading and testing around it turned up four
more defects in the same code, and 4/6 adds a timer for one of them:

  1/6  an OOB write when the first buffer of a scatter-gather URB
       cannot be allocated
  2/6  the lost URB above
  3/6  the same dead queue when usb_submit_urb() refuses a URB
  4/6  a timer, so that a URB put back by 3/6 does not wait for the
       next completion
  5/6  with scatter-gather on mt7663u, mt7921u and mt7925u, a frame
       longer than its transfer is handed up with what the buffers
       held before
  6/6  since v6.19 the USB RX buffers come from below 4 GiB only

The zone limit that 6/6 removes may be why an atomic allocation failed
on that machine while it had memory free. I did not prove it.

Tested on a software model of the MT7921U (raw_gadget on dummy_hcd)
under KASAN, on wireless-next cf8d283d5db6. Test-only hooks in mt76-usb
fail chosen buffer allocations, return an error in place of chosen
usb_submit_urb() calls, or keep the pages of received frames.
fail_page_alloc and failslab cover the allocator's own paths, and a
test module uses up ZONE_DMA32 and ZONE_DMA for 6/6. Each patch says
below its --- line what was seen before and after it. With every mt76
driver built as a module (139 objects, x86_64), the directory compiles
with W=1 and passes sparse (C=2) without a warning, before and after.

The series is based on wireless 08d0d57c8b4e, where usb.c differs from
the tested tree only in mt76u_stop_tx(). On that commit, the six apply
and the mt76 directory compiles with W=1 without a warning
(138 objects). Nothing was run on that commit.

Not tested: a real adapter under these failures; mt7925u, mt7663u,
mt76x0u and mt76x2u, which share this code and were only read; a host
controller that maps its buffers (dummy_hcd does not).

6/6 does not apply without 2/6, and 4/6 builds on 3/6. 4/6 adds a line
to mt76u_resume_rx() where "wifi: mt76: usb: re-enable the rx worker
when resuming fails" (v2, 31 Oct) changes a declaration. The two
conflict in that hunk whichever goes first; the resolution keeps both
changes.

---
Bryam Vargas (6):
      wifi: mt76: usb: do not mark the end of an empty RX sg list
      wifi: mt76: usb: do not lose an RX URB when no buffer can be allocated
      wifi: mt76: usb: do not go past an RX URB that was not submitted
      wifi: mt76: usb: retry a refused RX submit from a timer
      wifi: mt76: usb: do not hand up more than what was received
      wifi: mt76: usb: do not limit the RX buffers to ZONE_DMA32

 drivers/net/wireless/mediatek/mt76/mt76.h |   1 +
 drivers/net/wireless/mediatek/mt76/usb.c  | 174 ++++++++++++++++++++++++------
 2 files changed, 143 insertions(+), 32 deletions(-)
---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261213-b4-disp-dc649372-90b8404be097

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


