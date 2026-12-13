Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189318;
	b=mhwcfPV9/FDsShl+IybU+efCHon1TFn1pXF2Prar5xCHeHTi/LvYIKS35BWw0ct/kM9g
	 1ymwtSjy2B1hP9Abl+ADEJfbc5FXcH7DjEi9Ctr/mnLfyGlyzeAbIw8M9fe535wB8qywc
	 jT2J9TOvQwFnmTk+qlahbhDrapb6NOkOYDVAax3L9o73LQf+H2X0t3GO+snSv7ipLkBw9
	 8Cew93Y7Y6jQ05B5UtkCj0Yw4dNv/H+qSI1xDM4Ilsdw3MTKTsKt+27djZflzrqHhq69n
	 cOIPH0+RNQLscwplxy5Usi6rOAi3tpObq+iDq79tTwSsBe2Rk1u3ehFml4cA6okPBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ivA4gvmYQ9eLVRMkbc+ajjCm6Vg3Oel0vVIJN835xc4=;
	b=A3YonCcSkBT0juoAOelYf0dTJ88YAdb3urka7g4qF9DHJ7XoaUVF3tuAvq+XjmVk/d8j
	 +bp4lwHaeFip+V0O8EhCM8rk1pxn5iq9hH9NEP/7nkI05ljCF7mqp6AuUNaFjvqkIoT6w
	 DuJeRbYSS031XCwzgOpDbEf0qSjXqMMQ8PolHN9Kds9itHwnVylPsNfvHcBbqt86sQCiM
	 oPzU8IMSmxcSGvoaWc4uNqxeBuSp2x16Mcmth592rOtxs1clGsVim6Mct484T6RPsTLQU
	 BmVsPDOv7aH3u+yAb/V/1WMv/xQxi/Yq9zKec5LBCcGEuEtyamMWA7rXerRArSUrztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XATQnjRn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF09606A32E;
	Sun, 13 Dec 2026 19:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF09606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XATQnjRn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iv
	A4gvmYQ9eLVRMkbc+ajjCm6Vg3Oel0vVIJN835xc4=; b=XATQnjRn/ziUuut443
	oBgFR+Da0QrPCcnHwgMababuUKOGdAckBh2EVkD/v+QZDfcduxPjXWjxszGwstZy
	2rlbSsXYZQCb8DknSW+VLBAy7ts/kbZQ7SxmQYy6YY2fvqPtMotgJDKLEqKsunpU
	eKX8xGg7X44AgEeZyTJocPxYk=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7q67h5rhzLFOA--.13626S2;
	Mon, 14 Dec 2026 03:15:07 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] soc: qcom: apr: install the callback before probing
Date: Mon, 14 Dec 2026 03:15:05 +0800
Message-ID: <20261213191505.29233-1-zy349931@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_7q67h5rhzLFOA--.13626S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF15WF48Wr1xZFy7trWkZwb_yoW8WFWUpa
	1F9a4YkrykJF4fAr47Zw48ZFy5KFZ3tryqkr97Gas0vw15JFWjyryxtFWjkrWUZ3yrAFy2
	yws5JFy7GFZru3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRnNVgUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RtMUWse7rvq3QAA34

apr_device_probe() sets the driver's callback only after probe()
returns.  A driver that sends a command from its probe and waits for the
reply therefore never gets it: the reply arrives while the service has
no callback and is dropped.  q6apm does exactly that with
APM_CMD_GET_SPF_STATE at every boot, which makes it wait for the full
five second timeout.

Install the callback before calling probe() and clear it again if probe
fails.  The drivers already tolerate an early callback: q6apm stores its
driver data before sending the query and ignores callbacks until then.

Tested on the Xiaomi Pad 6S Pro (sm8550): the reply is now delivered
while the driver is probing, so most boots no longer wait for the
timeout.  A query that races with a DSP that is still booting can still
time out; that is a separate problem.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/soc/qcom/apr.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 028e57bfa..2d6741137 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -344,9 +344,16 @@ static int apr_device_probe(struct device *dev)
 	struct apr_driver *adrv = to_apr_driver(dev->driver);
 	int ret;
 
+	/*
+	 * Install the callback before probing: a driver may send a command
+	 * and wait for its response from its probe, and that response is
+	 * dropped while the service has no callback.
+	 */
+	adev->svc.callback = adrv->gpr_callback;
+
 	ret = adrv->probe(adev);
-	if (!ret)
-		adev->svc.callback = adrv->gpr_callback;
+	if (ret)
+		adev->svc.callback = NULL;
 
 	return ret;
 }
-- 
2.56.1

