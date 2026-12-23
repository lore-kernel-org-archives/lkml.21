Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045715;
	b=08Z3rPRhohLG95SH0XDYJZrzMJEjIdNDgFw5S0rqVlgopM372n3zu4dmP+lGPHeHzaGf
	 H1tEw4q0MD26MDgI5NItbFY/NFsAF76k07Hz8ykawrBN/5gg48WXrwJ7aMtIVn5jhqhVJ
	 q5SRTPc8cBarztkjmfFjsABkBwQAZG/jAjLzIJ3hJ+mYoqsB2oSqjRM3Vctx4N12hEges
	 m8towEY86VBjdqeeAfeP5duJ1oy1Wz1RX9I+5xS+MuuXOxYMFfbQ1ouWLWAhUZe1r4Ycl
	 483D6ffBEpt5WY7FIJGcPe9EmAk8gXFo92DrU1a5N9LeN20J+hVEmnK0K39RzZb9l7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
	b=YnK5K0CHsq61KPzgSSPZ1GO7INLKA3wlVSuIq4fjHlmjUak8jtr5yBnQHi3lotfFWNF3
	 SJqmFbG5IeXRAZLKSXtQrXBdHO/GDV6ZLNFdikY/Clew+GdEUnfjVwFOdP9yGadfCxgL1
	 c8mtdlDklxa4EUlc3hUW2j4UxZSftMEgVIqpN/qOnTwJhE/vUXL73uq77HtQJaQD+721l
	 AHMDftpBcN8oCt3+dMsuVIA/9rElBuJNeurp11Tgw5zdtbmExHOyJCNKYusyzQU2W2kCP
	 +58AYMLBXxULwmajr7nBQ7wLugYm2ZSJmX9kic826D4/2eSbwxkRBC3tG9FtLy129Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lg8dIgwP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86E2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lg8dIgwP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so14389355e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045713; x=1798650513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
        b=Lg8dIgwPBbobjphpcPJ6mHDmDnoNZKVWE7VWQytpdqK/GIFs1P6PDrZMTkK8sMWU7J
         wNxfQZWkD5P7atMMfFqBScArjPcUz5FeyiBdDP4eJkas40XK5pngD30xAALWBQB7BkRD
         sgM0knapc+9jdlu9wOyrjqAyruSHSkG3rqur0Nc+wvCggk6f99Fi9zkiFugR3hA8aqR6
         h2aPLxwVEKCOyiVlXlwVTtUXo29x8vkw/jpksbbz/+wb/e85lrQ6Gghsd8h7Hh0DHT1+
         nSVXsTOCnMHgrlfeIIJ+O7if8sS57CgCX/RW2Cyhd8uveVkeli2rgWxCPev9HjK7HVQ2
         SRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045713; x=1798650513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
        b=d6lm6kRL+mqF++DmbxOp6GO0uwfxtRoGQmmDBhEkXxqCw7o3IpFMM6dHLALXSXx4Wj
         ZMyQE9zczOhv+VzTlHDAH/moATPVajt+ngVQ6/bZRbvtfxEIAxgOEwXBXiOXUa7wpm2L
         ImhmU43opr5n3LpFSA4/R6bUhytcAzLBL1U+pjlj0qC8TIFP+QRtGTLUJgiHI1heOffd
         Q0AAzgjEYGaSA+wtcxxbrMsAY+8ZY1bI5eQ8R8iMuRZXrVMdecz+6bEJMm0xbNEJ8coe
         f9he9U3vw96535zBC8Ji7sRNQ+aEz4P3LhDMTDZuTu3ldggKhiYYyWSsMJC27H25PoIR
         S7JQ==
X-Forwarded-Encrypted: i=1; AL+hErHQV+/7Ta976ADjL+V0ArUfNvFyCPQ3w1zihgnp7rn2fCEwa8AsfmODLizhz5x24TCRKzAoRCQqWN5Vj3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq8NeFKEZzBgsDLlKBckPbNLhESui0Iwyq/CKWxYHg6g+k3VAC
	l4ETftnr21HuZQYnOO8RsP4OSwcUyBqyOr1SPLmyR5dme3b3ThLw0iuG
X-Gm-Gg: AZFdTZeqv5lJClLuvQNQkEGMCJa+t5gmUayZs1oa5DkvHdIceb915nD7hxVC04Q2S7h
	gnDuIE5Op1MgDy3tGbrOqqk7BSPDIALOvvyvAWUr+iha2TH2IQa6rshGBq9YfSCrvN7f4SU1GvC
	pBmOrkOpUYv45LOYGF3IjPv1WuY6uBl1QdypOEiHyuk4UkVe59YBmtpndMF921xXn5NFSV6AtPw
	qzad3g9u5i687ZrZbkYKyNCp+O9IdNxLfFh6RSMSzVB3weXOYsE3WCc3s/TLE7l1y9wc8+LaZOa
	12lOZ1BzHgT0k0T/UgtdSxm6WtxNw1FxNMuwRTwy9ucz6QCIfzewWWmJUwsH3jxRIg7is35scKX
	cDeeyi21MCFvCBl4ReM0lQnQU/YyzRHXeHhs2yu3XgBNwpnQ8izZB9F79Xrat1Ld1m5NCiRszLa
	Tyrzw8FGaWuNQg96eqp2C4csQBR3I7MYhobb0JtRptA3qWFOBrUhkOtidDOue5zXF0tToL7d5o/
	G3MddGk4DQCwS8AKmZNeVZDkSLo64hfCPsu8Dk4SlM9MfXYbEOywVEST4IAjF+pKvulphveHiHr
	Ls5m0chX4WYBIGJ6DqyUNzcylTVCiZWf+ov3+jBvwZ3wRSCTT2ESzBHFetj7YYEMQnBDRkGBxHE
	cNSGjjzhlzBBWQiE=
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr78888645e9.26.1798045712989;
        Wed, 23 Dec 2026 09:08:32 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm11011145f8f.4.2026.12.23.09.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:08:32 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH v2] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Wed, 23 Dec 2026 18:07:57 +0100
Message-ID: <20261223170757.89261-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.98.0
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
@@ -2443,14 +2448,45 @@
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
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
 	return 0;
 }
