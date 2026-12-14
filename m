Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267383;
	b=m2oSRWg51s9DgERAsiDM/gHSzn9knYSILpL3hIYNa96FIA7URLb8qqt9nTgnMdOJ4g+W
	 K5beIMr4q3ObRhltFjZCxC+s5DsIEbT4CdZxujLmd4gtdYM6FrDJv2ztUJdvvLjhAlf6G
	 ARIIZ1sfqKwQAO7pdSaE0H8m/vt+Eeq+i/kZ5GDtiLZ+fPvi7DwBN9PqD5XT5xkrJ7snE
	 0jPaXtlMSxzKw4xgoaiK3eXjDTq2LZGfqxbQsbqUFApdrzz7Z6/KzPmuweLZzg3yvUmhz
	 isDH0cskgvCq418SflCaGTwElz3EtUjEqsEL2INwNC4+MJ6vD9y6VNtCJ93J3OLYOkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267383;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5URcgvc4X/NYyFGCyV2K/sy3pjvgOcRAWHjpzfoPnIM=;
	b=P3Tr6lTBdRX4GnwqRaQuci7sUD95aSqGgtmP+SsIgn4qdgdLGcL1nBiRwmnpnvxmQjxD
	 K6Q52HnHECRN7YktESZRve7zjzHpUUkOlkp4r6CT4v7rL241QGp+A58vaYYCzpC9veuXm
	 71tlhx5URZxO0NIpryXGWsad3zWUYwc7FfuKbwKgH6ZZ26RhBR6HAD8uklJC426muKoJm
	 wukezbyEJcp02GHQ0q/NCCUKIQ52w1r9Y74e2WeZpJn45+qGyMgsL2RtkNQgb3FRpKiLL
	 8M30fuPV4iNvWzyXI74YaqiONXclsTJaUwG2Q+R7aN1GYqY0Vc2rsI9noCmsONspiRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+ykS2Hs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37030606A327;
	Mon, 14 Dec 2026 16:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+ykS2Hs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267382;
	b=tmhnzVkvyarJb96RR03XiD+iBAr1xMdbJ3kkL8jzVjP8qe1HMnVZzOKcO//nYi9LaUOb
	 5meqbpwnaThtp0CgGunMay0qVV0PLWXT/UAcDf1KhxahM0p0Co9YBmEgzoa2aXNeRN1sR
	 8usvQKZUxmFNmASPdbFXqk7LHMK1R9ILhLq/gXDW4X2PhmqvjIxWzPxZs7qTdrjoC8TqW
	 KgKPaefTnTxHa3N3047P0aMgLSDmVJt5b8BXbw9ioFtp3u2fTYSZlTH7dOrkTV2byPRsa
	 2Lvp/+rwn3NVPjQFBvCkJbYRtesrcgP9Abe5NgI/4SyHalAACMBBXh9z26YOkEnqVVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267382;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5URcgvc4X/NYyFGCyV2K/sy3pjvgOcRAWHjpzfoPnIM=;
	b=dgd+3WJroCN1a4B9EXdPh9QpAMEyL+d7leOiJarQsukNC7uMKTc0c0Z+euMKsFYKMptL
	 xZyJVZlC4FE8IsRiG51CMo8A3/aGfR6qwYNYzkApvZvF/NBd70tdPHghb4b+gjyGeKKGw
	 ZpfTkHgxAPEN78pf44df/d5fvll2Q2I2FFIb0lGSEWGaE6HLLgQcJfjma5iAwmF0TTJvW
	 I+QrpdbAz8pRe/T9d3w/8JIEDS6+2HPtdumB+9gjNd7z8E0ceXhbk712mJbYCCTpsnRnX
	 /Du8o5VmyYmb/FXqOVfKRWIsifKV9r2fa4ntUbPOyQx2/mAM861C62P1IrSa8It0tOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2399E1F01564;
	Mon, 14 Dec 2026 16:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267382;
	bh=5URcgvc4X/NYyFGCyV2K/sy3pjvgOcRAWHjpzfoPnIM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=b+ykS2HsFCQpRD3C4noLOYRX//hk4Hv1yb/oybS7pZjB8qZsDURSBNCOHawVEjHH9
	 dVsAocg50VbNpOR3fEn6LqN5Lz3P2isy08xIG+j6mO2bBibB3F/FnEJ72gYtSE8EoI
	 zmI3m/KS+pQcYcJTXuxy4AtiMCE7uJTHGoMforYuh8bGPnEoBtMhvVBiIhvSwv4NS1
	 oShK+nM/kaAeXVtQEmqSDTVzoPWBeFyASR0sDIYlXVI27378ngmKgEulw21LmIyRVB
	 zWv8pHuhdKGAcJanIkuVm1xSTol+4ieDIxAh3kyil8t9W7TNHSN11DASosUdGz07UW
	 c6aC+1BWKP/jQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79C0153C5A;
	Mon, 14 Dec 2026 16:56:21 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: usb: two fixes on top of the RX
 series
Date: Mon, 14 Dec 2026 11:56:20 -0500
Message-Id: <20261214-b4-disp-1d84e865-v1-0-268c582a7712@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBAAvyJ77kI2xih+pXjQZG23UJWsiiD+v
 Wl7nIGZE5STsEJbnJB4F5V5ykC3AsKznx6MEjODNdaTJYeDwyi6IMXGceMrdGx6Q2NlQllDzpb
 Eoxy/5R3ea+2h+1vdhheH9XuD6/oABe3uLnoAAAA=
