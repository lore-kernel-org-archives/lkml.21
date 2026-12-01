Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134656;
	b=As8Bln5QG9MRx1i8tAkFB600tz+WebmSJArhlrDdhcgHrVMJgAnQ6epxdS0xvg5kCwG9
	 W3v7O/6CSY8PxB7e7yEtv4HNrbyCh8Fe1WzojGLwOVwZ7rt7rTV+wer5olo6Nlnr3Y6je
	 hjIFnBqExdrRQg/99jdvHpxIq2NgjD3ggRcgKV0VLHCa8skpfIW4le1SV211jk9RtPZun
	 7josAnh/ZssisIsCNGWG2kpTrRsfpJ6qUa+wvZJHMxmnsvM4Be/gdXEa628RWQ8WIlbDB
	 w2PUcF4jK6EpjLKnBQox5HQ9IyKb9hVm3Vbq7WntFx8nN5AFEq1uAHxVhFYiPEls0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134656;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e8Kg895bApFiFQmA41XtAGlc5OiyJThd0k/CKp8C9X4=;
	b=Foeua6DnB8MmJY/QLkfxbjKeBbQgeDzXt4da1NzQ/s8iWR4y7zammLjEik55ZqIttbEZ
	 R7hkbRcvszagRmQUC3BFmGq5lcQMgCU9t4eN/wbr5RI0MZ8c/JXDSg2wQ26+iqWmHQvFA
	 qZkz1vY+LOBOWDeq8fRjTlAH6cfYrWwv0gmNx59WIZdMbbLzwmuKkoJOoAFmDhzjk8uJj
	 RtmtnCx5rmkodLzIRf61un2Mu0v78YpsLZIan1iSdx0qIYOPn2QJwW3DFW/y3JN2cIJP0
	 BZzIoaHqsh/S4m6w+P7Dieau1lYbOTK/9ZZ+JIFCGJte6W1SYIRUg7wslfkqY4ErVLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=matheusmbar.com;
	spf=pass smtp.mailfrom=matheusmbar.com;
	dkim=pass header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b="C/vCyOPV";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HHBRidgc;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4139606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4139606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=C/vCyOPV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HHBRidgc
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 521F21D005A4
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:17:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 09:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1796134654; x=
	1796221054; bh=e8Kg895bApFiFQmA41XtAGlc5OiyJThd0k/CKp8C9X4=; b=C
	/vCyOPVOlJie2lat+5U1+wHbEGqtCaipw8aQzT310Vsxok03lrCgNB99+fY40K65
	FI2IUmhEMq438fYneRX3k3ZJvl+pC+Wpk5P5f9QFO6uFS8NmTTNzSi+zpza9aMdo
	clVtMKx4KlMuqxXB5N8lsIITq2+FPlspR2fwsAtoj+XDhDP7atjYMC5+aDp1Uma/
	00qHeBf5HgAIDIwJg464SKRD1ZCTvd5TU4DPAH42rQJuSmZ0yZ2iE4wx3FRJrZ4f
	Q9Cr15uVOybm3opWYX4QUmAxDNqOl0wZXVksHMMVQNnGPEU5tAEry66fcoOxiF48
	j2M8OgkVS3lSzshhYpZZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796134654; x=1796221054; bh=e8Kg895bApFiFQmA41XtAGlc5Oiy
	JThd0k/CKp8C9X4=; b=HHBRidgcRP7OyW70NeCEmRG/13i4wKH3AB0tZagw4G8T
	81iHnt4mf47f6BZcw3r5+Ie4mz+RXp9RHW6C5ZBHzs/vbghxmrGUsDweZMD6puTu
	qcD5DDCKXXUVMlTs7zCuyE+rdUtvp6yPenBcvSgC7Oup9E1gNTSbuHNzXHiK13b/
	sUxLCjCu9BsTRMHcf3RVhqOKfBNtDrHn0X9wODXkSRIBJiIPi1Qbiev0kfF09Bpk
	zPFFs/JDNcZhVyzGvzsglmwMRxqX3jg83wmH77hSSd1xC0P4cmYEp3oR+ghb+Haf
	LQNRsRrCTPHo6yYWNmHlAmnNuJS+nIOjOFDBUJlnvA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796134654; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BENrD4Y0WiOmF/syXMD9uMMn4nbLvQxIR3HbzF03VMw9zvo
	miY1s8xAmhMx7Atl/XmzBX9qqcl5TwCwKUAPg/W/+Bq6INGLYSUwv+X6qfxgGE1w
	sywYoHHpQxl/DslgQtWx2ILsFhzUhXbU1uxXlR9K+ofjZnPoy5zsyocYzIAFVJ6X
	Z/XNgo+MHk4cA0xQNQUaFHgn5t7IHWYgeq290FYQAkanLUiQdEeoJwNC3VZX0kn4
	kk/HFpo2IQDIC1cqubBj6HtDwD/xZuhD5KrUe7jvxNQHcKdaOpoFVP6+9uuPC8BJ
	FGMOBM29ZsFJiMMi0DmZCWdBeX1M3lXizGHIz7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:TKk5aXwH7dKzWC13scQ3ybs+eY9LA+tDXyWYqvrjSg8=:V7S2DwmXNy2WXQucnvyS9CIjLv/lNTAJJ/NnQEapqJg=;
X-ME-Sender: <xms:_dYOa6JKw88YTiZNBdnmpPIqmlWlqQ41UBXcTDW-Fa-pDWU2IaqhjA>
    <xme:_dYOa-JQRBWjgBvMsQF--lVAFZRLA26XFqE6hyts8g6PqQTgDdeph0qInRa14pbuP
    BVkZxNHPicOzwZO9EMGnsnuBlu2_BHLevPocQOU54bHEbZUh8EkyBDtFQ>
