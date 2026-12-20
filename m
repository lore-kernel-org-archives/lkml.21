Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769853;
	b=SYF+Q8AfkAdTgJPpJ4lug35lR0HzCfbcARtN9BijeG0sM6y5G2cez89EwewVUjdRZOyl
	 1I2LEDA1tpWCxxoR5lkHBFRUhs8Wub/8kwQo5VanxTyHOEATVyhARoTfFUAmx2MaytZeK
	 eYVcMrdGdaes7cD2entRi9OvoFliuh7GN5CGoC8uj0gAf5wGO+lvsATqoimg6YRUwyDNk
	 iHfOhxNwTKNqoYkqBAjtSbi7R0mTvNrhHhAptioVLIHE4enO1OeWGZeSYbj40BKXAgMN8
	 PVzCnjJ6XEBlJeVFgL9MAJwTjqa1hKjJUA9R5A7P4L+CCP/8swBaUEL7PbZdcgmI50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vbj2fRLjC3fgjko4PsVh8D4gGdbAP8uWqRpvlpEMonU=;
	b=0a9RpzJdYnqEK9bGUmWmwHAivdeMIFBzwb9BmtY/8c/b7E/Nk6tPC2G1pjoSYRq17Dow
	 i/O3ZSOlD4texS0LRsb8UZUdHv67HYeiQ7TM+keKwN+UmM3Kh/VVwEwx3u39WrwU0h+rC
	 XNaHpdYVxrB/dDocjZQZ+rH+c6HWGwVuJkgElcerQrgVhdaCIh5K3xj+N8eQAZe/6JkJj
	 ddfUxb4BdKbfP6tjskw+mQs+POhviaO1hTxjm/KVLRAOsDSubX2GT5ZwqhYhj8RO5L9iE
	 6GzbhDhgjs50/1cVBv9GehmMaNzPD38ziG31zqx6pWhyUIMLp3KTyAzh4JpI7Pl5MXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaHZsOcV;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B26606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaHZsOcV
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680bbcc9b6dso2561791d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769852; x=1798374652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vbj2fRLjC3fgjko4PsVh8D4gGdbAP8uWqRpvlpEMonU=;
        b=OaHZsOcV5XxS6grHlxWeAopKXIrbocLxGIX1iEmXojjdF/vukmgtKkKNPM6OjKX45w
         HT7PGMyXRmYAw6/0xvP08EwF6qSQ3DqnpMWViO/FRraSa/E72xGfDo+pnhrsaGRmv4lH
         i9HEpxnETZDgzeMcg6VphVWXJtziBeYObrUr6vHH/6eUq0G9uBIzp+EU6ZLTZyK25Tww
         8nA6v3HeIGyQzdhMmPBT60oxmCt2dbgGKdUrLX/DmdHCB0z3/pSVERYFFvCJo58VIK4/
         S+MlK6U22bbTQwVx7juGRZh+ASnFjWdgkkCoNaCJ8D50FWuBeAZNMBzVx1vcbhaqcFf2
         DAnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769852; x=1798374652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vbj2fRLjC3fgjko4PsVh8D4gGdbAP8uWqRpvlpEMonU=;
        b=mlBi9Q2IUd6Z7UMi3VnRVjD+jq39/OikRnepPndzLssZKCV74FkI5LuADtBu9O6lGt
         PU+RiVp9h9Uz0S2r900M7HwAY5jOrmb5d639IOno8VTWKYhz7EnIREgj7uAd+T1FkVx9
         +RjEc3HsmLqvmqQXG43glWKOuBZlHnuCXodHdkG551hpQQFEaH4t5DPzku1fkQD/6I04
         WnyqSyJW0dTLR6Z9mO0pyhsdUlgkd/jvaingp1b/RZkYEQOIqA4ltgd05riP5wyLH7WA
         flHi/CrFh6tx5B1/eTEC/P1+urdAaZ0fXBdpdemYTOi7P7HtxZdBL6lZeGaT0f5xf6oK
         ZLdw==
X-Forwarded-Encrypted: i=1; AL+hErHeUPQYdSI+v7i2vy93fWZu94yjeNfV24/Iz+g/bjlWz+y1KFQKdWvFPRluCpRz2GbqThPU8jGgbU6CCNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1KB0zWd+aJR0Vhp+WJGblYbk5c26IW4gNVkmb4bhFq/IXRvEL
	o/FzNRFdGQA9K0xIZGwRnCcumvPCasj0F1I1vG6NQzObrvDbghVNNwdx
