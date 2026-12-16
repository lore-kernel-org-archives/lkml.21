Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382211;
	b=D6NhxLCbghkw5wuT9etUaUmvFJ9m+n6/YNnEdY1zUZnMF6WFlelWhLii4YeYu4AF5EGO
	 fapOt2e7GOewPUYQ8AvZ/0M1lMVwV27fXSH5P9O0bOCgZ10IoF/x3oYhcCvoPn2Rhyknq
	 RcuPx71xfdYinnTvZt8m1J9cL3A35bmnTc32Gjtl+zSCLTwVI0V+STeBWe7wn421QslyL
	 mYBIHzmtOmQOtOP5t67Q6x45d1dx1ThX5ElrcsjHh3lFECKTssKmeHfs+j1W+/4qGA6Xq
	 jbmyG1YeawS0IMNOYcgPHmsnnGOwgs3x88iMGei0YsO3RprF5y+py2sVapwKVmpjeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
	b=o+U/Uyv/xfUeldT8Ds6iIOjUIN87IW7PucUad7NWEdFzkcixu6P0ffrUqXHWkny5PPZe
	 b5HJM49N8nMdPPnHg0Wf0md5Te0IBpyXB1UwiK6qpCsmlb/lWPw9Cbdsm8XtUe2S483an
	 GCRvnSrz4jfzlGq19kNWlmUADupmES+lFgxp0ZprAKPGbhtsnGbbdxf7JTbojGYPPtZbH
	 29z5zrm8Nq3xBDTc4UHAImAEudbuF3NzQKHhanQ7mAMBKeBvsBeeAQhiZiHQ8o+2PaiGG
	 mtXSGSJoRLU+1Z0av2AWirL+uo3bPhqp74VsqJOI3a+tfKLECtNetwer5gQSPIC+rCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzw6zmep;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7F2606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzw6zmep
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4d3dc583029so872661fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382210; x=1797987010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=mzw6zmepR9fZ01eGVThzgJbhztTz92hcDz/enuJiTRKcwT1iJVE7jljMw8F5pIrnWE
         TTs5wlc4MHhaPXMLKYLSI6FR0eEdOtg0mvknyms7pe7ZKF4/FilD8pVeRE8cBM6OR9ky
         csk63gZavC1C2q4ZmZUtg6x7rEqcOI/klMaS58mxGwXndkn9YnsB8qENEfklhxRuPKxd
         kiz+jVLggKSm+j1CycvByeEndGQS9pHTTfuqNohCExous6QVt+GMXBselxK/dDuj6pua
         eDbyQYjacDEaqwh77yPnfqrUgj1IfR95bR03Q/dIZOFktTz/MCrStGvhZjZFbyy5oNfp
         C/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382210; x=1797987010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4x8HLdPfdPXEtxqLWRdgng3u74MfcmROOQqCJhV5u6A=;
        b=iEwGy0vC0VZuXvE6W6/hdhCV1WToCTfxdP3tmyzkfNTtwtHufwPIGfuaFYt8UBhCP5
         bb5HrGQOABvxvI2MIsVcOVuy4FCZcmXqWEdFWuVZP04SCSdvK27Wy7lCeffD0RpxQtBy
         QyGFCEjkLRPX6XRotH5ebJpHRoYJ+9eSlDe8wKxuWI4Ay/fV/XQ0MODxNe5g5e/u3aWl
         4s8ODqztKavI99ctJdkyG1hxx4kQXaAsr4I0afVzfvwsUuQcCpCanMlSzcuTNgaUqYaI
         V6oeWg7VzFYmOX7aWXqwDTrpIHxud5Lv7pOvMuTE4wATLBAW48QffDm09JGorIisiaNR
         +iQQ==
X-Forwarded-Encrypted: i=1; AL+hErFaY7StGySycaTUozER8+8VzEQphM+Wl1xw1WY+XEXgDFtGcnx3IfxjTMzappXV/M7HZxovczfrImvG8eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD+OWy+My1hNR7mF8XINdspbr5NwADP2HWSRktViujw0L0AoG0
	E/uedXE0sOXhDJgtIw4cZ2JdoQVre1/RWHAgefK0xnzi7aBOSvcsX2al
