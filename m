Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283053;
	b=lluXNpIHuuJYHAszGvHJPZsZUEY3WghcwvCLkEbnn27Xvu68+tJucCFsyFgqJvh/yUUD
	 ATd4u7J0tlTv5Qgc+EXU/3Kopg1Za2gp6GjUID5vGRDYgcJZXhpjHG79CaLGBNeuT1I+P
	 V3ulQ94GfOpKzV6s0ZdCmv6NomqKtfNFu5gTTDYTQCQXB856B2dCa89iH9JJyxrLcvxtH
	 l/0EqiEF5NDnVgzIwuwChlECF80yR1eo62Y1bTk6wXRocSqJZ4vJK197OWpOtd4mlk7gH
	 kx8O87827eOhbAO+mab4/GnnjA42TuLa9UBhW22nUF6woiiVRfj9k+RExyLj9fGGkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283053;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vTBY3XUIhI6cHcemgFSa4OmeFOMYLviyct5ehNQuf/M=;
	b=K9Ln4L+0gpyXrGlLuy2vGFJfQiPYCiUSm1c8Gdnf3vW43AJt0QJPAwF7qb9pYdgHy2aL
	 /anyRbj/0HbwDkedDy3SO6S9HMgrb7ziGsCQvlgTyJtNCShC/zvWSQpSBjKjqFffgPPax
	 Wf+qALFB1VQWeFBwNsyphwEppnMEfFjjGkyWM+Hcg9z16F+iyoFvZ3TYWB8QGD2kqBe4c
	 zo7JdfRuiSqCGXEFOhPhRftpOIqz6mWnouZydgK4otjlyYKuJnBdRW59AmufzHOlgV9xV
	 YEjvEcVk/K+ouRjhC/ArUlE3nhFQ+7YTuKhullyF39Qp5xUL+8Tdw2lsE9vC9CS6CbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSmCHOs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDB2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSmCHOs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709591F00898;
	Thu,  3 Dec 2026 07:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283053;
	bh=vTBY3XUIhI6cHcemgFSa4OmeFOMYLviyct5ehNQuf/M=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=QSmCHOs3hWi+xmxRwP3WtMmvhYqdPGoGGsrTIlGij+NF0WfjS8i7BXAkGXfiUInK4
	 x+1LtXHSGCuzDTQkQMwnWrDQJkPaPy5StvK3aRg7mcR5egbsk3GJYpXMoKvARFhyTP
	 10xBjzTRx/JKu9tio8Qa6sEL7Kb4Q4aL9JtpH8Xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:49 +0100
Subject: [PATCH 09/21] lib/zlib: update deflate to zlib 1.2.0.6 release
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
Message-Id: <20261203-zlib-sync-v1-9-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=803;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=aBWlSxo4fTyW37GOcO1flfIGmtSzIDewj9p3QlfgYwI=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUllaZccrXX01Vz5eaHIsNHOGe+NqvW/f7zutk/t1p
 cl3e1ZPRywLgyATg6yYIsuXbTxH91ccUvQytD0NM4eVCWQIAxenAExEmo1hwdnACKmXq70PnNhv
 36WgJGuj0NrynmHBcbdouYIbB1amzZhdnnyj7pLhth1eAA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.0.6 release.

There were no changes in the deflate code in the 1.2.0.3 release, so all
that was needed was to update the version number.

The kernel is now in sync with zlib commit f81ba93d4a7e ("zlib 1.2.0.6").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 5e6b5ed3766e..36c4c103e241 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.0.5" */
+/* zlib deflate based on ZLIB_VERSION "1.2.0.6" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

