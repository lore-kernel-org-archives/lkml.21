Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723643;
	b=CF8rHBO/cSJv5E0ojqbpGm7ksx+puicvJ416q22YFygFiDEYkwBn7vdet57PcxCJWn2Q
	 0Aw4g+6hVF3IxFNJnkwDAAfPwXpEZWkWvow2iRfKbFGCNxpeZaR+PnS12OKvJYuwGwkQy
	 pxqyGURdOnuac08CaegHBkUae8warf7vGvd0ZRWkweC7H1F2m+YjuXLa5uSo+pE55aw+J
	 WOKnqS2A0EBW1iRbiRVg9UA5LWJ4c3b8kv8fjb4GWCGLcao30t63g4RTT7OJCmYPpsUCr
	 KEnBWg+B9OEHxhpume+mT/pTqCt7DqnF18cGhjqVkcSpoHivGsHpINyAwUoJiolvFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
	b=zP1JYlxFJg9YQ/ovfSyMC56vv3puSWkvMDwxIWy5vQEmJ9aUZFRQNhuCwVW5oRJBXvAj
	 25PA6PHgih4fSKW/wTtZZaRJxjS8OzyIL+AY0FyZGYCvLvMEEV+te1mLwQm0IoILAz66E
	 BnI3NE/CRuGROtmdUVkxNpMRhyiwx3dhL/tUpe4VIILynggXccPnLonQW3YgUa0AizFQ9
	 J8ehnABE+sQe5KZyAhizeL/T1F2lsQPmeQy7eBkiaQBD2x4JRRm+DRWOx4PqLvAHJ6Z/j
	 kRPAMHPzLGr47Iyq6J4NE46cRtfIeXMSYpnGweWmdF7hqu4GDkwVyDiDZtZhuVuL0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yg3vxPux;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82878606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82878606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yg3vxPux
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so37867755e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723642; x=1797328442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=Yg3vxPuxVhBFadY8u002pLmO96YbGzgXuQmaHQbXqMxm3/KSGuOAMiujAY2R45YZdb
         YR2CBWdYx/h43kpT0I89QoFhGuSqiQa2QoKif5UDxBiTr+LX0cnrVEtaGFiAqzvNJGW/
         LdGveh6h1NNlolCTUjnFC6vtFv/pxgEB/IkanRPCgjJ+XDdX/lv9lQXRqij+2JQF8C74
         VLB1GoQHvhOmaJKX2vdLLgH+ESbN95aKAU2Aw342aXqisGd2ADmMC738DaXUuViWZ4Fk
         m1o6s1H1dDO4BJdMoRRJlq/ysCvhpX3Kf9woA1i/6+0X3qlGrcoxeS69ltpGTHVR1toG
         CNBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723642; x=1797328442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=bZB72xORM/FjHnKAv7MdNpiyb6VnFGr9ty2qXwu9tB0J/uT/RUU0mZ7QcZ4yRNMUNd
         kQRCwsOg6fwXJ+fUv8mdFT9WIfSGmDLB1qyVsuQ8vFzWgUsIVVFM8yZ6K1AyoadyI5pQ
         g/gCJfxtmRQOzJXEPLyW32lvLym7xkJQK3vehHDv3rxUxJLuq/iEtkRCERbcSV2ku78V
         hJSP8BdVt6E6t4WKB0a7anM71CBp/PpX9wdmf665AfR1W7fkIJ11HOOnR3YzVgvLbZB/
         t380oNDGmkfHXxVO3dq9oEjSSQNTo+vW1W7SS8VHwbq5PbxGC4yN0HInoc+hY0CASkhL
         UJtw==
X-Forwarded-Encrypted: i=1; AL+hErF/nG0M4tjkqgKT/h9nb2EFGVCFGn+UgPtK7MCWBu/CysHxwTxPRirDA6lKtlrEmZKtRZwoNg7rb9hJ0rM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gxd4SGRxb/lWW5WtEMTgfFT7qIfoEIY++2O+4VLyLBxQD/6wH
	/YlXAEVKVRtpb2QDXmQXJItX6Y2Vue0z+6gWhk+r0qAFgDpvSbVoSIg=
X-Gm-Gg: AZFdTZfM3tI8PaW928MjxL3bSl4PwInmTH9Y3fyb8U1ZT3JaNlRQUuIWrhs6/hCQ6Go
	j/qPk64tfaJt0j3zcWOK6a4LpW2xmER5ExOmXRO9Ut++eDUe1YkZvROILO7WPuz885Lfb8xPBXm
	TD055DyXvPhLBTw+NRg34BFcrlqmWCmpopLpG2HXA7xcmEWJcvvHWQ5T+rJNFC6BCMyqlilYSJs
	U1gw+lvIXcynDY5ytthzcFl2iopgmitFf7LpqDnfYM3AVwCnLiIR5ZeOBEDXazHIYE9jW5uX3Mi
	IxXC/YmmdZxnjSQ/sis2nWts2tu7xOpMmXpH74Se505rvbEgIqMw8+3Se645c2+0JY8kP3I/go3
	aI+nmPHtIzx9MV5sg33ivX5h/m8H34ZWMTH2+ksGHN72QI1lT8ikdoy7/nK8te+Uv0lusgV+vFa
	zyeuIa3cNeUIhuI/RMJj4Xf70RhvxlUNXsw+mFYuNr9egcd5sQR9a+7hYZnLn2Uccq6QgevTpqU
	sDNajY4+UE1uDaUIFstOgHCdnHMlBIdRbe6yjQx6bjdKyBp6LNWaEdNnmp2J2VxL5ADxOs71ZJj
	8KAPrpfHko21eXhPKp5vK/xRAhFQ3/gGOgRUYQj3N3qunKhLyzDKr9enTiGdiVgEfwli5A7fxt3
	VeySeF0aE+EMTApXPtnu8NfGVUzM2WeJhwVHNTQ==
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr288675855e9.8.1796723641830;
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.54.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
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
Subject: [PATCH v6 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Tue,  8 Dec 2026 10:53:40 +0100
Message-ID: <20261208095342.67877-4-pavone.lawyer@gmail.com>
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

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of each clock one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active. remove() has already waited for the running job at this
point, and a job drops its usage count before it is marked finished,
so the count overridden here is not one held by a job.

The probe error path is left as it is. It has an older bug: when
media_device_register() fails after adding the media devnode, which
resumes the device, the suspend callback can run after
v4l2_device_unregister() has cleared the driver data.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 81686fe322cc7..9b22dc6a808a3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1921,7 +1921,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

