Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102958;
	b=a8NGfB+svHitANVxV2Wi4Gg2cTuh/ZOVSFA4S3GPDHmo4HEeESl7sfFqtSHwseMAXM0j
	 BGjpVek/EoAl1Pve0vXdHVxqzri7x608t14zA7YZkbBO84kD8iwl/liw0nZwZuBWNvoj2
	 5o/AkZVOs9ELps47JK1JfIqFgML2biXaldR+Ncayi/iZETEIyecGzxlL8qQomyAsuvzhZ
	 mXnHM9hgROkSBhfCwbPdSLrlqE/QoMkQcbrGIXy9nxVxEgzMvozrYb7COxUzGLrOB54dE
	 8M22nqohbISsYUbMIivmJbkbliodHzKORxDy5yx/gKbqyWBXaJc0/ple6zcbgCismcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102958;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-KATA-Status:X-KSMG-LinksScanning:X-KSMG-Message-Action:
	 X-KSMG-Rule-ID;
	bh=0YnmLWpz5vNYBn582NYYilh7WNeDqO1ycTVNtm8S/8w=;
	b=en3Jw0qTXXIezuTW17JI4IpaqJGHMdInZvC3cQrodW36wzc6UKIi6Dc70QKE0tocZfY2
	 sMeWIy47BWMwJvdj/kxjwiBBGXZBDfOrfLMYBBnpzQyIsmsC3B6ESjGUxRH1QIrNI9jHy
	 gjyh+TaITCIM5wP2UwxldICOqIlmAweZmg1N04jbG7zk8pjjogE6akO2AMmK990A9Rlxp
	 moXGmJF57u2wz57868ov0jTvYRBwHeCbOvFvFHL2WDSAP9qQNbQxvzK0Fvxb/mA2Z0Hdc
	 a5tJO6dJ0tmy24gfOPrl2Z0z71w7h0lA/5/LlMBplyMqTP0FJQ1bc/mvG8DU63tEjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=hM1aeYvV;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81391606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=hM1aeYvV
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id B87F6240056;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru B87F6240056
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102949;
	bh=0YnmLWpz5vNYBn582NYYilh7WNeDqO1ycTVNtm8S/8w=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=hM1aeYvVGE3ZVitT8hWz7D+mGsF7yxKqnaULwErbPEiD67xox+EdxzkVZ6OmI/F++
	 +0bWwvzYW09A1z7iY8FawUSSz2EuwTzDmxEf242MoDU7ZbZIuDQuXit4wdq/LGu1Zx
	 qnGvfAxtr7ZN5uckl3D0MadA+MhyK1grTpvE+KnlHOSZBQZE+BiP3GgGdFPXHbekIw
	 geF5kbwaOUw2xiKI9io5ySucJiJB3XmhH3uGib07cicP0/uQZs4pj5jzlHfB2nTM4J
	 JKYrgYNbynVuYfxt+iPxdLYidV7o80TNp+z1ymPEAKy0h2Dv/u0UAwfxwCjXnd5C//
	 8CRnflxggUu6Q==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
From: Evgeny Bachinin <eabachinin@salutedevices.com>
Date: Thu, 24 Dec 2026 11:53:11 +0300
Subject: [PATCH 6/6] optee: stop publishing a new supplicant context after
 shutdown
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-6-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
CC: <kernel@salutedevices.com>, <evgen89bachinin@gmail.com>,
	<op-tee@lists.trustedfirmware.org>, <linux-kernel@vger.kernel.org>,
	<rulkc@linuxtesting.org>, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {diag_burst_silent}, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5

Patch fixes racy publishing a new supplicant context between
optee_shutdown() and optee_open().

teedev_open() checks shutdown under teedev->mutex, then releases the
mutex before calling desc->ops->open(). optee_open() then takes
optee->supp.mutex and publishes optee->supp.ctx = ctx without
rechecking shutdown.

Race:
1. Thread A: teedev_open() passes the shutdown check,
             releases teedev->mutex.
2. Thread B: optee_shutdown() sets shutdown on both devices and calls
             optee_supp_release(), which drains requests and clears
	     supp->ctx.
3. Thread A: optee_open() acquires optee->supp.mutex, sees !supp->ctx,
             and installs the new context after shutdown cleanup.

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
 drivers/tee/optee/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
index a52c1f498b9966532cbd1a37b37f5542ac57cb78..27ea36cd92e5090083807d509a6e161c1abb99e4 100644
--- a/drivers/tee/optee/core.c
+++ b/drivers/tee/optee/core.c
@@ -133,6 +133,11 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
 		bool busy = true;
 
 		mutex_lock(&optee->supp.mutex);
+		if (READ_ONCE(teedev->shutdown)) {
+			mutex_unlock(&optee->supp.mutex);
+			kfree(ctxdata);
+			return -ENODEV;
+		}
 		if (!optee->supp.ctx) {
 			busy = false;
 			optee->supp.ctx = ctx;

-- 
2.34.1

