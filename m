Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546540;
	b=q9uBoWsWSFwlhkZiCSMzWjqA30bT8aoWW58l+VVV/7taU7oznl15hQX9FuO2CY6cEnmn
	 Rc3pfh/EJU4ilsKDFTtRlZkDKW7xWHDJ0IXub3mUNW/WAuOiCgdtXxJQONGEuEbFTAAaV
	 IwdGDdNfAKdWtfDyys5te0+ihHKFES6bPvsUFkNjq0g3fod4aTDxz4fXap/kl6E+HpDF4
	 9ngeo2zi04ZkRiCsOrgDSTQI61ywMv/RLAlzZcmPGGld0dTn/N0k4pZ9l+DhDyc0+QV9B
	 WNJEdlux1UjOA0k06JIaJpzObVOWPoqcdw8kAzcN84+f6RiC1UcRqpXFQuDUnxHUhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546540;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=1hLueyIB1FxvLfd3yIgahqhoaLMpXWYJ/gAfE/6qpyI=;
	b=H6t7ETfJItKhOm2711xSVKmm8jWGv8JirU0r13//wkNx0SgqTq153x83OddlMVGKST7r
	 op/ywNAY4B3rzBPEZjZPxoVi295Tb8Um7taTdO54Hyqrd2tb7KeQuZZZQoem4thHZvRzq
	 kshx9Ar1kj2yi5E0m3YUuUh2UcWZmBaEE5kUMhoR0j++qcLC4AOTpsQ2BGL4oGkGrBBhc
	 2ORlW2/02CJYaafcgbRYb/45hHzTjrVvCnf/H+HT+l2aRDLKvTvQJkpqar3FwOjfDqDxw
	 YzF/9pm/31p042Fg4ogY5lIY9e9pVkka7gkOs+ksaIhB9l1gUBRLGDbCGps3iSWutUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=b0QoFKXO;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81472606A31F;
	Sun,  6 Dec 2026 08:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81472606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=b0QoFKXO
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdee2001;
	Sun, 6 Dec 2026 16:42:14 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jjohnson@kernel.org
Cc: kvalo@kernel.org,
	govinds@codeaurora.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ath11k: Fix potential IRQ array leak on MHI registration failure
Date: Sun,  6 Dec 2026 16:42:13 +0800
Message-ID: <20261206084213.2450967-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa24a849d4d03a1kunmd820cd9abe525
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx5JVk8eTBgYTUJJSh9DQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b0QoFKXOMJDe61WwF9fLv1lue6hvjU9nr51CUh7OryWWEYDz+KAKJrb9sM8EuqVKakI4Y6N+dqfJx1Kt4lCFqARuZycYIAOhr3zi+a4uMbXwF53aFPy7E8OT4w2OcPBTYoXKUaO3xi3JJk6sg1o8xO50KloRTeRO+n+eEO59AHo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=1hLueyIB1FxvLfd3yIgahqhoaLMpXWYJ/gAfE/6qpyI=;
	h=date:mime-version:subject:message-id:from;

The IRQ array allocated by ath11k_mhi_get_msi() is owned by ath11k,
not by the MHI controller core. Registration failures free the controller
without freeing this array.

Free the array on the shared controller cleanup path, just as during
normal unregister. The pointer is NULL before get_msi succeeds.

This issue was found by our static analysis tool under development.

Fixes: 1399fb87ea3e ("ath11k: register MHI controller device for QCA6390")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..134a75450bef 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -416,6 +416,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	return 0;
 
 free_controller:
+	kfree(mhi_ctrl->irq);
 	mhi_free_controller(mhi_ctrl);
 	ab_pci->mhi_ctrl = NULL;
 	return ret;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
