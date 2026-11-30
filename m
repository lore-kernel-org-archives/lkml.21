Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015335;
	b=DAwdAgP917feDom0vg7JLHRTmtNVobsGnTcj7D4ja0+un84wZTnYuovugx40rEzr1wu9
	 lDfF9ED3GYAAwsXYNhvbxGGDSN7IbP1SNdmSc0trzQXTyMsO/1SER/0igftG+g486RzTO
	 eidbMrgqYUvsvvF9zxBmPHT/nUzVj7g0rY0GB7MXT4Gye0NN1w2UIpOQf/AgwKpJ5/ivR
	 SQ0zcncrfpk2O9WLwTeesyNoEAG0N9p78tsH6Eh2GiraGIw7MI5SDijFZlqBwTmagZwxn
	 oNR0KdgrFVsm1gXmfikgDIkkcxZkjPoglfN7SYbqvHMtpLWkoAP0rM3EfsSIkU86B1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mbs3AQLYjhnCA30hqPUoANggSZGBWZ2CnZ7Lv8v8Y9w=;
	b=UwZLiNOH//BgyoBZZSWnQNinWzXX/wRPYesGDkUvPX6MsNOC2GyiOrSKmSTI1Ufs6l9Y
	 1OmIXrAu5AJ4yQ9v6c/TsDND/OP0PrUgRdkEYj+ZOYCl/u2TuZ/alc36oLnHa78jWp+vr
	 bjokWDGhnls7E6zAjJ6JO9AfwHkowvVFlEuf7wKLeUCqRkYif/CUwOvRrdzjwsZSdTRVy
	 iynnmyy8XucI8iYSlnnJqrB0EJISAYxEkHr7/lot7WYGCSyy8s8pzGzmrFkPtO/PDn646
	 HipYq5euWiohWAToEVmGRMJSkkRB13ZpYCeEbUOBKaWMBrlCOIKJFfkkJxIcNwh8ffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g6nznH/4";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FCE606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7FCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6nznH/4
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so17213475eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015334; x=1796620134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mbs3AQLYjhnCA30hqPUoANggSZGBWZ2CnZ7Lv8v8Y9w=;
        b=g6nznH/42/fae1ZlgRMNwJYgyiRFqeOi2cNn163ld5BdFY4rt1Zgv89oB9K0WU/Ztp
         fu+tCmWVP23/7AC0oobOwUJSBGPi4Dl3J+p2PTJQwmPKKWxnrtDq3dhc1wL3/xlBa9Ab
         1mrqMJWgdj5ogasid4luBzbTt7S5fVrJwdTt1KyZP3415gRNSjWR8LxYrKa0B92kqIj/
         RC5gjR00CkJ/Du3fyjGs5S2W6BtAootrQ5hxW6LSAqG8yorf8WZR74dT6vQCZx36h4Ek
         uDhe2/eKsgw2ung5iHnGVzWoH+zLsMj1bLQtTS1e8o0Kl9694VvgjiEgS5gvgCTH8RHm
         3QYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015334; x=1796620134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mbs3AQLYjhnCA30hqPUoANggSZGBWZ2CnZ7Lv8v8Y9w=;
        b=Ww0j4O3zYgPkcqv1YFl4tIYb7VBDQ1PVAJjRfdiaf+rjdsWUibp74T6FsncXXp7F5/
         kVejKAGphMXkNUXcwnjpEbZwUENZRofbmNotwqDSwxf9Q6lmvq07Tm4PpMCzISP72d9d
         DFnaqA3ikI1E62wQcEAdp1j7s8hZ5RA1awite2DP/f7hYNNI3h6yCYRJdWmJG/XtX++z
         Q83BdD+XKTHwgmRgLKHhMTrYXwz1BFaCcymJoFBJEtbj9T4FBbDswCSouwfOTTdMfeYa
         0b+qfXA7oG8uu0MimmIHC7qoO7+NEEoXGggSiw90+hlhR4mNeiM0otZFvMUSAx15V9it
         kViw==
