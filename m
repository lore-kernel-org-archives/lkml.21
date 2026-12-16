Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448089;
	b=zYhPVgAQKm8IqqUXBwp1nUdVlg4EtQsGdCwj0QTC1zQv0GvifQ4M6kCQTIWldtvcePTq
	 eldlhxSI6ApWi7BmgkRGCyfFKsO6h7eG6A303gYndVqY5sq9w0fWXz6wmxdJAOF7yAwyL
	 4G8xYwqM/6jFf0lamBSy3gut+1dhrDM5HRlrstJuLqk9pwdoCHvFmyXOJitFnPg5xC7Hp
	 qxIflF1A4+ie3qm+83lABEAcosmqbKVEZnwSNez3bG34f/mnVb81B+1/Rm0Cx/FHGyfIG
	 N6EujPpJpM1ItwYizqjMpu+WLLhvj7GLbF8I2QFtsCUTb0VDO/Rl/zk7aYBvcA4HScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
	b=S3eQEdE88D6zlhjutxomgQmmLRywuVx+Q0wK384ERUtbghgak3gjWMlOMcnL9tirTQRy
	 5ZUkuAIIvUIXVcs4GwcFaVFUiiRIl3HN88gwncVf1uYpkftlWg2REMksSVYl86MDRq9XY
	 yf/WaHIuJU2ACKq7tNjiSUAHcBXP96/5UdDIEwIA7TliOP2N2AUH2p/3epSqSerGY11aS
	 8mQiIGtFhdBmgyzZ6xfeGmmnDPcWVNaZ7hR9ElEkM2uJfIjOPbYFMsgJAmY/cpCK8yh6I
	 w7G7DeKMfjLeo6bhl/j7joXu3Z6CJZsdye0F0fYSwkXvgixfcc6L50ocu6sSbhkW3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44675606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44675606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjSa9SB2
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso88628a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448088; x=1798052888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=IjSa9SB20dq7KG47j6PKdCE1ude/EqmKGfipkhmVHyP93UhFFZ9+uII6dYdJCwc9YV
         JjanpIVr1p3xtPton16QJEjcG4ChEU2GqMTnWOwPrLy6r+FVUgkTYZIpnXkIDJ7oxY2Y
         S5TbdPGyqrw7f0GQpNiLSoBNB4MjbC+xQS5gLAq4NRH8keCtVs8vuqmD8nAvOk0ul5yc
         sNhDmLnJuONVhDgJ8WyTcULenjfc/uMUXPXrQMgeFiXWVCioNY5o0c8LMthSUZowBnK5
         YVkppWlF+wUfhCpv80WBWHxr9SRmo6kYxC3nKYHRR29jxUqac9fdWQV0hgMt8DyP7cTG
         f2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448088; x=1798052888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/qBQI2BUgRKTQYLky58hqLtwy7fDWFyGdTDAk4de/o=;
        b=Mdx+D+1VDPBght01eIoF9CcJOaRvbJ20nalAeiPVEoGvF2GbljhNRtYRlV+C9jBoZf
         shqS9IUoeN2dggvBGUglsRHtg12g9D+vnLU4ThC5tvB+MhqzgVPWY+7eJ/gPUeyQO4NC
         VCsEIicB+rOVv36h/IDVkR0ze1aVJKt9f4OQKcZeSrN/lpDVoIq1OF2kpiLun1SIrq7x
         W4W7tnL6ghxRrB3aInVcDokVTWdl0Mgw8iCQ2GP4JKq9WyrvNL0M9X3J/giJjC36d6iw
         DAtYOCG7849gRYLe+m9XH7pMRjoUFc5uMC2J/SBv8EBCSstwngoXExy7nfbQJaLFTZjG
         kfng==
X-Forwarded-Encrypted: i=1; AL+hErH19ynWxl2HqexD4Y7mHnA7LDj8R32d5BKz9k+r/NdtWtWbI8bDJ0+M+vYaeuRJvOxI9rAYrUKn48QCgcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsCozN4yjj4GaWwvLObdlpXO3rZYa4nLBvrCtgnAXLQErwJQ6+
	PDYAS0v8tEe8FZjhuOWQKaFvfoADrhK6aUjec0U0V2HDoF8EOWFXQXs=
