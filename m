Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404115;
	b=rnqX/LssKF+q4Z7o7a7+XbZSl/xaiuAqlzuqZ9DivT7ASQwDajVX9lWoBmdBhGfC+1Ue
	 Z7BGaZ8R0nTpbwD4CoNP9lPkHS4BnY5JNevjZ6APjFF40bsJmaVW+VdVytQvIFjry4tQ3
	 5RjPezSEy4CpPG2RZoPkkEZtVB75iFKznhj9wnoW7hdJ4i2a6XwNd5mqFjByzZjItd391
	 zJ+BqgDZWQq9SgjEjHGB5ypragEwVHMMyXFXr7MI3rd7VFlJeisdS+6hyvrsTsEMdaqNO
	 0NpUdJVjwcvxF35A1ljkPj4owPnpg08NouN4X5CnrJ6PrHLzbHKRDmkhDjaNPcfm//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
	b=QuLb4SQsWIjC/RDATjYkbqHdiDvXDSFEAjWWDo0FuF1mOJ6S5at1NUOKjlQM0pX+jg8P
	 mE0DKfCgZEixBuvSgXRalQa6vBwUYVLTERuuV0s61RMzvU0T/8DdRiexoOauHVR5k9xOS
	 8er15tdZTv9+j71434EoHOmlJ0QpkdqPhjlWbqLJ8icay+Ll8+4bV6yeG6GwqwNFHZ46Y
	 vG6+eSYhClVypNGg+oY1YfWcYkQhQwEnBgS3TtkjVpU7pAocDXOmr1SidVGJpkY+5wG6f
	 LvDgsII6zFi8VVUlSpXFcOtcyHvck5VMh2o095KvMC13btkKFH1ofZnHZvyaFWKtxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1AB606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so534145b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404114; x=1797008914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=O8+XPyJ7v6E4DysmpyOTCw6L1u4eYKmUYxWIRovmRoZKXRNN8VZ0ZT33zC4kkDfyqm
         ITEBWE2QiK6YbajwbSBQvOxnLgo+E0o8jnhSEbvaqPLx5Cw+rjsJzW3/gua4Zd7MC/m2
         1yCh+TUZ0soD0/bcbI0E6FTMl1NUX5dL/e2BMTPxz4Cumm5NDKIxtC5jueienFj7p1th
         Ga4qshdfJwV+kshRJM27/PRVhdCr4hkitbqQ14QQIUniJFZBNMsQzGbEHuX9dWi0oQB9
         6b6aubdm1KAQAYCH+aWj/sk7B96mb4Gkbh4Tap7K0sSO6Tf+X4uNfcPbSudBC5TnZWLX
         cC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404114; x=1797008914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=E135QmvuzFMFwGC6Beeuo8+TbcOJreokSe46grN4QpLRPalVdbrSh87wQeU/mwQ7rF
         0U01qukMOXjhXj5ASHq/Ysrxhu4cXJbIYCwWV9wyLU8+GngeFlva2Irbk9v4UVcd8BM5
         XIDELORS8cZFBeg5GI9DCeuFpmcXTGu8DrjBBSLhAOHA8vGIKeym61exOrLD+IN+3Bzj
         SK9iw/k8mad9Via8ieh/fsIlA8QL9bdczrK0h49UZETDSGhLdiNWjoOHcnipK5CtR09t
         A2EU+fWc4b2oyZnLb1op86dFNgC0BcJQY2OZbz7aCLCgXNakNRaBEV/TfYSWWWAiEHX6
         LUBQ==
X-Forwarded-Encrypted: i=1; AL+hErFOa1yrQGIrWBvrCPigGak3Q7RTFnjCSmC9ROd2fMZVG4hxoghI4rJ7dyblpBcz9OHSUsWhpjiV/GL1iRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTdDx+ZP4rAbpj1u1J+KUhzZlMWYoD8QCkzK2ujhMISoE79ilp
	upyYjSKpooDuBFWOV2JC45dozB1jUWROZ6K4vEEcvaI+ZvPKmjitd0jsZz4e4Vy6fXo=
