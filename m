Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663171;
	b=gGsegSNIUqm0fRDGXqcv7Fyf4zB0nohJDZlAXE4zAMg6fNgIhPA1eO2MsZMRcJtpyQ2m
	 1G9po3wOEeCnUHZRk0wwXEYFEcKPdqWf1M+/SZykvsgpw/JDiriATJgQqJ0GkCm60JgUT
	 4Z0JeIMcCxbDaf6QRRCJ/vleWPn1XpRZaCDk5AwxHyZdQ7t7qWPjwBRxvfhOSNKNJY0WY
	 wzkaa4A3jXCs0u33e6XhMCm/ZwEjlC3gOkMlNDWUC9cDx66Ay3TszErUbezi0DRCg4pM/
	 Hk3RvCjs/seK8GZzRlf59H7zeiIFeqGcJwFoY3XdMGseNuGjlqt1qcDU/VZ889o4jfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
	b=0KtQr7vX8bshEBykdA9ajJ9Y3LUSm66lDi2HGSaGG76GHRY7RK30XbK53zgVgva+Fmrb
	 TlsL62ckNiqjEFsTWqLNHzjgW/HDHWHshfwVIbrDin+9egs97/c7FYnKOjs/2mlITa7p8
	 1F2MWGKUPl2tYcbkuSqwTjuvWcQnBdmyWYXwFMyxUKo8oa232A+uh7K5HW6z7g+i1T4uN
	 YvcTwkvmp8PlzW453bqpO82uxTJjsyyPR36dJw1nMNcikFfVRdSlyuiAi/tKJghIsFBA7
	 AnWgPKwbSvtz1PO7dY0tICt+F49iFi4Sbzj2KzgtnJ1ifUc83i1t3x+q+HYU5D62PcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=ViFRK6GY;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CAE606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CAE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=ViFRK6GY
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560a9616537so57393081cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798663169; x=1799267969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=ViFRK6GYi5vFIYhrLZYmtwS6cJY5Di7U2QNdt45rQpV3O7CXxq/qW5YbqdqJDbaXTv
         qaR1YAGHzA8c9i7cmijenklMhhxzqTO70VRlKzOR+8gBWM6+lB+V8YY8ckbjSaIHufmx
         AHRbm65uWb47K+Mw2oyWRjRefKVaHz2RsL8rxgFuLCO+SBaaxZv82NtGry6XYqkBkSVK
         XlEaukFfdvwErytuXmm70MpA0CE9hjrKXc2IbBsC9feT2/URxC0+BlAV/AGMVXnhi5t9
         iYsHuV2h5KsfederW7gPNvPizzaQ34hK9WJqEBE2HNcLuin7tp3LRbI+o+jTaSejEPl9
         jIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663169; x=1799267969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ukMIt39J3S/Q37gQ2o8ckeWjJXprHL/TZygd3JWwJc=;
        b=kxClIpV7Ik/o5hc2iwQO+TSmeHIJdCymGXjKaimQPPjmeCPeOWte0DCOWdcqORV3x8
         vOQ3Ki2Pe4PxxKLL6XVu+AXmW5zCgkxA7RGSxMiWj0JA51fDN8+x00Siuamn6KBFdbI8
         ViN8p8/izsiKltTGlgN4Mx1aHwCjU2BCVPnFJG1IBPFGxaJgsKD6/HVoKNoU3MoMrhFw
         dJDRx0YODVKFz4MfS9eFedYIr/fbExE43zikO9hNLod66L37hZh0XShtyyEbOC5crKK8
         jobmrbo/lW8XXLM1rb+0teAxZSDi0nd9NmwYHAyiWjgNqLHfznUY6tR9Ve90Hwka4dHw
         fCXA==
X-Forwarded-Encrypted: i=1; AL+hErHhRjshkH3nx3jMQlIo+t1ksiI23Q1S5ww+ZPet+hLEBn72d12BA8oyHhwSyF6cCwXE3hxUiJNXIrYWD9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlxEZs30yabzg313SOB2HG3TyVmuzxvuRbV0Zzwz/1nzcmquC7
	C5zrUFrqv9M5q7NhKm5irYupKkJdLxNwxbchw3BMNu9hsfG6LOIS3ra2oUYQukzt71k=
