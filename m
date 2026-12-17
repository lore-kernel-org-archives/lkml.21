Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548845;
	b=eJA6ygEj70QsgfFJcX+b+f7G9OcG2hc4SQtMQNYZ4oKAI5nlLQh1PEAZYq4BUm90WhEE
	 cDEC0oJ2FdSPj2YhCma1zZZNRkDZq35SoZ9bh0PpJInFAMumwNolOlmKL1Zyq6HCtneB9
	 zmP/mhsXzavdxHiyIlIvNNzIoV+PtzXKfOW6gEiRyvbY1Yv4BtTYYk31NVGJ/ekUeXThU
	 ihj3OTpyDrBGIAdYtz6INInwb+USVc/ka+vc2wY0YVjzmJ2nmO16SE3GZOw3P3xUoNPZ2
	 mi9DNdFxgWxzw5sSVjceo/lRgrGXqIgxuu/B7UT9nJF7jbcnXSUaXQGy1/UzAfKBTfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJCZZz65w1nGXMlJsLFy83o2A4E/DoWQRr2p23Gasas=;
	b=Rr2dY3+mk/beUz8ooqD4bLXT852ci1DowUPP9CBzY7s3knlbV4gqk5/J1MozvL8UJLEx
	 YxfDDLnhESyy7RaUCWuEory7O88uG14Ax2v+Fp9GA3fuHYDOF5uL5O2U3RsmE6kziXoao
	 JvUgIsz83mDx/i5YZn52qdcukbFdarhDIA4EAl7F+CCmyaR0Q10kuKC3XuEzPRYJP45w+
	 6LYVSBXTrdNSS2iIi+mKOgjIYvpqgqnXqEQMyAaT8PwfvXaWg0vX3Czl0c5Igsn+sx86H
	 iNiLwdlfkqx8oCoCcPnIc0xKHBIeJYekxUfwzsDxLPblKIKdV0bvozHVrmqYR0FBDJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbYtrao6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED9B606A31D;
	Thu, 17 Dec 2026 23:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbYtrao6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797548845;
	b=T6fupeh5EcHYSWDiCM3eyWuhR5zI0GDqC3YkFML1Tn1ZOZC3ncEF5LXd1VMYbVUj4/4p
	 ou3NW+V9HO9iTibI4wKssa+11hOje0VYgHO7rBKuCYQqdd/w8id0AhoMtWFqWXKxA/AaT
	 wIk8vabMxU20GpdYbu+CE4XofQRbEJhve+xkrKDBFVy5uULhrPoPGithGkTK7K9dLrVCt
	 iDN2UW3Fp+8j/Uq1IbTnnbhWOg+v6jIezGoG11CsGZBONcIAk7/ZUyRvIn4tM7G+fll0H
	 M4UA1pOWU0zk1EVD9jo8YWM4CE1cTr0szVWE6cONLVP8pIaDiCUcN034Xg2LlXcnyCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797548845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJCZZz65w1nGXMlJsLFy83o2A4E/DoWQRr2p23Gasas=;
	b=D7M8KcUoj9jVafBKiI+0a0j251YW+ukMMs6ZgzyGBhK55GwQNxl4bbH70yhKR0CK/PPR
	 ItPXz1mF933GgXcKn2eyFzujxw9N1oyFwg4JWqbLwVVz+L5M2LAVkvqNnb+I96xqImmmB
	 IMdqLtkod6+Is6NSdfPxp8VTlBjL/TcUNGOjWqE+x1PT1udJyeO3tz5HCsd18PdqlpilN
	 NUf0qmRmdTMYdd2o3tAXfoTRGADFa4tQo6H1OTbeHUr7xA6/ZQBHmD/opLtjlLt/PAhRp
	 hON4WXcTZalEXZqk1HmYXvlmkp8g9IyUEloCXMe3G4TOh4HQPZA6F+Pm3lBpoTrdg4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 589ED1F000D9;
	Thu, 17 Dec 2026 23:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548844;
	bh=lJCZZz65w1nGXMlJsLFy83o2A4E/DoWQRr2p23Gasas=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nbYtrao6eHUTcUvDvgHAazvMXvmruvVdQwLjcMKlSsZvpkY9QatlDncysu3EokRV/
	 FML0cD6ory4u4UjSgc678oddqNsKSrug53n/K/03LCsgK5kG0D/QdDunXkWQRbR+B6
	 R6cFd2/hBwyFxbcDkYSBxM8ZbZ2S8NDFAErNYpqTxnAar6XCFGRwvVp78pMhdJ8cmZ
	 IsbqGWyIR+1+vx/pqIgZjY/b/r0wfV5avN4Z9qLzKuAKATkUodZ+cBmmCLDMNoadtV
	 x/gBjCJIMexo9JkBZPBZPeXil9+4RrgDOh2FacWzZIGOaA2Hw55CoJcA0X7X1XbOQy
	 pnXarMZGKf1rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1F18412EB;
	Thu, 17 Dec 2026 23:07:23 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 17 Dec 2026 18:07:21 -0500
