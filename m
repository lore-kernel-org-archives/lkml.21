Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524580;
	b=4Mc4xnHZuYP1nVU+wMrPrzmmudWoTQyp19SgrOTJOcvmqrDABnIQs5h68pOq1tVrKwY2
	 tL7UcNp+zOZNSnjKfqbYgxYtKQzRFlQGNwRnsesEwePf9ZV7JBYhahew4ER1DvzpwVzBs
	 ipXjEE1tnpQ7tacTAxdgxg4HtboIQicc94jHTMu6kcyB3Vfl6LAsHfSaOHOZp0cOS/LLc
	 r96RKsPrYRENawfQNavSXLFKA1GimY9lQjZl2RqlWmjTfSsIPy2AYqWTtwsP1NeubYUtb
	 kWdyda1VSceKDgAFAEqEA4DvRa2CD9Pq0tBr77gYTCfU/Z/CJR4thnmuYpSUG8J7gug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524580;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=yJkb8zzkV2avxuyXcv+q293SqYyYTtD835FDsHGcTdY=;
	b=Us8RviRWUddN3vPoKBG1EICKe+TfVhhYRFc0DHmf4Xdsz7ZtDdCVok6jG5Yi8BRc51/K
	 YOVv1b6TfhIzA+tesSjDRFLbP8cVjtvZV8EBSa5yq+XgvuhdS9Djn2ZHP6dCF566Y0BX4
	 Me/j9Sxp/8Wih612LyLHY/VWgbWINI0U6mSQsNV0SktBqoYzl4MKTVopBaQTnG2pDhSx+
	 sWmE/DMlAWnfqzsSNZnbh/UmqTc1BKxWG0q9HdhkZsLkRbNKMxhudXctv0OUQpCUiownh
	 pzcDAl2vaCO3TqpXr4lvSHPyX/5jTGkSUVrxM6K3dCIqj1mw08/U+RRCpDmO2j1oFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=bLMTDfv7;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F95606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=bLMTDfv7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524579; x=1829060579;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yJkb8zzkV2avxuyXcv+q293SqYyYTtD835FDsHGcTdY=;
  b=bLMTDfv7vjaX+s8iFFJu2G4vp7kBI3upLZDcD2U090QGAb2l94eQZ9Ub
   KzD6SzC3kbNepUk857bN97gmcBRD65ZEox1bx8KKS+4mXNh+PIp0CJ6FR
   nkUVDOuOXvyFNo846BXniPwZ/MWqRWnYdcEIaL/dSx12wLcAZ9J3uifjg
   VXWO9+ESKRq7+n1VX9yGpiDKMi2TwaTrNPl0FOjyqw7U0xS/ROWc/ojFf
   n8m+VgEvyTMzRQxrheBN7GycdmfYvPUrS/j6sWiQrRJZpbxWE3SEN55D5
   itNVygkvRfaPBLs5Y9pcOGdN+eSIhjcKyIOHZUF7eZb6W+IIaw0Y8Mq+T
   g==;
X-CSE-ConnectionGUID: PUnV4ZkMTUihNpkgBB2VRA==
X-CSE-MsgGUID: 5tbXRdHlQsSznq25w2wdAg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37348453"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:22:56 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:7759]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id b4e5ecb6-7069-47ea-82b6-b41432fcec1d; Thu, 17 Dec 2026 16:22:56 +0000 (UTC)
X-Farcaster-Flow-ID: b4e5ecb6-7069-47ea-82b6-b41432fcec1d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:56 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:22:54 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 04/14] vdpa: drop the VIRTIO_DEVICE_F_MASK example value
Date: Thu, 17 Dec 2026 16:19:14 +0000
Message-ID: <20261217161924.1174113-5-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

The comment above VIRTIO_DEVICE_F_MASK spells the mask out by hand as
0xfffffc000fffffff, which was correct while VIRTIO_TRANSPORT_F_END was
41. The bound is 42 now, so the macro expands to 0xfffff8000fffffff and
whoever reads the comment to check a feature mask against it gets the
wrong boundary between transport and per-device bits.

Correcting the number would leave a comment that has to be updated by
hand every time the bound moves, and we already missed it once. Drop the
expansion instead. The macro derives its value from the bound and needs
no change.

Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/vdpa/vdpa.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/vdpa/vdpa.c b/drivers/vdpa/vdpa.c
index 6455f837dd26..c8649ccfa05b 100644
--- a/drivers/vdpa/vdpa.c
+++ b/drivers/vdpa/vdpa.c
@@ -548,10 +548,9 @@ vdpa_nl_cmd_mgmtdev_get_dumpit(struct sk_buff *msg, struct netlink_callback *cb)
 
 /*
  * Bitmask for all per-device features: feature bits VIRTIO_TRANSPORT_F_START
- * through VIRTIO_TRANSPORT_F_END are unset, i.e. 0xfffffc000fffffff for
- * all 64bit features. If the features are extended beyond 64 bits, or new
- * "holes" are reserved for other type of features than per-device, this
- * macro would have to be updated.
+ * through VIRTIO_TRANSPORT_F_END are unset. If the features are extended
+ * beyond 64 bits, or new "holes" are reserved for other type of features
+ * than per-device, this macro would have to be updated.
  */
 #define VIRTIO_DEVICE_F_MASK (~0ULL << (VIRTIO_TRANSPORT_F_END + 1) | \
 			      ((1ULL << VIRTIO_TRANSPORT_F_START) - 1))
-- 
2.50.1

