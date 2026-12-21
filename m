Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862617;
	b=Pd9rWmxTAEcE4+sHVh+xAQwNJyDZNpVQfPfF8oKjhKpxRI9xKffVfgf3kygWOaWKsZK9
	 T+iuHMNfMUNCKiZFNx6ybOeyk7YZw3Rluz3IKOaKtBWlh+T63Gb18nSFa8DtJtndSFHKs
	 VSDPrC91wkWpN/Zzv9wQZsxV8LQVmoAV70nJ72jjQFR9ywynd36Jm9KO4uNsXh4jcPMDv
	 D62WcMblcBcHiP1scYEK5zrsj52M4D14Xi2RrYIBFSc+YllMPRKol8Ba5ocqA4ysN0ISx
	 Sm51S3bXNacaHkuWTWL0MIZmrzUAqVhMMUAohnL3C0aPekKEc0u9Q8SBGnS9mjzYVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
	b=HZOz7WdZQnhT7ZRYOjvzdLgN/edbsSrqwnyu/lI/vJH5tRMVeSx1nAotPoxh2YjVgm4X
	 82+ILNiXgwtEO9b+TrXVlbDsG6rN/GEgjCvjhghFmi8RL+OFfZrio0T2wMNGjliDnmtpB
	 /xRqIeg2Sm/yBN0KuvIIufCMVt6NC81A1eQBAjpvVgeB+b15Zl50yg0eC6lC0I5qbx4V+
	 UUVPYgRcy9BnDRMEXvf+beknTO9+7rg4NwyRI397PxZvd0qMw15nHyYHO9iEmDkrG1BkQ
	 x+CaHXP7dsE8QkmogHboX3E9mGnT89YgPiKhbzF4p50PBuCYzVBSERrB+eBHuGCYbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D71606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D71606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f59c999af7so11374285ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862616; x=1798467416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=e2eytePTLUJ/+VJrgMw/DQMkAQ7/O3tCY/oOqVJ7cQhLsDmKHWmRO6vCzhSjHhBQo1
         uplpWBlsDLaqB7zDW2epRGHuPZonNH9eQXC5Cs+ecciPOMdMnq077CbdqZ2gqF/ZPoJ1
         r9TS+UsNyJJIja9Gh3NdAIXhoY9YWSDXAaV/aYyNF/C3ox23kKrDzxZ/NROs4zh8RR7Z
         b9cNyXFX9aby3TJwAlga0qoGN8C1+L51BghZTiNpXA7erKL5/OclCqS2rez2414McjbI
         8gj8OVryzvWUYIj/UlRKizgzIKrCAwbcjT6ws+q4R60rkPsfejX4P104fOT0/v3n6SAI
         NAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862616; x=1798467416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=YXl0my2ZBI0UcKy3Yr4U97IK8fJ0jqygNCkS/+Ia4x6BpYazxH7FOB2ffNRfWyfj4O
         FIx38IsWjNgERLqCbLK8I76u0FE6uMsiw/8bs7OsdzGWyAofbAMiar6hI2sUn73kxFxI
         yRZCPK+6kejK88kHTGcGigUnzLc47dgxKCwMjucApH/3Tg4mhNy8KZipe3sCbtB8gQ+H
         fQhPwZRm+ot4kVkDwHsaofST5PU3TZt9YcQp86fvRt6aarXnRx3s/EuH5jqxnlClNRBQ
         NhUNxQ4sdey/iKqJ68aN0qK/OFJ9xaTogRImC+rWlY1OcsWBEnCvGxG28adAiUlQ0bh3
         ZbdQ==
X-Forwarded-Encrypted: i=1; AL+hErH/NoSYegmEWOI7+8qiEt1VY6hoIU93OcIdI7GiihuQTKxL90hT5mDShOfNVgLBCjJed0rfyQmDx0q3kTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi7UihXLGbyXqjhcI0Nv+q7U9CRbTRWgYz//xiHhVefwM3lhWx
	aGko7iuB+TnUTnffvawVsMH8D0M168pGDjL24yxHfGbrQPN7ePgcSuKNN4Cf
