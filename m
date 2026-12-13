Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180548;
	b=mUaI3QtNoZwqkGpoyW1nrGSNFS3MbdtFlroAq9Fdlz/CUQUiM7eJno+Enor/dwE3FG1l
	 VsC/avmpYB/1tvDU6I3rO9lzNdDcfkqUq0aPEkOemcEYESTFQTTHyYxM3681dem4kWx9y
	 mjI5zyP+/12adIePG4Dq0+9HbuTHXs+jjTr6YPJHBbVVhJzuk6wOAu0ttny2FYbYq2Wf4
	 DJneIjyEW/03a7FUmekJVMkmffedVNo/uwC2RuI3futZxRm5k8aG461vclkE1I0MzOhin
	 4Oy4D/pJnR1E93p9hovWVr4pvzA3TAbPeUm623/1TgJWjwPMxfwz5hi8PrCAv5d44Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
	b=eej3wOUozJHeMlXUKv/aaK5ZPkb73kffNoK/Dd7tHbtceNjvpkPUW+nv6y221TIm6fw6
	 9mEnzJO4MxwLAKnom006eMiAWagAJcw0UhcSNzEIBuu9BknB+NHRU1kyhHwRmiC/5grL+
	 5jtV33JK2wOWArlkpvAUln3vPkTnlyDZiW3P5mBDfGkYd7WFXb+MCyde1V+RQbCiUdyLG
	 a48Rqjmfrl4Pbg5elcVPBJ0pMTFAxuiHB2pGcYst9pebOR0MQ0QGBXQfqdsFxsbF6rPkB
	 wWfU34CMDo4kpM6Ul39Vi4e9n0nqOUNGtEC/5XnvBtIew756WTy4ZN9EomEcZqLLNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+reGCmP;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E58606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+reGCmP
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so236196585a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180546; x=1797785346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
        b=p+reGCmPPJok/7IK055VM1378JEMyxOPrVkzMt3mxqpIinTYHolTitxAU59wOQd4X+
         LMYN+D9Gdvl5ePyWQsl9KW8iSw0yTsrBXf2Y+g7o/KlQhCocAKW6Q2aEF/lq4uQlMqc6
         j/xP/XGiTnunPQJq26CfLCQYOoKq+uwJGEoCZZbRgtc0/VXW+k8YVgBbTKb5+K6AX/69
         bdfQTJe+0wqow3MQ8ZWqMEVEpfSxA8hNli1ozOA/Ej+GBIqCyssXzj04/IFOBOp6P+3s
         7th+S071sw5EHTBgfyNFHQjzgM+V8fAuR5uZr1/Clo6SZoMd88iKzJD4OsgOePkjWQhN
         +zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180546; x=1797785346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
        b=Znj7FTdDqipSUQI2zKttzi5bGpr6IZ8gd06uZpdK18/vatFDWa4MVgxYpztMuArB9U
         TLc+MrD6Y6qBSPxJIru9agLbVtpvWjcECo1qwg+grq2Aox60r3wUUw78WdHLZRN0JZoE
         JnSdpK+u8JshqHYHwIk5W71GcAZV/5WC8fW8GpBfh+rJwS0bLtYAgNnZbjLpMQPUeffk
         7JpouzEnr8MqcOvEncGyi/tin7JZUq5zZWhwZSDnYX4rQQWcmnYmSyyF+zMkyg6AFXQ3
         hL66LM9RvB5aBAqRiVYH/n8cTNBg7qc3xI4Ec+KqwT+ABWHNo+BxHDIqitw8X6JtqPHE
         GuNQ==
X-Forwarded-Encrypted: i=1; AL+hErGuia+FOCn+0Opg8ZcwViSRwqFpT51Ww2uxUEW7wGGtRisVTA+t3k6kdcu3q02Ymn3J5XxcMAWhYg+nSv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9caiUdJLLfKKbRi1/ueYgyAn+eGdfuAcVt2TJlQpljVE950PaK
	Ujyz8qcB6GQvXn/wHfAbnnpFQagdi1D8RTdmYJchuPNol6l4xkyTjuha
