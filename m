Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007453;
	b=zImzJLeXUNyxdhpFq9BElk74IVmPMScjhCQAyYr1H8kg34Bf2WyUi+uEAy9be5liDrG5
	 SEAXLZ2yns0cFUmb8JXI1/jtOoD/jyuX58ttXIFQwHm1msscBSeaOxnHx1ceyjKeuzKK8
	 hHh5z8Pg6/t684s/8b1rBFJW/JLy/jF7YkZY/bVm4XyXt7Asf98Fq4loMTYZ6YcSmxHIr
	 SNK2QY2JNZarB2mxYYB6r5lbO3sRVjO66WmNKI46HidgHqvpgR8PuvaNtKcisV7bcXs4U
	 7yViFXNFizlwGzsL+PiBe9+TOD5MTQtQUpfBHlN7F8y9QQ2X3/gj6KblMcJmQKjqWRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007453;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ITkPxqFymLOACatwusl8Ogpm9t91F4X7OjsGcccOm5Q=;
	b=OzduIz62g6bZ5AevClxQ1zAepv0d1bqoZ5g2FB/gZibs3UR7OaTs4Meda8V6NGa2xTMY
	 O78bFKUAdmlvhrkG+qh1dlLq3lWeDeCkc1acwxs1aLqqLgVg0K7U6G0c39b4OOWcQp8MO
	 GPu0bP6EERF2F4bv/noacqbjeHGg7b3qPQPTurAgd1+vBKFV6JZpaH6j6UYlymcEM+PyH
	 lvJSPZLlODsnrQ2dweE5Ty0G3okOBtlSdFnOtFduQRnnPDkQWgci10pqdPCNqnXMe1uLU
	 +b9V9uW1f+9xW1fxfXE94YLqkeefUd8T1izFKsOnMw/fs+0OE+03wYjzIQddvOankEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0B9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz20t1796007394tf20484f9
X-QQ-Originating-IP: Zn8h2S49IF7QKS64d7YQa4GypJlhdfMnPUPBWykEpxQ=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 10:56:28 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8353884390282290308
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
Date: Mon, 30 Nov 2026 11:56:26 +0900
Message-ID: <89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: OFSVK8O3wxGqL06iVp0AIQZbyG2sdt3H9mkkhGJvrTuTI29J3OQZlE9l
	aQ/rXj5xIvBjozI+6s9j8H8ZUzSm+Womw9h93gjOKmP0PuW/TyPxmFs6ehACWBZkx0GaNhJ
	74k4Wj5ywTcliij8fNgr8f9BHyEryJPzeRKCxm/jqGuDV5mMQcDl9lJ8s+qPqm55akiDFW2
	a3yF5e8Q+sawaFs9jKFVjF4erd/880I+4rPUphtMk3ALRin42hpXzWm58/PKfmQmM9H64b4
	+LBgb+d3c1g7XRTNO1EvjBFv3iptOgjyJ+jF0qO66tqXv/0vCVQlF5G2DD9rpQasDiEMiUs
	aRpq+LhhbC7Vd5Lk4mfb1EOVkEI1xPFNxZ23cQ8EH1WHeMi/mp+6SkpbbdUXF8WkaFonA7w
	MeRW2zdGq5Dcc8Q3xVMd8qps0aBqupuOlcA1aAsgSucgOc2CGBc2tTZRONFT0h1UD6uYWC+
	XB5lKRScRanVDMQWhKgsFtu76HNeE43LzACyYcglcKwkZyUAwm1vqPHeDSYXl3/vr0kUFnK
	ni+XhJxp12/qsdjyL/kLOnO5g3EBVzHs8nJGwXFmp2PSTEjip+/pbr/XcM4k7Qc1y3eIEC4
	fb856r2yCpfbU39ReINFqplzbpuBzxnm6rWiCNz8q4/L2cC1sBOmKrsdLFKk5aTFrctZ39P
	2d2j1LN5rtSQghcMmJue4O0s2Wp1o+gQJKMkLDYz0WGTC2KtLGnjcyooaFH16T4YoC+EAsu
	UfAFb0n34vzp+8eihNNc9UO86dGSczgIa2SFOmy3YAYW/5kwF9zfhJAq2jrEI2PpAkZbxPg
	7klhG/6g0XZ+Wq3AnY8ABi62ytIEbTxDbmjdoS69ulV7w8Y5kmkOSYsgmRUf/4qkp7EWjoU
	jgkXKbDFWTWKuJ08r6hDH3zFL+h1uiiTMGAfbKp2NUUjHpy5irLnewAXI9hF8RYNyTfWkXZ
	at2DJssIsCB3t74oc6eAsEFaVCG1MfZLAnkUhDnUa3hfGjNwGMX3abP3i3pe4eLaWaBfOdG
	K9YWvUsUsJArpSzxeaoiwFQUyDe2N4KbHdGx5nGtll7cVgvt8QO+Pti03oSx0=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

rocket_ioctl_create_bo() passes args->size directly to
drm_gem_shmem_create() and drm_gem_shmem_get_pages_sgt(). When
args->size is zero, drm_gem_get_pages() allocates a zero-element page
array (ZERO_SIZE_PTR), and drm_gem_shmem_get_sg_table() calls
sg_alloc_append_table_from_pages() with n_pages == 0, which initializes
chunks = 1 and dereferences pages[0].

Reject zero-sized buffer objects with -EINVAL.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 drivers/accel/rocket/rocket_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..be9c217 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -68,6 +68,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct sg_table *sgt;
 	int ret;
 
+	if (!args->size)
+		return -EINVAL;
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
-- 
2.43.0