X-Gm-Gg: AZFdTZeJ5lKYTJ8SzM10EbDb8p21JZAZe9mk+XfUhbsAKokINAhGs5Wf4cKiHq6TPJf
	/Atf3FyR+cw0XhLatATraXy11u8xKIOZKd7gB2NJnO7kl+SkEnNHclKkVMAUv8x7SM2SsVugtDJ
	ZxUW9PSaMeobJq7SD51Y8o7JcR9lEhxSz+e9Kvi/0k53wa947UwfogfWfwSEy/aTc74TPv1D+m+
	C9caOigmGT3xEK61grlNBDpaTamFxizZCoIBtg13+fjFQhekxE6hh1i5ux9SeJJvMWh7SVzcpiW
	ClT7WQiL8hUiuBRSTnSEQ7YYfoow4s+tc9k62NAcYlzZDyoOpfs4ghQBb29Qi4p43S7W49tHD83
	Nk1E0cc0vbExBaM6zOtIAf8cUjlyaRVpNeFt1janzE8xPHzEosBu9TSQrUpFtn41KRN1Q3yAatE
	4FWoKkIeuR4VyYkWmmyJB3iGw2EJbJp9pYf9TfpWLmWWjB3YguRGIpPmO9v142ZSyd76XfpdW1z
	GyBIgJxCmEfBoxwpRqNJWgV2jvrifdj/x8Hf0Q/THq21NRm7pnxnwPnlzeWB8Lz7zQz5gRvjxqb
	RctWrX9rebXeKe+Uex6gHz48RFOA2CyAFbIGZgQksYpIL7mZaQkcLDH94v5GTryvCzSUJPbOMRS
	FNJjGZQyga+QLsw==
X-Received: by 2002:a17:90b:4b0f:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b94c958bbamr2946611a91.41.1797448088458;
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm11948525a91.1.2026.12.16.11.08.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:08:08 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bttv: delete I2C adapter on control handler error in probe
Date: Thu, 17 Dec 2026 03:08:03 +0800
Message-ID: <rc-900-20261212-vc-444-858cf1e82718@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

bttv_probe() registers the I2C adapter embedded in struct bttv with
init_bttv_i2c(), but the two later exits taken when the control
handlers report an error go to fail2, which never calls
fini_bttv_i2c() and ends with kfree(btv). The adapter stays registered
on the I2C bus with its struct device in freed memory, so registering
any I2C driver, which walks the bus, or reading the adapter's sysfs
name uses freed memory. The RISC buffer allocated by
bttv_risc_init_main() is leaked on the same exits. Root takes this
path by loading bttv with an out-of-range control option such as
coring=4; an allocation failure while setting up the controls also
does.

Add a fail3 label for these exits that calls fini_bttv_i2c() while the
IRQ is still installed. These are also the only exits that reach
free_irq() after init_irqreg() has unmasked the chip's interrupts, so
an interrupt the card raises afterwards can leave a shared interrupt
line asserted with no handler. Mask and acknowledge the interrupts in
fail2 before free_irq(), as bttv_remove() does, but after
fini_bttv_i2c(), because transfers in hardware I2C mode wait for the
I2CDONE interrupt. Free the RISC buffer after free_irq(), so the
interrupt handler cannot touch it. On the earlier exit to fail2 the
mask is still clear and btcx_riscmem_free() ignores a buffer that was
never allocated. The RISC engine is never started and btv->timeout is
never armed before these exits.

Fixes: 01df530c2791 ("[media] bttv: convert to the control framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yaohan Li's patch [1] addresses bttv_remove(). This patch fixes
the error exits in bttv_probe() and can be applied independently.

[1] https://lore.kernel.org/r/20261203085257.2392387-1-shunsheng1218@gmail.com

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_BT848=m (object only, no new warnings).
Not runtime-tested.
Trigger: root loads bttv with an out-of-range control option (e.g. coring=4) on a machine with a Bt848/Bt878 card; an allocation failure during control setup takes the same exits.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/pci/bt8xx/bttv-driver.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434..9004e49f95ed 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -3397,7 +3397,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 		v4l2_ctrl_handler_setup(hdl);
 	if (hdl->error) {
 		result = hdl->error;
-		goto fail2;
+		goto fail3;
 	}
 	/* mute device */
 	audio_mute(btv, 1);
@@ -3408,7 +3408,7 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 				v4l2_ctrl_radio_filter, false);
 		if (btv->radio_ctrl_handler.error) {
 			result = btv->radio_ctrl_handler.error;
-			goto fail2;
+			goto fail3;
 		}
 		set_input(btv, btv->input, btv->tvnorm);
 		bttv_crop_reset(&btv->crop[0], btv->tvnorm);
@@ -3433,8 +3433,14 @@ static int bttv_probe(struct pci_dev *dev, const struct pci_device_id *pci_id)
 	bttv_num++;
 	return 0;
 
+fail3:
+	fini_bttv_i2c(btv);
+
 fail2:
+	btwrite(0, BT848_INT_MASK);
+	btwrite(~0x0, BT848_INT_STAT);
 	free_irq(btv->c.pci->irq,btv);
+	btcx_riscmem_free(btv->c.pci, &btv->main);
 
 fail1:
 	v4l2_ctrl_handler_free(&btv->ctrl_handler);

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
