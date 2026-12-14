Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218165;
	b=gP6kcgAw0NwBFnn0nLd1+WZnundFbsZlmiP/p2Vz+DQ/GRlGs03g5bHEo8SB6a8IUQKY
	 +B5OFWoRk/iRVss3CHX/X49Zcy6aU4GU1Pfoj1Z+fOYrs14crcP1liVvtrfHWqZUBlb3X
	 RuvPIqURafCeFryu3aS7wpl/UjO4C0PqcIwG/kwZGDVkEW8HIvOBUPfwR6TjL7ozEQgBO
	 Jnh6e8r8E8Q/8KrBSClfKU5TAwdgNIj8CLGOpJAmc9G/Kw6AnmtC1EEC3ShQnQp+T/T2l
	 93ysBCUqPz4SpRz7rF8bLYxzK6yDA69FnxRjsS0Tvc6vSIHjY6kSwhOakZ8c75QGnvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218165;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=TM2AimfxH6xKzVmO72/ndaBDG503/uav0C6vUOtyjM4=;
	b=Spd7i5532G0MfFLjrOvGgX1ihbg/29DzQEuycmUR/v07L7UjlpINL5jBVRehPRVWoFTN
	 3OQZA/UmcXVWBMTQkM1KEm0Pt8KYhi2M/orhw6REfa73McTM9mkDYDBPzG8mh9YMyM54Q
	 8Aq75ktHOK7xUyKkZn9zyBk90YoOE/b751AbkCSB1cTiTHJtD7JduJJA8bhy82XCXEBbM
	 7aloFCqFnP5SvpD7LLRCp6oQyd7zdWUhvTHrPtbLZx2IYfTP1DJ1zd8F74kdkCYPpTQ+F
	 1WMLb4N0BwTmRQXK25qC4lXRksBsB9Eg6H92nPgks/BHHtaOZeFkKFeb8qOZ0TwNCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=63.250.43.81
Received: from out-2uec-a81.jellyfish.systems (out-2uec-a81.jellyfish.systems [63.250.43.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F088606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F088606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnlgW4Xnbz2x98;
	Mon, 14 Dec 2026 03:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1797218155;
	bh=TM2AimfxH6xKzVmO72/ndaBDG503/uav0C6vUOtyjM4=;
	h=From:To:Cc:Subject:Date:From;
	b=bqxNhDJg8iLqomJCcqI28wAUPWoLl49zM2qz+9FHDWbliRuRE13gVrpvk2LTi7Z58
	 Nim4StFR8AzwNtughRyebaMXAOHPBUweyy8qS5+gp+OjH+HMZaIQVPZ92y0ExsK9TO
	 C/d3peP4MDUDARgX5EzW/Qpj5UDPSQB94tE2wXj2zeYF0lBlRB6FfO3fxRjgdG4NDB
	 jptH/9q91lNhK7a/eXk/NmOUme2wHf3D6TADNOlirujsN2ts/VbvOjV0FGlBSyLPyE
	 mKQxfhD0vWUCCH0klfpK0+tigETvPpHI39vcOBZ09kFKn+iNZmttT3SuG+3O5fzG/1
	 JzbSGb+V+3iWQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: Use wake_up_all() for destroy_wait in iommufd_put_object()
Date: Mon, 14 Dec 2026 11:15:47 +0800
Message-ID: <20261214031547.26538-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

When iommufd_object_remove() waits in iommufd_object_dec_wait() for a
concurrent holder to call iommufd_put_object(), the waiter misses the
wakeup and stalls until the 60-second wait_event_timeout() expires.

iommufd_object_dec_wait() sleeps via wait_event_timeout() on
ictx->destroy_wait in TASK_UNINTERRUPTIBLE state, while
iommufd_put_object() calls wake_up_interruptible_all(), which only wakes
TASK_INTERRUPTIBLE tasks.

Use wake_up_all(&ictx->destroy_wait) in iommufd_put_object() so waiters
in iommufd_object_dec_wait() are woken when wait_cnt reaches zero.

Fixes: 6f9c4d8c468c ("iommufd: Do not UAF during iommufd_put_object()")
Cc: stable@vger.kernel.org
Signed-off-by: eltavine <me@eltavine.com>
---
 drivers/iommu/iommufd/iommufd_private.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index 86549f1e40..df06734d47 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -204,7 +204,7 @@ static inline void iommufd_put_object(struct iommufd_ctx *ictx,
 	 */
 	refcount_dec(&obj->users);
 	if (refcount_dec_and_test(&obj->wait_cnt))
-		wake_up_interruptible_all(&ictx->destroy_wait);
+		wake_up_all(&ictx->destroy_wait);
 }
 
 void iommufd_object_abort(struct iommufd_ctx *ictx, struct iommufd_object *obj);
-- 
2.43.0

