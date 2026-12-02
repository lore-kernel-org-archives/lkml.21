Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200123;
	b=aFUZhCMJF35JLf4qA/PyAkP7OACXEA7TQHSMP1Wknz+fDkoLvnvNmaspJuOJcp3l9/zP
	 YydMTJSZcsQ054xnVX5cU25d6x9GO1LITEvKbBOWVdw5UlynLN20tSJX8KaUfBJh7jJxB
	 /Rmzyq0VkX0a6fu8Sjcq4pC38Aw7kKdnLXquCwUcd50LCHqNDo71DfuASE5WWZ0p0WUXN
	 j+U/OVjt7Qr3dw11+mP8R0WsKPagqqV0t273XMTUqlxzqoF32dupHORMdLDPcdDAB/BEP
	 xJHz0zyPILx3uZg5nVrlLOAatMGSf2jLFdA+62E3t7QkayOVDLhRAj6kA/P2Uz+rkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
	b=aW0WQIlzcJK73v27ntZ7G4yNunhMPnJ+BQyJAQe6kiVobq2ykUOKHRWOsdBg2tABX2mU
	 WI1Fgck4nY2bNYarWYUPqoUNTcjA+uvJfbU4D8iEO/UNswEkq2UCOgYY2jqTRDqp18Xbn
	 kWB4yXJD40qHBS0VZoDdLyeYOysvgRahH3/qN6AXVlXbxsrgm2UNzGrkX9pEIY4pAHyPm
	 1+piO1VLFfh7eobm3/1rUhuu2nuf1SeJ1V9viSdoCyysTFLfdbmnLB+iDS00+q50CQWY6
	 UdfnuZ8kkc91rjU+9EV3mxK52QJXIrs1NUar18//dRAM9QKgFjOLWHZ0kHSpPxySBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2NoFX0V;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88285606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88285606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2NoFX0V
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5a2fca231so1058515c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200122; x=1796804922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
        b=R2NoFX0VjTvvcgOtvmulUY26f69ubw82YJTBjNbLxAjkieEu4kFCBZVJhTZNzaM5Pt
         /cFCYekP5N5HpQXkppn29ZvI95Db6Rta5RkmlwEImS99HW0kqTkf4gFeAkmkOoHP4mG3
         5JsIqSQcevKXIKzp+m7rN6mjcsMLLVY5gnIAKTw6Lp+5r9KYEpBq9UF18Xu82XZgMDVH
         kQ9Aus9DmZLwVoiLFP5UB9PhPGIKoNGr18wmCU4TrUfSgcxAxAcMIkXo67Zjf/J9QOeK
         0mi6EC0NpDcgTC4uEbvdv/KzFdo4vb5rYRHWsGtSSQI4n2ovid4JZMSESF1NfHaxpwIk
         dkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200122; x=1796804922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
        b=nhfuKrCLLrnQ8GvXNMI8i/jHShv7zoAGHDPkKllZpOcjLlx0euNfxhhlSMvF/nlrSO
         bGn5t8Swo7nAv3VnoVPcpDVZ+R3BjQDJTfRe+q502Z/FtYlpLJMEwneiOkbN0DSSdXf2
         sD96KVyg81VU6SAc08QaXMd/oCtmsFztworWIVvL1VkWCnwAy6hFWseSzH26AnFduuUC
         u+2oMsWrP/l13Wpbo77a0oBLYEkw+3xuap8xhFKw0Hr0SlGdxZRQ08eD+O8THvZXoA7W
         4MS+EH8um/4zKqRYCAkfRCKRCTBmymcoZyeSWD2pj/4SQ0EHeg9T1MQi9dmTPqM4OiJ8
         x4QA==
X-Forwarded-Encrypted: i=1; AL+hErFZWnDVTjS5/ypr76PFSeswPCAZ1jp0Zaukr72IynJ40553aFP43zPxqadWwiFlz2MDNzlsjjiV3FInL/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/w6XXusevOKqWfdqwNcCAC/DqPMdL7wIjk2j7rV7IUmLEzW1d/
	uQsusIY45pdSHMaWH9Fywp+flPkcv0m7UTfFqEJU7ghq/V5THK2XhwUT
