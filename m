Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571150;
	b=ZOumu87Ar4h5QvWchazoJWw78vdxs6QZyZBG0t7zdthDXJrCd6dmj4xENcFXt50GZZ3D
	 AQ0hMS5PBAk7E4lq+jWOP5n4FUTBzUA7jIZIzwPFxut4VnrYckoUL/tMPdnkKHll1eTZA
	 m1zoR9Fy419X2N+j67HkPX0TmaZboGWuylPFbz813eNxfHzjMqW91iGQVbzx1j4gIKySx
	 ND1Ky5xxNFep86ueLscnkw8H1YLH5W/S8kAPIGMYABVoilXDF4UxeByGvwDAkTIImiBbh
	 GbWNWxGn93G4lf4z7/ICY37I6LgzlVbIgz9TrWr1AcqMicVqk5EYxWEZyNuArvm/e5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
	b=OXKiURtVKhoT/q+que6HYeUqDjKLLGZUq3mlJldzPEIn2YQQ2709JMH2Lg/Bm0rldJhC
	 NbZY0IyByq0I9Qy09MOWPHpFo/X/yfye8hrM0hX9aqVnYV7hfE5B/GLzXP5VD+mtfQkE0
	 dyt8Ry5MPR9V8FYK7Ss5MkGGauUOq5j73gNY2MzJj5IHJUU/udcQFU6dfw/2NrQhJyDDT
	 qlbX1PIJQn+Ow/4LdWiLPNYtmTkpoRa//JyRuBxUzujkPvlmv415B4ICwu4xtUrC0v6I1
	 eT+5wv369hObTkoM3eaCdKujk3Z9ccyFzKhLYEZWwNtTieJS/Ghrcgduj3yFE0COOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAB0606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEAB0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so43328315e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571147; x=1799175947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=TXf8yePiFDAM4ffCYQwIkkWZta0ovq862VxMv2DhwRArLjYzWWV1kJokVOG8xwwpOb
         ZRQotHCRIyGYQV+DIFqIopzphJuMjkc73YvN3ncPNPvcKCg1MjIyGFqre1QMRpYoSygx
         j8BchNVLHP26f+ckRkiwh3reMqTIjtwxrrjB/hyk4fJTj0mpQsLHbiDwrWxP5cPvqnxG
         nBiQ3e2p/Tn2npg/BhFYT43kqxX0FGUGKlsR5qBQsDwYHpZmB5G+v4detNgHn3sg9+b+
         W2lathgrhgwRg1GiacRrJ7whf9nFqHaV3Qkg8udeLu4e9ZdK5znG513XqHQYr3YeYZd6
         NNaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571147; x=1799175947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=a4JXToia4IMUaNg1SOBUZkNSOL+HP50O1WYXhmsVRFJV4HwnPyzNnNOR8YQ4j6nq9G
         YzlUIzzICn59dgx88oeJNyXhTFEGbkTZxR7LQZ9+sQLpBA/3HVe8lS7A+YlxF/V6pi/D
         9u9UNvrfALHFdENvcSxFkoHP3I7kkw+2ooDaNu+okZ7jSm8HfOM+hpbiaRZ9pVu7UwRt
         YAe+vXJKhVrG5mBZ3pWNlbMtCyoO+tKOMguQBVW0GXnNzULAokTbBJZH1OFuGnVIiC78
         W0Xa6Ol2hMDTsi05FJCQdA3g/28Ah4T/OlYLN2NvPz86gVYsV9IbKCpLT3xnA1v3PL7e
         cYeg==
X-Forwarded-Encrypted: i=1; AL+hErElp3H6jg9bn7ceq4F/HvKnjcW4o8epNHy+4BWwqwusRBNStE/zD+Cta2RRDl6Wnxr3tsKBoYptfX9rnPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOv7ekmIFJSQ38xa9Ln1JxnoX62pYwhtYmL3MU/8RTRXETgm2A
	Ph01b+tPfTIjkNv0OqEPsWb4R4tsmXSlUeRBqxCFJylY7IrwfpcTGoGaZldxKHeBHrvtqA==
X-Gm-Gg: AZFdTZdjW/LWXq0nPfeeGq+VgfQkzJ3q7wsaQSRfqb6lioNt9V9ThEExtlLzNZpaf6e
	VvWHyTKtiPfT+vWYLetNPs3H4bwwv2GbEfBpeImXwdYaz7c0Al7yxxK8thu/ZvVBjxIOGtybtsZ
	YTdfYacnScfOle+rX44sxOPvKbUVrED6lQPZ2nqDGgw9ETYEO++sBDwaNceXzEugVQr2KoshoTZ
	74ArLhJUUXkql5ukny+IX7zwhfFP3fT3AZ+sNRzdQ0U9fWj1ao8K0JcXndwIQzPFANLIyOi3JQ3
	V+3JIBEVfbS8QOsVPHrkuLdKqVm4/dScBN7A6lvp26n70Lct5ZM3z5EnEmDMMKy5TG1VofXze4p
	VkXik2sqPLxdkCb1jTyoTOXxjSU/AJ8ijc4pyLsJBFroyz4tpegk2E0Yi/pba//ortQ0qjfmH7F
	ecCnO4zVKL1AokGyivs5bHq0O3xg4N90Yg9U4PXCWeDbH1qhjvVIuC6w++UeO1YXDwsLigDUaIg
	6KBt/CZpfPygoZpfhNgWjgPc/p29giIQpdiec68o+QOQstVsUdiP3K8MnrY2fKV8iKcdzOH0JvK
	4olR15ZkVoVk1umc22FaVikcotdiWUKbi/Yfhb5TtXsRUfj9wqP7976AwI7hBtT0gzeLR6HSk7K
	9ONtiaWKyyaXe7w==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr360799655e9.5.1798571147021;
        Tue, 29 Dec 2026 11:05:47 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm34644071f8f.5.2026.12.29.11.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:05:46 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH v3] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Tue, 29 Dec 2026 20:05:20 +0100
