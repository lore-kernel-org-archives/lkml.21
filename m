Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938300;
	b=bo1l9cKNLF4xsOhiooQcpZF1I5Wl7R3ylLiFBzSLBTZbDtpsp8FgmeqEcrJh2fTDXATZ
	 7PmIRsqNS1nmKpNcejO7Beu13gey74vYS02w7TaKOreHaPFuqK9zxWaKKtY1SbSdhHbcC
	 c1eKJj74PvA6yMZCjKk6xYwLw2cb9xSA1tKT+3KcE+ivMOxQwwMBHLqTIoWf2JeHRH2Nv
	 rDCYB8qEi/hfW4ndxuVjhoZhC49xZEDPp6yOkj0bysYFmZnZbFy9GWAjXRBvu9uFauGak
	 mJN8vr5r+/U2a3BFfJ4va2Ey821cvNUTnJbSjtcf7TO/UOLBhfT7N686g+8h82BHeMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938300;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=M9pi5Jp4Z6iNv0X/NO2NK+mURDAiaES50GqC2TeX+FM=;
	b=bRIzvNc/8t0m+gQrnD/bE824wu9k7j7sMG0dFTQHdozqWQR6baSL2d1W0pj8tuQgvI2+
	 DEVcOup9d4ApfbEbDv2JsOZg9EGDnVYzUsZJVvQhFWrp+nYymGGNVpvk8iCfevwo/FdL9
	 Az4wqR4eta6m5jg708RJVQioKtQ/77kcR60oqCmwEdPhQ41YGG0XXUYPOC/kNRrTcoEFs
	 bt6Ob6FRExjmlOuiURPlsUOkxjtjTWsP1e9adBDgWmKVo040AVqL1ULn65bRjyUdrhND+
	 ogUirkrCPwbE2R8RATqg+yBpjPp2u8Pfxc+9hcLut3PA4Tbm/K8I4WaQW9hdITvQ8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csIscd4J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BAC606A31A;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csIscd4J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796938299;
	b=0LjzV727ClCFa1k3JMPi4Nw79UxDKGLWOYWPdxIaDnfXfTg/OSZPEEO+XONy9vOXMxG5
	 z9YENVvpMmMt7WLob/9+CN9ahkDCEXZ5OMsjwVkisipM5Em6m6mTT60U2fdAl0maJwzMc
	 K54ToGeSm733ClfhT/82VCSvnzezEUAMHnA3TAcN7sza+HoqcdtK+5bUwoNO03KpfQ4Sc
	 F1aHsOpSS2xIL+f9vx029pYY2zcEm4wwQsRpdSfF2rJwjA+xfNPK9s2BU1qi8SjvD9mIC
	 3IAJThvVxIdH04uvXvl/JD/3KOAn+kY/LVQl4NVwEiwj/zm3roS2HbHXSYoUKsZSw+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938299;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=M9pi5Jp4Z6iNv0X/NO2NK+mURDAiaES50GqC2TeX+FM=;
	b=AYCh0budUO3Ab+r4XBvcChLsyGhswFBsjntwzvQXWl6voj4TVIiU4XewqcBk2xMuZPy+
	 Q/CTXz/KR4WG9vHAmrv4ZVoZUwxE2PyoQUts9rjVK0ZsBV4nTLztu3gMeyu7hDzmrBG/+
	 PBt3SdTXXEebNj7OUs8VVWQycefvfEPX741idUY/YoGikz68EsvPu0xH4i5h2tcldMnqP
	 2DMSFcsGMERGCCnul0cBjQ52iJ9ydXdPrZGYyWkqJJzQLJPLAFugxbqL4wY/NcRihu0BG
	 hU81thpRy9S0sqnHKUHnolivkIwvBQru4NTZ2vlSCntwqmHTVuhKapfcvZDzx+RUWQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02B831F00A04;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938299;
	bh=M9pi5Jp4Z6iNv0X/NO2NK+mURDAiaES50GqC2TeX+FM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=csIscd4JNRG8W9HDA4mnNyhkYyU83xr+RvTLv3+cf0zIMUdXB/gyIvhKEiSsQo19p
	 IZUT8QAHKfg1wIgzdm4/+2+DRdocsKER+0zfHFEkHZzXmdRlLbbqHVbOXrtOhQJlSi
	 BOE0eSkuUYwoUuQ5edoatw6ELz2Llaw7rRoVXnP2W3q8n5TP2a5GWxeT1rA/IPkvy3
	 d7tR64BTrkPjRxczaHZqhA5qsdxSAukmSYav1lyUpEP7Mj/mnaMsW2e50Qzsw38TfG
	 Rripa6nMTpH1jz/QHY7Fc6n99wM3rW5vnMcv/CvWwoDBocl9LXljK42RrlyhmRBIKE
	 vYAL+BF2a347A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 401D252324;
	Thu, 10 Dec 2026 21:31:38 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH wireless-next 0/2] wifi: mt76: usb: add log lines for three
 silent failures
