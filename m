Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720891;
	b=WqCBe29kqvspCuupiD+9AoS9+mXKaiZf/MRFfGYQxJNY+keyIrdvrxcDEGN7l0n0PRtT
	 KvyUZebhuE7Ks5AcgOINU5jV+ms56TNX5gWBpTa00KdDXIsQuW/KpMD90kEWCtvmK8/Rv
	 GxqWTdgQ40//WFZPLf71gt/Jh+3lobWJ9oXX4Jc6B1it30zZn00GcKa5ZJf9xb3wP+Vb0
	 qFCPY8bebRVLP4RFCNMGVlZSjd0dFC1bAhBp8I1qezyt6a/f9RJQ4GB/aMRTOAHXYn6i+
	 O2HM+eMFQ9rL77ufK8dYTEc4VLTH2mECZJ0vPyMmMvi4jrjEwWKdZ1T6t73D9vuMaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
	b=xB1OBVwx6Asczvaznp0798iBkSj20npi09j32galtfU3Jr7mOIb8q1z7dxglxzbjO/jd
	 Sx3/LYgzjJ56VcxH1xoaACdkqhIMKBowRYBN3XvKXTaSNeoVzGvNl5c1VeKKw2II64q8V
	 hgYc6uZT04+LeDUr4Gxk7MfygZq1q3aufNlTeH67iKO5TfbGfNBtBpJNNcG1ixFuVwxgI
	 lXyZhK4zZvp5v0GPrzfOMsVAWPKikguH38cHQlRZaEHOjM/a5LgLrGkqQ2b4+68g6Nuld
	 XMn02zXBhjekKOKcDEqi3stwKn2IQU8+AuekVgmaX6ussapnNCp5e8UIl5isg2UI9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6S2g2Md;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E2D606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E2D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6S2g2Md
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865d82bfaecso1978751a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720890; x=1798325690; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=l6S2g2MdxG4rVckItHtcoUsq2wSbcBLG6+wsEqa66Ez+oVaXaCfQ6wJHrmuqOK631U
         H3dCiLAANXYfP3v69rGvGL8U9gRw4g4T4AhqpQ2Wx8YnNJTHoqZXOCF9BLNMUWSqFZNP
         TaAgXq5Y2pFfyiwzmURz7wq5DerSkey+j639NA2eH3nZ60wUVWWf/FUUKfweX3kOqLrf
         fVHtkm6F4Q7sP6T7ZzJrUH2nKm1mNJGIuoTkORA3jnElcbqD5N319wJ/po3RvFiLbC+V
         vUW5hvpqJtEhACn0/jfpcLpyotV+kehKpAVCOnDI6Z+0kvVHKy452pKH/EjRj+vI2sgb
         WlWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720890; x=1798325690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdB1RY7XsoqutlzZ3O9OCPu/r6jwtPUoHNVXeo9Hbnk=;
        b=X0rK7wMmPUQRN9gydDKBz67hra1T2UijE6KxHDWN+hPOvEJDJc5t+DMoOYlZxV9blh
         XAHeKCJsvJTFyiBJFCOGT2BraioZtK78i/jnuB3260db6Hf+plFRbqEaUmOQyWCOpG5n
         /R/6OlA/OUHRJN0P+U4BngHdFw5Safhd4KEz5vfgZawxzyMi8h3Y/c79bnLL6sfncBNV
         X2oKMXkOApfURvfUY5pJBNfvEe/ULX3Ny7U4cks7iTRiYz36ccYuU+CMLQS2/GWrbGW6
         AbbAwxat0Tault5j7sjhrevUblHybO7j+yQXeelxwZ/MaNjK2qpQQu+Fqf02LSNN1DRZ
         rw7w==
X-Forwarded-Encrypted: i=1; AL+hErFmYyPy2yhJ/jlEm5M+vaScOL0hKdN7EcyOPh6ZITH0hTKzBYwL1hw85F5De6fpkmOe/PaR7CeoyeCOXnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaPhKB/rra+AhdflWyAyCTXGYCZ33b85mqb6LxNoGq+Bbs5W9Z
	lCtg+nWsNdG9fgEf8OK6HzH/v/Hte6+99icVBjpYpnPUIgex//eGtVeD
X-Gm-Gg: AZFdTZfF3SbMKao38iy5f11W6VXrZC9HsH5bYudy0Im/L0mqesaWTL0SwcGiSpMnvVZ
	q2mU6GvY3XsLYanmLrZOnDYDrmR77Zny90k5mIRZVPV49jLb/DN2JE1yFT1GSHjWqDQKWWsL4aH
	0DDXyCkqWMfc1K4HK3Q5e1/24vVmo7FGrGtz9zso6nwIclB9eH3G0Kp4qOAFKRO718Bg6aVjAQt
	Mu1jGt5oK5IOJpZiVvDdCXzziGPj+F6p7Ow9jC+Q92Z6rhJ2JU9EoT1FhHHkZt/FPpSDGIBZgEV
	LK6SRAOWbqBPr4ja7UyHNktep1nMHYJCh7g6sh61qUr7B3gbp0AdvWTiDcYbX9i0UadSmEC17UZ
	4PdQcmz1FjJ2ZrfhCJ1jroIvt9VJRJuKmGtuujutl+/lPnm3TlQ7YyWk/fhzPJCZr0npzqzkHEO
	kx7UnJ/PkTV8pz6zzj8zBa7KiakZyYpl5XPtoS2EA5QPDovN26KOWHbQgQQqMn15pywH4S0yUdA
	9oJUJO8tzf57ffpBK+Vgsuos0UHV5R8zR0DIHtAY69+EURIgArQrnr3qjwfLHK0iJOT+obRB2kS
	lmE7Vk8ZPFQ30+sJ+s5WwQZM/4QCgRhthByZz7R0jV2cBim920llYl2Ft1epMzooIxHyKK5kNB0
	wSSbIAsel8YBvMt8LREQUFZHeu4mKbh4N+SPX52mtxuvxRVu8+N4mbPcZhzf99+tlf6OBo8uPXI
	Hi0pgUGcS+jyMOtJneQkrAe5GfNOYFIIUxXv2Sz/rZy0bvKLStWGlgh0J8ktPa0RXD2AoU1yJeV
	lk=
X-Received: by 2002:a05:6830:640d:b0:862:c9e8:5776 with SMTP id 46e09a7af769-8664ba69edbmr2341922a34.9.1797720890043;
        Sat, 19 Dec 2026 14:54:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:41 -0700
Subject: [PATCH v8 1/6] nvmem: disconnect published devices before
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-1-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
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
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