X-ME-Received: <xmr:_dYOa87M3H2-Wyb2kiXMWWX5cSzPaKPAsxEXkSUmCYOoISVQpr6C6u2gj-_-Fj6RnFAsWXEuzmYT3q-PAUyGM0QwL3vFOFY->
X-ME-Proxy-Cause: dmFkZTF2EFDSGHLgaOncFG/5aZSLCLcFO+218F9pSf+QxWqnj3RmIhXfyJSxjnAzfhcK1C
    gzofQ2bi7E6k1zLTYWuszy15TtObJSBBkxA3wh/sKzwYq/ouSjSjzSSAy3c5WqoElRs4lh
    SqeHHR/qO9tCxgDgLRFtNgTpnMkhfAoLM5nozgBBpKG5ilbLtl5X/gQxpAZ66RUWnqU9Lk
    8ox6dNvuKdPmzSI0sopuzGIkVwxk5FPgjWthIE2i98lO02N97Jn8d6i+GqtJ9qBxgbTTtj
    MZNfpg+M/uE35ZdPcmoIKho6A7h6HoaiBSxU00tJVSCy0sSL5GHpwjDTXI2QU4tV8pOYVO
    s3j5kF+zqNBkpcAyLzKv/TD0rTIMDz3kA8qjFvu8LumamhS3Um/DNU+U3BS/6cA8+XvWOq
    fBHGLy7G/9Rgbzx1BbVk4G+kpRTcMwAQN1C/6YIxusWvBDfj7FCmDTpekb67F+yh/+kHDs
    Za3a3q+MJC8A54mw9Nk6oaAHdGx7oSlOIkcNgjbNIy37XbfDd9yXh+FDO3GycTnPZLQPmg
    v3aR6MXwhu7W34HAZwGsqAgOktSjekMMqc+kDaLt9NUrHCDkEoelb8IBvOwFVrMKsK8eR4
    RHJmvsCS02JYLBhOP373/XTu/6naOnVoII5dYnu9c/NnvRdTOfoXcjucB29g
X-ME-Proxy: <xmx:_dYOawcooJskoOHddAmefvh2nlMm_dvHR01n1GiwsuwfkwUBVDjFTA>
    <xmx:_dYOa_EpuaYZC8IB4uCQPYGTBaohIyFdsQkhZP1caFmlJ16tStwA-A>
    <xmx:_dYOaxQXPg4QoG4QtcVgbvaGQJBbx7sXpNpkxWRCHebh1L82iyIWcw>
    <xmx:_dYOa1b7G_mNOQQyh9Ifa-JE3BLP3qLnuYTbIevv5jvhsL2x90hFiA>
    <xmx:_tYOa7YSVmyH2IMqiBsaUGzz6K4q6TTR8LtCVDds15siSUtxEpHREb1g>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 09:17:31 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Tue, 01 Dec 2026 11:17:19 -0300
Subject: [PATCH] ASoC: nau8822: reprogram PLL after it has been disabled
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
Message-Id: <20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQ5AMBBA4avIrE3S1k9wFbFoGUwiRatCxN01l
 t/ivQc8OSYPTfKAo5M9rzZCpgn0s7YTIQ/RoIQqpcwEWh2qSin0tAeyB+sFt0XfWBe5qXNhqBQ
 GYr05Gvn6z233vh8aXNPbaQAAAA==
X-Change-ID: 20261130-nau8822-sequential-play-954b940be60b
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796134651; l=1775;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=561Oef++MDdGkl+oMAVM3Muz0BLYAsvcXLmLr7r/2Zw=;
 b=qgp2nL1/dgkeLUv3QGO4p99KwQrlugGy2NkpEgMWsvY1vBPpH8FD0pttZ2xH06cEJRnHeMilT
 Mp+XV9W1aXvD4cnHTpDz+sixy9SixEH6UphK6JFcnnRoWmeHsRaKcL6
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=

From: Matheus Barbosa <matheus.barbosa@toradex.com>

A playback started within the DAPM power-down delay fails with
"aplay: pcm_write:2191: write error: Input/output error" when the codec
is clock provider and its clock comes from the PLL.

Setting the sysclk to 0 on stream shutdown disables the PLL but keeps
the cached PLL frequencies, so on the next stream nau8822_set_pll()
returns early and never enables the PLL again. Within the delay, DAPM
still considers the "PLL" supply widget powered and does not set PLL_EN
either.

A playback started after the delay (5 seconds by default) works because
DAPM has powered down the "PLL" supply widget, and powering it up again
for the next stream sets PLL_EN. The PLL registers still hold valid
values, so the early return is harmless in that case.

Clear the cached frequencies when disabling the PLL.

Fixes: 3ae190edc5f6 ("ASoC: nau8822: Don't reconfigure PLL to the same values")
Cc: stable@vger.kernel.org
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
 sound/soc/codecs/nau8822.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
index 17b8ee0ab22c..9814d3b88724 100644
--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -727,6 +727,8 @@ static int nau8822_set_pll(struct snd_soc_dai *dai, int pll_id, int source,
 		dev_dbg(component->dev, "PLL disabled\n");
 		snd_soc_component_update_bits(component,
 			NAU8822_REG_POWER_MANAGEMENT_1, NAU8822_PLL_EN_MASK, NAU8822_PLL_OFF);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 

---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261130-nau8822-sequential-play-954b940be60b

Best regards,
-- 
Matheus Barbosa <matheus.barbosa@toradex.com>

