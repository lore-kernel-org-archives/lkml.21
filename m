Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688619;
	b=bvkZjQVKcwJNhs+eOSQBQZO2H8RlaiVh+4DlKykUMj0y7Gsp8vFFOtZ+okwNLUYHT+E+
	 QSy3SxPTsqLOH2jK+65Kd2CseXegcKWUZb2OLzR77rgmcuMjd1+kDkUSry24BLXYc8wQZ
	 6GzCIy91r51+v62DuJvSbe5MzQozNQuwpx64Oo1P6nwzt94L0MyN5SIXQJOP/IN79RhGr
	 /nAAVWiIpjZYCxnmoeY1C7f9tPQtclnaKCcs1ye4H0RsP5EbcLuXmmoSyU2YqyOL5tVGs
	 /aTDls9oybwqsFRfVw45pg9/2IPja2IqiXYJ/RrkbTc53gvflMBLECqohLmW0sDZsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
	b=rOjTTiJ/cA1S3cpQAYk9+fnKjPHOhmUjJTKey/lMEZoTK75nNPMHAgyc7Tg5ig6Jp3Mu
	 FzNRyQMq00f34dieLZbuJL1j8Fd2zpeGJpvd46ztSljbJJrfFyJafxm8/DrAMxjXpC1OM
	 BHiWa00BvTuD9mq8JxSXfTal/l5FI0aPO+5iDScyjmkA44Nb5Hg3edWQmPnJgJltxZR50
	 vHtQvN55tcuHsj1XGWnDXcsMxZjDPZ0rrquqxg8L6LeQuBuWp8wmPW7xhsopigrpgRNdM
	 k7zkQ8+EBDkrP/q8M/dOpd6Dc1J9lQAAu0i+quqp0Yy7pFK28Tj31WkyBmi1cDRUk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcvPXOv5;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76367606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcvPXOv5
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2efddf749e5so1716975ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688619; x=1797293419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
        b=vcvPXOv5r6TEgYo77MIfizR9YM7uOE/gPwCi36W+mfK+7jje9V9fVrZpbd7WoAIb8D
         1l7th2XBgqV4M2DXw0Yb7No6zbT4F5PJH7Tp+TfYxAiSBdbuyUqntBeGd20Qa/MoXl/X
         wTWbHZ162ScYGDcr1TKkRhfxGd79GhAtFILDigknVkhqR1ZeO1aMM92SqGnL5gZLFQ46
         /83WSixWJlh3jVjII/FLevk5wgu5OVkWKbkLkVL/zb7wjSpUQ6H8BiFOXLllmixzqOaj
         XecOG07PjkJNC8amdrrRcJApu4MWPsehHd4VQqLv439cFHePIB1BhC+pDkYtwWpdskTM
         kRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688619; x=1797293419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
        b=Oz8P7hskqqt3WbXqXvQcC2z95ugnVfNlAjN6NcYCaNsvJKA9Yu37kS6VOOoyKquoD2
         uPcsZu0EmBFVUPlKm2trizyyEafdZ+h6xeOPkOHJGhLkncr1W7YNcjnUvs38+PTrFyYL
         w/CcoGiMO/xyislMPvjoP++NGNQRshJqqkWmKk2Q59PQx+VkRGYzK54HhbBl/ufHVCRk
         AHvo4N+oT2TLHyBrNlOFS0jy7yxgNeXI6lKTURjbZvREZ30/XbQhtSxN9nqYJh72+GFj
         ZWQ+kQEdllwNWhp/j0XTT1Vc9fgt1Ym1SbklRw+UQ7NfPDrUckka0bRbV0gau/WBf1hc
         vELA==
X-Forwarded-Encrypted: i=1; AL+hErHq4+GPZEHj8VQgdjJ2mGRjfQCNAVO4aKfl4d4tkRqZOYEQ+8tIZ/gV8b55Oo93Gl8Rcs+8guHEVmQcJlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkUutdUw6RhtI7uueAk6AUDE0zt1D/1tULEsC2gHNmF+Hxfoqs
	mnQxHZO2YzZPynHtFbde5Y77apZ/lUTQGVOAZS0CE8x6B04KPNicFRCE
