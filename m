Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114399;
	b=cSeyA3gKDEarkD38MFqVuUHG18PHuPF4qWGaqM8gE88lLwxLyLHWA3daE726hUbmAn1i
	 3rcI7DpWm5s+Br+1ygF9gc07KXcxxp7mCCgsywd3j5kJ7zIixEGmgN+PJW7v8Bsb9lQCB
	 4y4030WZ90H6rwAQO/avUnlpMVA3ScJ6SCvcmv6bCu6C2pjuPnexvOuvDLv7KL4SKVcyi
	 NA+h22C1dUuWGmpw5MUtQBWX65EmVIICflH1KThOM4hPWUMYPULm4pp58DqDPHBYyb3IY
	 5KoFVQfoP/3EYJUWjZ8xeTB9UxEU22Beti3Dt9ZJ9ebiyI7Mn5hHdmHvzjwperFFQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
	b=TBBCjGC211+XOtz9Z2pWbiNwyZp5xWFUXy7J8jCNHbrjj54JkIBOBY4PJ/fKq3KloedX
	 OftkTAno1WdEUB7rA7m97yUJdDlxihWk0bOAsbcBSpc5/xs71ocsFe3mlLPyMZWdfg1ve
	 NchbVAcLGpa41T4oOPbEblhBIjlSD4SwLMrqSdZJ0sJJxOvh0OGsNo3nI+8vdKjafLf8T
	 3+ijloG1leiZySTj0o7mV2cU2KscW1ukDHbBKSMyVrFwG1EY/LAiIZDbO5lziXDbhqdSH
	 leoH/IwXYpoPMtBRkez+WccbEPrvpostDBlFq3r3aurdTlbz4Fk9ZGZKGSGXmpUylqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369C760A5BC1
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369C760A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8268105e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114398; x=1796719198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=F3aWMDALXu5DgHXDDoQKH/MvQEsrafVw6M/94yW4I7wCo4CCI5dQxp/aYx1RJMDxCB
         TudRkSM9/TzNboZv7Bx7CYVX6VUUmB5u/mkSHM0zcT985eODhsXkWn1IHtHAMEOFDbZJ
         Q+F/I4JCrsqoJMyAfrzkWWUK7zq3Of7o/F1yaL1TnxOTxR+t3PbvJKLR1zJl+vRT2apK
         5GwDrwMm/si8Xct4u1k2gVMvKgenACRco8b94mBkJaesJMbqdbN0hDv65oGPd4YL4eg0
         57ADKmoPzfHKb2u4tT1bD4mL2NPQ1yIZQ9hsw+JWrymR4cQ32u634dq5c72cDueRZNsJ
         Zw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114398; x=1796719198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=eCGN2j6BrpEnuieTSYsAMW1IEVLmhWjDbRUZiyS/r7NRz7BFAh5aA3cv4o5+2bmulK
         BBKAozhWAVZnp4WMovpnDnDP8BsgB2Wlq/LzsvCgVoIpnNIG0/HzveAoQ8J7XLRI0xIq
         K+B4b25tsKTCdLhq9F1dYKhvjlI4esmwJie9GcZK14zn0duZRrDsHwylOqXUB96obIwF
         PdI29SibtY8BkZZ/ol8rKySJC3jYleBV+7ME4dGXWBfd9J9ni05kECIAFZ8/5qs6hoQY
         38mkQwYT9q9IOprn8nzvoJsIlWd4dfAmoFsXH27gyfvqPiLilhcNdGbtMOCVak84itT+
         xr+A==
X-Forwarded-Encrypted: i=1; AL+hErGqaC2sKx7sxE3+ix406H9zH0LAMs5V2g+ivuN4Nj3t/AcNcbUbueT+68cXLjMeAOy07kTUr9lEyPemkQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rNPyVeV5gZcB7Hx1lPHICeGm5/iOMdCeRXB9AubICskKum9kA
	SAosn+PKqQQTnGWFjUP/1Ww+eP0g1Zk8H7yZm4VXysaSFQvYD4VqWLDv1DAgpxFiYpQ=
X-Gm-Gg: AZFdTZfwvrDim7Ciwg+wMeq4q2AKpUVvZiqpFrTw5ZHQIr4pLhUwr5D4NdXNhRR+8zR
	adAZlxOqgUxCg7GjnsIGbWKl20Rk5ETH4sP3TBD43+X3JQCka5xgk+2fwgfY2WaHXpxb4Mn+tyS
	p0NoTGPz/XUDzLLRY0fWhznBYhu2PHQ77LzQ2Zs+dedmdCVIFToI3JfwXvNQQbFH4ITe3CHiREP
	WFRqbopvgCeXayFwpyK9YY/UEOHZCawayyhbnropvrosfDHSa/FZmMKvgdlFg9sI4y44M/Y51S2
	pv/t3csNLaxuauhJjkFHrXlvX41FRj9cR5//v8sBzpgoCB8zy+OOU9TuRECWh+NDO2RLC0b2VYF
	z+LoKmczri8d8WD2tFINK/50BvmBB+YeyfZ4r1ylhUJWsJtINHnDjtG+ArMHYW8+LWKsJLw7s49
	1gJEhVF1k2GKJkZ4j5/BvmxmgopqOa+/e4rZtDwAqhtYePI2u6IohAj8WET9/aFBdFXJLxw/OF2
	N3NNrytIQLO4ZEXmAodJFzJ9OYjK9r8ikAwgYpjFCFbtdp18Jf5Z0b+hq9xYp6TAGM/WXjeLD9E
	KcfvYCWwgJvuBFRIlkVNNdYHOUbssuTEYtU/7yTUR2ESiNRPQb5K4LQDy9PYWZKZA8QOeXbx78i
	eHzrGGUec74EgC6OkS6IfniB3AjJsOb2zd4Tv5vYo7Zp+xFNdmL5kBPhY5q4motitJrfV03WCC9
	bVioJDCvnpomlFIlTVJIy1X2rJ/HHMNp9CJXKz1IC3zttHcV+O81gx10QHM3P7gu1nlSo=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr770517175e9.15.1796114397689;
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1060184545e9.12.2026.12.01.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Tue,  1 Dec 2026 09:39:46 +0100
Message-ID: <20261201083948.2283803-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.0