X-Gm-Gg: AZFdTZeEBmAzFdhFaQjG9dOYbMoyqos5nif9bN8gyL7kGqhxa8QOna92kVXf0XL0CO6
	KFsns4IktH8vsc6HNFSLk+ORoioZKDYHyrsS7Zmb5ng03IHcjXx9/KpZDFPz61T+dxF3IFhr0eo
	4Upf7/My6sAQnl9N8xwTuT6l/g4j0kCE8AA/5hwuMAE7A30P5D0WAEZtdASezMPBjwjAb9jyKou
	kl39vgDNwFlKuGADapMwTJ5M/4uvn9+vMy3R66a5HMIBwDGO524jmFKDc7LuragGIvWDV/umzDR
	REC174s0U81gYNlAt4Q4ppkUnoeA5iBnO1Go2I9JTWqZPdddCdeHYEz6g0swHtNKpEWKSkXJydD
	BwQr+a7kAF4ez2+xNsPLAMcE4Tbg+ANgVTgQKHD6HB5Hq+4FZkR3b/0PwUt6+emMYqo7UFCHibW
	7I/MAuJAIMVOqv8loq23Lf+aVr2JHxe4rig2Fd00zzC8XKuDsB04zAsHBvRjLovfQe4LPXjghYb
	OY3ktdDPldQbybjhM0KAQ8cQBB2FtCfcb585PzmRv1RGPV9X+XssGTlWH6GMTM9z5inot5gQM5H
	HxU9lD/u0UWrzh+EIGtbsaABICs4DXAljtmrlk9yaIk3qZcqZWM7kHD+k1e3Vt32
X-Received: by 2002:a05:701b:4503:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1b5524d74aamr37061262c88.14.1796200122331;
        Wed, 02 Dec 2026 00:28:42 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm83386882c88.11.2026.12.02.00.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:41 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] media: coda: link to the VDOA to fix use-after-free on unbind
Date: Wed,  2 Dec 2026 17:28:34 +0900
Message-Id: <20261202082834.3764337-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

coda keeps a pointer to the VDOA driver data from probe, but nothing
keeps the VDOA bound. After the VDOA is unbound, its devres data is
freed, and the next open of a coda video node uses it. On the i.MX6Q
SABRE-SD:

  echo 21e4000.vdoa > /sys/bus/platform/drivers/imx-vdoa/unbind
  : < /dev/video10

  BUG: KASAN: slab-use-after-free in vdoa_context_create+0x34/0xbc
  Read of size 4 at addr c9bd9448

Add a device link from coda to the VDOA, so unbinding the VDOA unbinds
coda first.

Fixes: e7f3c5481035 ("[media] coda: use VDOA for un-tiling custom macroblock format")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and coda binds again after the VDOA is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/media/platform/chips-media/coda/coda-common.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/drivers/media/platform/chips-media/coda/coda-common.c
index be37ea568..48c18533e 100644
--- a/drivers/media/platform/chips-media/coda/coda-common.c
+++ b/drivers/media/platform/chips-media/coda/coda-common.c
@@ -396,7 +396,7 @@ const char *coda_product_name(int product)
 	}
 }
 
-static struct vdoa_data *coda_get_vdoa_data(void)
+static struct vdoa_data *coda_get_vdoa_data(struct device *dev)
 {
 	struct device_node *vdoa_node;
 	struct platform_device *vdoa_pdev;
@@ -411,8 +411,13 @@ static struct vdoa_data *coda_get_vdoa_data(void)
 		goto out;
 
 	vdoa_data = platform_get_drvdata(vdoa_pdev);
-	if (!vdoa_data)
+	if (!vdoa_data) {
 		vdoa_data = ERR_PTR(-EPROBE_DEFER);
+	} else if (!device_link_add(dev, &vdoa_pdev->dev,
+				    DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		dev_warn(dev, "failed to link to VDOA, not using it\n");
+		vdoa_data = NULL;
+	}
 
 	put_device(&vdoa_pdev->dev);
 out:
@@ -3220,7 +3225,7 @@ static int coda_probe(struct platform_device *pdev)
 	dev->iram_pool = pool;
 
 	/* Get vdoa_data if supported by the platform */
-	dev->vdoa = coda_get_vdoa_data();
+	dev->vdoa = coda_get_vdoa_data(&pdev->dev);
 	if (PTR_ERR(dev->vdoa) == -EPROBE_DEFER)
 		return -EPROBE_DEFER;
 
-- 
2.34.1

