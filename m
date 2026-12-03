Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311005;
	b=fMNHZYxNtaHEPfWTHLS0oi5I6JrPSMGzQU0K37qKQOcCHsJ7klpVm6Te5gxTgjiuMOUz
	 NlLtMKf1ZWEYUj1fVjLR/NsEGAuwagQX+zHCSVCx7jBM23pQCfhqWPdzapTMToY3pmH5d
	 +1A7qcUlD/8XGAjY36oWa21G+iWuJ9wMvAQjiBRmCfb3bOxzX/xrChQ46/BhVm0z3/4EN
	 ZbEhXnXRZBR5zENnIdehnG28ilKTVNVoiMNIJortHav7JNGDynpQNIPBEZTEGsjw5RsoF
	 DE0pYB1zpZkjbehSFBlEeMCSxSqLoZps8j8wae2Z4GjRLrXRnbjICQHpnzn7QOe7bUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311005;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=rNyrtGEvfF/NZKnTjS00FAVrwY3jK+9qJDkQ0iijfpc=;
	b=dUdrIhRdoWtsy6gXKa9t4M6WzhYPB5+aQk3HbC22jb9gidA+o3NL9auabpUa3/Xq17FG
	 /g/AQ0112j8AkXWJLeU9hI2zkDiMZtSzjZag/5G+98Ezauxwwdl3xCFN3WUs6ZO1IDdZ3
	 ZG34SonKKkaP7MX1wUmqGgOjk7zsTozHoftDGpxDlSVOjh3yGkiK7l2/dBzcOQyTtfIGW
	 KfwhS4skPBUjAitHcOzGOn4sQoHSxsWcD5FdB50sZtqbpmJ454P6ITvvGvPJQecEFC46y
	 GH/ufpwTbgRWNzEZnKClPGmITrKpyklZFmCoq9ZHb49/NDbc1Jels2+wHfTRDuaXgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vr0m+Ksa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XO6JRaNN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5463E606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5463E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vr0m+Ksa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XO6JRaNN
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796311003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rNyrtGEvfF/NZKnTjS00FAVrwY3jK+9qJDkQ0iijfpc=;
	b=vr0m+KsaK5Zr9NvoZGulIxYldRwNxLtQ2rvUFBQAy/U3C0DQvLsLi01EPvZPsHfL3dgboL
	388T00FGZ2Q4V8AojDn2kXHa5zfGyW5yTzB34iR08ym+8Rhi7uDusZM0yILsEZp2+gXx84
	H1AH0VlNxI+l+An/zYk5mM4reEP8lZJJ3amw3JvgOPwihv88UgYbTgHTq823mZfZ0T+AY9
	5eV3BAAgMtJrsUSQbX9ypVxSWBCQzK1KK6+F3snAmIbUqVAveEKIXXZfFAb74xGz57jVoi
	XnxTphLnJ2h8Z/X8gi5H37+3G/SvhSa6vGimdV2qKYeKY5dK5vFNNuPsFXTFGQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796311003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rNyrtGEvfF/NZKnTjS00FAVrwY3jK+9qJDkQ0iijfpc=;
	b=XO6JRaNNz1L8QJDlr66IC7n0VnXmEXiOvKibh3kD5LpTWpJ4/gt95sGWl7eCY0XcBkfMHV
	VXVVbh5sF/0B8+BA==
Date: Thu, 03 Dec 2026 16:12:51 +0100
Subject: [PATCH 1/2] timekeeping: Drop the clockid_is_aux_clock() check in
 aux_get_res()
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
Message-Id: <20261203-timekeeping-aux-conditionals-v1-1-e691a3889a80@linutronix.de>
References: <20261203-timekeeping-aux-conditionals-v1-0-e691a3889a80@linutronix.de>
In-Reply-To: <20261203-timekeeping-aux-conditionals-v1-0-e691a3889a80@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796310997; l=931;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=BtWVHWqaFj/4a2yhHrthahuRFM+ir82d8ILhWcbndog=;
 b=0NBUOHsqGvIL5JRXvgtNQCD0/g4mMIM/YtYv+ME7rY72i+3Rzm48UlSXj4cc6rMOVxtoBr8G0
 ABfu9SNJXMPCm1IALAUSaCnZi5sC0hASMuJ5duIW7qVWVKZDjz2orEw
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

This function can only ever be called for an auxiliary clock.
The additional check is dead code. The original intention was probably
to check for a disabled auxiliary clock. Changing this now would break
the ABI however.

Remove the pointless check.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 4f11708e44c7..c3a87e434718 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3215,9 +3215,6 @@ EXPORT_SYMBOL_GPL(ktime_get_aux_ts64);
 
 static int aux_get_res(clockid_t id, struct timespec64 *tp)
 {
-	if (!clockid_is_aux_clock(id))
-		return -ENODEV;
-
 	tp->tv_sec = aux_clock_resolution_ns() / NSEC_PER_SEC;
 	tp->tv_nsec = aux_clock_resolution_ns() % NSEC_PER_SEC;
 	return 0;

-- 
2.56.1

