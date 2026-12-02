Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181461;
	b=dnnARdOIN/Lxj0bb+VoINiHkOeMGe9S4LaYFOjQTAT0BhOZZqUnI4FcQntJlv0vKcSoB
	 NUuVr3fxfVKq+gfOfp5MzPbgyLgvFkASwgXJrnUW/3m2RKvEhMbHGV/WEDKlIq4azzjEP
	 5+JXGR9sMXykJydY8TFJL+W19XGYaqLnH5cLypgllzWbvA6cgCyzIjBZKScZUIPdTUvvY
	 5IP1xuVYTTXXKjmvJAyvdJ1xW6hoVgU37bPECCm5VytciNPQVtBxIQt3tA7ojFxoy6jgb
	 jc00W6eNsgY6QJzdKO4UzXTOBjyd8pkOzeKLyr28iZN9Uh5lBWURRgT6yduvBsU4+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
	b=5a3oOcM7EO0abgjbacZ9HmPvJcI6ubYe3YHkbNcCuWnPIgUvuYa8130aThCYWYqhnYLb
	 nU47KdhazC5zaHYcr4wMQhBPiaE4M40lS0vp1BVvP2eBkS6y7rfH+9SYolMZSj8TXcNa2
	 2VdxZZajZ26yPoTKJApiXCCygCu9MXN7Xl6oLCE5KdHoCNCB69t9ICyKr/upTXS7VvTsF
	 gS6OEB9qW1rckrsbK1hhzpAguAWXdwU60TPSwlz/YwKqkmWL5kUSoRKWvJcwjxyS0ar4M
	 tnCDeyAfEVHB4M5NzhqHLEjIxRRnFvOzVaONbX9/7NBiz/VOGwgQ1DIkyiQ13yHWeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA0B60A2621
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA0B60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so114470795e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181459; x=1796786259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=QoPr1+n+coV1qKdN63JCOZysbsI2lSN4Rwt7ONZ4B0TM1lSONFeeavg41b6jmJRtDV
         FuwawRJya0XVWOhsrrJMshMmBghwz6r51lPp2AJN1DSTd9pk32dE985/MeVp3Z8+KAL7
         bJCW0gp39NdxEWRJ1S3vUINLaNcAhsuR0TngIGBSTGv9IAAd9KZi/zzy5+WCjzzjcpRF
         J5GxqwvBRpQF9kVubjfCdijxkjI1951gqkbzB+wjFn6Q3z/w03WT2GKTfFXCiN2nLFh6
         YnCkZCsvsKEV+0m9OJ5cumV0qh5J9szSa3xx1UGhXHsP7miR1QbmNxuik67bvcXBbLNh
         G+lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181459; x=1796786259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=jjTk3fVuTHWzPIQ1Gea5rVYOWADvYwMHfUduHcoQmRzwyiJDLkKL/5N/rs17vyIs8A
         ZGfGgMcs3cqOb/5KVeEc+R5QF0dUhGRAIMzpmxMdT/2FFx+rQEglgquJKqkpjNeSoad7
         ZY6bKhV5CcGvcJ8+bXA6tDCLHxRdGI4ceT/lxjAZzU2OyJ2PgRqmhFckHZxLYplCyOb5
         HQ3oRYbrXHwPbsdGG0SUVVo42RLO5Ct0cSHHQzWg0whoGQj7BfgtQYIa/yVdgy6OTbyA
         fyJg7E1GSwKO3k8mwnTeQdLCAu1xCrs1gw+gRW27ukko146uLzPpJNKVjofuaXD5IzZ4
         E8dQ==
X-Gm-Message-State: APuU4Z9y+CCV1Mh4Mnq0Cwvv73ulWJSUjI2GCcmyCaJox+zNcJl08E6U
	Sr3VkpqL1Vzn1Dl3sC7CJSFhlpUK+m/aHIJwx26y2CEUBOh0aRdISJ4yjAbV0l+GQzMgn4W2
X-Gm-Gg: AZFdTZfE4DshMKgzdJ3byr3W0YQ52DM/Vbn80B9fccX3haRMfuo8y5mL3ui8zbD+NMS
	MwEZvDmDut9QvKOQNcrMRvs8xWps4lUEjYqZ91AomK+eYfzNUaFX0dLoIBRQbfMepCAivSYnIp+
	Jas0GRFpBzoKKeElgNdoppeeb/efdDX+bcAyxXiKfGnBfAKm+GFspoN1oWL6UcxF09C9/Fti7av
	nSASC5AavAS0nlaqSFX1iS4dkhvcgkCVqpy2tCxhVaJrbhVY1rN6ZUe5k0JCOSD9CDiB666YT8a
	pyQIxQfXx16eb7xRjggkPZ1/Jwh9HfS2rqTN0nrI0FqLGE+3bpwyoZ1yQ+VtsJMbq/Bcqhea4KL
	2b2N1ERkzsMHILo8LNPa6QP48xeKpP0ZgqfJSrNxZvZhZUM3DAZ1+pkd1PfmMlYCjU5tOWZQJAJ
	3LhHApeePh1BpvmDzUwTQxR5gNFuE2poBfmmJbxc88sOr3WTV7fngoN988qaWy2wAuSN/FfmYVY
	lDWdUPsGSGbfEOWlw6TrM106b8DNRWRKV3Qc8P8ts7HCmdIrr/pR5j1t7nf8gGGIBFyTCBpvn8X
	j5nAmhK2j9e3mp+S0sAhD8lp2lQ6HBjvHBnf6A==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr761159535e9.32.1796181459528;
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [RFC PATCH v2 2/3] ASoC: tegra: Initialise PCM hardware limits at boot for page size
Date: Wed,  2 Dec 2026 03:17:28 +0000
Message-ID: <20261202031733.1704898-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031733.1704898-1-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

tegra_pcm_hardware and tegra_dmaengine_pcm_config use PAGE_SIZE in their
initialisers, which is not a constant expression with arm64 boot-time
page size selection.

Define both with DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps a
normal const initialiser for a fixed page size and otherwise fills them
in once the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/soc/tegra/tegra_pcm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/soc/tegra/tegra_pcm.c b/sound/soc/tegra/tegra_pcm.c
index c490a9e66858..4fe019433f9a 100644
--- a/sound/soc/tegra/tegra_pcm.c
+++ b/sound/soc/tegra/tegra_pcm.c
@@ -24,7 +24,8 @@
 #include <sound/dmaengine_pcm.h>
 #include "tegra_pcm.h"
 
-static const struct snd_pcm_hardware tegra_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+						tegra_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -34,13 +35,14 @@ static const struct snd_pcm_hardware tegra_pcm_hardware = {
 	.periods_max		= 8,
 	.buffer_bytes_max	= PAGE_SIZE * 8,
 	.fifo_size		= 4,
-};
+});
 
-static const struct snd_dmaengine_pcm_config tegra_dmaengine_pcm_config = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
+						tegra_dmaengine_pcm_config, {
 	.pcm_hardware = &tegra_pcm_hardware,
 	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
 	.prealloc_buffer_size = PAGE_SIZE * 8,
-};
+});
 
 int tegra_pcm_platform_register(struct device *dev)
 {
