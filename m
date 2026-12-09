Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805489;
	b=hKByJJg1GAOfExGiijjfPXgjSpgLw7QBtSw+Z6y8SXnCj4A9cOuLd6ATlAtqANKYKGtn
	 dR2eMPlu4Mh0hWVrVx0kdwbPk9ctPa0opZTvQb6Y4mLAYJAvnP1rH/Ljk8VgJ9QTkOK9G
	 UhUFbvotSowz5CXzEbfSZ0Pt6OXGxJoCB+QbThOaiTREttNf1UeFy+RqpSsayHeAZ+1Fx
	 GaN27D7Q0ZFTGd1N2STs9Fnie4HdTTwngGUQYWxmGtegqn5lFNZB5mfIUchTRFY7DHzhi
	 9ucGctaNbQXaU9terUKx1pc1/kpVTyYP/QepSv5u1UW/ng4a9f+EcPF0eJ3WYjjpVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
	b=c9FaHfBOB7lF8ILyEzVXXMCzpJZMfb8Hl+07Hcb28RrJ5jmf3IYfqMCg+e62bd4o3JxU
	 VfwAFQ4FZPLLqq/cYUM6+Vu7Is2tyQAyosQchrpCsebFglR0PFIv3jhKa37mCV5VA8LIv
	 +Zj7qP++zVUv542VxBgazsHqRFZ5IklV6CjFqqRhpGfQfYrgcSlgEofBWi+0U4VVJu6Ld
	 JHqR/NjuwFMOOyXYZsJyWZuB88KdL5o5TQHmRdLBleQo2ARBqbrd9PSikUwFM3fYxx8+R
	 cmrHnmLFv8j1Vd9QAlXyaDWJILa378MwzuAFvNi/8tZjk/v2b+4P7daccR2FXhEMicg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8FhQuSp;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EFA606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8FhQuSp
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso154190c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805488; x=1797410288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=f8FhQuSpy0MG1/lRpGyZaTvAza5j8/7hT2HNgBEO2DEnrkYwimd/iwMBrN18Dcp/os
         4qJGRFv/4R4Cv+3xYi18sicrWOZl4lYARMYorQJV6wj9XTXimah8gICKAVDbeX+GrT5n
         z22Vdu28D9Die4A17opnJtQs2CB8mgKsfDgw6fn0E3VsAdCjk4E+ldy4cdPQk2Nx5g85
         kU0glZf+JhUiqzo+uMk5bN67Qza/heilteSODrrhAi77cqow9mZASdlXI4q2vbxSAZB3
         3eiT1YUp3+Ai9P/1KdT/JvwEEDDo6wgp+zOlp8yMECPHM+pfEGQ3OGAm60GgK5P/wOL+
         gyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805488; x=1797410288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=Kwvpx149Ka8u7fauV7AumpNcaB5juiE4evF0ffVuDmA4W1Xk1hiiAkMhxLEHAB5+on
         kw7K+DzapSyI33Y8+Qe0aVT2evosGPB0VHTYyZpMnK6FF2C7QVF20H5VWy5HuSSXrxoV
         1lsE2Gus0i56SESSRw0EZsB+uAZwkKbuFVHI3NCGzYcSMXZpnBMG4B0ovxxfFx2GmmGg
         y54djhb+PY60TEykHfZ012hNPWqst4EQnB8U/Psm5qoz7Yjx4mn/JkJGAQNcaWINlcKn
         HMdD/QrFVLU1TNS8P2ei9vtn9GKMQbrkeF2e1AH8TdEJHYmjUmec7+UESXCLG75bNiV0
         Um9g==
X-Forwarded-Encrypted: i=1; AL+hErEjADOA7s6ZKEq1z8kZEiWVF49BRdFh0jHW/Iyur4QRNbG2IMZR6c5GWFXAWxjHKiRiJRu8Duysz/df6pI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s5jeFjtq55CHBo41p94a/Bv+RGufLyzCcj0b3bZJ7DiXU8ENU
	AE3GuP6hil6WI9De3lC3GS6W1HpK6aDSovFyDHOPFNEwijdUzI+R3ZYM
