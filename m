Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=UXsuTXS80mzUAxrq72ps0QvCG9kQGid8gDwWFgb/MMqNUCvDH5gAmXOxyyUJuQ3ISyXN
	 9uOVSTsP6qpwuaLiF8/uTRFtOIa92o0jN8fRLpDsd0NHcPFLD6ttsH1foqO+q5SZtDfVn
	 I+cXMVg5aKh64So7eEg2pBgZP+fqe0DfDpdwMrpQ0v9ly4KnWm41SJy0AKweUcXgtcfQG
	 nX/U+zMhAYRjntR8QDxQ0tArz/wJhC81iAbhIFSdHY/H2vfA8x+0lCzlrwHDyB4X4/F1R
	 pIvz61qb2Zvijsp+bJSjfvQiElJT1dggIEdTj5YGkh/GD7agMGHtdyhEjIZ3pFyLCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=XU4Mm5/6zf1JDmCuzhlC9rSnUMVjWrHhfmqT8+Y+Aig=;
	b=YHYsdICJtE7VHk+G65BDd+AvYN8RBChlgjc4Gs/AqG2gJSvMkUqu6NRwTskEHNuaYqtQ
	 T0WQuOJ/8hBrXcBZFwesDy5qoFS9qt3nL9SSstEP0ZzzGgBObbxb1VKNHMldvhNFqwomm
	 H7eQenBvmzl2bQ1z4c/3W8Iwoqny5vvUVdtCmY5Rl8KxgqUJIut+FDKhQX+NEeqvRd/zf
	 8YA3/FHMc0nUAA4E1iPwhzVUW83tLjDQfkKoLuRtlk90dOjxW+zMpOfbKS6IzxOqd6wzo
	 ohy3Dx5wa45Eeb1g6SdeCaxx2mOqFhH9cllRZ9nsnmy+Y04D4Muzs+75Tc/5uT5hFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBkDWWKb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4436B606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBkDWWKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F971F000DB;
	Sat, 19 Dec 2026 12:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681949;
	bh=XU4Mm5/6zf1JDmCuzhlC9rSnUMVjWrHhfmqT8+Y+Aig=;
	h=Date:From:To:Cc:Subject:References;
	b=cBkDWWKblUDt8kgemSultoZE12cFexyaA3BAajh2Oc04db0IKN7qw3cc60EC/FhqQ
	 3K34I59mASaTvFEftBuqocuDYIpOBG4BcvIvm823p6dM/kqqyX8C/bPkESPM84oPQh
	 4e1ABJITkPiCrE2EZ3wNNA/VhqqaxaOvo9QAL9XC+t9tgWtzE/dUL9YgVPui7gH2aO
	 shDM36Ja7pToucALp09uZSl3aSCytesz86umDJKBlWl6cDvuU2dIzaFs0Zm8y8xKO7
	 P39LqeeKPhYhEoNFQHTQwqw0sgwFde9/T7RzRedXwF+6aN76vBa6gDYYy++eGkBB2d
	 Q3W1q5Hb2C9Cg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC9-00000006MiP-0qun;
	Sat, 19 Dec 2026 07:05:49 -0500
Message-ID: <20261219120549.009868419@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:26 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: [for-next][PATCH 02/16] tracing: Avoid overflow when parsing histogram map size
References: <20261219120524.122461600@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Kyuwon Cho <kyuwon.cho@skku.edu>

parse_map_size() rounds the requested size up to a power of two before
checking the supported bit range. A size above the largest representable
power of two makes roundup_pow_of_two() shift by the word size.

Use order_base_2(), which computes the required order without constructing
the power-of-two value. The existing range check then rejects the request.

Link: https://patch.msgid.link/179620737571.2194197.4195351027285431589@skku.edu
Fixes: 7ef224d1d0e3 ("tracing: Add 'hist' event trigger command")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..4ab3baa602ad 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -1435,7 +1435,7 @@ static int parse_map_size(char *str)
 		goto out;
 	}
 
-	map_bits = ilog2(roundup_pow_of_two(size));
+	map_bits = order_base_2(size);
 	if (map_bits < TRACING_MAP_BITS_MIN ||
 	    map_bits > TRACING_MAP_BITS_MAX)
 		ret = -EINVAL;
-- 
2.53.0
