Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465902;
	b=uzxqyku87WNN5V2uz6LLk8QWQfx7RQIaX7dQmvgyyvOSNQRWEWwIdG4+8zgTbYnUyLMJ
	 MUsBDhFnO4psBJlp/PKGpvsjzpLuHWzrv/bdvX5iAFG2OEGPTEzgw1D9WpBv/R1yeWL+M
	 OPuPGmYUAApojVb0ejXoOZpip+GEGTQWUfldjvbSPCiuLvJ6TkuvisVTwwCDUT0UKakjV
	 73tYiIpCldZiMT2v+Adt6rGRbkZrlqS3ZHuPVZoVFnEOs0s9i5dTxTyOrneCVOfs714d1
	 NFCynP2FRp1lJMGp1b6CgT4Vs0e3eDxgxA99qaYC4XpNBhymhVh6LtjcrRcajfzlgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
	b=3OxlXwS3coQjSWmJNSBl5ey50pptHcpNEyZ9MWZaeZ31VpmZYv6q5Md804/+PcCPYOwL
	 JqNBwWpX6KFzIb2pT2voMXimBFXNhS7BPl3WDZch84UtwEIHmaxQU8IteySUXNlfL1R+m
	 CQksZcirG6V2q/eKTwIwfRNO5iE0q9Bmz+l0Ww/2r/RqnAey+GvndmVORbPFcv9WDwY48
	 qA6x5CjB7509xQRrFNPIUwmkk/9EFPPAsjI6lEcYwveqQxK7/ql1ymZbatJCfNGGO7BRg
	 TateQ2jgMR0MkfbY1yw6UQMWpwejQaCcCHoM21rdhl89ydrUw4KMWkdhOUwO61nNeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn26t5p4;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FB5606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn26t5p4
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so2125897eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796465901; x=1797070701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
        b=Wn26t5p4dBu8btrkpUfHRZoo9c4oWlvBP6hyiszW0GlFENh7mH1/qXaAKpAsbbFuGa
         8ORxE8c0965k/Vt6/lQIDIm4EHp65l18F7f7gZidS+gz0LFTTOykbaaoAORS6gNJrEPB
         UaPc6Wy6bykj7DytTOe+yQZrAtdST4zGlDVTQdxeksaWZ+m6x9q/mdWlJe/THboykaG/
         2qM9BSkBpDVoBStEjX7YwYjj9nYjFoz8FjydegeFUaSJ6TATEknCzl0/iOHtZ3Fl3FLR
         FQQ0aTcbRbo6AJ5r5ndOh4n/3eJzvvRYFeGDMZm5+f6QG0afoW25kNXC0PLHDhaqdn7K
         TNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465901; x=1797070701;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
        b=bin8K3bNvQXxl9z9a8ARf5tsStP6OkkhRRxFFKGltWqn7frGLiZzwxPk8IT8wiZEdX
         sYBR2ylD/jGhpTxUrH1uTViVL44UjK6cR8yHm9q1x4q40gQqF8T+WoQO8O4FiziqqZOc
         b3bJ9Excq8iEdg64SfGX1ikZ+R9qASFSGpflnwPgXFj0xpW+Bj0QEnCyj+94CxDVYN6X
         VHu5YN9srzVPmAkULqw+7sdO4ReFNRd52BrzSsMJqFklasB/QP8P6eyPFK1+9y4DKgyG
         orNAogU0FOOfMp010cyu/7MwByyQi/H99OJeWly5T3lWZObvYSj5L7Y5dA05W3AarHbF
         3L1g==
X-Forwarded-Encrypted: i=1; AL+hErFJAebd4vGO+bB68/6YstgQrQLZiH0NaoUrbEzcWexMBhkR+uXzfrcM+Y3lH9T9rueXvyLF2wFXpgeB3YI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3oDodRT3YnyKQvkmkPceEwiOM/uxFeyPpJ1T9H7Ce8JW+LeJ2
	Av9dA5ZUY5j+CnElzcxvdMYmHfmtBNxvp12cGLBCCaR6EYPZDh0mqkmD
X-Gm-Gg: AZFdTZf/x+6NJQAQZ2K8ipp5vBXR1zSAHZfNN2KVSGUcSpLqsGrdrOwZnQ0/jV4V1uS
	qItaHfFGzEknizAMv3QZ4qJfo5/syzNHmJEmIJXK/UZ082AiCycV6YaNnF3cQc1nMKwdENa9Bao
	R7nH8UXMIHEqAoRwc/vhBmbcv6fRP9JAs2SMznW+44dM1TFQf75SflnlklQPgn2aEVaGN4HpRDu
	usqyxrTirPrPm8Aa8UruS1Zf8onSIodmHSieSbbRWJ7ZacBVNI6m/1NIs9anuL3H8A9InwVbBes
	9UOJi0zf/wabxV9w7hwNFflcHEMqiWRZB/AuzQHWg60IjfOi+0DcdJxSpkPKtJqHPAI+j8tjp/w
	W3r7dDBXdfx9S535L4I8W8Bk7dixNaZrtuI5zY21z4Ygh3DA6EAruQmDSnxTougiwRL22AFmtpN
	yyDzBmQMfTpmz8UmjZqc+7FMECYzDYEQFz6W3zQBu0dEMXtw+31pgoLHWuJkaOeTxSp8GX83YIG
	XGLiMSd8BUKr3txwFPRp7YxdzJscPVtc1SUHT6nBafBcfhaHGLZHYXX69VxxaSnHzbgqCMJCr0A
	3jd76VG31+IYJP8sIMG1+TULiP6HC6qrcETESlqsqbms0VaLomU=
X-Received: by 2002:a05:693c:83dc:10b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-38751fe20abmr4897878eec.3.1796465900835;
        Sat, 05 Dec 2026 02:18:20 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm17840027eec.23.2026.12.05.02.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:18:20 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Validate codec address before executing verb
Date: Sat,  5 Dec 2026 10:17:35 +0000
Message-ID: <20261205101735.2605-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

snd_hdac_bus_exec_verb_unlocked() receives a codec address
that is later passed to the response handling operation.

An invalid codec address can lead to an out-of-bounds array
access in the response handling path.

Add a check using snd_BUG_ON() and return -EINVAL when the
address is greater than or equal to HDA_MAX_CODECS.

This protects verb execution from invalid addresses passed
by existing callers as well as future callers, including
paths that use custom get_response operations.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/core/bus.c b/sound/hda/core/bus.c
index 02462bd035e7..e37426d551ad 100644
--- a/sound/hda/core/bus.c
+++ b/sound/hda/core/bus.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/export.h>
 #include <sound/hdaudio.h>
+#include <sound/core.h>
 #include "local.h"
 #include "trace.h"
 
@@ -107,6 +108,9 @@ int snd_hdac_bus_exec_verb_unlocked(struct hdac_bus *bus, unsigned int addr,
 	unsigned int tmp;
 	int err;
 
+	if (snd_BUG_ON(addr >= HDA_MAX_CODECS))
+		return -EINVAL;
+
 	if (cmd == ~0)
 		return -EINVAL;
 
-- 
2.55.0