X-Gm-Gg: AZFdTZf7TR+XvbhNammT5gKRo843IcBtf5j8Z6M3FfARX2JLVIyDtBmJG5RiA1dpZZw
	GVIMENCW18BWThW///g0eNpk4rjTVfSaGl7DM2oVlFkCXRlZlottpy3CbBbPHOa+fN6bZZjSa9x
	itAj8SWXyjRFU5q2RcHOXqpjeEkD+4XymK77+tu0cMpnFE0p0lAz/YTJ1u6HwbhnOL63I334hME
	Fbny37Vq4YvowSCSuu2l7k8VYalhpaB0K+IaUldfyO7vcuw4zZMpc6enem+UFxARWqGVpO/QgDd
	BCxw4yAiTl4tkE+1FKctr7PVWE6to/j5cfr2vtuEQyKtW9p0N5gZ9Q9eFPpRF8tAOcGAWS6ISU3
	xdgOkAq6qtzH87+LT0CEanoly42Ms+Cq43gqlnxH/UsC7p0bBx4HWTo0Mv2RhXVOAthbBbhqsBx
	QL6dD0+iqNjYw73T9DdYZ5bA+DLNDRUpMCvdbcPNuqPJYoKBp5pUIJVcT+o77Ey6mYB5TSJ04Qg
	oz4HygspjqPc79/1yXY/EoQe5jbGyg8eZHQDhRg+UvBt78WdTYLdvaqvhzXcIetgIooxZJ/7LFD
	eS6ViKTEyh2D0rb2IzJ2hfuNl7Hta+eyeCn+
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr2292346a91.47.1796404114271;
        Fri, 04 Dec 2026 09:08:34 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm10144560a91.14.2026.12.04.09.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:08:33 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: xilinx-vipp: fix double fwnode_handle_put() in xvip_graph_parse_one()
Date: Sat,  5 Dec 2026 01:07:16 +0800
Message-ID: <20261204170716.1294557-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

fwnode_graph_get_next_endpoint() already drops the reference on its
previous endpoint `ep`, and the `err_notifier_cleanup:` path also calls
fwnode_handle_put(ep). Calling fwnode_handle_put(ep) inside the loop
body therefore drops `ep`'s reference a second time both on the next
iteration and on the v4l2_async_nf_add_fwnode() error path.

On OF graphs this underflows the endpoint node's refcount on overlay
teardown or repeated probes (deadlocking on devtree_lock when
of_node_release() formats %pOF from inside of_get_next_child()):

  refcount_t: underflow; use-after-free.
  Call Trace:
   kobject_put
   of_changeset_destroy
   free_overlay_changeset
   of_overlay_remove

  Call Trace:
   of_get_parent
   ...
   of_node_release
   of_get_next_child
   of_graph_get_next_endpoint
   xvip_graph_parse_one
   xvip_composite_probe

Drop the redundant fwnode_handle_put(ep) inside the loop.

Fixes: d079f94c9046 ("media: platform: Switch to v4l2_async_notifier_add_subdev")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with a
DT overlay probing xilinx-video: before the fix, a single probe + overlay
removal hit refcount_t underflow and repeated rebinds hit the devtree_lock
stall inside xvip_composite_probe(); after the fix, 10 overlay cycles x 5
probes passed with 0 errors or warnings.

 drivers/media/platform/xilinx/xilinx-vipp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/platform/xilinx/xilinx-vipp.c b/drivers/media/platform/xilinx/xilinx-vipp.c
index 786e4f2e6..d997fed57 100644
--- a/drivers/media/platform/xilinx/xilinx-vipp.c
+++ b/drivers/media/platform/xilinx/xilinx-vipp.c
@@ -353,8 +353,6 @@ static int xvip_graph_parse_one(struct xvip_composite_device *xdev,
 			goto err_notifier_cleanup;
 		}
 
-		fwnode_handle_put(ep);
-
 		/* Skip entities that we have already processed. */
 		if (remote == of_fwnode_handle(xdev->dev->of_node) ||
 		    xvip_graph_find_entity(xdev, remote)) {
-- 
2.53.0