X-Gm-Gg: AZFdTZeRk+qlvgf6sN2Qnz27lx/JxmFONhV50KgOsW/dRdLwWBbH3jEcExoIekIQLks
	cU6Pl570RYCCBYUNzlVjVVqFjL7CKuOtfdcNgFNj2U/qZfFggp+cWWo8TYHwX1cAE/njU6J9Qmi
	o81xfeRtuoD8viucVD/3jGMzrpao4WjxxBMSXooXz4x7Pv3mrc9aQtgqlTSajJnXGJTf6A32+4L
	ia81pjJHkZIycunKRyVhktYT1V46E3ndvcug8MTysWGTKH9zbUlLSW5fkhAE7Hb+R8OsKTftljy
	a0QZ7y0/fSPu3+auSvfG+5aG5ah+fuFqYZZ1R/TpD6g0Jc2i8zo9czPENrgXSxrjnhGpYaaxME+
	8bk4kZRQQPzFTZ68JkddnG7dHMAjbfHj5eA0nVDSb5c4DBFacjF8fAlNBpP+sdEm/cIhdzbZuqn
	WX8pBX/NlqFbOd+OtOW460X7lIhNV5dedjwaioJShvzszztVgrSsXCQIX/JjlZSA26YtOLLKHjA
	0dq/jLXY9lOFoz6c44RcHsuXframRmYZXKnJ7+n8ASjkqSVNrSWTlKtDCbCpwtgjlfbVCpdag1i
	LjDobeO0xS3GoEvwD+jJUTR1WXc4BQlAEzvcKzglyuGfDIoi5RO5O8Yobs7Yj5bYhXJ5Qo92B0e
	R71rtQZX9Ei//K3IuMIusFsadBrxw5srUbN+MpioBneGV/x3j2+UpaNfmmlHkwSs6hXgcUfSv5v
	Mvu8PN1ia38TMfjAovZroQL01z07JZMC1Wl+yI1imVNmSUKVl2gqmdKIN3Dnqm5dndaRIkWO9mU
	NNH
X-Received: by 2002:a05:6870:288f:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-50925e83181mr783627fac.62.1797382210472;
        Tue, 15 Dec 2026 16:50:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:02 -0700
Subject: [PATCH v7 1/6] nvmem: disconnect published devices before
 registration rollback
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
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If sysfs setup then fails, registration can tear down the
layout while a cell read is still running its post-processing callback.
Normal unregister disconnects the provider and drains I/O first.

Use the unregister path if layout or sysfs setup fails after the device
has been published. Clear the layout pointer if adding the layout
device failed, and send a removal notification only if registration
sent the matching add event.

Draining I/O protects callbacks in progress. It does not pin the layout
device for a consumer that releases a retained cell after unbind.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 0da4c509ad40..a6b558f22231 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1100,7 +1101,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1109,19 +1110,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 #ifdef CONFIG_NVMEM_SYSFS
 	rval = nvmem_populate_sysfs_cells(nvmem);
 	if (rval)
-		goto err_destroy_layout;
+		goto err_unregister;
 #endif
 
+	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
 
-#ifdef CONFIG_NVMEM_SYSFS
-err_destroy_layout:
-	nvmem_destroy_layout(nvmem);
-#endif
-err_remove_dev:
-	device_del(&nvmem->dev);
+err_unregister:
+	nvmem_unregister(nvmem);
+	return ERR_PTR(rval);
 err_remove_compat:
 	nvmem_sysfs_remove_compat(nvmem);
 err_put_device:
@@ -1136,6 +1135,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1143,7 +1145,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 		return;
 
 	nvmem_disconnect(nvmem);
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
+	if (nvmem->flags & FLAG_REGISTERED)
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 409909e3244f..74cb4e59760d 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -118,6 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
+		nvmem->layout = NULL;
 		put_device(dev);
 		return ret;
 	}
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..dcf4c52b62c6 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -107,6 +107,9 @@ struct nvmem_cell_info {
  *
  * Note: Specifying name and setting id to -1 implies a unique device
  * whose name is provided as-is (kept unaltered).
+ *
+ * Provider callbacks and @priv must remain valid until nvmem_unregister()
+ * returns, or until a failed nvmem_register() returns.
  */
 struct nvmem_config {
 	struct device		*dev;

-- 
2.53.0

