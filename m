Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283087;
	b=bjSOCPu1lH7Ki6/G5Mu38cniprIVU7R+HEEN903KT1epe2sAdc1cxQfAdBdsx1TOm8v6
	 qNZvNx8unlrSOWdU2hD2kQJh5YU7tgAjZvwjIfAgb/ukkC+64sG2LgJzRqUSvFd8VNofD
	 qMxeOFacEAmEzh7vSUXb7cE/zluehy0uCwziuL3qKLSmGy0h9VQK40F3ItVazFB53dX4E
	 fjRPD9LiSeTOGlGb7gI7R3QcfFyk/vMHHrJk8I+yqgMascsgInJBF4bKfoREHk7Cf5C4y
	 JZxqYyPbPmrznidsKgksZF117SB0glIN5vbudI0XpbPopBysDgOwtJt6vc00lVQNoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283087;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mSsfNP5PyLlTYEr37qh06023EgIcYBYQXqsCCWLpo8U=;
	b=txYTob1yFLb0SOrOd2pCGd37Bg8EqPvrPxlqgoUeaeHPNT4TtuaBSgQxdZGMDguCEwzq
	 b5R52gC/OppXJOJrOanwQQNief4hpBd0Aoz8i7kgGOhDcNvHUmOkkkv+Ux5wch3ELKtBr
	 NtTpAybntAKgd/6G6UgUxi0YiGc3Yt3Zv9sQk2LRciGYEnmJPNXOEs/5Uz5yMp/p+/Cya
	 vngSn5+PHXyqkXrWhP1fPH1y4Pv9n/W4hdzhUw9hTJ/y3hFgRpvNTNxXS7HU+eIM9q8oi
	 O3HgF2Dv5+tGOOFQlTdC3GeTDC2/OyJr0csXVt7I1eVHwOWV8Kd/WPvFY7gbd/9IpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SD0+V/m1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31E3606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SD0+V/m1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEEB1F000C1;
	Thu,  3 Dec 2026 07:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283087;
	bh=mSsfNP5PyLlTYEr37qh06023EgIcYBYQXqsCCWLpo8U=;
	h=From:Date:Subject:References:In-Reply-To:To;
	b=SD0+V/m1M1jW3G1hapGp1hFzlF1tVzNbbaRTsIxoEhPwVKVHZyTzxWsjnyO9Z1ukV
	 LMZ36l7w4PkyUjSEloa2UsugVwnrwjGs6NGV9ol78JqfFwLVHbvFgKwM6duhL6afMk
	 uXQYluazEEtLE2QcHnV7o3qmOP/EeINeNgRbX6Uk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Date: Thu, 03 Dec 2026 08:29:53 +0100
Subject: [PATCH 13/21] lib/zlib: update deflate to zlib 1.2.1.1 release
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
Message-Id: <20261203-zlib-sync-v1-13-0d4ec56f1afb@linuxfoundation.org>
References: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
In-Reply-To: <20261203-zlib-sync-v1-0-0d4ec56f1afb@linuxfoundation.org>
To: linux-kernel@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: b4 0.17-dev-73bef
X-Developer-Signature: v=1; a=openpgp-sha256; l=816;
 i=gregkh@linuxfoundation.org; h=from:subject:message-id;
 bh=UF8Mhzdk+mR8hegi52tssi5JoNTTqo87xG/1d3Tt7Qk=;
 b=owGbwMvMwCRo6H6F97bub03G02pJDNmCUllx5dtKz7xhL35vv0iyJHzNtA75g/qnD2uYrxAxu
 dU5pyivI5aFQZCJQVZMkeXLNp6j+ysOKXoZ2p6GmcPKBDKEgYtTACZyyIFhwRrmff9mMYrnq11p
 jtg6ISojN6VlEsP8KGEznWKva2tSHjF/2/brCoPchI5/AA==
X-Developer-Key: i=gregkh@linuxfoundation.org; a=openpgp;
 fpr=F4B60CC5BF78C2214A313DCB3147D40DDB2DFB29

Sync the kernel deflate code with the zlib 1.2.1.1 release.

There were no changes in the deflate code in the 1.2.1.1 relevent to the
kernel, so all that was needed was to update the version number.

The kernel is now in sync with zlib commit f0e76a6634eb ("zlib 1.2.1.1").

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/zlib.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/zlib.h b/include/linux/zlib.h
index 263463c5e3f2..2419cbc1e08f 100644
--- a/include/linux/zlib.h
+++ b/include/linux/zlib.h
@@ -32,7 +32,7 @@
 
 #include <linux/zconf.h>
 
-/* zlib deflate based on ZLIB_VERSION "1.2.1" */
+/* zlib deflate based on ZLIB_VERSION "1.2.1.1" */
 /* zlib inflate based on ZLIB_VERSION "1.2.3" */
 
 /*

-- 
2.56.1

