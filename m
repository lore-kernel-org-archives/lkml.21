Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102958;
	b=3/q7zmbUAD2QhVe5MwxdJE6i4Ldzl3Qjna6epXKzE+rGGyhECElij8MTvEABotOd/olf
	 fttAxsffxC2fRGIRoVcizk5e1HdNBxu4zb+McH4AZW0RIotfRN1GNqTt0FDpCDlMktNb8
	 W3br0kfYeEsnv2SvUwH1xri0cvP18ojyXXm9hGjb1AZJOcOl2OrKZH7QBGR97fBjk8c2u
	 QCk0xBzv7HFsltVVdDTwb2uj5iWjAyhN8YcUWXVrDcpx0fpc2ANcrRiG/fWdf2u60JWas
	 tjjreewK75eN94HPAkF7LUNInc2quvM5YjiUN4ZI/lUIooRlOuG7TkU2fELSbZ+8p3w==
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
	bh=PVppLxFj+0dobrhylyMYwo26K3Wkh87OwYk0FHnJzhw=;
	b=2Ap5FKtUlfWKBo8ns7+Y6S/V6MpNFFGNH4UBuZLegPTUp1s2QyzvxjSOu/hGFeZilPOJ
	 ZflaQ2N/9uj6nf7CZAKtsOBKephQIg8OZNO7X2Q3Qd0J+SE5miXhin/3Gq5mDfzWIuKM/
	 XGlLToo0hANcxkdlApjRJyQsqJBS59qusnNevhSPoU/4p+OAPhWSASpoIXPOovsjgCQxF
	 oD7blV9twwOOS18PR8V21o7q8qE/djLh3bSWoEQsLFllOfs8czquLWGcEo5CHhAwNpTEa
	 TkV32hJjTMIehg0VjPmaNAAjb7k41YVfXowuYnnxd6YtmF7XhZ7CJK2du/Rc1P6iPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=e0pQckoV;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7A2606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=e0pQckoV
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 1D4D1240006;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 1D4D1240006
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102948;
	bh=PVppLxFj+0dobrhylyMYwo26K3Wkh87OwYk0FHnJzhw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=e0pQckoVc/VdU+cQibiT8hMRvzFb4BP+HbG93/gUnTGfwvBsAIE30P4Dqr/8QN4gZ
	 NSTt2wenBxPW/aVkoqeVKRlBm1nKa6jr+kXqwe/JZeegL31+UHMXhRs1NNt7jflPSO
	 KYjPdl5Cmh4kN9IsPXv8EBenGFG3bunsWPkzfG2eDnjjr8Q3V8CTiSOk7mf4UQ1WGO
	 VcHCD5mc5K1UmpOMGfHYEDbYnpxT03W1Homtp0UhyiQTghfVKVITWYzqmQFGuUC7Jk
	 JRTY0JT9TIKc7UYc8Dmm9LER7CHVUibz+iw5xcgVhnpnYFn/na/+aH8JxwR4sxg+l6
	 obdlJnL+fYQ3g==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:27 +0300 (MSK)
From: Evgeny Bachinin <eabachinin@salutedevices.com>
Date: Thu, 24 Dec 2026 11:53:06 +0300
Subject: [PATCH 1/6] tee: optee: close race window with supp.ctx on
 teardown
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
Message-ID: <20261224-optee_fix_reboot_hangs-v1-1-f6445b1e28bb@salutedevices.com>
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

Race is between
* the check (!supp->ctx && ctx->supp_nowait) in optee_supp_thrd_req()
* and teardown paths of tee-supplicant or shutdown in which there is
  invocation of optee_supp_release(), e.g. during closing of
  /dev/teepriv (release() callback from tee_fops)

Thread A: enter optee_supp_thrd_req(). supp->ctx points to the valid
          context.
Thread A: check if (!supp->ctx && ctx->supp_nowait). Preempted.
Thread B: enter optee_supp_release() and everything necessary is
          completed and cleaned up, including supp->ctx = NULL.
Thread A: Re-scheduled, new request is queued after optee_supp_release,
          then client waits forever on wait_for_completion_killable,
          because nobody ever completes it after teardown happened

Patch drops the lockless fast-path and evaluates the condition only
while holding the lock.

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---

=== Reproducer

1) Apply modifications, like pseudocode below:
* drivers/tee/optee/core.c:
```
+int optee_supp_race_test;
+
+static ssize_t supp_race_test_store()
+{

+    kstrtoint(buf, 10, &optee_supp_race_test);
+    return count;
+}
+static DEVICE_ATTR_WO(supp_race_test);
 static struct attribute *optee_dev_attrs[] = {
     &dev_attr_rpmb_routing_model.attr,
+    &dev_attr_supp_race_test.attr,

```

* drivers/tee/optee/supp.c
```
+extern int optee_supp_race_test;
+static DECLARE_COMPLETION(supp_release_done);

void optee_supp_release()
{
<...>
     supp->ctx = NULL;
     supp->req_id = -1;

+    if (optee_supp_race_test) {
+        complete(&supp_release_done);
+    }
+
     mutex_unlock(&supp->mutex);
 }

 u32 optee_supp_thrd_req()
{
<...>
     req->param = param;

+    if (optee_supp_race_test) {
+        wait_for_completion(&supp_release_done);
+    }
+
     /* Insert the request in the request list */
     mutex_lock(&supp->mutex);
     /*
<...>
+    pr_info("waiting for supplicant response\n");
     if (wait_for_completion_killable(&req->c)) {
         mutex_lock(&supp->mutex);
         if (req->in_queue) {
```

2)
adb shell1:
```
echo 1 > /sys/devices/virtual/tee/tee0/supp_race_test
client_application
  <... hangs & is not unblocked by kill of tee-supplicant ...>
```

adb shell2:
```
pkill -9 tee-supplicant
```
---
 drivers/tee/optee/supp.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/optee/supp.c b/drivers/tee/optee/supp.c
index 06747e90c2309b8a27cfc2e68cb29cdd4a4c0412..a5014b33355d91915332309e88c77a5f0ec5b6fd 100644
--- a/drivers/tee/optee/supp.c
+++ b/drivers/tee/optee/supp.c
@@ -91,13 +91,6 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 	struct optee_supp_req *req;
 	u32 ret;
 
-	/*
-	 * Return in case there is no supplicant available and
-	 * non-blocking request.
-	 */
-	if (!supp->ctx && ctx->supp_nowait)
-		return TEEC_ERROR_COMMUNICATION;
-
 	req = kzalloc_obj(*req);
 	if (!req)
 		return TEEC_ERROR_OUT_OF_MEMORY;
@@ -109,6 +102,20 @@ u32 optee_supp_thrd_req(struct tee_context *ctx, u32 func, size_t num_params,
 
 	/* Insert the request in the request list */
 	mutex_lock(&supp->mutex);
+	/*
+	 * Return in case there is no supplicant available and non-blocking
+	 * request.
+	 * Protect w.r.t. teardown paths (i.e. optee_supp_release() invocation)
+	 * when all requests from request list are completed by this point.
+	 * So prevent the addition of new one, otherwise leading to infinite
+	 * wait during teardown.
+	 */
+	if (!supp->ctx && ctx->supp_nowait) {
+		mutex_unlock(&supp->mutex);
+		kfree(req);
+		return TEEC_ERROR_COMMUNICATION;
+	}
+
 	req->id = idr_alloc(&supp->idr, req, 1, 0, GFP_KERNEL);
 	if (req->id < 0) {
 		mutex_unlock(&supp->mutex);

-- 
2.34.1