X-Forwarded-Encrypted: i=1; AL+hErH5AeFbnLQco3zSmRS9k58a/KSqNiZLfr49qW3csJFSliCvQhT9QpoObMlmUU17l3KSWDbDsuMWIsr5wQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z81NqhFFW41Do3QejIHizd9C1jL4Q9qK6PYyAU98SRQNmtclrfy
	418+6Vxdj7XBukguiUBoxkJOIRjOwU51MyfJViErxeSFYeSJBTnIdJHN
X-Gm-Gg: AZFdTZc9XR6jwea4f+o8+cAdaoQnkqOvhPYP/lUCkhYMlun2sEP1/G8QLc3LPHVvNjS
	hdSPFlTSI5Ouh13rfZ5ZTNXMAXWruZUm2bfF/u96G6hxGgbiZuhWF1vPB2RtVnFgIyEBgI0V8/E
	4ji1qYgbcTuIESdjbeNRmt2jxwtRfnPgXAllUw7xgK+yWMuWByhigB/GbiV5TqhUAPsADLRU3O2
	JCvPjNVTwEn2RwSYHTp5QSKNgTQ+fQNWdQj83xV7z7dR+tQCSZR4BflCyBB3yev45xf6TBokGVf
	tasBoZpiVkI6O7bijQhy+ugd8Q4tyNJsrq3sHIwaCMxaOG0V9TQDGIoFEDoqGA/gyrX3kccoIq2
	DlRach1gOHjwVFcfdGUIG4OPrr6GJFUgVJpMaVnoOPxKo1VSOhWeHMeOfhxV14u7GYmNoZM1DNr
	yga59JhihOGFfZxWQtdMTmMHCCtvC4nrlZY+1lCD2AbA+UEZtZUr4OdD1aGMNbKOIN4+jXr1kOa
	FkpdBoFQxt9gOUxb7yPGMOSL7LB8Ab+/BWdC6nMzFjjOhb1M51hAVIPpMF33aZBo2L4DYIx/TlS
	rQK6OH/75TofWbvbhlHEME6813zXHW0CEsal6L1cQiWTNTo=
X-Received: by 2002:a05:7301:488d:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-3856f85220amr34227271eec.17.1796015333946;
        Sun, 29 Nov 2026 21:08:53 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm90637897eec.16.2026.11.29.21.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:08:53 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: mapphone-mdm6600: cancel delayed work on probe error
Date: Mon, 30 Nov 2026 12:08:48 +0700
Message-Id: <20261130050848.688913-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

phy_mdm6600_probe() queues bootup_work before it can fail, and the
status IRQ and runtime resume queue status_work and modem_wake_work.
If a later step fails, the probe error path does not cancel them, and
they can run after the devres-managed ddata is freed.

Cancel the three works in the error path, as phy_mdm6600_remove() does.

Fixes: 2ad2af081622 ("phy: mapphone-mdm6600: Improve phy related runtime PM calls")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/phy/motorola/phy-mapphone-mdm6600.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/motorola/phy-mapphone-mdm6600.c b/drivers/phy/motorola/phy-mapphone-mdm6600.c
index ff364a990187..9f3a81992c0e 100644
--- a/drivers/phy/motorola/phy-mapphone-mdm6600.c
+++ b/drivers/phy/motorola/phy-mapphone-mdm6600.c
@@ -624,6 +624,9 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 		phy_mdm6600_device_power_off(ddata);
 		pm_runtime_disable(ddata->dev);
 		pm_runtime_dont_use_autosuspend(ddata->dev);
+		cancel_delayed_work_sync(&ddata->modem_wake_work);
+		cancel_delayed_work_sync(&ddata->bootup_work);
+		cancel_delayed_work_sync(&ddata->status_work);
 	}
 
 	return error;
-- 
2.25.1