X-Change-ID: 20261214-b4-disp-1d84e865-4e0a01f50c37
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 Leon Yen <leon.yen@mediatek.com>, Cheng Wen <wencheng@xidian.edu.cn>, 
 linux-wireless@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Peter Chiu <chui-hao.chiu@mediatek.com>, Hao Zhang <hao.zhang@mediatek.com>, 
 Bin Yu <byu@xidian.edu.cn>, linux-mediatek@lists.infradead.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
 Deren Wu <deren.wu@mediatek.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267381; l=4640;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=fOXiEH4YHeE8z8Ov9s8mikh8kCHwxbe2RYwLpHUyLio=;
 b=Vl9XWf+/RphQKjts09K0hdNLgt1G+DGRGHLlRysDCNxkimexXSR1LnaA4hNGnIiR28Ifda1U8
 ziXFlAt2GhBAUNYrpHDY1BN28Y8sAsHw5ujywy2+XnMTSpAhYS1hqIC
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

These two grew out of changes I made to v1 of the USB RX series [1]
for a v2. v1 is now in the mt76 tree, so they are based on it (mt76
b46b0a6506b6):

  1/2  no RX after a system sleep, when the suspend command to the
       chip failed. The bug is older than the series. Since the series
       added the retry timer, mt76u_resume_rx() can also set the timer
       up while it is pending, if no stop comes before the call [2]
  2/2  the retry timer runs both RX queues, and it is armed again for
       the next tick as long as the submit is refused [2]

I would like a review of these two before they are applied. v1 went
into the mt76 tree about three hours after I sent it, with no reply
on the list, and it was not complete: Sashiko's review of it [2]
pointed at a call I had missed, mt76u_resume_rx() with no stop before
it. That call has an older bug of its own, which 1/2 fixes.

Tested on mt76 0519add28b3a, on a software model of the MT7921U
(raw_gadget on dummy_hcd) under KASAN. Test-only hooks in mt76-usb
return an error instead of chosen usb_submit_urb() calls, kill the RX
URBs, call mt76u_stop_rx() and mt76u_resume_rx(), or delay the setup
of the main queue. For the system sleep, the VM is put to sleep with
pm_test set to "devices". A modified copy of dummy_hcd keeps the port
connected through the sleep, the model's process is not frozen, and
the model does not answer the suspend command. Each patch's note,
below its --- line, gives the before and after results. With every mt76
driver built as a module (139 objects, x86_64), the mt76 directory
compiles with W=1 and passes sparse (C=2) without a warning, before
and after.

The tests ran before the mt76 tree moved to b46b0a6506b6. The two
patches are rebased on it with no change. Seven of the cases in the
notes were run again there: for 1/2, the system sleep, the two stops
and the failed sixth submit; for 2/2, the 10 s of -EAGAIN, the early
refusals, the MCU queue before the main queue, and the 300 refused
submits. The results are the same. In the 10 s case, the patches again
give 210 refused submits and 0 wake-ups of the rx worker; without
them, the counts are 5099 and 4975. The W=1 and sparse check was run
again there on a stack of these two and five other mt76 fixes, also
without a warning.

An earlier form of the two was tested as part of that v2 on
wireless-next cf8d283d5db6, with more cases than here: more submit
errors (-EPERM, and a real allocation failure from failslab), an
unbind while every submit is refused, and a resume that fails inside
the driver's chip reset. Those cases were not run again on the mt76
tree. In that form, 2/2 doubled the delay on every refused submit.
Here it does so only for the first one after a run of the timer, and
the note in 2/2 has the case that shows the difference.

Not tested: a real adapter under these failures; mt7925u, mt7663u,
mt76x0u and mt76x2u, which share this code and were checked by reading
only.

2/2 does not apply without 1/2.

1/2 rewrites mt76u_resume_rx(), and so does "wifi: mt76: usb: re-enable
the rx worker when resuming fails" (v2, 31 Oct) [3]. That patch got
there first on two of the failures that 1/2 handles: a resume that
fails leaves the rx worker parked, and it leaves the MCU queue's URBs
poisoned when the main queue is the one that fails. That patch
unpoisons and submits every queue, keeps the first error and unparks
the worker. 1/2 goes the other way when a submit fails: it poisons the
URBs again and leaves RX stopped as a whole. It also remembers that RX
is stopped, so the next mt76u_stop_rx() does nothing and the next
mt76u_resume_rx() starts over. That patch does not apply cleanly to
the mt76 tree anymore: git am needs -3 for it there, and on top of 1/2,
it conflicts.

[1] https://lore.kernel.org/all/20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me/
[2] https://sashiko.dev/#/patchset/20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me?part=4
[3] https://lore.kernel.org/all/20261031165103.2594-1-25031212351@stu.xidian.edu.cn/

---
Bryam Vargas (2):
      wifi: mt76: usb: do not unpoison RX URBs that were not poisoned
      wifi: mt76: usb: back off the RX retry timer and run only the refused queue

 drivers/net/wireless/mediatek/mt76/mt76.h |  4 ++
 drivers/net/wireless/mediatek/mt76/usb.c  | 91 ++++++++++++++++++++++++++-----
 2 files changed, 82 insertions(+), 13 deletions(-)
---
base-commit: b46b0a6506b6880c791b38c115ee236fcba2d65d
change-id: 20261214-b4-disp-1d84e865-4e0a01f50c37

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


