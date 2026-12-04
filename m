Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391086;
	b=A+vn5ETMzZYjoqoP+75k5yOduvOCSQ68+Ajn9lu7Z047xXsUJ4/F77wJScKARda0B+84
	 IuP8/t4/laYNNGrxTBGBttALQINCZEUY57gXkDgEldv0nNlx32sA58jYoLfHK0wKl4Sdi
	 CPGGWt6345aH42dqOqDSWsjP6JOp3zas8gYzZR0cFc8RAEJt0d77myidLRW0QwGHh0U9n
	 LPAXx5s9/6eud8eHr8ZDnn4T1MwvWyO5Xh3UZzE17+h0Rn37YDWh8AU15YZqWHrvMqIX+
	 FUd59xZOpFBSfcnvdbuyJ98y8LBryL3t8bcGM0v2PrOkn+ThEkJWtqEnqrDqMluOVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391086;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=LmUALEwh9JyuEF5s9RZiqkSgBujo2lCfa1J9IbBmjFc=;
	b=XI5cDbjWlDw2Fy5wfajl8E3mj//nxWwXkrKIYGywm+4fkC0gBjcPhyXRrHujTrqWJCdT
	 eH+mYdcx5l3aFfvfd/mPZQITo9lJbYnaNYtdxM+ysIyv7OGTKErLN1Jne1MJWG3GM2LHz
	 eEFb2B1HYP7467JZSrp6HvVftFzAd2JnTpA3lq1/nQ9ke+lsF/vZpbijF+ySGsUPKCLJr
	 isMuguGekIEo4pjJYmNbwZ74Gt6ZXnpUDCZ5lryUsFrZQBvf/Jj6gL8dWwN6mR5925YRP
	 Q5AlbDb4zy/Nb20gpWatbESTjUxe55lSIyG7ta1Atq2B5ZRKf4h9aNx65wM9Gil3Q2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Jm1ny4dF;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE5A606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Jm1ny4dF
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e3de7;
	Fri, 4 Dec 2026 21:31:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: zhenyuw.linux@gmail.com
Cc: zhi.wang.linux@gmail.com,
	jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com,
	rodrigo.vivi@intel.com,
	tursulin@ursulin.net,
	airlied@gmail.com,
	simona@ffwll.ch,
	ping.a.gao@intel.com,
	intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.auld@intel.com,
	thomas.hellstrom@linux.intel.com
Subject: [PATCH 0/2] drm-i915: Fix resource lifetime and error-unwind issues
Date: Fri,  4 Dec 2026 21:31:10 +0800
Message-Id: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa241407e3203a2kunm2a13d2ba44870
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHU9JVk1JTEpDSU1PT0IZTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NNQlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Jm1ny4dFoDUl+U13H1AYsdUxQrMpgLmkjeiZAqCs88hc9pRPyMWVAv/YWxdCq2rBejkXH3k3FpqOyQn3eHfLT14ruX7HLfBPQ85ZSljEBlmC9KvuUg13kf6uYhagK345dm1Kh9c+lDuDuSZL+kSm7HNVAKKdZBUYkkvpCDL/vVY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=LmUALEwh9JyuEF5s9RZiqkSgBujo2lCfa1J9IbBmjFc=;
	h=date:mime-version:subject:message-id:from;

Fix the resource lifetime and error-unwind issues described in the
individual patches.

The changes were statically audited against Linux 7.3-rc7 (24a19b953e2a).
Target object build results and limitations are recorded in the accompanying
review manifest; no runtime or hardware test is claimed.


Tian Xuechen (2):
  drm/i915/gvt: Fix potential GGTT leak on scratch tree failure
  drm/i915/selftests: Fix potential instance ID leak

 drivers/gpu/drm/i915/gvt/gtt.c               |  9 +++++++-
 drivers/gpu/drm/i915/selftests/mock_region.c | 22 ++++++++++++++++----
 2 files changed, 26 insertions(+), 5 deletions(-)


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
