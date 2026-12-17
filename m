Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539705;
	b=xj09gixUDwDhx4A9HjRpWJFYlDiWtuW6QD+4XNFYOGVQ++yX6bBZe4Yj+OK2Utsr3m/q
	 gNMjpHw2vj8UeRr5xjyi+hVuKLBRdC/dSUO+NvvTGBcndqZRp4ya8oaWkO2nRLPqXKtTS
	 9RrqT7uZ3t+PbBhHh8skyeEEQvxniduHjU9i/Rjsbwrqbrcmu1ZscqfiSr6bZEHbk6DM7
	 /5QJlWrmtGwn1iPxGxZxux21zBIpJbAb8JlqQYK40x+bwW48+Wv5ONBC39mOsJFJP6cJs
	 OMXc/RMPJh8od3UREdc482h+jhDU7SR2q8Tjrm/COdqkg8ngk4ryKtojQPYUFJSz13w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
	b=UN+dUAfHhGXEi9ZgzafnY7X4O1K6krQuLF9ZqJBOlBqmGH+KWPsrGy783sOQLBOXe7L0
	 uRtbDTnqF+GPQxeaamNeUqLPy/GIzh1rktjotWElfXYep+bcEzAsWvdUjYc3nYCKipaGc
	 jiPivgyrmzfetcc1fkSzJoUrUmIdO9T5ZbfdIS/hJTVkdy/9gQ4K1ATk/FrkNLgLW5+mZ
	 J9mm2ldapB2ahRVea46hOYLye/xKqVZ6Wng1MRdxcdc2b61NIIjol838KxCPjeoYoxJRs
	 LRABEduyPP2Lup8KeNOIwr3hrbuJ8hbsCBS1ZKQu2UDLdifGbeyAgXg7FJG3fU+bMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5jrhLqQ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568CA606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5jrhLqQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so12263095e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539704; x=1798144504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=h5jrhLqQcal96WrJ1hZKRy0B/5b0l/B6mK9/Ql19MgkCBkbjR0hiPo3u7fAnmWru3K
         cFJjCn2T1E7bhWc51KHD6j0asJOhRFBtWhzV7ShOp96e93M3DoqFbwHWUPT1vM/12Ag2
         iWOvQicSyQliwRYh2d4tSZVU8xdAJ5y/8rzstaPMezBXtST/HR6cparzKoJYDdOKCMAs
         2zU6ICbGvsjc/Gi7aqPaAitM7hojXvfkn3Ax9DsYmPjXvMryqdG1wFIAqqz+pYbcnL0T
         jiyFWvcy3GRTJ9k7kVyJeTUsN7lDnDmmvNQ2fjIv0mBVJ3S+69Ys50ic2xevyVcpwaEz
         effg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539704; x=1798144504;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=cr+teizbHLs1h0tWkx+iGy0POU52XQ4Zz5OpDsnbajBV02kgaCf9EdFtzz53qC/To+
         rKo3twb9f6pU/gArXRjLtaBG2ZFGQ3QaGbRCBJ6XK8Uc/lVPiYndEoUnSvE4WoGRfyD4
         8vRexP+tU9l4KjSliyTFyA/0pwhrnLtAI0D8BPOaB2DZHhZZBWTgTm7myPwkDOtilTGK
         jVgOvBtfEpDyLDStiO2qJzgNTSmlu3dYUX2OwTE6HZHh+X6aaWShsy+gAybTWgPwXc36
         jKcvqx/7VYigCKQqt+XRKpKMk6NGNF/RvtYgeWRWGnJzXnP4uSPRbFFVLn/psmRY8Zru
         fzVQ==
X-Forwarded-Encrypted: i=1; AL+hErFy8hCUwuoi6y/OLSiF71/thzhDLd+LXNH3307r7/lEnAbMQWMJtitK1Bgh/Va1D6Q/QRgytFwoetbj1Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcqWJF/fYpqSuHAi5W+sug/C/9vttKGMQEveEnJL+RMKOgkfGU
	v5FVMOYXuaN0Wg4pGsv+GzkVN0aJxbiOlE5JG9MWOEncqcblu/JAHRqWCvzpIFLP
X-Gm-Gg: AZFdTZfk/Id/jene+IaOUNj1s/gEZ/sv+DKCCSsUzCQN7W8B6yvsSXUwabq/zOz4bTw
	z7xKiquSPcWlkm+TRSoSfspR0ApdMJxisTS9UvtyNdN07hy4j23W7bp4geU2nDFkSwKoTnFsg23
	9qPgesjqggih347/5PKLCwFn89YscGS9oWTVHIaeHG8CwJDfbrzRMW7Qba7DFUdyoGODro8vhRd
	kaGdSaWhvvUOS8gmMd6EHQucarJpSGXsjKvYiZ5uy8QzZ4fXBAWs80NXSI+jpdh+7aRPsqX7zEK
	g1Odpn9PNnkny0A0FxezOfNilHCEnMSNAXKI0oRPrMpe1gT6FHYTgFH16P9OUWREIA65kr+nZNB
	L/GcMZy5/uoBopBKKat78KJN9rANa10raOab6nw+0uKnoe0p7zhTYGtBXWQfSpcJLRe1MRFZsG7
	Yllt/s4RgaydIYDtoxlu0WF4jZblPaoyA+7kP2jx0z1evm43/0UTU9ypvAT9vH72JO5k7ofrV2I
	O0Ceb0O6R/TGdluxotdyivWolu5bWRINUvSAWoLrgdsewTffvMAHYMNdL9QsNYLDqmpP+RaBku2
	foD9n+BnC2hjVAl/cW8KpWu+kTDw0l0fhSH2KLq/oOwjDVIrxcs+pc0c29rXLRx34xg=
X-Received: by 2002:a05:600c:3f07:b0:4bd:9166:4634 with SMTP id 5b1f17b1804b1-4bd9e0bf808mr53672725e9.18.1797539703618;
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm336659785e9.15.2026.12.17.12.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: return -EINVAL instead of -1
Date: Thu, 17 Dec 2026 21:34:38 +0100
Message-ID: <20261217203438.79842-1-matej.pacl@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

write_spi() and init_display() currently return -1 on error, which
corresponds to -EPERM. Return -EINVAL instead to match standard kernel
error-reporting conventions and other fbtft drivers.

Also include <linux/errno.h> explicitly for EINVAL.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..04b3ba620 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -6,6 +6,7 @@
 
 #include <linux/module.h>
 #include <linux/kernel.h>
+#include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/delay.h>
 
@@ -29,7 +30,7 @@ static int write_spi(struct fbtft_par *par, void *buf, size_t len)
 	if (!par->spi) {
 		dev_err(par->info->device,
 			"%s: par->spi is unexpectedly NULL\n", __func__);
-		return -1;
+		return -EINVAL;
 	}
 
 	spi_message_init(&m);
@@ -144,7 +145,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1F, 0x01);
 	} else {
 		dev_err(par->info->device, "display size is not supported!!");
-		return -1;
+		return -EINVAL;
 	}
 
 	/* PWM clock */
-- 
2.56.1