X-Gm-Gg: AZFdTZehHNuDL2rm+eBVLT29jKHDoopO0hrh1fikbcfoQ2RnHaGfzafNTx5/1JIfGlg
	dWK0gJ0NFxGoKumpNZ36EvOU+/ksksN1gvJ/9Y6PIhF8wAbtwoKtUXlYXvP2UcA2oUD6KpG/Ips
	XkebVqDuIvi+i8RfIW50+IjtUd/ykewU4DI0tySQ4Hb42Y/FFge1Fr1XG7mZ3r8v8d0OJtkoXdJ
	ovuqaox5OntSvvMwHT6Xuaq/sUIJp+N9V6GXjLXxZVAPoryIOQdotqDHgo9M5vgw/nNyNKJz5MC
	1+rOyvChzeFbf7ZH3e5yICVp8iUDee9VOR8AxUlZcFA3j2v9nxZgHI4iYcDJ7Ecm/TJwGMAH4+2
	nE9Y6AJmSt+vElfZjn12LU4dUB+npfZcRDA4xJdBYpWJckKnRnA0iV8LEOUXS+NoEqaaFxg7+Yg
	rou35tONLMZJKr06t2QFg96+Z5hpQNFWNeGIv9vApvQbaJvIrlKEZjSRAE6mS7Jkoo647AV1TtX
	ADl+J/UHrvKDOrZdE5xW9quk3WyZDTEWG2H2D0lNohC7z1dmkgukLEfqAZ+n9LRIACX83NXLcsd
	x5Wb/wLReB2Vx/1f0p1QPzEHhH0pBa2fJOxoZRuT+Xbhf52PIVdUadWh+klu4ihWTXM5zeAd2zU
	kI2w3UcntzcZXG9V+DlS8mT0xeB1fd0iqius7sueplRIXjNoe+L0=
X-Received: by 2002:a05:620a:690e:b0:94c:96ef:dcbc with SMTP id af79cd13be357-94c96efdcd0mr49104485a.57.1797180546208;
        Sun, 13 Dec 2026 08:49:06 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0922sm191550085a.29.2026.12.13.08.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:49:05 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sun, 13 Dec 2026 12:48:49 -0400
Message-ID: <20261213164849.158186-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212183210.3119608-1-jdsangster24@gmail.com>
References: <20261212183210.3119608-1-jdsangster24@gmail.com>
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

hp_callback() blocks the report of the jack that had the event until
ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
callback is registered for both the rear and the front headphone jack,
but the delayed work only unblocks the rear one.  So the first plug
event of the front jack leaves its report blocked for good, and user
space never sees a front headphone being plugged or unplugged, although
the driver itself reads the jack and switches to it.

Unblock whichever of the two jacks is blocked.  Both can be, as a second
event within the 500 ms doesn't queue the work again.  Cards without a
front headphone jack have no NID set for it, and snd_hda_jack_tbl_get()
returns NULL then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin keeps its old value.

Tested on that card with this change in Ubuntu's 7.0.0-48 driver: the
jack controls follow plugging and unplugging on both jacks.  With the
stock driver the front one didn't change in the same steps.

The code was written with the help of an AI coding assistant (Claude).

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
v1 -> v2:
- Add my missing Signed-off-by.
- Only clear block_report on a jack that has it set, so that the work for
  one jack doesn't write to the other one's flags while a new event may
  be changing them (pointed out by the Sashiko AI review).
- Add the test result, and say that the control keeps its old value
  instead of "stays off".
v1: https://lore.kernel.org/r/20261212183210.3119608-1-jdsangster24@gmail.com

 sound/hda/codecs/ca0132.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index b7c97a0793bc..80a55db97a32 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -4914,11 +4914,18 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
+	/*
+	 * hp_callback() blocked the report of the jack that had the event.
+	 * Leave the other one alone: the flag shares its word with
+	 * jack_dirty, which a new event of that jack may be setting.
+	 */
 	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack) {
+	if (jack && jack->block_report)
 		jack->block_report = 0;
-		snd_hda_jack_report_sync(spec->codec);
-	}
+	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
+	if (jack && jack->block_report)
+		jack->block_report = 0;
+	snd_hda_jack_report_sync(spec->codec);
 }
 
 static void ca0132_set_dmic(struct hda_codec *codec, int enable);
-- 
2.56.1

