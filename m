Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524026;
	b=bptJ2hL/GqWQsJ+0Ki9GJdfCIdYlmax7WpIl/ROrw4WSHWJiQzeKHlr5elTfel+VCQ4T
	 /gfrEq0pwULA8DMT8nq+bDYf/3TxAoVB8liLDMmvIW8YdbFvmGt7mQANQnsHHayWSWmCV
	 VvAgz9mF2T9wwm035vqf2tVH2WO/4+DE3SDUHv7R9HpGvsVEvsHiakjGgjBFzLTReh5+F
	 1tAIN9hFMTItPhCNZhoXXCSYr2uTdx8C8GED/77Hh5s0BVRvGhk2npF0Y7ZXSQ1+nCywS
	 +k9Tbf2ziumyzw6OrerSyn2XniWEZcXRvrLLEW1P4TqpKJMF0ogU+wzguf1l89MWkog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
	b=HweCf+Qqm+c81dk5LElj61I1GiNjMxKnfvFHYVc+IQ+9ipnpZdH3nqLBQbaFS4jmn34y
	 S62YVkqNl4x57lRA/VMPZyBdfK9JGcQrAISKioxDBfAelNLYWL9LNqoexTpI+FCxAWUSX
	 nxGFCNYO7uPrQe7zLj8AnWYspy5zdCKaCqEy/Pf6UOAD2T4uao7mpYILHPu2fa9Sc4RSl
	 z6f8BGq0I71UiKiRn9QcLKYzphghnDvEKOmF3kdDpq+hamxCculpFFOVILXKdYQn1DL3g
	 Sg/IwBBrEEyeFKH/Mc0bpFkGRY5CkkDn1sqU0pNGiFHx1xIi1KKQ/cG2vi8+Iyan8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v75j3moY;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F21B606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F21B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v75j3moY
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86621a2b4b8so2920006a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524025; x=1799128825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=v75j3moY5V5mhk4LjmVTluCcAcHEuB38EaSywGB6b/XeYKXeX2APx9g37ERFx1GD4y
         nZCKGIMptplaCi+Djq2ame/3lDUakehD5OirpKEW5gi1cFK7PuZYGRnCnAH5irabLte0
         xi8SByQTatEOTWiwhiyXSjoLJco4PLSvI2K4SGMJQLSOimGKoMN62YZF1e1stnXo9v0V
         NbsncC0v7bFJedDZeg7ycPdhi9QsxK8EWcy9mAwjsLoBH/MCioBwd9RxcL9Jo+s+lP2d
         gTqAqgOoXVBF/OPHQ1HqxwBpYFbLaQvM0pmzkUg4f9cuXR0Pf6++gbSpHh7kl2YIhTJB
         peqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524025; x=1799128825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=llpRDIF2eI5VyT9tlE4V20OjQVnr5obzsQUGnraXzSg/GMWZrtBNTBomVc5MSQBJUS
         wCsbgH9QdbbE5VZLsE+J+WiIKQRXQ0vR/PbsTbbEy3uu/f4FioFNLTKsKqNnWJx18/GX
         ggLRacDGA5eIwaKW2D+vNWoDgolM8J3bhWA++sEL/FV1mfOVPddE5RUpzlpT29rhk5Ne
         MeOKoJqgHufzzqmHf40I7pdEKC6ZWBUFRPxLdbZ2vSH7q7MGv8mALd2wqNQIdfrAKigT
         SlhOriwUqRtw+0FRMAmMvt7Vbvs+OgKncRdm9f8KcB5MCQohvn3vQhjba2tXmIVK9kCN
         8pIA==
X-Forwarded-Encrypted: i=1; AL+hErHKHXrHyWDsCPiXXnKU1QSB5aP+8ksQCOK4mpAslT6b7+6S2+uWuY+2fj90+F/Xal7McOVjz4dlQW9pFa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1tgOFv3stEZm3NfldJHlj1cqbGHTxuoo0PWXFHS/9YZc0yw/q
	KTby1wIK5fj4MXTisftRyByFlITwp0GFfY0tGErgdUEA9EUNOQmQXvnb
