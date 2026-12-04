Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358096;
	b=rYxQi+0qaofxxHUQFQQOZGybehZDURqGmUUMsN9Z6F6CTTgVKRt5IYY4io5fERzpkPzV
	 FMLNLEHaux3EakOoC5OhIgXRpJrhrI30qe0m4CHXF+5BX5hS2brpiqRntVj2BSOE23u0Z
	 lkyGRT5aBb/DfWlZhKPqVc30Q4O5Ww+Qp0qAHQIDZ3O8C9a15Q07mCxL5x+8NefYF9asz
	 sXP4WjkJ4Rr1IxXM3oS6rNgRPuKJfISR9TkrdZkbNN3Lp3I6yHOPfnBndX482eqHOSWk8
	 lQ3zYtbrslbUHeTf44x15tpR3dhPCoTvtqbSmbn5RRzFYbLJTTpkCZmKEVg4uh/jihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358096;
	h=DMARC-Filter:DKIM-Signature:References:To:Subject:Mime-Version:Cc:
	 X-Lms-Return-Path:In-Reply-To:Content-Transfer-Encoding:Content-Type:
	 Date:Message-Id:X-Mailer:From:X-Original-From:Received;
	bh=iTSyFJKj/fOI54sPQukvmFoSPwxbw9/2ia5FtsOkqAE=;
	b=grAeeYyEFXpomgAG4fUlIhRTjA+7husmgyd1a/b4d4i6empIft7MMjvrQy8cARGsnrVF
	 AQpLoIAaulUAW53Fe59KpX4Fytoz1nZ61uRbOK+YjVHXgCJ6els8TrdxowLYpM3eZlr+5
	 SbaFmXI87irNzSeL/tq9XVUX32b9EMovHEtpuX5PoPyqbbMMOmaXzGesyz/CWbxgMCMkm
	 TGArsRiqavs6qJxDcKkAYdV9qM1Ygk8VSaFJeCKhIoNpGjiFR+zl0m5hTYDzDwxueq+4V
	 NwT9r7u3fP+sQwUyGhXxylZHSMt/1CJtLMfBeEExRGpRtqapX9qqD+ZVlJByWlTL9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=bHXmG1Lu;
	arc=none smtp.remote-ip=209.127.231.30
Received: from va-2-30.ptr.blmpb.com (va-2-30.ptr.blmpb.com [209.127.231.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA0606A69A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AA0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=bHXmG1Lu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358088;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=iTSyFJKj/fOI54sPQukvmFoSPwxbw9/2ia5FtsOkqAE=;
 b=bHXmG1LuTpdPVX1wyCIn2WT5RLU2kGH+musBM0EdOPATwHnGWyERuVFSPdXkdbughlEVmE
 36SaaSXC0N+rWa3zCQbaaCW0xsa8s8v7SVFYQYRy6fjRdRWifi1sgQVx3SeZnRDIkDvtWt
 XPMiXScstSRLKaIemN5Q9UlpuzdxWl+oeqxB5JJfxJi/bKp8evXZA/41/BBXTQ60/YsULT
 tGm+AQzIz7tCP36ezzvm7/5+Y3MiSuSB6PuhCmz/xV0vrzp2J0KBA5D//q7pEeLiJOtGu5
 UullSSCapJEtqNlhOhFaFBpuvs/w6iY+zAPHgJoT6dhKX2SXwYQrrT+3ss5XaA==
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
To: <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 04/13] platform/chrome: Allow transports to select EC IRQ flags
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, <chrome-platform@lists.linux.dev>
X-Lms-Return-Path: <lba+26b123fc6+ca99e5+vger.kernel.org+yang.wang@deepcomputing.io>
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Fri,  4 Dec 2026 12:21:02 +0800
Message-Id: <20261204042112.2985112-5-yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:26 +0800

Initialize IRQ flags to IRQF_TRIGGER_LOW | IRQF_ONESHOT when the EC
device is allocated. Use these flags when registering the interrupt so
a transport can rely on the trigger type configured by its firmware.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 drivers/platform/chrome/cros_ec.c           | 3 ++-
 include/linux/platform_data/cros_ec_proto.h | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec.c b/drivers/platform/chrome/cros_ec.c
index 81631b363402..5c2ce6b74975 100644
--- a/drivers/platform/chrome/cros_ec.c
+++ b/drivers/platform/chrome/cros_ec.c
@@ -63,6 +63,7 @@ struct cros_ec_device *cros_ec_device_alloc(struct device *dev)
 		return NULL;
 
 	ec_dev->dev = dev;
+	ec_dev->irqflags = IRQF_TRIGGER_LOW | IRQF_ONESHOT;
 	ec_dev->max_response = sizeof(struct ec_response_get_protocol_info);
 	ec_dev->max_request = sizeof(struct ec_params_rwsig_action);
 	ec_dev->suspend_timeout_ms = EC_HOST_SLEEP_TIMEOUT_DEFAULT;
@@ -247,7 +248,7 @@ int cros_ec_register(struct cros_ec_device *ec_dev)
 		err = devm_request_threaded_irq(dev, ec_dev->irq,
 						cros_ec_irq_handler,
 						cros_ec_irq_thread,
-						IRQF_TRIGGER_LOW | IRQF_ONESHOT,
+						ec_dev->irqflags,
 						"chromeos-ec", ec_dev);
 		if (err)
 			goto exit;
diff --git a/include/linux/platform_data/cros_ec_proto.h b/include/linux/platform_data/cros_ec_proto.h
index a1ccecf5e1f8..6307f520db55 100644
--- a/include/linux/platform_data/cros_ec_proto.h
+++ b/include/linux/platform_data/cros_ec_proto.h
@@ -111,6 +111,7 @@ struct cros_ec_command {
  * @proto_version: The protocol version used for this device.
  * @priv: Private data.
  * @irq: Interrupt to use.
+ * @irqflags: Interrupt request flags, defaulting to IRQF_TRIGGER_LOW | IRQF_ONESHOT.
  * @id: Device id.
  * @din: Input buffer (for data from EC). This buffer will always be
  *       dword-aligned and include enough space for up to 7 word-alignment
@@ -181,6 +182,7 @@ struct cros_ec_device {
 	u16 proto_version;
 	void *priv;
 	int irq;
+	unsigned long irqflags;
 	u8 *din;
 	u8 *dout;
 	int din_size;
-- 
2.43.0
