Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005895;
	b=V3qk0YgoqjjTALMDLyhi1nihkOPNErw3VXI97WALSxBDkdLejQhVkqCjXqFYbLbxwCtz
	 nIopxPSVBgeQyTBC5I9LRzgXEdMtTYrAuZgpM2dLKmOBxMvxoPngBQeMRcHUkCI2fAxpW
	 JAltmiqdhm//Jfe8hx7UW6/LUDvwKyWXQoZcReZ8aCxLP3IIYBj1Q7TdUIZjNCDKXIVYH
	 WKv7tNG3am2j/2SQMc1Fth9IKLE7rnv4bG3gHI+5aeUSOtYusudYv95IioXrTiMnyEWDj
	 Rg+rk9nBmeuYaHnPNYFkPPxtp9i0w72/pkqHW3wgRVvKUARXkdSRDjwmtid2vvANjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
	b=jbmUOroFOhNJieXLOrj15gpgMJXmr2MP2s+2SmvffhraCzgjIwSSaos89P4adbZEAAhx
	 jz0I5dnBsuWJonYOsuQFIHaf4VxPSBsQtmyskSCE8fIQSnAT3zfRpK5v/qDtx8fkd5qwA
	 Ld3OfiItQA9lKHYSMo0YVJlc7G/i16igTTSW7z5V6xJG2ppxaOTFHT6IwKk6YY2lljFGc
	 DK1ww/Az2O1qtkPIoZsW5iQOe/5+Im63M3tn2CH/5Fsb32PvlmtWPfidtEpQ4QefXT95y
	 RaoofSYPLWDLzUVoIENJoEAoNCpnkGnIzTJW4SULh3IHh/a55zCFAXTaqmxB7jxAt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJw2+mL+;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77024606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77024606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJw2+mL+
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-586294eefacso633426b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005893; x=1798610693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=LJw2+mL+a3VOfTEKRqSvWTICrKIwtYyO0VtXjc/LaclfSEZrpi71C84tsDixVkd4MA
         nskphXDnco9XUwqVyJYyW8kE3o5xOuiqcOIHB87Q+nf2lshMjGvQf7BX2S6L9nbbcfgK
         XWdRQIcCK9BFq8UmFV2NtqSsfLHS6ZJxK2MKCN1tJfbQ+h7I9QGoe4p7VkgC9iTyF/yq
         8Ni4ShvOrdyzQ3k27j5uqd2RpavRMemmCj7xk6Urgl4O96sIN7gjVZfkUVeaOz6NfQSH
         41KjbxCdPHtTgLsFqKvZ75fztVjj5YYt42bE/5O+wzQGbfPI0ULR4nvsfDYDc2PLjLf8
         J6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005893; x=1798610693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=u5Rep3AWqzNZ/c+0bCs0nD4eNpNSTws5WRHXMZWUXaspJYW9NCBYdVZ8UWU8cHX8nb
         7pMo7lySqrdwl4X0egACW3MehYhADuoNZHW/tt5ZcrtHn0sn4uF4exvrbY6v0ZTxIirn
         Y9kmafevGnXaaSeTUhYfUIP1PrlTPlqSiIOaqiMoSx+YcMiSGWjOz6sHr18VhD7GOoYU
         z6A+8KbcdrtmgKMWxXGyZHojf5SYymQtTX4agb/l/FqU1qKJAYLILPr4tAP0etQHf74h
         TXgV1n7uwHeyrmVwp2a619HjI88xnRd2SdQALIE6zt7Z5WhGRuAPdhTGOV8pFz2MTENP
         fcLQ==
X-Forwarded-Encrypted: i=1; AL+hErH6czmoOKbVN9Mdh38Sl0+mHip47VnOaGK6AH0PkSB5AQQTFB/uLeewHmctrRIOCKvSvTFwN2yQy+ChltA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZFfnRnYl8V4g3IUaDsfPewMaIzzGG1XmWM8GL/tPP0PpqKT9p
	3PxLnzUhkx57IIcCk2zsNEVygQDVGzx2R2VhYw4/D20GW3i/dPvpzee/