X-Gm-Gg: AZFdTZcOe1PDFtWpyYnvPxENlSczq84L/KLCfdobn9bSkNClDyiRAaiWNP7w1NQi+VA
	MkU07a73EVeMzlFnADSQ9E07MKRIlIqYp5vFacLc8bzBZmBuxXB6deTUmbxWMS4vVCsr+kM4lpW
	VLfNRqifVqQb4j/dtGqYKXzVV1V9HOsJkX+O44KGdbLl+vWF0McrT9XPBd5bJvzXk9IDHn8aTRw
	otbV3xWgZx8nQVSp/ZlcBlUfMkWaSJJFZxMFQw54gTbAOZyZNdn2ckocetv0VDzFSXQ/nXCNCJA
	kA75S95f15MGw4qtMKPM/QAFqcmqwKgFNu8DO7XK5JH/eFR+Jd6DvuYza1NWcpTNb2YIeaLI0TX
	aZJm4cXFU3WBMP6n0VNZ0C7MEkUQxKeBB/BtjTWMd/eE7Cci9EYYAz3ezyWQIuHBmDYw2/8otMn
	I1toXgvKFffBHZZdtR3+YpEWG94P0kq+VMQ9D7qkpY9ZoCgdafD1Ft3D7mhRlsTTm386PyxBJEp
	9b5+Le0T9GqyUdoBtkxtdBGSG+KfNkKlpWEwXa5X9UqAmeAFetJ0f16XiT8IqoxAi9iSE6PeGvD
	QGItzraPn2aCKOYUulyzNVE3ls3fApn62pzFh2g8HycLnvUfU+Cj1456T/AaWxsqImzorHE6t38
	nQ6efjoAbT2gG+4G5XeHNxcFZ1tUTxGeth8vbsVc0eN270QqMuVxdy09LLghauK7BkkRcXbqa+G
	sMoUgzc7qjTs6tHOFKB0vkSltLDqIaMJjuqvInX8a+fVuvJXecPvgINrDthqW6yjSlL7Ts1ByLA
	IdDbfFRzpl/CWjPZ+o=
X-Received: by 2002:a05:690e:168e:b0:681:dd7a:f393 with SMTP id 956f58d0204a3-681dd7af5edmr1068407d50.71.1797769852167;
        Sun, 20 Dec 2026 04:30:52 -0800 (PST)
Received: from localhost.localdomain (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm1603675d50.6.2026.12.20.04.30.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 04:30:51 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/panthor: Let devfreq manage the cooling device
Date: Sun, 20 Dec 2026 07:30:50 -0500
Message-ID: <20261220123050.75359-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220062121.67302-1-jperlow@gmail.com>
References: <20261220062121.67302-1-jperlow@gmail.com>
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

panthor_devfreq_init() registers a devfreq cooling device but nothing
ever unregisters it. The devfreq device it points at is device-managed,
so after an unbind, or a probe failure after devfreq init, the thermal
core keeps a cooling device whose devfreq has been freed.

Set is_cooling_device in the devfreq profile instead. The devfreq core
then registers the cooling device when the devfreq device is added and
unregisters it in devfreq_remove_device(), and a registration failure
stays non-fatal as before.

Fixes: fac9b22df4b1 ("drm/panthor: Add the devfreq logical block")
Signed-off-by: Jason Perlow <jperlow@gmail.com>
---
v2:
- Use the devfreq is_cooling_device flag instead of a devm action
  (Sashiko review). An allocation failure for the optional cooling
  device no longer fails probe.
- v1: https://lore.kernel.org/all/20261220062121.67302-1-jperlow@gmail.com/

Build-tested only (arm64, W=1).

 drivers/gpu/drm/panthor/panthor_devfreq.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b02c..38fa44fe2b17 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -3,7 +3,6 @@
 
 #include <linux/clk.h>
 #include <linux/devfreq.h>
-#include <linux/devfreq_cooling.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
 
@@ -129,6 +128,7 @@ static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.target = panthor_devfreq_target,
 	.get_dev_status = panthor_devfreq_get_dev_status,
 	.get_cur_freq = panthor_devfreq_get_cur_freq,
+	.is_cooling_device = true,
 };
 
 int panthor_devfreq_init(struct panthor_device *ptdev)
@@ -140,7 +140,6 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 	 * the coupling logic deal with voltage updates.
 	 */
 	static const char * const reg_names[] = { "mali", NULL };
-	struct thermal_cooling_device *cooling;
 	struct device *dev = ptdev->base.dev;
 	struct panthor_devfreq *pdevfreq;
 	struct opp_table *table;
@@ -260,10 +259,6 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 		return ret;
 	}
 
-	cooling = devfreq_cooling_em_register(pdevfreq->devfreq, NULL);
-	if (IS_ERR(cooling))
-		DRM_DEV_INFO(dev, "Failed to register cooling device\n");
-
 	return 0;
 }
 

base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
-- 
2.53.0

