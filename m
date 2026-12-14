Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267475;
	b=yuXhiagoaruRFkEvl4huvxGAZ/qT3kF6FmdZ6O11Dy5jMrIFxS2gVemYNEerAVYd+JMw
	 KB6T7zoNKAtbjSyMZKjW8/iHUBWoVitU5LGWS6O94oyceyHq91DtoLw5A2Lv9IMOlnMhC
	 S130jglQ2dKgIXzQsLatWtyWbfCppNx2p/ak5LUfrjO+bMTliDKHN+wOMIhOMIiNm2Os0
	 F4fQHXgc06DCFqOuMSPYMRjiXI2KayFUHjVfEPniNKWgId75Lvt8485XFq8U1gQzpwcNg
	 g1iFmEBu41LoKlHImfyJgPP93YDq2EEvTEBfIctX591vVbwLUuvQVPqZWiXwcapYPcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rerzuNxwvjGUDYsaEpHbjOHj/ErL7Lk1aSPXM/t1jBI=;
	b=mZk6oYaQ041J1Zn08K7oMhMjoFOoTwnjYd4RvwtzJqtYUGsYKhRDOUu0FwfiKtwkY6fw
	 iL6tdTwbzxAirROMPSkmyYNKIqt31FGTVYv4k65afOmaNiDwQAzgOBcwQVCRBNZrybG5o
	 JZWTNPYajI01JUZmPHV9E6vLVOK9s/lJVAx623X052KqiJxofpn8KuwHktM57zsIEtLUZ
	 tAhRChRUyHRTkrES+znBWJ3Dn7oWPJhSQkdC+yo6crtPywJwnQW/d4u/jPqfU4Ulb/9em
	 PGzZN4sEIE8VzyWBhejCOUmFUqQwdI7IIaGKzg/dDhoyA1luWaLc6Eou2vAwIDTrtJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXHvbew3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB815606A334;
	Mon, 14 Dec 2026 16:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXHvbew3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267474;
	b=L8QpB/viE2heDrJsaw5jgsZqWYrS/CN6Y02CRCFS52GgIbwgE2p7jmWL98xiXQTwVdQx
	 szC/ODoCIkAXoSci/KGPf75Wla9dpFEzW3FeBIIY2nZMZdr9bv++mw8PIV+gZr1G1NQcG
	 M7j9XNGr+egIF16o9aCzAM7Joht6KMaJMAeIZvIOBokCEA1mxtG1h6ImEWvRblDg06Cze
	 DoEHV7jgMSqJyPgmHA+f0kmTx2tkP3+Q2qCfIAf3Alu3G5CR3XtM3NG9hlGVUUkJZY5H6
	 34t4QvWloj9PUfs5UZNjieRYGnNDk4Udj4OFPFZz/ZvHrJe9Pk7yG0YldWE23Ju9VGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rerzuNxwvjGUDYsaEpHbjOHj/ErL7Lk1aSPXM/t1jBI=;
	b=Vil6p+1CWPJMgxz9lyYUHqXjKvHZlhR+5zeCc5C2L63Tm/fWE6zINjP9t8R9j6pmBqA0
	 pbHFo4+UCyhoZR/MZM9PPEz/DiJoePUBGhOV84GHCg7NvIxpvBMN9snpMMDNwYEhK+s6o
	 Wwx2MGl1JsjGHVzgd49mZ34HBwO3MMkvKJxfVgG2ukqIGn3mFgYkfUwiJZNv6ntloEIn2
	 hWByGo/0WFzl9WYgCwF82wM2mwFpjp230u7eNHP4Xt/yumNMrj+5FGq4EKE5Kf3SyrseF
	 jWkYcrXOVUhm6ppYmvQ4zaj25HZeVAu/hthYoAl9ItHRfpXntNk8FmlgQwHiMdTqfNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F9861F01568;
	Mon, 14 Dec 2026 16:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267474;
	bh=rerzuNxwvjGUDYsaEpHbjOHj/ErL7Lk1aSPXM/t1jBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EXHvbew3Bts3KKbpeoXfqO/fZNpy5IWeCMFPL1X4khf3y+n12MA8g7vJNW6YxVXrr
	 i4SBZJb1h8NawJjYd78TkIjV0K4OcODgSpR44xyI31PX9gPDbORGkGlxZixNjS5K/6
	 V2QYQ7xW44cEfGLwJM9tVcc3Z1sJAL/qrjn2cf7AZ8/VyyEfCX2AVyWEZcUD0Jesqp
	 RaQuBrSMRB1RgMGOZ9qt1No6Siafc+0gN4M+C4KIkwNRyMKwDdDpP9TxjjjHxqNbMx
	 brj6m+EqrHgkbi14bL3aXGCQuJSb6wRgn5QjG2EFMWwFYP1/0O3Q7z4kfPy2CHZW7O
	 Tkv4DtSgMBbnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FF8053C79;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:55 -0500
