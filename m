Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648537;
	b=SYMUXwEq8EBjJWbg6g7VnmQ4NG5BZnMv9lWXhxU6U3UDuw8Th6rmeg9y2wstq+ufC298
	 XFwy+w8n1Isl4IyEHGXZwYtS5Q5geOEmNTYbzQMBbmA1wB5zblDRoCOZngudGB9dP5Ij5
	 q860mDVgudQkj6Gz7762HFlN6AovfD4qHZwR0KnJxGNIL86mU0MiqA3oXKPL85FW//QBj
	 hoUoHImEnPuflrllSuNHhGN2PZgwc2hVHj8KK3VQ0hN3b/aYexjgtheddqh9emlWwnSiP
	 gl57bro71VnTtjVhEvfOlSEs/apZLnjB2cFCGDaIdYNBFgSpCzfM6HgZJ7k6QLkdL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648537;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ue2FOuGReaEnxXpfL6DhBhBjwmQ2I2179gYei8tnOoo=;
	b=pSBnfnFKhyfRj7ddzE5EWovEKp+XhKnlinFVMDQyau6Tx3OsVMffVRBA8Rl0yLrwsigH
	 WqWN9c/Y+Uajfq02FI/edv3XydDTHWxp3G7lvv+161bdtgJc+zNWXilKL/zBM7u5VKf/8
	 Ig1KJW954fbb3kp5xjPKYO4SrP+0NjQLST3Hta2jakGHQeBTeQh7n0wzWdaWgl4UDppdV
	 d1RMYCGi/PZO0RwIJky9Gh4MOl1uAkRnaDm+t/NQqHpqrimuTh9uRH9vmHbao4WC6fo2F
	 ofSwLh0+59AKj8obA4K3MEOabR32vCv+nrMmvOjfpyGBKgHVop7CusmBTM5VlWPolzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=cNtHVjYZ;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44A3606A6B4
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44A3606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=cNtHVjYZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648532;
	bh=SGydpdri4qZiHLZ08w5wJLcB/px8SzUvPX//C6j/92o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cNtHVjYZ094gYjMrHz/pZ2Bk1uHGvRbM6/xgNEXJhBFQ9GjX7LHk1PEGWyUnSlmgC
	 AQHunjhWD37wymtxxNqucq9pknQbC0z3bbB5hirsXQZxKvoAc+5seHExbW2lay6M6h
	 djxfJLlWmFc7V63F9lWY3whix9x9ye8eqV+k5RX0=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 30 Dec 2026 17:35:30 +0100
Subject: [PATCH v2 5/5] tools/nolibc/strtox: finish the loop faster after
 an overflow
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-nolibc-strtox-overflow-v2-5-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=1148;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=SGydpdri4qZiHLZ08w5wJLcB/px8SzUvPX//C6j/92o=;
 b=kN1jDa+QPS9ZLQy9wG5ncUt8kCUg9FNYdAkMujQ5INa4SrAb+YSP9ytoy/HHnG0pA1VS3SBIQ
 7m/ayXE4RIwBicSSBzm3sIPDwooeI/gCHPgoZn5X78wb9satfwe3r7r
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

After an overflow there is no point in doing further calculations and
overflow checks.

Skip the expensive part of the loop after overflows.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/stdlib.h | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index 2019093e38a3..6775d84dd962 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -493,20 +493,28 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 			goto out;
 
 		nptr++;
+
+		if (overflow)
+			continue;
+
 		old_val = val;
 
 		/*
 		 * val * base >= 2^64 if the top 16 bits alone force it;
 		 * the rest is caught by val < old_val
 		 */
-		if ((uint32_t)(val >> 48) * base >= (1U << 16))
+		if ((uint32_t)(val >> 48) * base >= (1U << 16)) {
 			overflow = 1;
+			continue;
+		}
 
 		val *= base;
 		val += c;
 
-		if (val > limit || val < old_val)
+		if (val > limit || val < old_val) {
 			overflow = 1;
+			continue;
+		}
 	}
 
 out:

-- 
2.98.0