X-Gm-Gg: AZFdTZc7YeBM7K7b6PLkGEdSuMc6n/fyun2FWM0pgBzA0K8RmSHm+3Mw62PF9cZiWvH
	ngqEhhryjB/uJ1PRGu7jgOdpvkMBZgilkhv8+is5pbzJ7UPi5ttSS/51P7CLR8fEl8kL77AD7hK
	nOOyFPjAAyieopb3nxG/ibgeFGaZXf1/vLnAs37nLwox3VFuhGF6MP2MtwErsKsqk99P0Rc49zx
	PJA4gSBB7z39wYBApNaHBiVQ6ybnmjNSXu9V6JlICFosBRiQsUjnCd5vL/ps8Opp/CVtmVr0YDw
	EMiyKG+4gwbtXAAInjPxyh80tPpzFRcySuaBi+w4RjdnIeO2AdRkabiYS7SywnZkx7B6y4jzcb/
	U498iVZ4juh2rS16s/xWl+o4FI4bPvqCh8x2vyb2A+fwQ2kbKJavyKqy0t0+2HBoTiPgx3QzgvV
	VapXQ+JkPDDmvalVAzd2qJUE6uGcxoyfRpMBrJ90CrhRT+FoTaLM93Bg6OAZgmZp7y1MvUk/rds
	OWAf29l/v82F5L5MvIvAPbwToO9Olnj7O2+iAoAJZArZK3Dx5N+RLErtTEqeKnfI3kGY+Nl6Dp3
	dgXgUogcxHPtpzcZiOXW9210iL5bEm66K/O3IPjcGhagdAM9pwwf51StkL2IUhInOH8BEx+Ayen
	qBF6rH2zaHNjcZlRvMZEni++oVfREajEdc/8MzXcuuEJPJKJ/noYs/KT+MTA6FYqh1uZQCtisdx
	HeVUB7rpBwL+5g
X-Received: by 2002:a05:6820:1c8b:b0:741:fc07:b729 with SMTP id 006d021491bc7-741fc07bab9mr12359355eaf.40.1798524025275;
        Mon, 28 Dec 2026 22:00:25 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] mfd: ntxec: Register the restart handler after the subdevices
Date: Tue, 29 Dec 2026 05:56:23 +0000
Message-ID: <20261229060013.3907266-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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

ntxec_probe() installs the power-off and restart handlers and then adds
the subdevices. When adding them fails, the probe returns an error with
the handlers still installed. They use the I2C client, and with a module
also its code, which may both be gone when the system restarts.

Add the subdevices first. Nothing can fail after the handlers then.

Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with a test-only kprobe that makes adding the cells fail, and a
second probe. Before, it finds the handlers of the first one:

  notifier callback ntxec_restart already registered
  ntxec 0-0043: Failed to register restart handler: -17

With the patch neither message appears.

 drivers/mfd/ntxec.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
index 4521f38ec256..32cc6c1cf26b 100644
--- a/drivers/mfd/ntxec.c
+++ b/drivers/mfd/ntxec.c
@@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
 	dev_info(ec->dev,
 		 "Netronix embedded controller version %04x detected.\n", version);
 
+	i2c_set_clientdata(client, ec);
+
+	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
+				   subdevs, n_subdevs, NULL, 0, NULL);
+	if (res) {
+		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
+		return res;
+	}
+
 	if (of_device_is_system_power_controller(ec->dev->of_node)) {
 		/*
 		 * Set the 'powerkeep' bit. This is necessary on some boards
@@ -230,14 +239,7 @@ static int ntxec_probe(struct i2c_client *client)
 				"Failed to register restart handler: %d\n", res);
 	}
 
-	i2c_set_clientdata(client, ec);
-
-	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
-				   subdevs, n_subdevs, NULL, 0, NULL);
-	if (res)
-		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
-
-	return res;
+	return 0;
 }
 
 static void ntxec_remove(struct i2c_client *client)
-- 
2.56.1

