Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728604;
	b=VehztPv0/lnt+pw4EttdyZtLiOe3gR4PpQkLgBZCx978gje0H5yCbwuhJQu0N30R1LRz
	 Z6xvvJlrUbkm0bFeieFhsmbwrTqLYhSPqRTQcM3Qx20nnarY3UzvDakTnllSx5/KbbGuL
	 ygh1mhoz9OdUFkS3YSuWP/A3q2nyUS0HXU0mZOdk0fAIyLh++P/xYdNE405lVka/Xi3iZ
	 w8hOKYYp6GYx62dNObgG8BwlOQ51OpGjR6N/ByNPgpULCzG+IR/YT/SgdCUUQHbC23lIE
	 BOIQm4Dc2fPE8616q/N2Z1Rl0Qs6BFpJPCJ4AI1pkz83TCVTS2cVSnIwR2IG0nfdfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UpCAG3caTlZ/H+cApxkDTwut+fclRejQRK55puns8Q=;
	b=vCxkLx53Q8WraXhh3gDuDhYxOzE+tC2jIKJ15llODa5tW5MwRtN/MUFXhsGjY/O7BPgT
	 7TQkr5RvM+XEOdoW2CU6N9vhrBYSugcilCiRgbD2fw18HXJI/4N32oGaaEhQGaeKF2H3G
	 BC8fzl0Knve0GCg7D8Ui9rxqoqgmicDdi7GPYRA0TcVErfVIu5Gq9PQLMZMCndaOiX3bw
	 cVOdN39z9bGD52IAWJ3fQvtLXy87DWBX//hlGiRlE1Qu0/tGX/rIlDYutWlA9xWnt5+lp
	 cD9Mnna3k6yt2YJ5oVyI9ifFwOy4hLaFSkz1jtawGnXNq4aWEwRMeRjK95FcKp2qf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIYfFnaJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0EC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIYfFnaJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so32255905ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728603; x=1797333403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UpCAG3caTlZ/H+cApxkDTwut+fclRejQRK55puns8Q=;
        b=iIYfFnaJUUj9yBmzoP0/CgYtSIaInyQ8TlnPJ4k9JkMgarOWKzN9xD3kou4zWvmToU
         LMPnd0THNgDbdhWhElN5Cv/00xP4FLTXL9O3MDJOIRxKhbT81IzItd0UiY8biBzIdYYN
         NhrSEq/WT3fhU29p4LW9MsRNKHXd0psuuUgEiYDxqIQNLTadRLi0/vFf0fPpxc5bgKxr
         EglPKMIofr3JjZSX6fVsrSrOlQHFTko7joHgRimOtufRRyuUMcUcZlXbVQ0a7lcVC8kg
         dVLhB2vNLfn04AsHDk4rlKR6epTaPSJfO7uV8z7cRtvotHinL/rRO+VsFht4cf9zW6iQ
         hJ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728603; x=1797333403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UpCAG3caTlZ/H+cApxkDTwut+fclRejQRK55puns8Q=;
        b=0taoJtLezvR2F9UEdRZC/tL0QEDvNkqscBmFZ7dlyUCh0py6d4qWhW2ox8FaLh9l7V
         +hCtzcZGelgl5Zdf4JD3P86nBUqAN96PfhDdTQj4CT7JytSf3sAbzsMD0xHZjfjcHhaW
         xx2Xt6RqjryoI7hInixS0Os1pPF6blPtyno3kZTnX2k6heQjQYvYc7rlvxoHWopI+isP
         xx/fB3A8HnnJGwcY6UEmOno0LoVAxj7epcnssVCUHrDYN3eJy1MJZy2sHCAcjNIGWyOc
         WCd/317zszdoPIhauZuowUopcVb5CiaOvamG/74PwgGT2YIG9Udk8qboZk8Ymf+o+DAT
         q7pQ==
X-Forwarded-Encrypted: i=1; AL+hErEHqSNJ5B+NooXqO6nnddsfWnUzIjYYmLvIiwyfVAnz9T18rsosY252zHwOkrq9/5HJg8DbCmctGx6jnWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQnbpoFN5J/rLvRAv8R1WzxWkGfB/FdT1kwQkbR1ZS+zi6J5N4
	YeNpaJ5yXZ8aFDDK0XDZ5F35HWEFHMzjBFL9FSVHJORX6vkUynkfG7C+
