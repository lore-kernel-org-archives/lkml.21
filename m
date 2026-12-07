Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681475;
	b=FWy9ZaTPRIqZ/DYMZmszi0mh0TJlqrbOzUrCfbbhMddw6vfirHAmaL+Iy1vYowQC4NHR
	 4gcLumfXfzmZhm6CVgWFu7dtKYAppxvYzuCcM8z58b/CT60G7PEmZJX8VVfU+UwTiK8Dw
	 yoopfeQYVLgStIqwf0leGyN+XGd/k8wNYVH3Jia45omm2c8m+jCEpWx79cC1Nv0AxsmcD
	 hvT6VjUMr4n11MmJdmYMUTIJIIFNdfEnla2HFLyCwUfiiWroBFUYKuhupexEk6MFgqCEX
	 GcrV6Yu8wOeinkEo4nOwofIsNEuOzGfmpeDYsWgJVV+CIlrROxYCjQBNlcbgemYn0ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
	b=b+SnSYfnzwmO5jz2rcANa34sZyMhe94vff61iOBYlQMP7V5qzdfh90m0TB9mgQsic9pY
	 Azt6SoeUg6GCxgOfbozOOmHppyiECsNLn/tHoWIuNMXQfxHvSNJxzoOb3Iehvi56AJKdy
	 10VQqwR9TiWWLnuBI/lazu91YxchSkbaBfXYWpy7rYTH3o49FkbqBfGD10J8cqHxaycvH
	 lqcm2dXj/UCjAVWR3azBjeMOZggUzCewcy97EqgaI0hqe6BbPH1yAvaXHrCjhpMR9Ikv0
	 UpL55PuZpu8z3FrlCP/7uglWVkBd8j7dBHy1mRM5HVhPeoJGyOwdeWAjLelbXyAYBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyE96DQQ;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4540E606A6A6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4540E606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyE96DQQ
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad1db7e31so213167eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681474; x=1797286274; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=lyE96DQQ56ylAuursOyCyS/n/YKmQRIuImeTrbkd9PMjbw1TifGiA7L7GkuqqXUz87
         3ZrLsEWuQRkk2TvyIU04e5o7WDCInEDPIek0+crVsTRgQ3cCcv335xJGna/S80yaAvXS
         y9yQpeafJWv0k6Xj+gQ6sLj34l/hIcIh8uHXy/77oD76ugSF8OemMr8pauwh4yw+P9Ad
         OyTnGhMuAKcR1jO0jz/OWmq0VDPOSkf5tPgPYZg7AHDV8O6TJUTMn20Jz/jWsxuieji2
         VarD4BCUwcBXVCRwm13ANHUOx3PKeiSz0RJnHorryGr4sIkWFJOW+okoK19TFCDo9BUK
         i2yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681474; x=1797286274;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=e64kL3E5YdRD67ukGioRiBpDvGk9+PHEsJYDRuiG51f+nxHMOJMU6CVNl7jqISIQPN
         34hR7Hg5oevW3CGkqUicBGagmcUekN53ueyEi4iwNxKA4lDrAPQZSIxtbY4oRYZ91spZ
         jWiTFIZhlvl8Xd0Jmcn813r3XGP1D7vO+czCrWidAa6OyT2HICt1nhOANDSBwtbG5a/K
         1aJVNFUYSHnA12Mz03qWncloQ9LEEG1QL+W6jUjGxb2YYli8Y9V19ZoXHp7J+mEV9I05
         b2DhvxwhyIdvVKo/FETKhQBoH0IIAF78tyQGO3GCy5wqsw76xskYRp6Mr3PfrfVhW3y3
         +z3g==
X-Forwarded-Encrypted: i=1; AL+hErHeCCUBBbBVYTAH3V29TlTlU8RGgzlTqKsK1pNGq7RKydZCJdfqUxkKAdHaNWlaoyLzJZFHMYDA3YnWDPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qUiquansSb5IPLpJfidp1yNrgsk2yr1deMNy10+UjVPqZhVL8
	3xa1rLBIS4SdEw5N4w4SiuKwya7sgycRAWiAd302j72Glvb++dILjMLQ
X-Gm-Gg: AZFdTZcjuixtzGLc0DPr1Uk16vdXLgTnk9eDsxObGqnoKgX5nYs79NnFqWR4Q6aPhsy
	SyjZrHWMAS9CATgzNgoRyYJ6AnGfg4+Wsasu5C2Lt3NDbm5fvE22TeGzorrqj0aO2rdFGFKo7nw
	kv56FaJk2V/MQppWaYuXwjOwBdN9tWN9B6Sfj3z9xQDamQz7++woHMiM7zZxfdERw2fF7ijSYhL
	pdzyacjW/+SBLOf18EzP5NqphzUDA2BAlDYgBRhupDCM7HO9epRaQKO5BJRs4OKpaQCjeTycYze
	CFHKU0/sdoH3bVOp61sjDA1p8kzAzfWCH6IYwEueT+80gbJ6ETpSRdpcMvg3r0BHnWkwy7QTTPg
	YUmL3e1qrObcN7dC8rkCV7MXy+QJsLoOrIOLX3tQ2XlVvpKVRDVSuQTqW1v2K8g5ECPJPuN93G0
	Fr7maeTMhh5wIBm35J2Z8lACa1WMFwNGoBcW4QCcgy7GKdsKLPTlyOgLok6bjKwstqv3RsRNGZm
	28aZZzEGM32tbf+mECXcf34UIDx6eTrsYfznuyZAJHjlyLl4B3TDw1GLMQ1uMz3tXdoIXaJV1aR
	dh1gwd81Auour9oPDLGoxOpS7ZV8doRpTJIZ0HtERgHWoYpZaBvZL4DuTZ3ecOyJpcl3vn0iOUI
	9hX9n5hjlroFGpcxb1rtzvVVVWU+m3RXqFfXL+ls7uJ06J1EQ5C35QvhhW7LpSBPyAaUU784QXU
	b2E3jqTzzXt1EUlp0fwz3kch6MIDmn04Vf9JOAkuXKzt5HB92rNiHu3zQ=
X-Received: by 2002:a05:6820:4b13:b0:71a:f676:6153 with SMTP id 006d021491bc7-71c1afa297cmr679385eaf.13.1796681474187;
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:01 -0700
Subject: [PATCH v4 1/7] nvmem: disconnect published devices before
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-1-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If layout or sysfs setup subsequently fails, registration
tears down the layout while consumers can still enter its callbacks.
Normal unregister disconnects and drains those accesses first.

Use the same teardown for late registration failures. Clear the layout
pointer if the layout device itself could not be added, and send a
removal notification only if registration sent the matching add event.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..6f51805deced 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1096,7 +1097,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1105,19 +1106,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
@@ -1132,6 +1131,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Stop and drain provider callbacks before returning. Existing consumers keep
+ * their core-owned metadata, but further access returns -ENODEV.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1139,7 +1141,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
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

