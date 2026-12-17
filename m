Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489956;
	b=gJoD+I6TCm2Sv2DxnVeJrzUM8uA9iDbvpHv0S5Ex5q8VO7UK1ADjLI+MeqdbIUrDHj01
	 5acWcZCo9Gd0BGvxHPtL089yYOLf6oKE+Ok1o0NEyvoS4GglMDgYSFvqhi2MduHioYXVe
	 QBLZt2HHHJyY22+JHELsv52WqeK+Z6kDWMA+aGl0Gw6t+djB4PWPwDuSHAmRPrN1YZWdi
	 KpRpJonD8DOdBJ15ZsJPm1hsFgGWwk+/QlUG9yL2jg62VNzoWcoyfVqR0HDTzWDDIbiHz
	 CJL4iZ/Po/Mbf+ynCJnEic2eVpD/v2khdLUTUPBZ9QdjpMgS4/q88R/zpvsPDp7slXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
	b=e7Wt/SjiScVZaTawTptoh7lIjFy9bKcFaILtGH0fqj6UJsn3Q6+9RBx5/JSuAlvZSb3B
	 u7wtkivabhhmRu621BMO8wwu/sm+QKaCMwAqtpu8n97EeWIF5Idj8KqssJGNFzt4xDcmx
	 n9PARlfK/mteyBTTnCxNP5oiW7D9LZHaiKhn47n8M75EkO4EdNjs/hs+yeCmavj7tJMY9
	 P5lrsEFXBbeU8ZBIGa6KN9QvfBtSUgDpxm936ArAb3NZZN4NjaRwP779CuvfzubGvwI6y
	 q1rO8Qbbz6G+YCEIYRcMvERrZUwhFYrOtVwrkM04v+rDqwVwrttiHPqnMRmwKgNau8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B79606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B79606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604006459aso3752071cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489955; x=1798094755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=pONH5PoWg94gSAP/03yk9CJ6zHDCHLFqGVv/hZqHxYIQfRrYg0ayIC5Xr0awmLWrT1
         Ij+aP0cUxfjmL76sKDGiydmfKDEuteTNcJi0Sni+P2OdknjGQdLyoQpcD4mckeQ1aZCD
         dY3Xx7vbhVV8EVQNKt/PSaN8xnkyX2mOaamKKKseYV9z8N3ojtc30VdxqbTtL9eVAlhM
         yNmCg9lF9Oe5x4ZZliYHszOFVIrmwp3KatPApsvHNxW2unUxMIoRZsJ2sZ2JNGqHBeNw
         zUoWIEfwsRr9H3BkNLY8uySJeMPkB+LjXDEbsi58Xpz2pDtj1FdXalyMbJwjJBcXlMBi
         jGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489955; x=1798094755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=C4f+365YfR8cW6U6fh5bkrGxNGPwE5GT+tcF4NrqnbXQGCGBkDXHo8BqPq9XKLxkYP
         JqKBHhwNT6J4oqH2bG+ovsz4ek2fv52nCWUNnWBCt7R8lySCW8jfFkaO6t+Bsz46mxL3
         Df1Q5RVk9VvQb8/1d+fJ0x5SdcfD9JpQWV+c9fbSlhAmHrpILtyH4DsTB1nqOn7ygZro
         cGLWY0Miu4b+c7E5LGsD7Fv1++QxodOwahEvhkElY7GJc33AJiu9rAjdrnbdYYrXG9QJ
         d/AemH4k1+8ngddSB79hWRA7M0uliUWYhx9sqHV0IQM4MM1LhOwT2uV7skQ4R5FuIGSN
         QkTw==
X-Forwarded-Encrypted: i=1; AL+hErFoh/TEzXBf+6CREPhPBXpZsCq1Sp8s+IHCRCLC0DtWiw84lnUTmPJ5NF8Cp+durjWz6cV0f/LkR35AS+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSvDBp0yWp6GPmec1ZpuVxgZcYDRlvy+ZB2P5ngh01z1ZQk7dQ
	meTDdR10D0r+KUZb8FHpqQ3kj1bDsY62ihyplQYtL8Ehx8UoFM5IWyS0
