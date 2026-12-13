Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123789;
	b=ad3davjG72ESjy4gHU71Djb8neXQM1rr/UdpTA1HahovV2WyqPUQeroNZOmbVSxQyDaA
	 rV79nPWg3Tq3NJ0TcZMdzZpDiirtwBuerSm4Opfcuo/4FKfiTYayWatOxnnAskPY77720
	 E8MCEtoFEVcxPe39VHrW4MPfAz8FR85gZdZMHKEs2GjG6nqlIBliR50t/QoINQf8QFObu
	 JnUIVbYTTiiE+nR9Hmsz6p4hQYiIU5pfwkUhYRvvXvgqN5sknRG7d+yWViAjl8y0QTzvb
	 LERalxtMYLvdhv7EsSznjtAxz0+f/5pCIDH2FK+0kSINZea2RDuF7/42SigZxBbTh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
	b=dqR8QVcq8ZP2b2jSbeJGb7lyPmmHwBVzLxfrVEYF8uEVVjcmtQ9hP/h75sr6fUACDxYQ
	 pwZUujeYYsk57sycxAv6pEvb0AgZbedeCrjCHVWNHbp68b72d25WvnGBXpYM68DU1ofB9
	 Undx+FQAEJ5+xUqr4JzE/bVCA+vRLKIwC/jngLGo5a7GrCfJYmmVKH/zLrYhC7+0M3o6f
	 fH29bxdcj+Ee01sOzlo6J8jkqCUtuo0JrlVk/BCK4h6/p8xmle8VSNCgukwu5iPvy4x0T
	 o+LgAkMqONWWDpzysjsRgGuZ/88ZTsJDZLPPV3Ggb1Hr9rRUCZtODz5pPl9uYSmBArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DtN62f+6;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F8B606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F8B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DtN62f+6
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so18387385ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123788; x=1797728588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=DtN62f+6Gnj6rVS8aughA1woRvX2UETmoU53d8EvCXzGPKlOJQkr2pmhtgz/kH+K31
         WQ7M1YzDeJqXCTyZXAbmm7gUWUJHDh8bQ+5Oj23bhjbG18tPc4H4yNhplTkvZszAzZbm
         dIBl1dau6caBfdslyE3HCImN+S48ut4fMtjGASm3Ey215VpeiDCGAs1OaSCrrDIU1U2t
         WGNls4jD1rpeZcQKQAxOUuE25vKDCIBiv6gN2y1gNp0UjXS9U/OJ6+8QF1qnILJFx6Yl
         avKiSB+KkF3gabBEiqN2wWExePLVosoRGCv9G9KQk8D4BnDj2vK39v2YebFg+w/mWEtK
         9sLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123788; x=1797728588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=FisDKDPCK5EdD37a2cl/2enr5hgfIlJvMtm4yZe3t5tiVU5azPSDhnSJ79PrevCK08
         di9IMuT2E9YPNnVm2JUyZQUaUBXSm069uNDjyJZ7CYkmu+3APFqoxh954MATpMbTqYpO
         NrUbpx+x5McFPGvfljEgJBHIyMz1i5rHmKR86C1hZI+dG9R2t+lxqmYoXK7bZf2KEQrm
         +qC50K0O791wqQ3gjOLvP3mvw2Q4PLtkoGcfjXlfpcLq9liUszlQmIt7k3tMaN0C/DI9
         0EkWj3C8f9jxQ+7YVFjpga2H9Mu/Qne9cVcYXzM6uA6a37vTFDDgsLnRIFG0CSJfg5L6
         wDAA==
X-Forwarded-Encrypted: i=1; AL+hErF2WeTbCGUEW7c8tSchN1aj43O8IggO/v24ZZ1Nw7Gmrrt2Y3I7RI7tam4yM+9AKW878byfrQTZU5lKdu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYh4SOhN+5p8G86pEYazwRxggzS7XhpUnRu34qdztWGzkiwOKo
	DL7VEy0UH51Si88ltK6cdvVZ/052ECpKHfptzeS2YRjZIvQig/rFls9oz6SuvcE2VfM=
X-Gm-Gg: AZFdTZc0uth6PeEWOCDFeCo22OrahUe0ZS9LNbTBfhmpMU3kRgC1jr41+rMqS3qTyue
	0AOvLyKVzq4ONq018tJdH3ZabnpwFKDfCHMBKt78BjIWH5nzLMXWWt/miC/Qos3RhDjelnlFq0R
	3OBVwEGx/8TjDhHhJ/iTpRQcrJgGmFbFVxAhQdTjfr1G6dHFNEMoocIQ04DTdtmHh6tTO6nkNsh
	oczHIq0SB5eWTChU+6zYlY3d3fhiR3cUZy1PJSQMTXDxgP7XPtTg+qwp3JuWIGRz7/MR0wVhuY2
	WAyuyQGAmjL5Z7ia1HvPOVvZVsbiPQHXtDg0j03+j9vN7LWQF6B7sbA4vkgOV0UqGD2voMnmqfa
	bKlx0DS+eoBLiv7Ye7LSZOWU1OvaOn/bNPd8a8SQ+KF8FjH287SdLY7qVGA2vSP/pvykTyKo0aE
	yezmmsqqoJX9Ik4fznlawKhueT/BiP9dq4IRhvz7sXf6MMk9+5eIlz4bRiFuSPIUsZh6Am/wSha
	jEyIjT653DKCZCjUVR/z2AA/tDiK2oWoI5fd0WHyahZKqJ8p3kTLBrUDlf/z92TG1V2KTH893E2
	v4YvVBVgY0tnvXYpEpDjfLE7/w50Xw7Oe4mSoPlcSKQKfCVZrWt5kRUcbDLFEnrjNilPtQqvSc9
	jBEfA/pGAdldkUA==
X-Received: by 2002:a17:903:1b06:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f49f597afdmr23294385ad.61.1797123788381;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Sun, 13 Dec 2026 01:03:01 +0000
Message-ID: <1ce0281fd3dd370421d0d463749bec0c1f0393e4.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.
While here, terminate the error message with a newline.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..3e62e5e63 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -111,23 +111,28 @@ EXPORT_SYMBOL(kcs_bmc_init_device);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
-	int error = 0;
 	int rc;
 
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
 		rc = drv->ops->add_device(kcs_bmc);
-		if (!rc)
-			continue;
-
-		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
-			kcs_bmc->channel, rc);
-		error = rc;
+		if (rc)
+			goto err_remove;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-	return error;
+	return 0;
+
+err_remove:
+	dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d\n",
+		kcs_bmc->channel, rc);
+	list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+		drv->ops->remove_device(kcs_bmc);
+	list_del(&kcs_bmc->entry);
+	mutex_unlock(&kcs_bmc_lock);
+
+	return rc;
 }
 EXPORT_SYMBOL(kcs_bmc_add_device);
 
-- 
2.56.1.987.g2ec0ab4260-goog

