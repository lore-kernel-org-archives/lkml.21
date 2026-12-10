Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871131;
	b=dPEcAUIByu2KmGsF/Sl0mHEkSOPgngKFQO9srA4ISy0KXvIX2nu/XwmKAeZ0EZY6ji8X
	 iEndHZKLpMJwrcHNZsWFBvr47mtW2oeo13ZWojty0sUhtGi+9X9ujsdlrU79wFWRP60yQ
	 /OwCCR7duzUs6wPChGcecfVDLiDPDx+FfOIsyw2ZX9X/8WsIEx/MXuv8z7688ORRzUcia
	 EJIAtTEGDxZpeVCMjhn16bt2VNP5/wXFqJDUkhxnUxI7W+uf3rsSKxVzKVGwF/Fjv5wOO
	 IHc6acGVasagz8n60tfjbr5cPChrPJs9W6J7jclLuXBeQIv4fda9HghhSVyhKG1BIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
	b=vOP4Dep21eiUYYvdO1wRmHj1QBNVw+eddDrwXbHQK9kV3fIub299rmfeixceu4A6lkj4
	 pV2FHeS7qvFE/xVqEKAW0c54PgoFedYLS0DTkOhAM8psuC0zbP++UjZDiNRrgcjIopMbt
	 zyUlw3VgwHl6W6Q9zyU6Sp2krinv52Jv0YaRsMnO8jZ0p2wgB43FNPTbOL/Qz8oBPyHrJ
	 BcYFbH+PqbGHdswiobNp1qRR17UC60X2dn8XXSC5PZYT0TfXZ9eoDDtTsatlrcnkoUTnp
	 5PyDiXxcle4kC8ne5Ge7/k1/gbpTuYwHfbUd/TmMmQL7urX5Mm/YxdQAKZYx249RmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A582C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A582C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so310069a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871130; x=1797475930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=kewoKh5UviC8s61smwQC7W6T3zRBO8ihFnzOmY1aPjD1q9sCc6uGQjFc+lZqdBeBeB
         hgpKla/gHh2xGm8kbF/G0rHHS+WfydYHxIrjb4NzkBnI5IpPfQsZe0pTV4DoAiz9qxBc
         BP7vCF/ncVXY6bVbvE5KHvpe130C01jsOsktu8L3Vvq/tOGbKg9rxJaPdWZIzvMH1wFP
         Eq9F4XvggmrTC4dJJnp5HR4hikS/OAO4eVncnbwX3nhjrJWDEECGoua8aVgAZQNnOA3x
         Ku3aGHJ3MKVQrR1I1w6myzywiDU6M1O8qJT1yLi8IRWSCcrywq2mgzoWCjYaMaLFe1F+
         Y10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871130; x=1797475930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=GhN6nURFwgztVraQ2dKZPySUnP/r71RU5GWEm1ugG5SaaaV0Bj1f+TxCDpS13L2cnl
         wz9+uaqAysPMZ7yUOEiYL7ssbbU7v9ACJEkmxCN6iKxE+OtwIn0g9QPqATotNIk+UnwO
         KQzHNnVHeZ+bHNjsUZpKQm18Mw5PFqUTUO1/3mNiBkfiLaC0AXQrc2fMjKQ3nNUb/6dX
         jEV9ZXe16f8j4LIuUcfNg6GauSYkPCaEeeD+/Sf8mi+8BeYFBjtY4L9w+wMQ001LC4iA
         GnKGNDoZ3uMII6iFvc12HS5ZCMxexC4PFcvaEduJ8CWQ5QD4A3Dem+2ge2cfn7vjZQ/P
         AWKQ==
X-Forwarded-Encrypted: i=1; AL+hErG4P3h5XA3XYWM9zxyecXOEOOfjON9Ez/d4ac5xWo3ZXhC0Cwf+ZqwqN7VK6Qi4e6jS2HfYwP+UKj265z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZonDAvEEz9ohWvHH44CB9tCWYsl+avWueQhPRIezQGnsTT+Qh
	6LP9eL9Y21RG0aV5oIdtV3oxjE99ZJoMsLE5gVSIMOCF/94CY6nMx1e7
X-Gm-Gg: AZFdTZdb4oI/nHXdP/i0XJFUbK2+GTOU4mnzjKOmndNJuKnAcSY+FFKN4HQxkxDEXH3
	OYV5pm8HwHYUKoZ9Vuh3cb5/ITg7rgAtoJ0IoTc42cl4Du6rXICwZnvODHIGganzOo8EjG278pz
	wfTak/+K7hDNKVikv+/dnyS/Zkkbh9d0oLkzCzHnVnwc5oU8ElEIYBJVTwhX0hYXH5Lun34Gugi
	mKMmFRKs0AB0sp8SF4p69D3iXYDrL6gVUaiyr+i1CJ8BIoLXY97k+ertH3ZMfYiPSvCbbgsyp/s
	cS2LyRlcSw4JJv5qum2PtkEXXyjSg89R/9IwAuUsiK6aJ3BpZvTyXj51tRokP80TFe9L99xqIhN
	1hMBVhTnpX9X5zkYDDBzr0Yd/R6fnYBPRYSEWZSWFQTCOPGiJCeDSt5wc7D5evikqtn5eeTjCzP
	7E06JEiYNngu3tmyhiuDtN/WqZw+Oqvqt7aRn6J6k3t1FUw1/1280vPJeKXFzzB6030H24+2PpJ
	Zr9Uw7CKjraDP8aIHa+yAEywCrDgV2CxXk+nX8zxND3fDwiLT1oFDmeU0N7+7UlS8pd/VNzDFXI
	NKX5tZrx4agMeWrFeAtN7bz5FSugRqL5bfjVlA==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr5145407a91.66.1796871129924;
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm666268a91.4.2026.12.09.18.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
From: l1za0.sec@gmail.com
To: Bartosz Golaszewski <brgl@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Thu, 10 Dec 2026 10:51:31 +0800
Message-Id: <20261210025131.3401706-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race 
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 5d53bfcdf726..1146198415f8 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2535,6 +2535,7 @@ static int lineinfo_changed_notify(struct notifier_block *nb,
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 
-- 
2.43.0
