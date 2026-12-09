Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798764;
	b=t3j7+6SRE02zuFhgutPmcu8ZblQAqHtxXpnEstxSPixuOYGIn17pKTcTbkkDWNFH4Ns8
	 HS2iWB80iwabgev2FbbsyIondw49gas0RRckMerPMFntPCY2C+uSC1r2Kt0VVTYMAmDAv
	 mqVUCZR9cUAowZOrnsGJcq1fGA4CMAu0I3FynwPSMxlcrybGXWYv94V9Yb13sWeOq3ieK
	 6F34Cd3v150QUhm2d7p3qoT+SFYHG+Knb1/1NC0hBkU2tmVUlpbgIJDX10pR9AgKeVN5y
	 /SKUqdzyxCTaU9b/UOwcqWufw3eKcV/ZQvgjOFiCKxAne9bUaNM6IJ7cT0MMHS5pW8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
	b=ALgVW9IdpbVr50AhByihMaMiU20RqmzzsrW5fkEEk1xdftosgOXrVzR0G72GMvLXlo/8
	 EgzzWb7xvV6Z3cb1Bt/LI6pzrCn9iQxDzU6bpznhvQnBYEHMknzjnwrKrb0250S60IHmL
	 3+3FSKyFDaa889+lrbRJFg+/xtTQOQzv2ftAug1+sPltMurEZ0+zEAknATHpelHojNU4B
	 iQhejVEgEsMkELsiL3BlRgXVhCxcPEyczeg6yIs3n0OUBquz+3EWh9/0mN1cmcSEc4z7g
	 xx4/xGSMdQACT1WwQTe+8I1eYO9YHQxNhbzqZIunAi/raOASl7Wg0Ax8SY/RP9iw7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGEN96OF;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF3D606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF3D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGEN96OF
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04bea9a93so6110685ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798763; x=1797403563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
        b=BGEN96OFQHL5PCyL2dafE+Uo9pqtJm4QdZh2816G7w5bPH0Z+bj5SzwclAG22E43HK
         XZ6Prw/e8DcVFjipwV/KSsA/j1pRlgXCinJljIOOJSvv9gAIHsniPAZoKSYjmCJREn0b
         5Vk9WIsSIYTXbwWXhTEho0vSEGnpXDtcrCqmdCvxCztPViH8CApAOMzVtM9iWGEx6Wb2
         QI6drR4clh5WGzP4E3brn40qCoLiJT+6tBwEIrxlrYkXs6MEWGILRYJ/Amck3JDQzewg
         xHvBHXi/vf4RILQ1s/kBpGTQP+BWp7WACaV5hGwLm+yvX1Vab+q9nJK222ZmXLYY3XMZ
         4GtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798763; x=1797403563;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CrhuP4jA6ck0h2PCTYUOwMSNRUc8QP4ej107mtEndxU=;
        b=tGLEXDc/RQY8PokMrFzmJlKXetIfiuZlXPi4b1LsXfm11w3uLLKF4Wtbo0hWxSHUp4
         gZItX9SrRrD1jUWPoBnaOTIX8g0fxW4F3FF/8/Lm4ECe3/m62aS+AmO+ZYqGz/4293vx
         kIwsbSQTWZlmiu/tKDdVx3ITUVzbFs8xkUUOBLsTczdBEgnzVlX7emcPlcP0hcXMeS2z
         CqOGuAeQzgKYfQmgYNIWmV1wlnAXUD23PiBwyjX1hTEeJ3WMAC0F70/IPTSidMOyA1s6
         DDRxQbnPjwqZHOtu86i3kSVApEywS7FrNHh7mLKItduhsJoJs5hN0x/Ekx1vcRraOvIV
         KTQQ==
X-Forwarded-Encrypted: i=1; AL+hErGeYWtU2DY4BWAUv+sIZA1qWn39NSvM5QvBEPB1rIzLnoKfez3yE9hvKerr5x5LXBCaztxXkE+ZH0QgFXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp/AL1f222AH2dnCh6EB9d6YRrkMzkdUA+FJD3/hQRLTTdVA/2
	kSAiEcBZcHj6imltvq0u2wWwFkp3L3+oOv+TEPO33ICJQJjiXZoe+Yst