X-Gm-Gg: AZFdTZduejYPId04N4K47hL5UwsZb2iH7zCJZdTtJSs9dBeRypv428OHvTIb2A1BH1+
	HZM12DadJRCg1Jhb2niTpiSFG4p6bs+VSfXbpEyWoANpKKSeoO1GnN8tQETBb/7jJcoypJAgjZ/
	HrXU+q50IJ08PGzhIqgftJ6NyKAeMntS45PhOyi30kJRGzOG9DX2UJi4F1eUI+PjDA2XAnXHbSG
	CoxZ0zgsk6nEpES7xhmRL5rgeaTL+kPR++8jPONeVcKvnSZbfkMMJgTgEiF6HJG37mgNySCpaH4
	WDxYoE9Eow1Ddx+eG2ajMfzz7P/na9neJ0XUedaa0iQ0GRE8wspb2uBTg29doyojF2j8DPHguDa
	LE33XUniWSnujQ8z3VT/iY/fuO2fucNXTIWZRoSL7AWgLRDJiP3MCXpl4IwcW274XRhZlULE33c
	AMHVtxXF4Ix61KaM5lvwYjbIoqtpQl+1Es0qUtzzxpfbYxAcuG6QiERYn029cA4dWmcjxExNKFs
	QCu+xC2yZXPyZ6gP+io/FFkHYbDQYU/miv918soIg5nMgze4DU6OTABdEneic49YmbdkrOUggRo
	PoKRVfFqOtBbXWjecNwwApp452vb/xst9enxZleT87PdVAS5oBwtAAOMLf2H2o8P5QteXb3n5T3
	rr11Gk133xhYu7A==
X-Received: by 2002:a17:903:41c8:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f58ccada71mr62485955ad.28.1797862616062;
        Mon, 21 Dec 2026 06:16:56 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] media: microchip-isc: unregister the media device on remove
Date: Mon, 21 Dec 2026 22:16:50 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215-vc-418-f9d2712d804225-0@gmail.com>
References: <20261215-vc-418-f9d2712d804225-0@gmail.com>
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

isc_async_complete() registers the media device, but neither
microchip_isc_remove() nor microchip_xisc_remove() ever calls
media_device_unregister(). After root unbinds the ISC platform device
or unloads its driver, /dev/mediaN and its sysfs entry stay registered
while devres frees the isc_device that embeds the media_device. Any
process that then opens /dev/mediaN and issues an ioctl, or reads its
sysfs model attribute, accesses freed memory. The devnode, its minor
and its reference on the ISC device are leaked.

Unregister the media device in both remove functions after
microchip_isc_subdev_cleanup(). A notifier stays on the v4l2-async
list until v4l2_async_nf_unregister() removes it, and until then a
sensor that registers can still run .complete() and register the media
device again. If the sensor is still bound, unregistering the notifier
also calls .unbind(), which removes the video node before the media
device goes away.

isc_mc_cleanup() destroys the graph mutex and the entity ID allocator
that media_device_unregister() and every entity removal use, so move it
to the end, after v4l2_device_unregister() has also removed the scaler
entity. remove used to call it first, so the entity removals that
followed locked a destroyed mutex and freed IDs in a destroyed IDA.

media_device_unregister() does nothing if the notifier never completed.
remove only runs after probe succeeded, so media_device_init() has run.

Found by our LLM-integrated static analysis tool under development.

Fixes: 920b2665f392 ("media: microchip: microchip-isc: prepare for media controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_MEDIA_CONTROLLER=y, CONFIG_VIDEO_MICROCHIP_ISC=m, CONFIG_VIDEO_MICROCHIP_XISC=m (objects only, no new warnings).
Tested in QEMU with a fake sensor under KASAN and lock debugging, as described in the cover letter; not tested on SAMA5D2 or SAMA7G5 hardware.
Trigger: root unbinds the ISC platform device or unloads its driver after the sensor has bound; any process that can open /dev/mediaN or read its sysfs model attribute then reaches freed memory.

 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 6 ++++--
 drivers/media/platform/microchip/microchip-sama7g5-isc.c | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
index 1d029b2dbe06..65ec6d5f1bd9 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -623,12 +623,14 @@ static void microchip_isc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->ispck);
 	clk_disable_unprepare(isc->hclock);
 
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
index 43f718303a68..b8ec24e658d7 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -592,12 +592,14 @@ static void microchip_xisc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->hclock);
 
 	microchip_isc_clk_cleanup(isc);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