Date: Thu, 10 Dec 2026 16:31:37 -0500
Message-Id: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBAAf6Xs2YVsWoL6K+Ihj42uSCzZqoXSf
 zetx2GYWUC5CiucuwUqf0TlVRrQoYN49+XGKKkxWGMdWTIYBkyiI7qTD476I7J3fR5SoGgytGy
 snGXelxf4SuUnq2LheYLrX+s7PDhO2xbW9Qd9XUsygwAAAA==
X-Change-ID: 20261210-b4-disp-69ab6138-ea63f4db1c0f
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796938297; l=3561;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=hyIdygb5P8M6VM+XDvDjWmghNZgrYJ1XJFNl2b4cxbM=;
 b=wfNlsFf+XYo6RHV3RplFGAin8YpkPTQb1eW0bK4NsnVvfPbyUMfa68uQZtq80mkiugv+EZADl
 h34Li+fiDt6DMlerxApF+xWzu2gCZ+14O1uA+C4S3IamnphNHdO2gfi
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

Three failures on the USB side of mt76 leave no line in the log that
says what happened. 1/2 adds a line for two of them and 2/2 for the
third. There is no functional change.

1/2: when the rx resume or the DMA init fails in the USB chip reset of
mt7921u and mt7925u, no line names the step. The reset work prints
"chip reset failed", but only if all ten attempts fail.

2/2: when -EPROTO on a control request marks the device removed, the
mt76 USB core prints nothing. Outside the chip reset, this can happen
while the device is still attached, and then nothing in the log says
why the driver loses register access to it (second item below).

Tested on a model, not on hardware. The model is a user-space MT7921U
on raw_gadget and dummy_hcd. The tests ran in a VM with KASAN, on
wireless-next 59b2054f5e1d. Both raw_gadget and dummy_hcd carry test
changes. With the raw_gadget change, a request that the model ignores
times out on every try. With the dummy_hcd change, module parameters
fail one usb_submit_urb() (-ENOMEM) or one control request (-EPROTO).

I ran 31 tests with the series, each once, in one fresh boot: 30 probe,
chip reset and unplug tests, plus the idle interface test in 2/2's
notes. KASAN reported nothing. The only warning was the kthread_park()
one, in the first item below. The notes in each patch list its tests.
"Before" means wireless-next without the series. The model and the test
scripts are available on request.

This series does not depend on the mt792x USB teardown series [1]. I
also ran the 30 tests with this series on top of [1]. The same new
lines printed, the same number of times.

mt7925u gets the same two lines in 1/2. It was built, not run: the
model is an MT7921U.

The tests show two issues that this series does not fix:
- When the rx resume in the chip reset fails, mt76u_resume_rx() returns
  with the rx worker still parked. The next mt76u_stop_rx() parks it
  again, and kthread_park() warns (once per boot). Before and after,
  the warning shows up in the test that fails one usb_submit_urb() in
  the rx resume. YuanZhe Liu posted a fix for this [2]; it is not in
  wireless-next 59b2054f5e1d.
- Since commit f1b1e133a770 ("wifi: mt76: mt76u_vendor_request: Do not
  print error messages when -EPROTO"), -EPROTO on a control request
  marks the device removed. -EPROTO can also hit a request outside the
  chip reset, while the device stays attached. Then no later control
  request is sent (on mt7921u, MCU commands still go out), and no chip
  reset is queued. The idle interface test shows this with and without
  the series: in the 175 s after the error, no control request went
  out, and a chip reset asked for through debugfs did not run.

[1] https://lore.kernel.org/linux-wireless/20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me/
[2] https://lore.kernel.org/linux-wireless/20261031165103.2594-1-25031212351@stu.xidian.edu.cn/

---
Bryam Vargas (2):
      wifi: mt76: mt792x: log rx resume and DMA init failures in USB chip reset
      wifi: mt76: usb: print one line when -EPROTO marks the device removed

 drivers/net/wireless/mediatek/mt76/mt7921/usb.c | 10 ++++++++--
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c | 10 ++++++++--
 drivers/net/wireless/mediatek/mt76/usb.c        | 12 +++++++++---
 3 files changed, 25 insertions(+), 7 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261210-b4-disp-69ab6138-ea63f4db1c0f

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