X-Gm-Gg: AZFdTZeVDlTdH8OHmVEh55QCE6sKwjPcMKIXoTeYfSPqaFGVmikGpvwiBl3uDc3eda0
	Mc+2sjcnHGPJocZVtdkQvbad6QZk18P1tjYMZ1VevOwmuG1NN0sIpB5hUSzvFtI4wFgaG8kLw8D
	FZhZTKYVNBqlUzrzzfu6ZFQbtIh/vkpjLF5PvHS9fklbMFidSvl13liviwsK9f5JcGkjFKGRRny
	fippC9bXhBZQFxM47qNIUDwDnm6uVv1v/VqOaBGQs0/1oANQxKzprpo+FaSdpu/r+c/TAkPthcl
	YFz9Hit1LOhoRZ/X+4tGUBTwzqOGc0oLWGqWdisRPXyoStPpR0Pva8zPHPlOrqa7xp0GLcB25fR
	PFi/Jz/qRWr+WQ2e1azehIYFpLNbZ3GoAhQ8fmELwjY+deThrrr/1rDJFN0nqY/lE4YAkDyQphj
	8CxOJKo3n6L5siSe0v8tirXtAgJ4E5ONlHKhfnLbqFtQz7BUelp/D177uqdtW1DfigxUbM8fGXs
	B56ied4f1BZdJc2hCUiSAOskAmFmiKAU7yUXTG1upwhdXkQBL9WDQpYJF3ZvYp9sFgSNCtM6hAY
	QOYf62sZYVJRJF4+lYUXJHXE9E5MFvFqmuhuMiOLS/J619w5cLw5yoog6t8DYMLKCEeyvIPFBRA
	Jvr0urrXOoCF3nQlnNRq+lLT9ZuPVvYay/np2hXAxBXeuYkAgaG6bSXs+fRtVrA==
X-Received: by 2002:a17:903:41cc:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f1b9e702edmr137347125ad.8.1796728602933;
        Tue, 08 Dec 2026 03:16:42 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:42 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/5] ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detection
Date: Tue,  8 Dec 2026 19:16:18 +0800
Message-ID: <20261208111622.1453-2-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

arizona_jack_disable_jack_detect() frees the jack interrupts and cancels
the detection works, but leaves two things behind.

If a headphone measurement is running, arizona_hpdet_irq() would end it:
it clears the HP clamp and drops the runtime PM reference taken by
arizona_identify_headphone(). With the HPDET interrupt freed, neither
happens, so the clamp stays set and the PM reference is leaked.

The detection state is also kept. If jack detection is enabled again,
for example when the card is bound again, last_jackdet still holds the
old jack state, so arizona_jackdet() suppresses the first event as a
duplicate and an inserted jack is not reported. hpdet_done is still set,
so headphone detection is skipped.

Free the HPDET interrupt last, after the other interrupts are freed and
the works are cancelled, so that no new measurement can start. Then wait
for a running measurement and undo its setup, as the jack removal path
in arizona_jackdet() also waits for it. The measurement completes while
the interrupt is masked, so also clear the HPDET status bit, otherwise
it can fire as soon as the interrupt is requested again. Finally reset the
detection state to what arizona_jack_codec_dev_probe() sets up.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Older trees still have hpdet_id_gpio, which a516c1f40ea4 ("ASoC: arizona:
drop unused HPDET accessory ID support") removed. A backport there
should also clear it after the measurement, as arizona_hpdet_irq() does:

	if (info->hpdet_id_gpio)
		gpiod_set_value_cansleep(info->hpdet_id_gpio, 0);

 sound/soc/codecs/arizona-jack.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 6f2286eb7cbe..e549d2eb2897 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1409,13 +1409,32 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 
 	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
 	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
-	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
 	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
 	arizona_free_irq(arizona, jack_irq_rise, info);
 	arizona_free_irq(arizona, jack_irq_fall, info);
 	cancel_delayed_work_sync(&info->micd_detect_work);
 	cancel_delayed_work_sync(&info->micd_timeout_work);
 
+	/*
+	 * Nothing can start a headphone measurement any more, so the HPDET
+	 * IRQ goes last. A measurement that is still running can't be
+	 * aborted and nothing will finish it now, so wait for it and undo
+	 * its setup here.
+	 */
+	arizona_free_irq(arizona, ARIZONA_IRQ_HPDET, info);
+	if (info->hpdet_active) {
+		arizona_hpdet_wait(info);
+		/* The IRQ is masked, clear the status bit it latched */
+		regmap_write(arizona->regmap, ARIZONA_INTERRUPT_STATUS_3,
+			     ARIZONA_HPDET_EINT1);
+		regmap_update_bits(arizona->regmap, ARIZONA_HEADPHONE_DETECT_1,
+				   ARIZONA_HP_IMPEDANCE_RANGE_MASK |
+				   ARIZONA_HP_POLL, 0);
+		arizona_extcon_hp_clamp(info, false);
+		pm_runtime_put_autosuspend(arizona->dev);
+		info->hpdet_active = false;
+	}
+
 	ret = regmap_update_bits_check(arizona->regmap, ARIZONA_MIC_DETECT_1,
 				       ARIZONA_MICD_ENA, 0,
 				       &change);
@@ -1434,6 +1453,13 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	arizona_clk32k_disable(arizona);
 	info->jack = NULL;
 
+	/* Start from scratch if jack detection is enabled again */
+	info->last_jackdet = ~(ARIZONA_MICD_CLAMP_STS | ARIZONA_JD1_STS);
+	info->detecting = false;
+	info->mic = false;
+	info->jack_flips = 0;
+	info->hpdet_done = false;
+
 	return 0;
 }
 
-- 
2.55.0.windows.5