X-Gm-Gg: AZFdTZcsYCT0wN5PTyKqOvuHgMVUFUXzYM5OQiFo2W9Lbx6OUoLk/wNkHMQwSe5RuU6
	xiA8ZoNvkAAMwF9XTcZZptBezsdVgja2eYK2VkFxY1pwH/z/C40T4x3zSanedMqilt/e4x5OVoy
	+JfU2EfGCWy4JbOWJP7lPAxQ0iSfGDQmnJjXN1aTPq3KOmXSPtSNFrVTbbBMV1WMaCROypcpXvp
	N4VUU5XuwoXQpGn8LqxHrM3UhKnNiZwJi0RpwTffr1rnJhZDow8YFiH7GPU/ESQYMOvaEcrXSJs
	5R4zOOAiwt0k3jdDfvIl48EsfRiT+TGKiTBgbYD53zkhU4qu22Ymb0EYA9AiYRVLGuuq4tKsiEp
	9d3TcAVSM7R/Gq3Z/RNalsU7MeliTnnnSev9XmuIKbixhML14I7rK2pi+nSm2ZZ/yi2OCId1kxK
	G1dL+zC9Eo9p2Nysa+ovOXxtlV7lk/45O//0aBtp5pwPeNdTqZZits1oshsQWTDKvnhj/9mYG1X
	I3b7YEOHt9De/lN4WGb1D9/0metuzWtqJdaK4hDInGjvRjWTNbVxZKIfE+BoC/7TEx3mK4xYTgu
	f414uJM6jbLH8FEDOUG+oc+7UQ==
X-Received: by 2002:a05:701b:4582:20b0:15b:afce:62c2 with SMTP id a92af1059eb24-1b5fe8d9535mr1476062c88.41.1796805488358;
        Wed, 09 Dec 2026 00:38:08 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm6233113c88.7.2026.12.09.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:07 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: ansuelsmth@gmail.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com
Cc: liruijian <li.richking@gmail.com>,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	phucduc.bui@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe
Date: Wed,  9 Dec 2026 16:38:01 +0800
Message-ID: <20261209083801.73985-1-li.richking@gmail.com>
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

The AN7581 machine driver takes references to the platform and codec
DAI nodes during probe. It drops them on probe failure, but keeps both
after a successful probe and never drops them on detach.

Register a devres action after each successful phandle lookup, before
registering the card. The references then remain valid across deferred
binding, and devres drops them after it unregisters the card.

Claude and Codex helped identify the leak, draft the change and its
description, and review the error paths.

Fixes: 272d6e51bc1f ("ASoC: airoha: Add machine driver for Airoha AN7581")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
(next-20261207). No hardware test was run.

 sound/soc/mediatek/an7581/an7581-wm8960.c | 30 ++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/sound/soc/mediatek/an7581/an7581-wm8960.c b/sound/soc/mediatek/an7581/an7581-wm8960.c
index 03ea5732563c..3037a70d122c 100644
--- a/sound/soc/mediatek/an7581/an7581-wm8960.c
+++ b/sound/soc/mediatek/an7581/an7581-wm8960.c
@@ -63,6 +63,11 @@ static struct snd_soc_card an7581_wm8960_card = {
 	.num_links = ARRAY_SIZE(an7581_wm8960_dai_links),
 };
 
+static void an7581_wm8960_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 {
 	struct device_node *platform_dai_node, *codec_dai_node;
@@ -83,6 +88,12 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "Failed to parse platform/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       platform_dai_node);
+		if (ret)
+			return ret;
 	} else {
 		dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 		return -EINVAL;
@@ -106,12 +117,16 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 		of_node_put(codec);
 
 		if (!codec_dai_node) {
-			of_node_put(platform_dai_node);
 			dev_err(&pdev->dev, "Failed to parse codec/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       codec_dai_node);
+		if (ret)
+			return ret;
 	} else {
-		of_node_put(platform_dai_node);
 		dev_err(&pdev->dev, "Property 'codec' missing or invalid\n");
 		return -EINVAL;
 	}
@@ -125,20 +140,13 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 	ret = snd_soc_of_parse_audio_routing(card, "audio-routing");
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to parse audio-routing: %d\n", ret);
-		goto err_of_node_put;
+		return ret;
 	}
 
 	ret = devm_snd_soc_register_card(&pdev->dev, card);
-	if (ret) {
+	if (ret)
 		dev_err_probe(&pdev->dev, ret, "%s snd_soc_register_card fail\n", __func__);
-		goto err_of_node_put;
-	}
-
-	return 0;
 
-err_of_node_put:
-	of_node_put(platform_dai_node);
-	of_node_put(codec_dai_node);
 	return ret;
 }
 
-- 
2.43.0