Message-ID: <20261229190520.45686-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223170757.89261-1-roman.stingler@gmail.com>
References: <20261220191437.165424-1-roman.stingler@gmail.com> <sashiko-outbox-280641@kernel.org> <20261223170757.89261-1-roman.stingler@gmail.com>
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

RX_COMP1 Switch / RX_COMP2 Switch only stored rx->comp_enabled[].
The hardware compander is programmed in rx_macro_config_compander()
on DAPM PRE_PMU/POST_PMD, so toggling either switch on an already
powered HPH path had no effect until the next power cycle.

Make the switch take effect on a powered path: when the requested
value differs and main_clk_users[comp] > 0, program the live
compander under the DAPM mutex (the lock under which
rx_macro_enable_interp_clk() maintains main_clk_users[]), reusing
the existing DAPM sequences:
- enable: load coefficients, then config_compander(PRE_PMU)
  (clock on, soft reset, COMP_EN=1)
- disable: new rx_macro_compander_disable() helper extracted from
  the POST_PMD path (halt, COMP_EN=0, clock off, halt released)

When the path is down the flag is still only recorded, as before.

Validate the requested value is 0 or 1 before using it, since
CONFIG_SND_CTL_INPUT_VALIDATION can be disabled and raw userspace
long values would otherwise reach the live enable/disable path.
An out-of-range value like 2 would reload coefficients and pulse
soft reset without halting; 1L << 32 on 64-bit would truncate to
0 and disable the live compander. Return -EINVAL for those.

Return 1 when the switch value changes and 0 when it is unchanged,
so the ALSA control put callback reports the change and mixer
clients receive the update notification.

This also lets userspace disable the companders as a workaround
for a latch seen on the ASUS Zenbook A16 (UX3607OA, WCD9378):
under fast level swings one HPH channel goes quiet and the other
loud until the path powers down. With the companders genuinely
disabled (COMP_EN=0) the output stays balanced.

Tested on Zenbook A16 with a pumped-tone reproducer (rapid
amplitude swings at constant volume): companders on latches,
toggling off on the live stream stays balanced, toggling back
on latches again. Also confirmed on a second unit with the patch
built into the kernel.

Tested-by: Volodymyr Patuta <fiplox@users.noreply.github.com>
Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
Changes in v3:
- Return 1 when the switch value changes and 0 when unchanged, as the ALSA
  control put callback requires, so mixer clients see the live update.
- Link to v2: https://lore.kernel.org/linux-sound/20261223170757.89261-1-roman.stingler@gmail.com/
- Link to Sashiko review of v1: https://lore.kernel.org/linux-sound/sashiko-outbox-280641@kernel.org/
- Link to omarchy-pkgs PR #6212: https://github.com/omacom/omarchy-pkgs/pull/6212

Changes in v2:
- Validate ucontrol->value.integer.value[0] is 0 or 1 before using it and
  return -EINVAL otherwise, so raw userspace values cannot drive the live
  enable/disable path when CONFIG_SND_CTL_INPUT_VALIDATION is disabled.
  Noted by sashiko-bot in review of v1.
- Move multi-line comment openers to their own lines for checkpatch.
- Link to v1: https://lore.kernel.org/linux-sound/20261220191437.165424-1-roman.stingler@gmail.com/
---
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -2165,6 +2165,19 @@
 	return 0;
 }
 
+static void rx_macro_compander_disable(struct snd_soc_component *component,
+				       struct rx_macro *rx, int comp)
+{
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
+	snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
+				      CDC_RX_RXn_COMP_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
+}
+
 static int rx_macro_config_compander(struct snd_soc_component *component,
 				struct rx_macro *rx,
 				int comp, int event)
@@ -2207,16 +2220,8 @@
 					      CDC_RX_RXn_COMP_EN_MASK, 0x1);
 	}
 
-	if (SND_SOC_DAPM_EVENT_OFF(event)) {
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
-		snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
-					      CDC_RX_RXn_COMP_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
-	}
+	if (SND_SOC_DAPM_EVENT_OFF(event))
+		rx_macro_compander_disable(component, rx, comp);
 
 	return 0;
 }
@@ -2443,14 +2448,48 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
-	int value = ucontrol->value.integer.value[0];
+	long value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
+	int ret = 0;
 
-	rx->comp_enabled[comp] = value;
+	if (value < 0 || value > 1)
+		return -EINVAL;
+
+	/*
+	 * rx_macro_enable_interp_clk() maintains main_clk_users[] under the
+	 * DAPM mutex, so take it to keep the live update consistent with
+	 * power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/*
+		 * The path may already be powered: apply the change to the live
+		 * compander instead of only recording the flag for the next
+		 * power-up.
+		 */
+		if (rx->main_clk_users[comp] > 0) {
+			if (value) {
+				rx_macro_load_compander_coeff(component, rx, comp,
+							      SND_SOC_DAPM_PRE_PMU);
+				rx_macro_config_compander(component, rx, comp,
+							  SND_SOC_DAPM_PRE_PMU);
+			} else {
+				rx_macro_compander_disable(component, rx, comp);
+			}
+		}
+
+		ret = 1;
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
-	return 0;
+	return ret;
 }
