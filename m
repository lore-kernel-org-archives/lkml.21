Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283107;
	b=XlHMae6ESgQ8EbtcFBykVLiK2QLnSP87/OJJ5knEe8ilAoBGnzJ4uAlNpjU2hW2Yh2Go
	 5dp1Wzetf1Kb0KAdRSznfZAxwe3uohkwgOf4izOWGL/GMzCJXQDWmHpd+KXaBbTY2pp3P
	 QfS9OGA9kNCR5api8ONegc8vnN5/To8nDhFQSGPgK2GCULbL6m/qO39lilhZRV1bKG9t0
	 wS4krLyLHlTbwZ/8xUaxuQ8J8LWvB9FA+0rLWlBk0YcLEkOhC02TTXjHNi2i3UMpVZbUx
	 5BS+UIkEn3VQLvOomh1b7gU7O3ZD1XSAqdX0AA8zb640Wmjc0cDFoQuOEKUT0GSR+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283107;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k/bQcDjS4e7BJnsdavytp/+aMH6kDSHCSb/D6nrw51U=;
	b=Yl8yKYDNcf3hgdsCrk7/kl0ObudvfhBF3ASi5+YgxuI+ITw+TDdRnyLoxDwkJOsP9fQU
	 NZMvpqx2JMEndtRHFrC1WRN9AN3OGtn9ppbYwrMMFgwyZATFbmlrsCHSkhQvZGmzW5HGI
	 JeSQZdhZ7Ub1aSIG9ri35+WX2QxIrlc3jWzVZDYoEJIKTuSvd5f7CXugQ/uQTWGeJZAjI
	 GjBXBlMKCxO/FuposCkWgSb8N8adCRdwkmRw8C9u1I0K3HRsTabMcZ2lSKjPQJ9szVGUN
	 W/4etWekkVc732dHfGsNGeCufGWFV9NaoYonWElBaAu/EyuPNmiLPKkcIa+dXz48XGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cl7TSoPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E02606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cl7TSoPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2A41F00896;
	Thu,  3 Dec 2026 07:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283106;
	bh=k/bQcDjS4e7BJnsdavytp/+aMH6kDSHCSb/D6nrw51U=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=Cl7TSoPZrqlQjP3PgJFsZWjt9IbnDjQ3V7HkbHUlUhH2RqVklyHwtY7AfO/PA/1ng
	 BOW0KfPx8fpm+j2e8dOT1wgE+y85QOMEd7LkP66mi3zbt0Y3jYTEOwt0E1Ax3lptP+
	 y1w29wKVQYqoGQoqbTRFJ3PeRTt85ndVHc5ogoXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:55 +0100
Subject: [PATCH 15/21] lib/zlib: update deflate to zlib 1.2.2 release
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
Message-Id: <20261203-zlib-sync-v1-15-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=810;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=UJKLZbk7WpFRZ9IEdxii/mnEh2TpTyWkR3MtqAnGYy0=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUtllkecDN9QFWQZzcLPf+LfL8vGk4t22R8Ujuc+w5
 GfYz9fsiGVhEGRikBVTZPmyjefo/opDil6Gtqdh5rAygQxh4OIUgIlw9TDMd/ZqLv0VfKLf9O+D
 LR9To6UZzC7WMMyv+HzB9KXGyhWXy0O1iqvmqO7bo70PAA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.2 release.

There were no changes in the deflate code in the 1.2.2 relevent to the
kernel, so all that was needed was to update the version number.

The kernel is now in sync with zlib commit 79fbcdc939b5 ("zlib 1.2.2").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 2dbc3aec1f81..aa566d10364c 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.1.2" */
+/* zlib deflate based on ZLIB_VERSION "1.2.2" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

