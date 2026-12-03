Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283036;
	b=M0OS0c0l2wTFpKgXNub5rN+YX5H5Tb+nnHkiW39GlvHkbla3pmFKBRwLcSmqBgGQMTx7
	 vKFwN50jpaZMMLMlJPBLRDyBfmEp2f5TqLpLRtSbmzoYvd+qOm9WOZuXheT9MVqoKLZ2G
	 PuD0nKcRGlzfvbwPmvNLWoCpAwjfIurl12UABMXztbnudXhM9+3LojVhqDT4FS+1J5a1T
	 jYUfosyFn+42gnnqmySyUFh/Efmn2rrhBsgKMQleQeW1iahO/0u2mw6+6DlYhpu5Y9rec
	 +e2kdqfyTGHzRS1dgtzJo1WC/0Mki/8weTNCct+H6zX2p13OaEyhSZQ1XKMQBtgrTaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283036;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=b+Cb2Mxb1vHQBYb4mdMoWwuOnAWovTyjMWgIGj7dp8s=;
	b=36ckkPkaptEY71Y+QVjTg2mcXO+1NPWWL2g7e0pK4pL7xgpFxU9wDvgiVWizPlnkVfLw
	 c4gy2HifaycyCBsSYDVRbu+nGw2zKM026u0WmeiAINdD97IxqQ8A4UygXItPy6FAZfBf3
	 XiSb4yk6797uq8qoDhCjQnbk36mL1VcFEy9veHPcOULPfg6hX3i8+bGe7UWT5kSUTHcl3
	 PvirZ+c5Z52+Q5FDCeAaLNcc1MymZLwgOw/FVAX8PYRwb9D6v8vtyS50kyjagb2MBgw11
	 0RWReq0Wb11rNmxMAVKhVTYXyPEbQsDHVo5xQR4KKwg47yNSHjDz605OZIaKVX7IEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYmebrkq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0633606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TYmebrkq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64181F0089A;
	Thu,  3 Dec 2026 07:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283035;
	bh=b+Cb2Mxb1vHQBYb4mdMoWwuOnAWovTyjMWgIGj7dp8s=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=TYmebrkqgwWJnNdqiGh6bPA9pTz49qHNKSjJyUkLcTZDxPQityn+YhEQASPY1SlTm
	 LLrEKX9pMeu5ir+RMdHju3m5xWjwBIgI7mbhUHC9J94ya8yx/M346WiK8tRjRwlNhq
	 naMXMmOZbSPoDn6aUJdG6lEvuxPKpoHco/tzxRck=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:46 +0100
Subject: [PATCH 06/21] lib/zlib: update deflate to zlib 1.2.0.3 release
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-zlib-sync-v1-6-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=803;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=LQvVKea1QJDMxw/rdYE069hAgr2QGsnjPgphXghVTDQ=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUlkG66fvPSLKIWpxxKT90N9myew3Lm92S+wR0f/h3
 vqyqISvI5aFQZCJQVZMkeXLNp6j+ysOKXoZ2p6GmcPKBDKEgYtTACYy4QDDPMurye+suc/ozEkq
 t7t4o/RhquPPZQwLjhYtKlhryvSlgWPjjI+m5mUyf1niAA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.0.3 release.

There were no changes in the deflate code in the 1.2.0.3 release, so all
that was needed was to update the version number.

The kernel is now in sync with zlib commit 85e7d7d9ba71 ("zlib 1.2.0.3").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 64a0ceafbb2c..dce6ec967576 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.0.2" */
+/* zlib deflate based on ZLIB_VERSION "1.2.0.3" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

