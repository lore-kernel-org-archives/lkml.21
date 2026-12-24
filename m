Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102958;
	b=Xroc0+5pXQ2wfZEftqG8O07Mi+IHR6XYAkYnS3a1telayqtnwgLaEo3Ttn8n4he0viZc
	 GxWwYLpq+k0FOrMCNMX9CLD+rj4YN2Az6efC4Yx4UQD8JMzc7hSRaQpQGg1OpMsD48704
	 V5XLT/xJT3nbsz/7jM9u8HE/yjq44f1/Hw5wRgZhwwM8U0ilNrawmUZN7JpXXNFTyVUfi
	 VRVfLCcgW4GivAM6Ankx8LL8ACXKRNiEsq5ruaEmE9MOHp4hEAPPkxI4SuSSnBNwnyoGy
	 jLn87977UF5Ifm8z7yKm2bBg3zY4OHT0Ds5VWrc/85OpKOY7M177t0/75ksiBVCUT7g==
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
	bh=GLZxjyqKXR6O4zoJ/HbbC0PKRXDcG3U3fx3q1iLttLo=;
	b=vRDl5bJAJ4EI6FuGcC505vrnyTyHUP02dKVjNu0ZG3q+bC25Y2gnrGEwmLf1OzPVFGO1
	 u/ndvfa2Xi2BmqydyLA4K7o+lH0jQ16n07uT63Uzgbfk0lYt90fp+m1/0lY0o2V3XI6ta
	 qg+cMCYJX+TMEzTGdDG5LExlAoCQu5EIGovPkaCX94eFD9c1wor3Ew2hz7/+1w7GB8HHi
	 We6Z+u3tBB9gIJEzcY867nUS3nrDvB7xwMcrRrr1EQwU/bA4d9bqo7qsMCH49FWestXWN
	 rs+WWBL1ImWQfZIA7lIP0jPnCU0Pi13y8ix8+WkaiQkmRFHJS0UOCns4yx+oFkuQAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=TmiDGTVS;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38864606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38864606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=TmiDGTVS
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 6D915240055;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 6D915240055
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102949;
	bh=GLZxjyqKXR6O4zoJ/HbbC0PKRXDcG3U3fx3q1iLttLo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=TmiDGTVSKtIRnIbaqrjcnHs8YtYW3habJt03gy9HEUEJ0j+u9r4KPgzxTt1Be+KT/
	 I/dygAj3EbWqQlnU3Pkusbl+R92gLntN3fGB1bMjvkC+7DFYtIUJv/gW6ilDZ5q1Ep
	 jGPXotv80W7Lmhvdby3xw0cikCAepDQL8pYu0oke8CPQemIa4NgY5A2s6nhq12vJ8Q
	 3njfPKO91AYZoVKZnm4u5POw7csmXtXDTnjREY4GdZzfLk9WgSz0QH5BiL6FpPfpUr
	 6RMQhrmnWZFsx8avmZ6RMeiG74KtIs2EYbgm+DAPSMfheemf6JHL23qsyEP2oA9lDT
	 r4YFtTOUtXWPQ==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
From: Evgeny Bachinin <eabachinin@salutedevices.com>
Date: Thu, 24 Dec 2026 11:53:10 +0300
Subject: [PATCH 5/6] optee: signalize about shutting down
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
Message-ID: <20261224-optee_fix_reboot_hangs-v1-5-f6445b1e28bb@salutedevices.com>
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
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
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

New optee clients or currently running ones can hang in
wait_for_completion_killable() or in optee_notif_wait() (during
TEEC_OpenSession), because such clients appears (and added into
supp->reqs inside optee_supp_thrd_req()) after the optee_supp_release()
completes all entries in the requests list leading to optee_shutdown()
and these clients stuck.

Patch handles both flavors of clients:
* Signalizing via shutdown flag forbids appearance of new clients.
* Checking the shutdown flag in optee_supp_thrd_req() under the lock
  guarantees the fast-fail of currently running clients with respect to
  optee_shutdown() cleanup in optee_supp_release()

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
 drivers/tee/optee/smc_abi.c | 3 +++
 drivers/tee/optee/supp.c    | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 282faad21eba83ae28986aacf01bcf73adb2d545..55f9bafae887c322ac3af4e6d815548a6699d38e 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1542,6 +1542,9 @@ static void optee_shutdown(struct platform_device *pdev)
 {
 	struct optee *optee = platform_get_drvdata(pdev);
 
+	tee_device_set_shutdown(optee->teedev);
+	tee_device_set_shutdown(optee->supp_teedev);
+
 	/*
 	 * Force complete all pending, every already queued and in-flight
 	 * requests with TEEC_ERROR_COMMUNICATION. Secure threads stuck in RPC
diff --git a/drivers/tee/optee/supp.c b/drivers/tee/optee/supp.c
index a5014b33355d91915332309e88c77a5f0ec5b6fd..5b2ca5f79bed3b9c0fb32005546b742ccbbb2979 100644
--- a/drivers/tee/optee/supp.c
+++ b/drivers/tee/optee/supp.c
@@ -104,13 +104,14 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 	mutex_lock(&supp->mutex);
 	/*
 	 * Return in case there is no supplicant available and non-blocking
-	 * request.
+	 * request or shutdown.
 	 * Protect w.r.t. teardown paths (i.e. optee_supp_release() invocation)
 	 * when all requests from request list are completed by this point.
 	 * So prevent the addition of new one, otherwise leading to infinite
 	 * wait during teardown.
 	 */
-	if (!supp->ctx && ctx->supp_nowait) {
+	if ((!supp->ctx && ctx->supp_nowait) ||
+	    READ_ONCE(ctx->teedev->shutdown)) {
 		mutex_unlock(&supp->mutex);
 		kfree(req);
 		return TEEC_ERROR_COMMUNICATION;

-- 
2.34.1

