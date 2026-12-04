Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373099;
	b=BNcp2QDJSwMB4ne4MPFQBNSOUrfABG9zeA0AhX/gLvBduVfPKzn+vWtAiC4PS0wg0Aij
	 QTYC97ZT+9jFWp/ySZf7Cq+yhMpDPFTol6EQZNVEFqR4CqLeh5sAag0dmcZkCq0JxXwBG
	 zDpuV0i1OqRuP+CMndbmaLikHOBjiLX6Us18BG/XkIIVnlWVS/pl07Mf+AtdQKY1n9HBq
	 jZ9fyPmOLzlK++/uT2reJs/iMtW3bEG2yOne2Fgq1w+ErxdvgFQxsCaDtXHRl0MAt8Q9y
	 khLFXeam0PPTibO4+Wb3TgOY0+En+ffG2x5+F/KvqkYM6V13cN4C05yR1Jb24dZe7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
	b=HfJlhR/QJBRqyyLSFRwfMBsiphUmllSefEzAc9R0P1kLKdFWsldZ0iocEFZ7v06S0SPP
	 hV4H9YwGeIAbjfowQ0PMuGdNTTHsdjitreR19PPVVFG8BJ2V3XLOPkA/5xESOPiBdg2aO
	 w/JQJBqSIyaY4cUvq0gr+OJ8AZO/vLXy+g28xXbHHl/Je2TzZoyWpnZ4kQFbIUcXu7Y6e
	 XWZ7Gcv7AlQ8WSxl+H4zBsEqYV47jphVGyZr6+BtcYduadZkAUjibLAAkITTiRlhtDH2A
	 xQQtSEzxx59uUG+XLQCQZ4/vuLG7DIy7ULE2NHgIPpqDeVu5fxJgLPWacuj/LzsEiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esrL6P8Z;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A995606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A995606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esrL6P8Z
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so4009035e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373098; x=1796977898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=esrL6P8ZW0biStcuEhccBAndv0Bki+qAzr64ZHE0fF3/Cf26+aowpACtg127RBUOS+
         3VRjhEvQ2ZdnZLHtto2Zuw1ZJnQUrv4QgzJUZUC2KSEGLWCngtcBqHqqAM6RefI4ax8f
         pNbnR9R0CpaNMg7a8khVp2CAFt4l+6usyR/aIHCUtz00AY2BnN/DLVqTmV0ffBNhdFB/
         q0GQPnEpqJUOe1B6P1Grwsd8iSm2JfCt6VJ3hQdi+Cr2+9ZtXrG3/b55G9Dw42MmU07o
         ZOJu+wr8s0WEfUJxN0eMlxOq9d0niVHc3QJ9yq+b1u84vwt63CaxnhJdwJCpYE970akF
         tOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373098; x=1796977898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=GR9gyHV9+n036KM/AxPeqXckEQseW90grYx3MKiRow3sPBWJz/25IKHSn4TZThkYYQ
         6o8tA2AwGKTcXkvj8/1aJhqKdN8KpIw6jxsGt2cI652iMeLBkjdBeO0qEdZ0fMFe4hl9
         9y8GA5G145n5AuCFr5aeyAybqJJV5tqH0MuciHGbXwrxSPu7xOV9RYJlZ9PREekVUtDQ
         LHYRkuathpnYEeSXSeirJZjhBhKggQ4NySjP2PeNNFckQioGqGD9JFZ1KTqujeQk00Z8
         HoFQpGy5Mq+8Ec7bGt+fGjccx/TePCfnwNEmnfi/1qNgz/Z5tVjzxnsel9RBt0wSAW4i
         i4lw==
X-Forwarded-Encrypted: i=1; AL+hErEsJ5VqZS/1N8E8qBKgXtPLfgndXbQOtC5+8SkfzRygndk8EK3rLw45APTe8igJAT2xXNFfy981aEYZBSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KB+qeNntnp89iwp+2Eyuj2/f1ttIeaeXlldW33qaY+JtKwflZ
	fhibVFvL0qnKrX+oGCxz6wIFl5SkaWZhN2JtPL8066hZ4mFHDO7voOY=
X-Gm-Gg: AZFdTZe0H2YJPw1lvEvR+3H9hXvOQsIUM5Vyc5LXgq2cIOVe0xZebZBexWQipoariHf
	CFXwWEts62qlGB++4TIPSBsrRT/jQMYSxEVgGaDhMQL36aIfujFtZo4jLTveeKWn1p121rzgWJY
	HM75l7J0ojTm+KckxHnRbWxSw6Y7LCz4PQMWivOzq3J2d6R6351AVusxI8fS2XNIfd/xveRYP4O
	vBRI8ZchUKhtqibw25Bv1jm27xw5o36cPT6x8vGS0pcfA/CA+l+GLE1vO0joClXCA8c01E6BLcg
	G9am/TukisIf9JEXSwZ1HZw3DamndIZoxzp+WzPZBt4j8lwxphMoj3+z+JrbecG99Jk0K1J2HgQ
	N+tp0BwktXAUByWHDJ9s5ut/H4JH0Wh+mcI5JqnJCkmHcao8Hy6wGSbzTsRi7+DCtwSJ4aFWRxK
	A4+JCwNcuQLw0RYf2Yp0atv8czxByiDyOLLHQBlh523cxt6gCU+asqhTfVQZ4KwthVmd1clgw9+
	3Jir5H4cjX0C9g9JMKNIbr2uFkzjkY0mJp4ec4gh9detgaQ/DjKFEWgFOwWkQbgND/xyNHcl2yR
	rgxft1BTSqyjGwXMlLULsPT0A+Tl7y6Pq25Cy07jcQY1CkyI2q60u7oVM6kpi4nQCuTES/yeIAg
	SZ/UseA3TkEJyHPRh
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bbeb8eb2a0mr15010075e9.26.1796373097762;
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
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
Subject: [PATCH v5 1/3] media: rkvdec: split the V4L2 teardown and unregister the devices first
Date: Fri,  4 Dec 2026 09:31:20 +0100
Message-ID: <20261204083123.30740-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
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

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, which stops new ioctls from queueing jobs, and release the m2m
and V4L2 devices last. The PM calls stay as they are.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..262ff6a407986 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1897,12 +1901,15 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
 
-	rkvdec_v4l2_cleanup(rkvdec);
+	rkvdec_v4l2_unregister(rkvdec);
+
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
-- 
2.54.0