X-Gm-Gg: AZFdTZftlJCQWgCrsUr3u6Q3UAsJSugAvPeozUeHJvtAmAH7dWWmPz4q7ZW+4jf1r+f
	TQv1V6Y+OBn68ubqjXptpULfwpDnUa1yL43CfJnjtqVwOa5NtefxuZNDfpHmKkLSEQ85yPJEzVN
	JqmLyH0IFT+FuSKJe6lgzKRXkvPJKidheaaJ3st8a3XJj3N88oF2cNtggvTudZpuUvGSDQSv1Y3
	9sjOp/SRvGO6yCIPUU5vSI2VU3CRA1tXLC30EZ6aZlzQzjR+esWbdmphyiBrjf3vjoJNCUMxrKi
	EcOf+0N8kx+CdW2NQTnJqaZ3ZGNcEcGBIy+kKahmZAPYzWZHriZyC3d+9X5sNZjqKp9uJ90cTXE
	BASj2w430iVpt0z2w8RxILiw3ezz7yKL7LhrNwvE15XOc9ejsqtq8bjIf0xi/XBMN8eLpk9fYwe
	Pv+LNb8kSLOhJZRA3hsTQ7unEvBMdDKzGZtTEmDSg5IjZ9jgIWXm1qeeDM8OjPumQcgxxv7pgzR
	lCJq2EAvJ/eV8nnMpGDydZDHbMbbUzZ2ypzk28Cf7/af1xjhEm1plPfQdad1MQfVstzdzl4lE5C
	vyocL1EAO9B6yDMxwgIh80xC1wG0PlhFogZOwJCksq1j3uUxCTzPl9ClSMzgn4xDCgKlq6eV7jl
	feg3y8CC8NeDBMJlMt7xNzBr6oW9lRxXsu+laaF2b2s7D1zGMnSLh6YtrTTL3CdrvaCDzntrmo1
	/m94SyQBe1WspmjXNqWA7DiDopRvU6M2qCWg==
X-Received: by 2002:a05:6808:4f2c:b0:587:5941:b38e with SMTP id 5614622812f47-5899ddc5b87mr4006738b6e.28.1798005893461;
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/3] ALSA: hda: cix-ipbloq: Balance runtime PM on teardown
Date: Wed, 23 Dec 2026 06:04:21 +0000
Message-ID: <20261223060443.2802765-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

Failed probe leaves runtime PM enabled and can leak a usage reference
and the controller clocks. On remove, freeing the card before
disabling PM leaves callbacks able to access it after teardown, or
leaves the clocks on when a pending suspend is cancelled.

Hold a PM reference and disable callbacks before freeing the card.
Stop codec and IRQ register accesses if resume failed, and release
the IRQ before the controller buffers. Drop the PM reference and
the clocks after ALSA cleanup, releasing clocks only when the
device was powered by runtime PM.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 52 ++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index a57d80e03b5c..f9eeb0fa1416 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -46,15 +46,19 @@ static int cix_ipbloq_hda_dev_disconnect(struct snd_device *device)
 static int cix_ipbloq_hda_dev_free(struct snd_device *device)
 {
 	struct azx *chip = device->device_data;
+	struct hdac_bus *bus = azx_bus(chip);
 
-	if (azx_bus(chip)->chip_init) {
+	if (bus->chip_init) {
 		azx_stop_all_streams(chip);
 		azx_stop_chip(chip);
 	}
 
+	if (bus->irq >= 0)
+		devm_free_irq(chip->card->dev, bus->irq, chip);
+
 	azx_free_stream_pages(chip);
 	azx_free_streams(chip);
-	snd_hdac_bus_exit(azx_bus(chip));
+	snd_hdac_bus_exit(bus);
 
 	return 0;
 }
@@ -231,6 +235,22 @@ static int cix_ipbloq_hda_create(struct cix_ipbloq_hda *hda,
 	return 0;
 }
 
+/* The caller holds a runtime PM usage reference. */
+static void cix_ipbloq_hda_free_card(struct cix_ipbloq_hda *hda)
+{
+	struct device *dev = hda->dev;
+
+	pm_runtime_disable(dev);
+	snd_card_free(hda->chip.card);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(dev)) {
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+		pm_runtime_set_suspended(dev);
+	}
+
+	pm_runtime_put_noidle(dev);
+}
+
 static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 {
 	const unsigned int driver_flags = AZX_DCAPS_PM_RUNTIME;
@@ -281,24 +301,28 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	if (!azx_has_pm_runtime(chip))
 		pm_runtime_forbid(hda->dev);
 
-	err = pm_runtime_resume_and_get(hda->dev);
+	err = pm_runtime_get_sync(hda->dev);
 	if (err < 0) {
-		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_card;
+		dev_err(hda->dev, "runtime resume failed, err = %d\n", err);
+		goto out_disable_pm;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_disable_pm:
+	cix_ipbloq_hda_free_card(hda);
+	return err;
+
 out_free_card:
 	snd_card_free(card);
 
@@ -308,10 +332,20 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
+	struct azx *chip = card->private_data;
+	struct cix_ipbloq_hda *hda;
 
-	snd_card_free(card);
+	hda = container_of(chip, struct cix_ipbloq_hda, chip);
+	if (pm_runtime_get_sync(hda->dev) < 0) {
+		struct hdac_bus *bus = azx_bus(chip);
+
+		/* Leave the registers alone if the controller could not resume. */
+		guard(mutex)(&bus->cmd_mutex);
+		guard(spinlock_irq)(&bus->reg_lock);
+		chip->disabled = 1;
+	}
 
-	pm_runtime_disable(&pdev->dev);
+	cix_ipbloq_hda_free_card(hda);
 }
 
 static void cix_ipbloq_hda_shutdown(struct platform_device *pdev)
-- 
2.56.1