X-Gm-Gg: AZFdTZeL9CdpstKOweubF58Q633oAsesa919hn3+w2W+w+aq8sFiIMM7RQFB3WlBBsS
	smWG2eeSR9K+Mrv/beYTAFXlDjY/S5AOHa1EnJuoOu1xVXX8VAz5dV+rf+r6wjRgZ7ZZo/LeYUZ
	WW+ukFK6HIQHpZkeZa/vddJ1cJ/l6Njp0+bbbXvQ1kC8OSgrVaFKRx7Q9Rkg5JOnCAybpXypZ+0
	Tg6OsIXlmWW0pwJ9sjjeUNoP86Pt8MKC4pXvj5Wp2d9oZbyTVzOUvUjncrwNO+Hyt+QisyLW6GO
	c5Xzya1lT+7nSPrlt+6Hvp3UJeNLyjIt6B6UIj0mLjlAOHIR4LDiL4VxIHpCoeII4dsovXp0dYJ
	jA3VdpC9fbFz4BKcRXtBA20fGSezzItGtNn+u5mYDOUzJMY/Ugqz2n9XduFliz5AYALO86rB1b0
	F2/hxQahKG/kt22b4fGyYhI53/mNdadbosaKIuCb8Wj/16SeuDyP+6UiFqbmGEnktMQUmLPH31f
	YK99YpvlS/qlFmMZKNuDa+6hFU9wJD4H5qxLLidWtvl/IHwuzNWmIM92lUStJ5oSe/Edf/abqD9
	X78yfpSGSQjJ0vMPHhO53Eb/CoOwHapW1t6BDE0BCez0v50DPMN3x3aaoHREHEt95wo/e7Cmo7T
	TWnyVBXiu/YH9
X-Received: by 2002:ac8:5e52:0:b0:55e:299d:411b with SMTP id d75a77b69052e-5608f47e2b8mr535768501cf.43.1798663169443;
        Wed, 30 Dec 2026 12:39:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm288337016d6.5.2026.12.30.12.39.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:39:29 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/pciback: fix memory leak when a device is released
Date: Wed, 30 Dec 2026 15:39:22 -0500
Message-ID: <20261230203922.50076-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

pcistub_device_release() frees dev_data and clears the device's drvdata
before it calls xen_pcibk_config_free_dyn_fields() and
xen_pcibk_config_free_dev(). Both find the config space fields through
drvdata, so they return without freeing anything, and the fields and
their data are leaked each time a device is released from pciback.

For an e1000e NIC, that is 32 small allocations per release:

  unreferenced object 0xffff888102c24240 (size 64):
    backtrace:
      __kmalloc_cache_noprof+0x304/0x370
      xen_pcibk_config_add_field_offset+0x31/0xd0 [xen_pciback]
      xen_pcibk_config_header_add_fields+0x3f/0x110 [xen_pciback]
      xen_pcibk_config_init_dev+0x1b/0x40 [xen_pciback]
      pcistub_init_device+0xc0/0x270 [xen_pciback]
      pcistub_probe+0x1ff/0x2e0 [xen_pciback]

Free the fields before dev_data, as was done before the commit below.

Fixes: cd9db80e5257 ("xen/pciback: Support pci_reset_function, aka FLR or D3 support.")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in
    QEMU), binding an emulated e1000e NIC to pciback and releasing it 50
    times. Without this patch, the number of live small slab objects grows by
    about 1590 and kmemleak reports the fields. With it, the number stays the
    same apart from background noise, and kmemleak reports nothing.

 drivers/xen/xen-pciback/pci_stub.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index 9eba7a982..f8f0d141d 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -150,13 +150,13 @@ static void pcistub_device_release(struct kref *kref)
 	/* Disable the device */
 	xen_pcibk_reset_device(dev);
 
-	kfree(dev_data);
-	pci_set_drvdata(dev, NULL);
-
-	/* Clean-up the device */
+	/* Clean-up the device. Both functions need drvdata. */
 	xen_pcibk_config_free_dyn_fields(dev);
 	xen_pcibk_config_free_dev(dev);
 
+	kfree(dev_data);
+	pci_set_drvdata(dev, NULL);
+
 	pci_clear_dev_assigned(dev);
 	pci_dev_put(dev);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