Subject: [PATCH mt76] wifi: mt76: mt7925: fail the hardware init when it
 stops on a hung bus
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
Message-Id: <20261217-b4-disp-38642e5c-v1-1-b15c52eff956@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvICNtS3+ytjDjHHLYCqNGwPx3
 9fNxzu428Akqxh01QZZ3mo6TwXcqQK+X6eboA6FgWoKjlzE3uOgtmCTgidpGUOkuuE0+sQeSrZ
 kGfXzX57hucYAl8Paq38Ir78b7PsXgwuvO3oAAAA=
X-Change-ID: 20261217-b4-disp-38642e5c-67203c8f48c4
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797548840; l=3826;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=d7SSKH0Lx31rUawnCPn1PldLobL13lvgstmqbHQzBSw=;
 b=NX4geiTrblRAMxZnieiqkd4CVFRb6zpnvpo9e/n+HbQ1aBg0BjvWtFArYl6MqX/L2+65Dljje
 JVjreXxiG+qAFIIXPtCiuz6B1gTtc+mCZ/24LVnTkCJ8EuUAWMm4Kv8
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

Since commit 7e87dc3b2157 ("wifi: mt76: mt7925: stop init retries on
hung bus"), mt7925_init_hardware() leaves its retry loop as soon as the
bus is marked hung. The error is in ret, but the loop counter is below
the retry count, so the function returns 0. mt7925_init_work() goes on
with a device that it cannot reach. If the NIC capabilities have not
been read yet, no band is set up and ieee80211_register_hw() fails with
a WARNING from wiphy_register().

Return the error whenever the loop ends with one. Only the USB code
marks the bus hung for mt7925, so mt7925e behaves as before.

Fixes: 7e87dc3b2157 ("wifi: mt76: mt7925: stop init retries on hung bus")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Found by reading, then run on a software model of the MT7925U
(raw_gadget on dummy_hcd) with KASAN and lockdep. The mt76 modules
were built from the mt76 tree at 5b05cc15b1f4, with and without the
patch, for a 7.4-rc5 kernel (wireless-next at cf8d283d5db6). The model
stops answering register requests at a chosen point in the init, and
answers again after a USB reset:

  before:  "marking bus hung", no "hardware init failed". The init
           work goes on: "registering led", the WARNING in
           wiphy_register() (net/wireless/core.c:1158; no band was
           set up) and "register device failed". The queued USB reset
           then runs, and the probe after it registers the device
  after:   "marking bus hung", "hardware init failed", and nothing
           more from the init work. The USB reset runs once, and the
           probe after it registers the device. No WARNING, KASAN or
           lockdep report

Same result at both hang points: the first register read after the
firmware start, and the NIC capability query. At the second one the
model does not answer the query, and a register read in
mt792x_init_reset() marks the bus hung. With no hang, the device comes
up and scans with and without the patch.

In this tree the bus is marked hung when a vendor request fails all
its tries. A timeout is the case I ran.

Not covered: a hang that starts inside mt7925_mac_init(), the last
step on MT7925. It only reads and writes registers, and a hung bus
turns those into no-ops. It returns 0, so mt7925_init_hardware()
returns 0 too, and the device is registered until the USB reset
unbinds it. I ran that on the mt76 tree at b46b0a6506b6, without the
patch: the reset came 0.25 s after the hang, with no WARNING. By
reading, MT7927 has the same gap one step later: the error from
mt7925_mcu_set_dbdc() is ignored. A bus_hung check after the loop
would make that gap smaller but not close it: the bus can hang
right after the check.

mt7921_init_hardware() has no such exit from its loop and does not
have this fault.

Not tested: real MT7925 hardware. For mt7925e the patch changes
nothing. No code sets bus_hung there. Without bus_hung the loop ends
with an error only when the retries run out, which is the old check.
---
 drivers/net/wireless/mediatek/mt76/mt7925/init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index d4edee36a727..88d3eecd89a1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -154,7 +154,7 @@ static int mt7925_init_hardware(struct mt792x_dev *dev)
 		mt792x_init_reset(dev);
 	}
 
-	if (i == MT792x_MCU_INIT_RETRY_COUNT) {
+	if (ret) {
 		dev_err(dev->mt76.dev, "hardware init failed\n");
 		return ret;
 	}

---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261217-b4-disp-38642e5c-67203c8f48c4

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


