Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199301;
	b=wQYXqXVwjCVIWl6Z7m8b587XV12vh0cYU4CHR/tZq7F6Qthw3h0uCdFBfODAqVqQEcb/
	 qhL2Gb0XW8psWjQruEcx5bH+lrlG2m8TSAUSvLDxFH6MQTGewEQCQJ0rkD8KFpT7U+28/
	 zWR0BsLl7uOwM87UrnsGfw+Jgd5Z2FZe3oOa0gWyT4drNTCqfmtfgRNcWXHf4XLtAmJy8
	 sHpd2GRCYICr2Af/PtTOp+1H7jae3Bodp1kkJVl+XCNwV7wz0KA0NDGGcQpZpXIpHoUZr
	 elnL4EZbpnmqKTlZI6GmZqNczZ6tBolxv6LTNEOxdIhzLjX3fKPTq+qYq4NUjvP19jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199301;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=unWmlnKmdBdnXwy4zRsIP1wWaoHjqhq2dgtVV7V7IBs=;
	b=sQR501f6mw5lFoRvN+HzO0kqN6yAvFKERfEZMoHqSSci9ngwaTj9459kaKYIGwKF17Vq
	 PlRq345h2xDQxHc8AOA2mOfYVB09RkByR4vkZ2YIqqZOMlwylgtnLKeKIPsvEG6r5E8G5
	 p/GU/8DT/iLsXKR/kePUnTea68ldRDHbW+Ju1FfRKk0jdn+dYXwow0eOEhWa2OsJ58tQI
	 f/cF0U5TpBvn8asGzEVtjwxoU0klNA23IPmXkFpsbWgWGVHBV/Ttba1jsWbt38q1pdBhr
	 io0vjeEXakErn0m5FU5cSk/a99pJ869cPLtk97hOSIBC1cWHHRvTnKemvXBF0gC60xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRQeY2Fl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFE4606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRQeY2Fl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEE21F00893;
	Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199301;
	bh=unWmlnKmdBdnXwy4zRsIP1wWaoHjqhq2dgtVV7V7IBs=;
	h=Date:From:To:Cc:Subject:References;
	b=kRQeY2FlGXZ7MMCyuv0o0b71dRfjq3rmNGoLGKmyeMW4cRolS2LQ/ob1G69bi3xP1
	 vw2oteAcAserlptOpxvv1EovsvWIK4Z4M1bCeeEE2/DB+QxmEzL5FCRnc8TqnVRPKk
	 Rrzx9grAFS46N1C3bz8Za6rFZs3GVkrinu2oHTwQM7L2eCk9hOgxRZgXQpLiP3rNBu
	 XW6g5onA9Y/HCYF4Yds+7RNiee6Hub99NJcIS3IE3Fvx8OWOn1nmsEJZyQCFiZLUtG
	 SMTbGtVALpTgvciO5A388CTA3F9sA5baOwrXzIh2VzVajGdhA7vRLmi56RCtmfN/oh
	 Y9F0V9Nb/BcFg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUS-0000000AFBq-1XXN;
	Wed, 02 Dec 2026 03:15:00 -0500
Message-ID: <20261202081500.186125073@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:39 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Subject: [for-next][PATCH 3/8] tracing: Drop duplicated NO_CMDLINE_MAP check in
 saved_cmdlines_next()
References: <20261202081436.100375310@kernel.org>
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

From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

NO_CMDLINE_MAP is defined as UINT_MAX, so "*ptr == -1" and
"*ptr == NO_CMDLINE_MAP" compare the same value: the signed -1
converts to UINT_MAX in the unsigned comparison.  gcc -Wlogical-op
flags the duplicated condition.  Drop the magic number and keep the
symbolic name, which is what the rest of the file uses.

Link: https://patch.msgid.link/20261126081103.4224-1-zhaimingbing@cmss.chinamobile.com
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_sched_switch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_sched_switch.c b/kernel/trace/trace_sched_switch.c
index 1bd351c1fbfb..de58ff1046ec 100644
--- a/kernel/trace/trace_sched_switch.c
+++ b/kernel/trace/trace_sched_switch.c
@@ -526,7 +526,7 @@ static void *saved_cmdlines_next(struct seq_file *m, void *v, loff_t *pos)
 
 	for (; ptr < &savedcmd->map_cmdline_to_pid[savedcmd->cmdline_num];
 	     ptr++) {
-		if (*ptr == -1 || *ptr == NO_CMDLINE_MAP)
+		if (*ptr == NO_CMDLINE_MAP)
 			continue;
 
 		return ptr;
-- 
2.53.0
