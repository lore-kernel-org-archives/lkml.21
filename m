Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243298;
	b=z6XR+Rdt2WtDZpFErie17EwHyn++GYOJuwKRGxE82cN+4Qw+EvnOjmNpUOajPCqz4AFI
	 l+j4iXXExR8Z2Q9mcK2sdaDPQjDv5i173BrrBAxd7iL5RjQO2SDTCPwjz//97UwgcGnSO
	 u4hOGkcXD4DWL7lF3Fb2nJYluO+30IHB4KvdGCU5/R5u2OTJ+V7A/S8i7bYESe1DIJ6eW
	 0pqWfDXNH+yD/+wQX9bVv+9HrkRx7kyr6tTwUQ0iywmi/jDpk+CZqLiznP/PfBDcI4UDN
	 eg5cYEjbWRdMIoTVwoIkZK+zSjen/R9lCQrcnr9RMArbni1boe+05v6i/3iwZV3CpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
	b=CijcKci9CU0mgjdzHx3u+piIb0ei6wTp5xfLykYWSqgd+p82IZ/RYMwpLcZbJNMzvsXu
	 S/yvOkbw2t5FugdYmoGKt57qpLXAeyWoT3eKH3eXi6NxsDuhDDfJMIRnNBulysrM8kWpg
	 GoHYdnkXCwxIJT71ANWxP28TqJfVnAOL++/xU41Z1KRDxrY60s707bWInA5wdgdqkEWPM
	 2RxAi7Qxcp23PSzemMKaDoZ38KtZigL5GEfYeNHVQS/sghkcg6e3D/g1un0jwOzOf5zCR
	 g9VC3+XeFeyJOghcetq0BTlPICa0mN5pz3u7xT0N92YZSrDGQtXEzsHuw6bDjNZaNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve7HPUOg;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D3D606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D3D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve7HPUOg
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b76e3c8cso1498468a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243297; x=1797848097; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=ve7HPUOgO4X18jUUgr7tWlJ1XoByTVznDgXLz8heXPiaRwMP0Ro8KXUP1IApWlQ10d
         822bhWXK4XuorL6ZyGYO5zu+x/vjid1clsYPr1R3oAToUfYF7iMbsM0jWYdKNWkNR6mI
         IieINtfHECLNF7cBcplsR2Z6oARAg9S7j8MpSyUqOWQVTuJE7RCxl/MlVcVu3Er6EqcJ
         zrgE2MLq+6p9Qv6rcO2Y/K732joAd+ACtRGVVl/prjbot4ZmM5iIUNtiFKRKCWZyJZho
         /bBsKyNHfHCpIimHO84ZQDa+pcuB2P2VStZnZXAL+BqTGtch0K8GRWcZvQlhy3/cppOX
         eTvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243297; x=1797848097;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=J2CYDjg2zhWPqVL6BgCKlpGMCaH+VR6UNWJKWHcpN8nsDYm+iVgNvhKpIKk2f63aKU
         sw6+hRizKhFnRwMTO5bm2ZhA5zubh7Ab1A+vb6irLBAj993XbA4UEgQ/gBQSGKMG1sAA
         57wJ3GC07YdTQOGWxUOMlku5McMNczQsbICi8yU68NqERUakSWbLUgxS5dfc0GECT5Mj
         J1P+rxZVepPgdP3OqGhwc0QDUiIZH16tTfIuIk2ithqj9YTI2hFetMjLoDuR75WToutI
         86Oa2A8CffPj6WXGOkeRlk9w8YwJuTBD3B4XX3oo8dk49F3tjl7KhtCYYFToiZditwqX
         m5YA==
X-Forwarded-Encrypted: i=1; AL+hErFjhazG4ThgMfKxgGbtwFX/DDJ4hSRaO/2G4PD6tIQQP8d4wEY4/q7X4CcJp9s430HMavlGSYWt2x35WtE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ADfBWBSbBCzSFNVRKLV6Z+74n6N3SpVB++YGfzQIpFPozU4bQ
	S7cqcEF2PIdBxiEvWCc6ZDahNWoi0wAD2Ist8TgmwCIu6rS/nRUX/MgF
X-Gm-Gg: AZFdTZcg7ZXJAC7LXdMWrTzaui2LFa7ZxiNT9JuhtbrYv76Xa4vvBcuO2rLKumhCQ3K
	T1UxCm0HzdxejSRWLuPRXYWaHGM9nyi9QGW+OqpxWBt0gMwhf0b59oAwfTajRYmMIfGm4spdtTK
	Uz8Stcf3N0CaAUAbBrPFa8TOFyHUdaKmyY1y9lGQ78REyei+ZXTjRRn68BAsu08puBNkRkpVmL/
	vPCJHFnWT2vp6LwV2lpfFt37+mkcsAFyou9uBI8bh6vgkgKucbeeA/L3Fui6Jp1fun4XNsuDhXU
	Y+Oxk85uyo+yqLl0VCI55QXnJRZhLTfpeY/Jr3qVW5SI/LzdAu4jJFEvuseHIllJ/MDPHLOiYz2
	6UzncyfJbfvvsi4OcvwGo90NW7Li8J94w5V2JgPXiwFxyPI1y0lJjC9U2OLdqe/MDbY38lfF3m+
	wstHXeNU9wxgZpKlhfy4mqS5HLozDhMEf0HSmmotLN6UFY9p4EmjVc//qKdPtk/2tbz92fq9nom
	EvoVgdzYFlIIg+4XweR+o+oHfeJMo62W5mEzn5/y9RflURJjINHWRncMS9M2kHxdiyrPuW0EeG3
	RX8SicRrvFyygnOWNs5zgbrLkqn18PR/+49RslX+HKK+tR+LYvKvVhAIOBgStcy2Zn60p0wB24d
	a4SiM6OF8+3RQwgxaYE9KgUKLK6rzx5P1YZSyxEUXfvNwfjcSy4OELZdsu73qDPUR3XMmZxHbaw
	fyy+P6DCeggfDyALuRzt8O3zUv16TT4FwZAg4VMbWqGaemi469itdtam5vtznMyu3WmBH9WChPd
	0jw
X-Received: by 2002:a05:6830:254a:b0:864:4f11:4e35 with SMTP id 46e09a7af769-8646f72d15cmr8837384a34.14.1797243297008;
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:48 -0700
Subject: [PATCH v6 1/7] nvmem: disconnect published devices before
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-1-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
index 1b09f5ee27ca..0ac27a13b43e 100644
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
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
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

