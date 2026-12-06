Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569099;
	b=2Y4/JsYccNUoAtZ7qScVUbUT/Ee1hbfxrFJIxE0IHC1YS4nFGpuGaUulHntU0DxfpamT
	 ePogo8dGaCccXi4JRCz5vvLqUIQxWfdFYzWAZMBlXv3rXZxlBL6NovWD2PZbTtxVPaF6g
	 Y1GdsBf4xPtxiwOS22GCgp4LCMN9m6b90x5EMs3zZKFOQHt+FURb5BdZ/0SJchSMpNypA
	 msNY+K5wPye5zKQKiBVzTcVO3733Wc/eCIcpL9VRwF+PEgpOm5+MsXC/MIFkRDLiWFZz2
	 hevuxkPXtn2ezwcz9hvvTVZR4WlAveljZAhRvbNd7SNhy4gtmWlyIO4OGafW2heHH9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
	b=UHwbLe7VfGxtmAYAWWDVqnLtpdB+Png5dUWLpSkm15Vj/Dl+wpB2qVZjjhdmx6aXT3Un
	 I4aff2l+oc/wPcVTBh57BRSzFXqFgFlTkEXrJde8lMjHQdIFXQXCPbljy7BswU+vnFcXN
	 ePUouy9m2ORAOK2SVzw8HgVCDZ4jXBoPsXNpq0IV3tDLBTGAXLRuEkbeRIubys1Z8+H+6
	 XAoE7SWdxIIQoc7Ar7GYG9f5ph3NOj7nmzlvGiFvG9Ysmg0yRHSvGOy3VX4u+VLtPKnLr
	 xxo7m981xBBdnA65/A3uE6d01/smNOYADnvoI1Z6vpcWx3+wiewmSPs8x5eQ7AD1pAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEmQY0WN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4A4606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4A4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEmQY0WN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so19261195e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569097; x=1797173897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
        b=cEmQY0WNRQl4QtL8VLjEPBrK8o49zwNIHm2U+oKru33Os7IZpxwzAIXUg/Y4fZFKS/
         M8SPKkEEIUORsP8CD0DqeW9IhpUTWE4NcaY/yyNQ9Fm33BNl7s2Tgro0l8aX9hKcfo9i
         2RbcZePquddnzQ1OZ+jzNf1uRc0RAqjEtkxbid86Hi/r58eehzGNgE1T7q95IX/8ehvV
         Zn0d1/iYdcZQon5d0SBcYs6ON9GZvevMs5TmxsxFnoUHOOJiD5MZQoZlkZqDHtv1Dm5s
         G5rWFeVh5zPfgaJjUh4m70G4wXOOOLwPp8W2n+HwKSK2DaIh6zyuDIyTAngsgQC6vEAi
         W0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569097; x=1797173897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
        b=LtgcK42OhBwVSmRcQCjPVxphDGFL7NbjAQVf5bhU2hlbQJ5N2pmZI9LihNtDmTH8SG
         WEeDba22dOh7h0HWWdMub1AS+7Nz9NVIiAaXRcLYb5HCT0uGzzWmKwsLtDam9Iv9GDnf
         IIFBPhsAapX59lmV2FaOV7Yr495TLSqdFwPC+xM100UqsGRRFwyuPsgNVMzwNWS2OdCY
         FHPjcnQRcX+DbXEy8HAwtCFdHaOCoX+xUWetwgKTtud2gjjjlabas1EMOJx5RboMMalc
         PJ7y4hXFer6MXVTByizZfaDtAkUFS8tx6TWnMmcJdd4UNrYjaiqYROC0SGAOcZei3K8l
         TXFA==
X-Forwarded-Encrypted: i=1; AL+hErEGVDxMoQAXbdz9GtwT4CsG016RO5IYK+0oRpxSHAfopmu8P8DluBOV+ytQDrANaHlxWH49L110QiOdi6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z811Tte0RcKyD4lJ2Gj1QePraRe5MKA2h3kGBy2P2mufrJCsUQx
	9FC3Ttjz1QR9+YHbNt6v8fyVJ7HpbtfNgA2yAF81W4C9EPpftHG/R+e6
X-Gm-Gg: AZFdTZdWrPtixtcHakuxjA2lm2s4SsFaGzCVuL3ws/cwHKaEFucBHJ7noE7m51XFq71
	faUG9GksGEPr1BmTI30OgHqE9vvn9J445QqmIjoozMtyqNUrsPoLOcZdlwIeL9atW0oSx47D9vE
	lMzrDCFndeo3SC8VCtQZqjuHUa3L45qcsBEdLSgrmjtdTZ0uUkZwk/ZzRisdbK7d7AQNFmEVKk2
	5v5X0G3cd6Z/5eodB6jz2/h2Bz8S7XYPOtuedFgs/VXyqmHGLPeRmaUESApDIdfgPYd1eY3d4TE
	ZST9qLbaXgDyUsPKc7E2Gcl0BDN3uYEUhoMeHikkSUvdVCzY4IFm3Jo5hicvEceiBrZ4J7Y5Ka4
	qF3PkG7zjnU537/mfG/JA57Nc7D8i3cnP3aZZRiubjH9TQU1SJ1+L3WayOlRaok3yGa+gEQZbLx
	8G7KF67QV7bkA2sts6/XzhGnhG2UYNVE6SC8jmAK5RUu2ZiqDDVycoOwa/7YWKKHvwgs5zQHLL+
	G5rl+hMNcnCH9qX21hCNtx0cTQ9ncDSQ9r/8imsQGQTOSZaBxL4c26KVtY33tFUKb6jfr6cq/dd
	dchybUObetjgA+Z3bjYVuxvMNJ5wEUs5LzQ9gfEjKmM=
X-Received: by 2002:a05:600c:628b:b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bbeb8e110amr161072825e9.26.1796569097385;
        Sun, 06 Dec 2026 06:58:17 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:17 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 3/8] serial: pxa: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:40 +0300
Message-ID: <20261206145751.25751-4-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit d11cc8c3c4b6 ("tty: serial: use uart_port_tx_limited()")
removed the remaining circ_buf usage from the driver, leaving
<linux/circ_buf.h> unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/pxa.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/pxa.c b/drivers/tty/serial/pxa.c
index 10fc8990579b..581048a930fd 100644
--- a/drivers/tty/serial/pxa.c
+++ b/drivers/tty/serial/pxa.c
@@ -25,7 +25,6 @@
 #include <linux/sysrq.h>
 #include <linux/serial.h>
 #include <linux/serial_reg.h>
-#include <linux/circ_buf.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/of.h>
-- 
2.56.1

