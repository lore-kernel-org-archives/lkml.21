Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797169735;
	b=1noKbGn0WiY8LQZow4NmTMMLGSiF2vWf4trM8FL5ecJnbvNyzEMfMnR7fPdbpc2L2OLE
	 9EKI9npb9rBpQ/qD0v9Qs+BoYZ6BMWUB6F33NJlZqBh7ib/N6V4Dd3zQemVsHb6iYh6en
	 21cPfHnNIJlCcvsC0/kIeEk0VgYaA2rZuA3rKC87UzbTaLVl2YjvIO9WYyJr2oq9N+oeq
	 R6lC7GucQIFUhoaPjX6LydxYXGq6FWVd2JhE7CqzXuju1DdeL0jkAUGrgAuxR9vQxuZ44
	 Ssl/DRjMsNAE1P6/1cNv++bWIC73bHzZ22agModhfp32qA7zOX7DONlkI5Z/xnLBo9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=scJNhfYJs7lI9jpZDbuvlWbTppRLEoyNM5A5KfFz++Y=;
	b=jignomuYp6CKwdgDEhHozOY1FrTDsarHORoT27kad+GPkIDUMIINqB4fH7m7/k6BVgOr
	 yT6n0jABmAquaHRH7oHNeyrvoOhUp6jzQCWXnjIBTxvWvwz8dZ5pH1QE2IOb0adP1U7B5
	 X+U+1vsLhNqRYQAITuCI9ug7wZCA3zMbvIjwpBUSRj14yAvJulNHejF0qF6ChZ/QoYtF2
	 wZScRR8txisWahakeIea4VefRE+gvEgwGHRCtE6Fta0P3qbTotD0vAMHXwNfbSkOgTusu
	 9OFyxx4MksxN/qoprszo51UkXghypIufBrXpE0k1wlxlG9a2cbua5t/TUQI0vj/qQUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqXDRU7B;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD76B606A682;
	Sun, 13 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqXDRU7B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169735;
	b=Ys5LYU0qaj5CRWQrwk4n17UEjfn3qwJsovdI1LQyWoc5poO/w3wbEhRO0ytWh3v4Q5EZ
	 SaNf/MqegIOPZyRmV7U34G8Hj8CECz16zQJhRPFpPBASTP0NmpqfBJl9pcF86smHYifyb
	 vyzCSRmT80Lkox+n20mq40kXTGcUc/ysTbbnz+TVpox+9EijjCm0ceygGMK8uapzherGl
	 wDwPyu6iNaA7veEDqV3MJAFUFqPFL4lqKbKjMJhfH2KIF47JavYsxp4NgVKVBo3pJLkxn
	 BjGXzUPe9/AwqkqyBoZOG06VBR11QOlU+CktzD9kMe2NyYBsJVzDQzhx1WMUFDl602A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=scJNhfYJs7lI9jpZDbuvlWbTppRLEoyNM5A5KfFz++Y=;
	b=EHDzphaPlUQgP6rzMOdxzuh0fPbVuI1EIxCODEHq+fADigmLbgpTkIkkQfp7pSplr+Mu
	 EhENjWn0U29Uim4viycsCE+nX4jLb3w5UZQKnV9c4egbbCYuAaPfUaS8HZT/f+5NWVGxV
	 bE+HgwuFtGxe4HWdLTTT03GWbSb6LZRF3c4jlz804WGsSL5kK72QgCodkY26RT6BtT525
	 O6gWPzQCjRPsbut13gmE0eLHFO6h3SWiFoclUZd0xHgOZtws9JZ4fRKtkKP8qcML3Fkp5
	 rbyKBFiCDRU49a732CSU5ORRPltROb2at4cQgeOYPRCIkA/mqXnHo6tF8jvE/z+bDjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 523501F00936;
	Sun, 13 Dec 2026 13:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169735;
	bh=scJNhfYJs7lI9jpZDbuvlWbTppRLEoyNM5A5KfFz++Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SqXDRU7BYbzQ9o4J6lNKyic6SMtkmo4YfN+PdHKrTmMrutRewknSvFw9Feq13/Imw
	 ZUgCeeFjS4gt5wJflPE+oJKaymsX+ApxgPUOC5qCL6uwK2K0q4XZGaulB7bHoMHTLQ
	 R7WLLdzsghnkmn+kMUDJ2cPMLAyjDsO4qtsGk1DCoEz/ghWbRMuYLpexMYiFH2SbBU
	 5Ao+gKjSuTykt4jitlcUarUDabn/R+sXz4JZa63GEuseEXFOwdrPsZ2eoxdfuAHilo
	 fa6/JztMxiy3j1RMVZ/TUiGPpCjtucyRlhfP49mwbC04974+LIIX197i2DYyVbJTfW
	 6vnjCNjEsU1CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1B3F534E7;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:56 -0500
Subject: [PATCH wireless 5/6] wifi: mt76: usb: do not hand up more than
 what was received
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
Message-Id: <20261213-b4-disp-dc649372-v1-5-3dd14fffb92b@proton.me>
References: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
In-Reply-To: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=2065;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=NYcHF42VNuGsblFfJPnaD/PUQOkDnbOdN+t6Y79jXBg=;
 b=j2Z2bK1oo3SvwDpb50co26wRgODkDmzQPjaJUjmH+xx67/VsCUbZ2m6D9XAHQSW8fLK9NLO/P
 R9fzQZ5DoruBMlFEy8Vyqtb7fhmf780HxaqgpkgFgZBzH73QhqBEntx
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

For drivers with MT_DRV_RX_DMA_HDR, mt76u_get_rx_entry_len() returns the
length in the frame's header without checking it against the length of
the transfer. With scatter-gather the frame is built from the header's
length, so if a transfer is shorter than its header says, the frame is
handed up with whatever the RX buffers held before, which for a new
page of the pool is uninitialized memory.

Limit the length to what was received. Without scatter-gather the frame
was already limited that way.

Fixes: 94d4d07675fa ("mt76: mt76u: introduce MT_DRV_RX_DMA_HDR flag")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, with the model sending one event
whose header says more than the transfer holds.

With scatter-gather, header 6000 and transfer 600: before, a frame of
6000 bytes is handed up; after, 600 bytes. Without scatter-gather,
header 3000 and transfer 600: 600 bytes before and after. Transfers
that are padded past their header length are handed up the same before
and after.

I do not know of an adapter that sends such a transfer. In the MT7961
firmware I found no event path that mt7921 can trigger and that sends
less over USB than its header says. The data path is in hardware, so I
cannot tell whether it does. No real adapter was measured for this
patch.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 007e804c8292..95b7ce493f2a 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -477,7 +477,7 @@ mt76u_get_rx_entry_len(struct mt76_dev *dev, u8 *data,
 
 	dma_len = get_unaligned_le16(data);
 	if (dev->drv->drv_flags & MT_DRV_RX_DMA_HDR)
-		return dma_len;
+		return min_t(u32, dma_len, data_len);
 
 	min_len = MT_DMA_HDR_LEN + MT_RX_RXWI_LEN + MT_FCE_INFO_LEN;
 	if (data_len < min_len || !dma_len ||

-- 
2.56.1


