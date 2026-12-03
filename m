Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282996;
	b=NYtIDERLk+E/AtrqYP+HIEsuhHPVKmdLjr/qsUIajGD1dYaNBYloGOmIFa1az8OEMzJt
	 PqlP8V7eITqfu9ZxOVLCXoyp1OvJ0PMe3Swmim78ybMEMlZmdH79VxMjBZzfFQ2cHia4t
	 qNMBxmbVa42TkHzN4SgzalyqGnS/7P5QQQTOIYgAS+eNXorkOnDft3jPNdLxAt0LyP/RI
	 svyN8w+EQOvbtRsbzB9OJlGxLlQ61+24ko0JTN7iyuh/xA/2en1PXc5HxWnUTE/iNzy3M
	 gCQOQJuE/xC5VRGwg2/Koo2dPmy4Q1KgjCSAgoX4htlbt2wxqOPoyxXSHyTdNJgK6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282996;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gbJxz4m2VDXMtziTfJ9vTB0yEqJx+GHfpeYYxbWa+r0=;
	b=B/u2tYVtOqOgXG0ZwWhDNXECoqbwGUcrxl6Nez1yFdTk+nkj6jAGbijXwgNiyP/bGoTe
	 kvoEMVMxiZRulMhxSHsesyg1zeY9qV9ddK4Xp1ed7RgSshsmOV/u9su8Ht5cfCVzJ0Bsm
	 7GvX4z1Xzaa/nz10sPzkMD6jjQZZpeRbK5xlnZ58j0taGKNF9Tu3fR/NLjDJZ65L4gf8f
	 181QQNbS4Pmr6KHWEuYAKvRMGSAExqcSqhlVH+IwbiaSe1CiOyqf1gdCtadVQrd/wrQQh
	 k+QoXKIJGwvnQK24DvbdbUfoOGWstugbiFhTBu/gYgOXap/2cR7BIbTvyOn+msMbXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6n+Vp4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE6606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6n+Vp4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 853941F00896;
	Thu,  3 Dec 2026 07:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796282996;
	bh=gbJxz4m2VDXMtziTfJ9vTB0yEqJx+GHfpeYYxbWa+r0=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=Z6n+Vp4tQBHN/Xb9UKhFlAyvnyey5jWuDYns7jaFEdMN6ujWblzb704L7FR2Cj1cD
	 ymGxAfmH+LOgUhUM4s56R9DVnpOx7oZ9/F6N9tjElUwLiS9qob4lfSdo0ABvI3QV64
	 X0NR/Gs53G5Btu7jWha1ydlXXM3wQLQj2btSAaFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:41 +0100
Subject: [PATCH 01/21] MAINTAINERS: add myself as the zlib maintainer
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
Message-Id: <20261203-zlib-sync-v1-1-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=895;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=tDkZb+wwqqjg0vnJXVefwIgcHdnZP1HxGaOteN9ki/M=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUllqqr/uSny77va61OXTtSQlNb6bUprx1yvrNoerP
 hLYrWfUEcvCIMjEICumyPJlG8/R/RWHFL0MbU/DzGFlAhnCwMUpABPxPMkwV+q5QomOe+OshZtl
 lQ9wMPfn+pr3M8xkVGA84+p/V3a5cmj9bnbj4xc/iJ8AAA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

I'm not "maintaining" the code, but I'll be responsible for syncing the
in-kernel version with the upstream zlib changes as no one seems to have
been paying attention to anything happening there for a very very long
time.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..470696558747 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30889,6 +30889,14 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	arch/x86/kernel/cpu/zhaoxin.c
 
+ZLIB LIBRARY
+M:	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
+S:	Supported
+F:	include/linux/zlib.h
+F:	lib/zlib_deflate/
+F:	lib/zlib_dfltcc/
+F:	lib/zlib_inflate/
+
 ZONED BLOCK DEVICE (BLOCK LAYER)
 M:	Damien Le Moal <dlemoal@kernel.org>
 L:	linux-block@vger.kernel.org

-- 
2.56.1