X-Gm-Gg: AZFdTZcACv6+eBrvUcGcJkFwwdDQhFMscWVLVDHLClyy8kLSHSiLO3T1GtKlofZcXkB
	XbfjpeDp9T/kU9k6EL26kWAlvcZeGe9vR2Q7YlQWb6ifftTI/cUqcACQcDB6f+tB3++mJWBYDcz
	aVS9wYR4ZpL1CSF/JJw9U13m3g/6qPJAEL9xIXp/L5qNHvyaXpGvFi2rhsa4p9qlnVQ3RxZXMZQ
	D7Z55FCnZyCC5sJx4BDaTs6PMgI5R6ogWUW/fXtZHJw8JT3iNpCSHO3KJzT+N/CcrYSnuNqvRfa
	hEyEcWFGmAAU45aveEFpBHVnncVJXtzb2R0TqFTETSjcFvY2s7aFYCjSgMt1tZ/WaKz6+X1MfZv
	pAJl+/3CdcQurSA14kULEFgx9KD/XCKrXHgXVx+Ygmx0lJnvTbjMPvMpWgkSqmzgkX9SHvGqP/W
	HyFj7k4SBPauseTj76uYq5LMVWIg5JvZoigehzvFw+I5SRWclKAtJ+jeHzmBfhfYFhdPxrojpHA
	JFZfAPi9531ikaFkA9QI28XieXJS1cjjMfz6cvoLLkp4okA2kB/EyafBa/Y8sIeJsMlUJmllAAt
	VgYN3RC4wFsMpNqIVcH4EjBZSG+x0+/Slh7eLLPwOKHGlV16FYKqrZxXpKsbXoS45ZA=
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr20121755ad.18.1796798762906;
        Tue, 08 Dec 2026 22:46:02 -0800 (PST)
Received: from spi_pic32_v4_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm9218615ad.64.2026.12.08.22.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:02 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message()
Date: Wed, 09 Dec 2026 14:45:33 +0800
Message-ID: <179679873339.12260.8134949414161423878@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Li Ximo <lixicaicai@gmail.com>

pic32_sqi_one_message() calls list_last_entry() and list_first_entry()
on sqi->bd_list_used. These return a wild pointer instead of NULL when
the list is empty.

The SPI core accepts a transfer that has neither tx_buf nor rx_buf.
Such transfers queue no buffer descriptor, leaving the BD list empty,
so the wild pointer is dereferenced. Bail out with -EINVAL when the
list is empty, setting msg->status like the timeout path below does.

This issue was found by static analysis. It has not been triggered at
runtime.

Fixes: 3270ac230f66 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
Signed-off-by: Li Ximo <lixicaicai@gmail.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115219.3528114-1-lixicaicai@gmail.com
v2: set msg->status on the error path as the timeout path does, and
correct the description of how the empty list is reached (the core
rejects transfer-less messages but accepts buffer-less transfers), per
Mark Brown's review.
v3: add the submitter's Signed-off-by, as Mark Brown requested.
v4: add the From: line crediting the author, reorder the Signed-off-by
lines so the submitter's is last, and use a 12-char Fixes hash, per
Mark Brown's review.

 drivers/spi/spi-pic32-sqi.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/spi/spi-pic32-sqi.c b/drivers/spi/spi-pic32-sqi.c
index 35f0c60a31d6..33cd0ab63181 100644
--- a/drivers/spi/spi-pic32-sqi.c
+++ b/drivers/spi/spi-pic32-sqi.c
@@ -392,6 +392,17 @@ static int pic32_sqi_one_message(struct spi_controller *host,
 		}
 	}
 
+	/*
+	 * A message whose transfers all have neither tx_buf nor rx_buf
+	 * leaves the BD list empty. Fail the message like the timeout
+	 * path does, before chaining the BDs.
+	 */
+	if (list_empty(&sqi->bd_list_used)) {
+		ret = -EINVAL;
+		msg->status = ret;
+		goto xfer_out;
+	}
+
 	/* BDs are prepared and chained. Now mark LAST_BD, CS_DEASSERT at last
 	 * element of the list.
 	 */
