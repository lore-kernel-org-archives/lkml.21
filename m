Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781054;
	b=K/AWdIH7aIw5YSy8pXeH7R+mQpLAsP032qXOQUnp2vg9edL7fnXNGXqrOQGaf526gBSR
	 nTk3AuAvwF9TxUvnl1SrT2SBsD5P2lRoppOmi1duC2Vo4LMyac8dEpOTMlyTbHJxBHlhi
	 vcSle6MigcvsrF+lkaessSqP63hFJo7csnQPxxQXh9hcrLIZ6Ptp78eIKq2cHUKRNtMGS
	 RhTcpdzu1r/S0rb6OCBTD9od5Egq9yBjdMFZRwCfGr+li4E1aF0yt6wUX7P4AwkOTpVG0
	 qBcz9FQlOvuXq9hXWRIkRkV4bmQ5k8tnRFV07OAkcsBX30/sqiArnsZFFiRRLY3CkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
	b=TMLPGXsJvwN2mLOBUnxuMTqVCb9yI+5fRWUK5M7GyraT6N4sMd2DtneVcQATYWn06U0Q
	 j2hpmhadsHobbAuoBe+oe5ks6XKCMSEzpSohrNHWfxhzwuLr+dVmXXd474vZWLMIaFCf/
	 AN01V3AT8CUweHNM1fIqvSRBdy1TJ3E+adu4ZAf7XOfsE7KIaUcwyPuYigvozvsQfRGFT
	 Ux/DVOrEzHsCAURSUzJaQ0idStfkMoFemcW5l5uz7428F34TnH6KU3YpFvDMsAzLiwo/E
	 dGBFCLHc7dU5xiWeuqQgFPJPCD2i195pAKl1ldATdjkawLBmEgscCxT+K+KEH0d9qDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2kGE7Am;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAE3606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2kGE7Am
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so147853eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781053; x=1797385853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
        b=z2kGE7Am7iZYqcZgwqXCcZ+R/MgkQy4dCko64Gytqxql4YXvmlDSm6V44UrxS+ttPU
         ZptwIG2juwm5csKw2s0QP0/Ek8JJrGFYPJW7SiasdCVbplwAsKTp6b59iHWLru9nag5r
         CJU9ioutfINMGBzKiOgpgGEg2s4kPczSWTY3L9u44rI3XLLD+bVPAhCQhqbCWHnMSHTZ
         LArF3M6Qf3BSzevIdYJ/a+n5sDv26QKaZSqEe2yWxLWnsZBqPUilcK0dVJc80xeKBxZs
         lklgjrC8YuWAB8W9rdRgTIVip7YrUX6pqk1ZLQfcCxuCy/7pSHzigJXyp0h7Ck8wWHAc
         wmcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781053; x=1797385853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
        b=pjv78zo2A9Ii+lyYXRx/mDtezQ7z6NEZ/OMOorNtRSEjSI6uInZeAhF+TtNXwV+Fvc
         06moUvQ/lTHt3YEuXYnqK8xpp7xTQde8nhhUBuY6hUt4ZtT0PlCEPKp6+WwPlErnbWML
         ooj3846wbdlBvbT8uFikBBrA/Uptkxi1wB2hYxX/ilg74ul6TyAFM4a+Dx7a648zviGx
         t1XlrluH3B+qaJMFdD9TaC8hxeYPvNWwFAHfo+SlX+PL7qJmvGH8PTVTRB1Sarg+dTV+
         ryrfVw8PQLhUx38lSDCf6FOtqW9IMGvv4ayHfWrssfwvqHIDsW9F584VF/1sCVcQSA/o
         gY5A==
X-Forwarded-Encrypted: i=1; AL+hErFXadEuVd7uX8M6DdZ4IE76wC4jwiCRzLHAYRGaJC7Sp3cVhm7o32d7d1nMH5eDmY16aSM323vxpRTswCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBQ/Y5CZzpZcgQvsahBX9nd2e/LGQ11M96BeUTCffXyFdCEmKU
	yElik+6afzIm6mTLeswXrwpztEYATGblCsdS/Jfp/2RimKmHjTvPRHKj
X-Gm-Gg: AZFdTZcQFqvFNDkUtJPllp/kWxA7QiQtY8wwLKgVCL/VxhGcUkbQwpewuHuTyaR9xT4
	2eNVkjoRt/SfRy4EXwXFimmRpRUzQBG2ejflJzRIeZLI4SPdA6NxapZrZtkmEltRWUyQcrib8M4
	bLtroIgyqsaq4fFHVwHtx/U0/zT40uSwvKN01uG0e4DdDv2yMDa73uglzLVG5XlPLTMyqFQxe6Y
	MEdrqTZV/VekXDxSXgemklXCV0zf2yXJAT5XQaQJ9v0sCl4gcnquvBaKTGXGn5ts2XvqBHewboi
	p/WTZ8IxfrtVTk29aZHz0sLMpZxXslxt3n/FscWLMIol2xa3VsoZ5tTeSVmYAyw0MZCNalWUmmi
	prIDUv4J6wayrh+DfK/ZFtkp+nMTvKAnmJCNFaNGWseB3pEn9uSJYOhVmUVM9M9YprA5KGAk01B
	qe89B0LEYP91DygK3Q5vilIuU4mlm/tE5vfi9aiSWG+d8mTVyD/eLA1T7mmxyMpLH1RIAEWpEq1
	dzgzOHWsHThXZXIC+glU7MmHxvy7p7Zr1ds8VuoMCgVdMGRviNceKO5XP7KTGKeFWofD/rU7N3N
	e9wlDF7p2+pH91Dqr5nacjNcCCMmcor18uqtW9A0AlTNSPCJg2/gGsFmlXCaYpinIenMNfNQn4H
	4OQI4pHBQPw==
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1596036eec.30.1796781053119;
        Tue, 08 Dec 2026 17:50:53 -0800 (PST)
Received: from Stonking ([106.192.69.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2071112eec.16.2026.12.08.17.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:50:52 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Olli Salonen <olli.salonen@iki.fi>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: sp2: check client for NULL before dereferencing in sp2_exit()
Date: Wed,  9 Dec 2026 07:18:46 +0530
Message-ID: <20261209014846.14103-1-rokinthanp03@gmail.com>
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

sp2_exit() evaluates dev_dbg(&client->dev, ...) before checking
if (!client). Move the NULL check ahead of dev_dbg() so a NULL client
does not dereference before returning.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/dvb-frontends/sp2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/sp2.c b/drivers/media/dvb-frontends/sp2.c
index 63dec4b..7a85b2c 100644
--- a/drivers/media/dvb-frontends/sp2.c
+++ b/drivers/media/dvb-frontends/sp2.c
@@ -346,11 +346,11 @@ static int sp2_exit(struct i2c_client *client)
 {
 	struct sp2 *s;
 
-	dev_dbg(&client->dev, "\n");
-
 	if (!client)
 		return 0;
 
+	dev_dbg(&client->dev, "\n");
+
 	s = i2c_get_clientdata(client);
 	if (!s)
 		return 0;
-- 
2.55.0

