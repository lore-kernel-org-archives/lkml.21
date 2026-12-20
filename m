Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794096;
	b=erd7s86u9ARTErJS6Zl3+Gsa9A7wmnxLKZQIVO1onjWXRTMjFiKpeP+yke5XEDgh0LPI
	 2Md7aDSJzVwWArRAlJoO6zN8EcJK9VVS8JZeEfNlWv25qTY0Sn5SS77WVbz1Ft2At+auK
	 43mPqmJqEQCm4mUcJXo11UHl1xXfOpvvwl+I0yeQUVjFimuXxmrs/gmIf4B/nqHUvIF+2
	 uEa/jo2awBv3/tOKywhbLqT6nn3KqkuDkxp5ZX6r1VoFpQEawygtAykC81ATfw5pPvM3n
	 mMAS7IJldmDCj9v+iejAjDTslc3AS8TESey2XOAg0aj6ExbkyWKUNVX1JUZtORiRgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
	b=cAi+kzYHv7fEA7iAafNZOYKYEdqwIJxGTYA5jZQ+kj1V0UVUp1z0e3a3j/Ndn7zGmNyE
	 xiDisBzouJW0bh9u2rso5fQ1yK3lbPoUxC93zT6f8H/qHAmgTR/h+8afpQZt8T7Og+M1F
	 2F9EK11gWcivPT1h+h2Ql2lDxtRkKPGLX7jte6EtAv06HEGatGgQB+8KxRHrTNTR3HxzG
	 uW5aDrmKh04GRwG1BId0Z9b1+uWeIbgZqmvwVub3gcRGz+1ie4lShj2h4ZUKubiPeJmlO
	 hF32WNRxbf+ZORfGYOWZEeYWncHKVBn7hQAbKmAbyp/pqQDGhQJ3srugW7vjh+XbxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1101B606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1101B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso232963f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794094; x=1798398894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=mbIJ6BFNS+BKmjbFEAqlYBo83VVZqBCF8FzvunksA3GcVC0aoPvKhWVmvu1G1BNWcr
         uglqBwsmsWSxJLEYiXHUGu+geeJRU9t1uqf+nHIjYKqa77TgtLhhBTZaMKVWi5TsNJ+L
         9EL8Ec1pzfic6lYa8J2YiHubzgQkWqMuNI4ARK1KZcjZjKpTZn7SgYDHan1Qq9oeEM6k
         QUeZWCTyassNx1JKkv44iEnrpZrZkww0UVZLPaWidUsgWynwXX4CzjA9jkD5/baviXpS
         qior0WQGZ6RcsqtaQwB+kZAUtnYpaxyKliK5YVZ7DWX0YcmUMS3jQGSoCVqoJimfurxD
         KLuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794094; x=1798398894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=c7FGyGWyQHaWdiX9aM2lzyA3KFTgwmufLgGix2plefwTfcNFjtXedxBbSLPjyfEnW9
         DvGyCNZF16M4yeLVDLkRuN/ouKQ9nNNQR/alB40Pl746k7/6JquZJ9P7cQiiFcgn8CPL
         Ly6spHpO16hY/A2irKdtzmrHvJJjHAw5vHiSQrUQEEiezyqnBgVC1ph2y7RrDdA5HVb/
         nhrnFveg2x7QKJrg/Uc3/eNj16a4aR/kwAUci67mXpXcbKM3ou8lzIF6qVipNnEwbWlj
         OplNpVewJU5pWSJqbE3CLH46WVGauY5pL5UKmnT3+/cxtknpZXjMoGUtRJpdMg0n5M5p
         q67Q==
X-Forwarded-Encrypted: i=1; AL+hErHnSBvUaLIoZWdc/HBTTWowaCmrJirLNVypwvBh3zCBIY2cjzB3ODfmdxIpOH1LEmd3vVF2qLb1ww81+Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC3XUptG7/8p6/IsjWZOeHj7LO2jK9cIeELliwqMdZxMmBnjXT
	Mq5tS+wrw3WqjXaotSvNgfk91qzDZ+TG/2Kyon17L7fn6nsirvutSSRT
X-Gm-Gg: AZFdTZfnTQrnz3UEH6PYzTUH66ZKj9Q9A2WrzFBP+9wuO+P40bBybFU1AI6Q5u2Unkn
	1DLb+FTfyOvfwBuahiQTG5Y76/oPfgmrbvPQomsJ1vGioyQn6KmhMjC2wnYp6TQ9JlxR198/qQG
	S33G/ixQBc8SqQuhTEU3yY45o5ivzZvB1s92g7pDqNbV+2ewpnpenb5BH9KOMGW/tsyuHIp2IYZ
	G66Op0NWGz4NYpjtMS+baiBfvqhcnyPJAz4SfceW5S3DBYy02GbLzVMO20nxIJNTal0pZaOKfmo
	odYPlsrOv8yuSN6ZKpcJHctGpN5+S7/VmyuQ4+8/cdRVOePATKwfTAjzZxpOcJgMH6TIvZv8K4y
	tFqOqIL8N901setuUA1x2lWI3e/p1ek+na02whKvQ9tFIGMRO+30lpFk8pAaj3LVrSTSLE9uByf
	0y5EDd2fZ7GR/CIlzCT2tMsqjhNptFxlChGS9LtdsgokbzfzAXr5vaXvD3LRuwDDysOGgeJYJix
	aQyF8cXjmD5saCtRTcHIgxbHP2BwR55rNMX4uaqxYQnu+Ac6rAoK0GDUaIQzHX9PXDLTAWlXHhR
	WddtqVE+d6Qr4WrFdH48G3AXGuLq9RyzpirUQrk9uhcfxe0zeVa2Gh0ObGo9nd0jBtzfP+C5wMX
	iIzL26FdeGKRguQ==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr40896515e9.20.1797794094140;
        Sun, 20 Dec 2026 11:14:54 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm135294525e9.3.2026.12.20.11.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:14:53 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Sun, 20 Dec 2026 20:14:37 +0100
Message-ID: <20261220191437.165424-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.56.1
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
 sound/soc/codecs/lpass-rx-macro.c | 65 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 4 deletions(-)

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
@@ -2443,14 +2448,39 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
 	int value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
 
-	rx->comp_enabled[comp] = value;
+	/* rx_macro_enable_interp_clk() maintains main_clk_users[] under the DAPM
+	 * mutex, so take it to keep the live update consistent with power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/* The path may already be powered: apply the change to the live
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