X-Gm-Gg: AZFdTZdMhhJSLtd/Z1IuVS/jXfGVgtqlb+6AMfAuwcfUJqe1SIHSVf7JrfQDPKmt03H
	QISUSe6i8aLY9fUywb/iX2sxVzQpInfVweV7KJE1IL0mTqHE7pmYQk+gJNJNlSl1n1Bp0Q/TIXS
	XeF6P5B4sJ33SIg2lpsBPEWF5NYHE5OyPIJ9+HCqxmT7wVLTra+OhHdrEtCL8tzyNPnHMCA4XQ0
	JMvy8O4MlsZAkmyj7zcsKiQHK14BtqcpZFtgHqjRRi+D9hXnvpzfkPvDde/elXYXpiQTSFLjDkT
	K23ioYq/XjfzGXcX2vos56ZpMw1w8HhcDF8z4MuLSceiE7zH2UOxopymiRGPiAVEVQDKp2JqMQD
	ijpa4vP7wezyCoinIdEAnmgXY/k464gsBF/I9vDUs3fYhqiFIfp0OVGiNjJ05pWd4a97zgCMfnD
	78osV+IivCqaNQFCrBjKiEMshLBqnv5gHwAAg+uLYf87og10N7Sy5RKmRpEi7drEUNORwedA6OL
	O7fWpuZAQi+6xG5tTaB+NFvSOoVsGOAkVEIrIRKt2szcSTwfoOuKERs+26sZcxns0GqQsIEgPs8
	0KYWXlndZOEdVYmGEynCXbSrNFV+0YjoyoV4KSdD0289sXjnTLfhDuvGghLVu2I/nUVKmFBBIe8
	jX4yC5BoarqVZur7N1DzwdyprYmtcHyOEWGSluFs5
X-Received: by 2002:a17:902:ea0a:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f3fe81ebc0mr7247755ad.28.1796688618793;
        Mon, 07 Dec 2026 16:10:18 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3b362d622sm23858105ad.17.2026.12.07.16.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:10:18 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: dapm: Don't shift by a NOPM widget's shift field
Date: Tue,  8 Dec 2026 09:10:11 +0900
Message-ID: <20261208001011.1301320-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The dapm_seq_run_coalesced() builds the mask and value from w->shift
before it checks that the widget has a register. A widget without one
can carry other data in shift. The wm8904 driver stores the output
register there (0x5A and 0x5E), and a regulator supply widget stores its
disable delay.

On the Toradex Verdin iMX8M Plus with a wm8904, mixer-test triggers this
on the 6.6.y kernels in the kselftest-alsa runs at lava.sirena.org.uk,
here on 6.6.159-rc1:

  UBSAN: shift-out-of-bounds in sound/soc/soc-dapm.c:1602:19
  shift exponent 94 is too large for 32-bit type 'unsigned int'
   dapm_seq_run_coalesced+0x1f0/0x250
   dapm_seq_run+0xbc/0x3c8
   dapm_power_widgets+0x5a4/0xa68

The debugfs dump and the initial power state read check w->reg >= 0
before they use w->shift. Do the same here. The mask and value were
never written to the device for a widget without a register, so nothing
else changes.

Fixes: 81628103dd85 ("ASoC: Coalesce power updates for DAPM widgets with events")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Mainline has the same code. The 7.4 KernelCI builds have no UBSAN, so
only the 6.6 runs show it, in all 20 runs I checked, for example
https://lava.sirena.org.uk/scheduler/job/96961
No other driver in sound/ has a NOPM widget with a shift of 32 or more.

Built for arm64 with W=1. Not tested on hardware.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/soc-dapm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index ce2e92d4d599c..0bef8ec8609a7 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -1907,11 +1907,14 @@ static void dapm_seq_run_coalesced(struct snd_soc_card *card,
 		WARN_ON(reg != w->reg || dapm != w->dapm);
 		w->power = w->new_power;
 
-		mask |= w->mask << w->shift;
-		if (w->power)
-			value |= w->on_val << w->shift;
-		else
-			value |= w->off_val << w->shift;
+		/* Widgets without a register can use shift for other data */
+		if (reg >= 0) {
+			mask |= w->mask << w->shift;
+			if (w->power)
+				value |= w->on_val << w->shift;
+			else
+				value |= w->off_val << w->shift;
+		}
 
 		dapm_pop_dbg(dev,
 			"pop test : Queue %s: reg=0x%x, 0x%x/0x%x\n",
-- 
2.43.0