Subject: [PATCH mt76 4/4] wifi: mt76: do not send MCU commands on a hung
 USB bus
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
Message-Id: <20261214-b4-disp-5716648d-v1-4-1a1f97cb997e@proton.me>
References: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
In-Reply-To: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=3407;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=CDEt5+iKCudRP7OEpLo4WATgW7iFCoyUO+c183zD1BU=;
 b=wO8oYq6wyMWvUAtB71LfSCs2TNPb7tJFsxskI+M6ZyndU7WsAcU/7lyjPAX939XsiJXsjtIG4
 qy0k0pz08uoDE8rXMHUhVRdGl5IBwIbh5zca4+91YL80+lLSsalrVzm
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

When a control request keeps failing, mt792x USB marks the bus hung,
turns register access into no-ops and queues a USB device reset.
mt76_mcu_skb_send_and_get_msg() fails a command at once on a hung bus
for mmio, and for SDIO during a reset, but not for USB. On USB, each
command is still sent and can wait 3 s for its answer, and the init
work goes through all its tries. The reset starts by unbinding the
driver, so it waits for all of that.

Fail the command with -EIO on a hung USB bus too.

Fixes: e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after bus hang")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. "Before" is mt76 0519add28b3a with
3/4, "after" has this patch too. Times are from "queueing device
reset" to the port reset.

  at probe: the first register read fails all 10 tries, and the model
  answers after that:
      before:  19 s. The init work makes its 10 tries: in each the
               model reads 9 MCU commands and answers them, and the
               try ends with "Timeout for initializing firmware"
      after:   0.5 s, and the model reads no command
  with the interface up: the model stops answering vendor requests and
  MCU commands until a bus reset:
      before:  6.2 s, with two "Message ... timeout" lines
      after:   0.2 s, with none

In both cases, the port is then reset and the driver probes again,
before and after. A test build where the new check also needs
MT76_REMOVED gives the "before" result (20.4 and 6.2 s). Without 3/4,
the numbers are close to these (19.3 and 6.3 s before, 0.5 and 0.2 s
after).

On a hung bus, a command now fails before it can time out, so it no
longer queues the chip reset. Nothing is lost (by reading, not run):
that reset does no I/O on a hung bus; it returns at its first check of
bus_hung.

Why this goes after 3/4: in 3/4's system sleep cases, with this patch
and without 3/4:

  the resume callback no longer waits 3 s for the HIF resume command,
  so the reset work gets the device lock and unbinds the driver while
  the system is still resuming (10 of 10 runs). In 6 of the 10, the
  unbind came first, and the PM core then waited for it and found the
  wiphy device gone; in 4, the PM core's thread came first. None of
  the 10 deadlocked, but this is the race that 3/4 closes

  after a failed suspend callback, an MCU command fails at once with
  -EIO, and no port reset comes in the 67 s after the resume, the same
  as without this patch

With 3/4, both cases end with the port reset after the sleep and a new
interface.
---
 drivers/net/wireless/mediatek/mt76/mcu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mcu.c b/drivers/net/wireless/mediatek/mt76/mcu.c
index 4dc287e4e56a..51d6593c308c 100644
--- a/drivers/net/wireless/mediatek/mt76/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mcu.c
@@ -88,7 +88,8 @@ int mt76_mcu_skb_send_and_get_msg(struct mt76_dev *dev, struct sk_buff *skb,
 
 	mutex_lock(&dev->mcu.mutex);
 
-	if ((mt76_is_mmio(dev) && atomic_read(&dev->bus_hung)) ||
+	if (((mt76_is_mmio(dev) || mt76_is_usb(dev)) &&
+	     atomic_read(&dev->bus_hung)) ||
 	    (mt76_is_sdio(dev) && test_bit(MT76_RESET, &dev->phy.state) &&
 	    atomic_read(&dev->bus_hung))) {
 		orig_skb = skb;

-- 
2.56.1


