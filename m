Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723640;
	b=lIyRyMSfMDnAFRaX51h9TiKE4ALYCnTTPHR4BTr2AlFRTe1AdEjB3qmuEWNdInj3wsyZ
	 89Zcb+NQdejH8mS9V09gE+kPyoG2DclzQ5skNmrYDHAfB0zd1S2m56JTM0P5iBXxqE5D+
	 FTsyqi+TIxllkxqgnRA/Td0CV5ViijGGByA8U/DEhGcLyz3ur1+S1agFKkBpkmZwJb8s0
	 tFKKAJMcwKDO66CGjV1HQy+k1fhnPZw9AACRuNgxH89kaWChiZl3bj0AJNfWJLGY60Oqh
	 7YDA8//c+v/nu1eIvFo1+ovDXdU79SQopdeFgOe7nV6zUrozKQXOLURRnxlTSssLFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
	b=s+icnuEr7ZNi+/W/dX4YhmYIV3z/GhMqrMxOcw6SwcBgwG8JrK2MCsd1yxm+NDIuXFxK
	 21C+9X7HbU0NiSI6j7/8a3Dcir4c0z0gHdo1F1FdXPYkP4T6VS/TsKV/lrFYNUwIHxC03
	 wlLhBGFlyGCAFeguMQD2tfG2X+8nSf8gQdfk+vsa5/G7NlNREfQQ1RZvv6mnByJvZYpZd
	 i+BU9zzj2KSNhqOheOzkc6Jt8GcO2XCauzoOX940clFE1h/Qb0n7fSNy/e0K/8HsdlL2K
	 QqzurWEBh3f0eeMZKycQEhWNUEirBLSdjh/+Qly9+cJrgFXgIIVk+gZL9M29STlRXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZvwHVJ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C07606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZvwHVJ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso36437325e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723639; x=1797328439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=U5ZvwHVJgEb4vYrT6PbTn1WX2KGxxwsTy7WdmAb30rBcD4b7jUIEhUvP8PZMqleU2h
         cmXdAnP2yLBPmCfopURrs9qBsDZABSZbnU/rIujHUBluOmfnDWZ8Z4Lc9VZtZPGy/DrJ
         hQCOEw/+9mSRRu3qgPbCHkj+Y/IShdBcg5AUNU+5S9LTaZYld+q72VhAxUjvOmdmqmcU
         Qel8KO3DXl+nIrKVvGkDQlKTdpQq3ieuKvDtOYASXiTNEPeqw8/Ckae8fsBfdHU1kdhD
         oFhUKpw554mMytv6LEkwE0FdDmrjjvEeySYoKlo8MPi8iXu9yKFpuLNisjAqCEUwX3JO
         012g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723639; x=1797328439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=pqMeU3NlWuoy+maP9YQ9slV6tUxly//jTyweKMzAHD0lIaqPqPENy6oEJclgSt+zUC
         stw3oZUkPP8jMNLdo1ISqSBEDG9HRWh5pf8XlJ7N84d62qzdi0jkqYFqKWDbgmjw5QM3
         t+4uY2vmHL6sKImzwjtNdE3hTom9IoH5KwXf8sEd15ADwaXevndMUkUJxIjVxD0BF0Jc
         eo2v1pAEnQwKD8qOU+ndjHgJm43RscJwMnrjCFbOxp2WqAZyAdN8PLBHMD7YwwpvGV3x
         EIEirrIHF1sBrnV9nt13PbexeO0IpSi/dx6xWIdxlk1NnhSjhBGQhlCsMQrZlogwsCsp
         sIqQ==
X-Forwarded-Encrypted: i=1; AL+hErFjEpPrHsSN4jg8xLqzSHK82KICTS7KYDh16mY22bx7Y7KCRI7d/qNm4OwPTFFBIMkj0//FTas7gT9zeQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x8Xn9IMWRyQ3+lAaeNW7PH1Pg8FcmrU7zGi+/pNWWFO2mPyJy
	mIWfeR3yN9NFdnDNAhdaK/ENvr1ZFQD048OAt7SBTtiijB4+fAWPevI=
X-Gm-Gg: AZFdTZcRKYtNQP2QBtH1rPgYNUY53WvRv/qg+jlMzSC8BCCOTWPG0+0RUGSNxgbfaBN
	09lvqyv2kBASDKItQr/mJB/dUoHcud10k16lMTuMY6zEhQPJDzXeANcFmLSMvCj9xNk/xA8c4FT
	f07Tqh901SW94qyc/8VqNHIqVz0TgODfX8DZWHOoDRDhpWw6QfwSa10mH75DJ9LUniPwTdRv4In
	8Bk7G2afM4lFjXZ8RftvDldoWbpo1VwwMoCwfQH5ot5wdqag+ZOUFIAxQxgr5Bfsb3hh6TqkMCJ
	q3Krj5ni93ktRNcIS1PDXpxiFgkNObDJPuZhWS+mq2A3J5OTOHVxwdqdzckRQ2jgltCMVIFSRuI
	26gMB6eLAgcF8iy1WJ+b0AhIgcerMUWFJ73+zatF2gQ0i1923id2ozR5h44wukiLvzq+xOFwMJn
	rWbAU3awwlMLwgxzr2T/afebO9/XN2fRAGYtZgs49lv709/CRbgILv1Pydz4KXm77DL6/RyaQx/
	3JNVhy6/N5vAjSWaPnKk+xjhzTANEPfXL0grzVYJ+VZJ3UO14MgWEU44yfELwSgC62n3rXXrlx+
	GyCrWCalndHsTVsz0E41X+uM26+ZAIdy7YsjzMD1EpJ+mkj6iMyyh8jdpAfW96BUfHk2gkzwcf7
	dDSNO/fAExY/thnff
X-Received: by 2002:a05:600d:82c1:b0:4bb:eed1:4c49 with SMTP id 5b1f17b1804b1-4bbeed14c66mr272743435e9.15.1796723638793;
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Tue,  8 Dec 2026 10:53:39 +0100
Message-ID: <20261208095342.67877-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up on an ordinary unbind, also of an idle device.
__device_release_driver() resumes the device with pm_runtime_get_sync(),
which marks it busy, and calls pm_runtime_put_sync() before .remove().
rpm_idle() adds RPM_AUTO on its own, so that put only arms the 100ms
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
on unbind unless something holds a runtime PM usage count.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: left out the move of rkvdec_v4l2_cleanup() to the end of remove(),
 the previous patch splits it into an unregister at the start and a
 release at the end; wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index cf5e34f7d7793..81686fe322cc7 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1916,12 +1916,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 	disable_irq(rkvdec->irq);
 	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

