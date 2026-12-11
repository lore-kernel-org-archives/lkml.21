Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993669;
	b=a21e1qSHFdS5Nbw7Fbt7BRZQGMLaeUSVh9EREvBdXdizoA4HqUhPNB+ISa9paw9Y5aGN
	 VzXiA/B03l9VBXwKeqeSRjUcP3vL+/BDBh0dqV58UVSZF1jp5a1EJqPNj/QA95DqcYEK6
	 6CFGmqX/Tfc5x0U4cEsolewvjUOQ2aBnQnZUWcEfVNAS8VsRTXRbv1AZNWQqa413DiRDg
	 ItD4UgSrwd/okeTm//xTp6bFIw3dPUiKkgWXkanidL1HaeuqYVouWNI64nHmyY1FUSORU
	 lh1YaSRJSnAXpNeif5Gumd4AdpNRCL8v/gUWZ4WbIKCAuzEx+g3ajHSAndAy9G3fPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993669;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Rspamd-Queue-Id;
	bh=0z0h8hS7vOmCjjA0x2Jn3SEJFA9YHhE0Bfr1vEgF+4w=;
	b=3GvjKxJofiBQBhBVOTkHzoP2aA/ZVXIskGp2LGnB96PLazNzZj1CTSm4XDC8h6wEDCle
	 ZnNEAGHPLG5IEI5Tnv0TAp8F3lAXTgW72fA1jl+fvOcexF45VI/iQLiTZJ7isZv2LH+YG
	 vwUH5DflZiYqi7rohoMCnFLjPdNIFwD7+cvmbyLps4Yg4dccCNvzGCZMigDUO7SqsdV7p
	 acftkepAbFyELOJoAQ64eT8j0RW0p9ppS0wGNb3Z+hqrX2iDOQGke5oHfFudWmSpXnajM
	 fqF6+9HWMS594gXB6IVeTrnIfSwsoVoVYSd11lRCibyCq0VVmend73xYavDdqynsJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pablofraile.net;
	spf=pass smtp.mailfrom=pablofraile.net;
	dkim=pass header.d=pablofraile.net header.i=@pablofraile.net header.a=rsa-sha256 header.s=MBO0001 header.b="X/0vleAg";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26DA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pablofraile.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pablofraile.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pablofraile.net header.i=@pablofraile.net header.a=rsa-sha256 header.s=MBO0001 header.b=X/0vleAg
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jm8fT57bTzMlGh;
	Fri, 11 Dec 2026 13:54:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pablofraile.net;
	s=MBO0001; t=1796993665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0z0h8hS7vOmCjjA0x2Jn3SEJFA9YHhE0Bfr1vEgF+4w=;
	b=X/0vleAgwJmSwX9qZ8iyveC03sVgUc93inI/MTpvNDDsrJdJsJ7td6ZMSeZ+D9KUlLg0vw
	YOIvMac3XqDdW4pGmJGkeZ2xfCbnJM3ils07PRqst3aphD28CVGS2p+Txmdbhr5nswLOYU
	9Sxrx36FwI+s/MCK/fqAU9pn99mvOtBUAY12zrxkLguLlYmX+22BD/aAZnGOiDiqfXz2zO
	z3KkEkKml4iOuJ8J3HmeN/KLrUpeQP7aVV1LnhgKfz1dQDg0foq4jgb/ecgAdW6WryCUUB
	9yRHAmq4+gH8I/1gAMsABAfrClTFbGxcKMAjzd1AQxRMyumvcp/CKKpe2bFiUQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of pablo@pablofraile.net designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=pablo@pablofraile.net
From: Pablo Fraile Alonso <pablo@pablofraile.net>
Date: Fri, 11 Dec 2026 13:54:12 +0100
Subject: [PATCH] userns: Remove obsolete init_user_ns refcount comment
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
Message-Id: <20261211-rm-init-user-ns-comment-v1-1-ca9d004d0e1a@pablofraile.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYAhviqwwPbZdphGbSdCKMv
 btVj9/h/3dwKSoOl26HIi91Xa2BTh2ke7CboM7NwD2PxERYMqppxa2FaI5pzVms4hCZx5DovIQ
 IrX4WWfT9O0/Xv32LD0n1u4Pj+ACHIrJHewAAAA==
X-Change-ID: 20261211-rm-init-user-ns-comment-5b226ac18fab
To: Christian Brauner <brauner@kernel.org>
Cc: Jori Koolstra <jkoolstra@xs4all.nl>, linux-kernel@vger.kernel.org, 
 Pablo Fraile Alonso <pablo@pablofraile.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1009; i=pablo@pablofraile.net;
 h=from:subject:message-id; bh=rKpeQL8atHIAH2Af3AHzgIqwhqCSbJRFtsLRME8mY3A=;
 b=owJ4nJvAy8zAJbZmdbncrUW3dBhPqyUxZEt/qp90c7ZPtH3e1K+tDHxb9n/0+f1nuiY3y/ZTJ
 lJ75608tXthRykLgxgXg6yYIov9z3gmBdu9i89ND/sIM4eVCWQIAxenAEwkVJThf6bOAQn9taK+
 9uH2/WwRe2ZoGAb9V9+gt8EjzNbtpX7DM0aGlwvjpl3WXBqs3qTTtTQoh4GxceOjg1NmvEie4j2
 918yTFQDCq0kJ
X-Developer-Key: i=pablo@pablofraile.net; a=openpgp;
 fpr=8F6EE99CF702CAF8A8333DF5A6FFF50CA3F27559
X-Rspamd-Queue-Id: 4jm8fT57bTzMlGh

Since commit c2bbd2db521b ("ns: drop custom reference count
initialization for initial namespaces"), the reference count of
init_user_ns is initialized to one and remains constant.

Remove the obsolete comment describing its former initial reference
count of three.

Signed-off-by: Pablo Fraile Alonso <pablo@pablofraile.net>
---
 kernel/user.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/kernel/user.c b/kernel/user.c
index 21bafdc11379..8dfee49443b0 100644
--- a/kernel/user.c
+++ b/kernel/user.c
@@ -30,10 +30,6 @@ struct binfmt_misc init_binfmt_misc = {
 EXPORT_SYMBOL_GPL(init_binfmt_misc);
 #endif
 
-/*
- * userns count is 1 for root user, 1 for init_uts_ns,
- * and 1 for... ?
- */
 struct user_namespace init_user_ns = {
 	.ns = NS_COMMON_INIT(init_user_ns),
 	.uid_map = {

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-rm-init-user-ns-comment-5b226ac18fab

Best regards,
--  
Pablo Fraile Alonso <pablo@pablofraile.net>