X-Gm-Gg: AZFdTZdTYATmbc8D4o0Qt+P4eV5dsWU9MfJQYb0upK4jZHXU8SeSOObUgZTkzvEiKLw
	YYxgaWG9aFUzPNTkN/p8Jm8uaOfzvrdO0oDZbjHW9eHF+tWJqi6ahE+KJHXRBQuh5H73Q6wwsOj
	GGkIYlWc6WqbMWKyFrUdo1PI3/JlQI3gSl5/MUNDCdogkiNpGszV0gLUzB0IoMmrhZgX+5fqz0w
	XEe7NrtePbhj7r0dA1F3cIYx/ZG3uf2VoYECt3b3kyQIxLWSpdILN8NynMqp+tVy9Qbt0/2Kwqo
	iYR6YEFDKJLIG0PfbzpeTQHwK4TkDoSQyv4n7Rym/BTg+9pje0MDxGKAzrA5xkbXtJnVIntUvEN
	wKYp6MN+91O3ocTpJp0odJSwg/cLbYid/Y6BSz0f2pwJpZruRztkbO9t/QpWBB9SF4GqbCOaOjE
	rn2tByzl3E75zrhYcp/V6diXTK6Z+2zoQNkOogEZgP+0+60G4gBcAuVMyM7Ptgqvn4pQcaJNPM5
	4nHdTRkon319Bnqrr4zCVCat36IW7CJ3KUwsKT2rTPkZ/mM7PAPlOGH4+fOeI32BTppDVGg8bCp
	xVInSZXWLErngj39m/FVb4cjDyAQfiJN6NtIlkormQsSwQxXgMHhI2qQClgMpsHTtf5+H2NL2yR
	bbKB5S8c=
X-Received: by 2002:a05:622a:2b44:b0:560:2009:6b1f with SMTP id d75a77b69052e-56050b12943mr10474851cf.72.1797489955391;
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm38024821cf.25.2026.12.16.22.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: start playback backends first on Q6AFE DP cards
Date: Thu, 17 Dec 2026 11:45:37 +0500
Message-ID: <20261217064538.73952-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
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

By default DPCM starts q6asm before triggering the playback backend.
Moving the DP port start to trigger then causes an AFE timeout
(-110) on a Xiaomi Pad 6 with a 960-frame period and a 3840-frame
buffer.

Use post-trigger ordering for playback frontends on cards with a
Q6AFE DISPLAY_PORT_RX backend. The mixer can route multiple
frontends to the same DP port.

Fixes: 98a8920e7b07 ("drm/msm/dp: reuse generic HDMI codec implementation")
Link: https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 sound/soc/qcom/common.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..93a269679b5e 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -279,7 +279,8 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 {
 	struct device *dev = card->dev;
 	struct snd_soc_dai_link *link;
-	int ret, num_links;
+	bool has_q6afe_dp = false;
+	int ret, num_links, i;
 
 	ret = snd_soc_of_parse_card_name(card, "model");
 	if (ret == 0 && !card->name)
@@ -354,9 +355,22 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 		if (ret)
 			return ret;
 
+		if (link->no_pcm && link->id == DISPLAY_PORT_RX &&
+		    of_device_is_compatible(link->cpus->of_node, "qcom,q6afe-dais"))
+			has_q6afe_dp = true;
+
 		link++;
 	}
 
+	/* Start the DP port before q6asm feeds it from a playback frontend. */
+	if (has_q6afe_dp) {
+		for_each_card_prelinks(card, i, link) {
+			if (link->dynamic)
+				link->trigger[SNDRV_PCM_STREAM_PLAYBACK] =
+					SND_SOC_DPCM_TRIGGER_POST;
+		}
+	}
+
 	if (!card->dapm_widgets) {
 		card->dapm_widgets = qcom_jack_snd_widgets;
 		card->num_dapm_widgets = ARRAY_SIZE(qcom_jack_snd_widgets);
