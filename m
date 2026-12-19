Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=fS+FZE/OIRENAlcv0RVLkLsbooN7sjKasFq/EELNnUJLsYB9ebrtgKZMO5cmYD2Hb0ti
	 a+1/hb64b3rygXkXVy98bYJc3oMbqXfrFW+P/T2ZwEq0oPTjWlY8Rl65b7eTw7fUHH2qR
	 8N7sFrYj+mYCvMR19FSEfceJroAa5Z6nlg0S1d+TKn3y5sdaYdQ8A3Cu1OuWySZNzfv5v
	 USTa/HTNsEWIF6F13vZWE3FmYUOkvYgYRMxtY2QCXkEPhxWey6IcIMYngC4VSQkVcsbRn
	 TctHYuCwJ1s1vhc9oWG8rbHAuVW3cGRE0vYcJwDQ4JKWy5HhvPSMxS1YoTJ5prdcvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=laxCzlFL+yhlnY7UeoTEBJCPDByzn81RO01UaQc+sOY=;
	b=X8xuufUq+Fbri8Vhb4bRarWJ37kHbVMenV7u+JNUBelbGolyfGVHIbwgWm3leb08mhYD
	 rdRWTt532BJdJN4KVDZ+WLpwie7AEtN2pEVfMzjQ2avQ6ZvmF1enIxhTFs138gotPvDm3
	 LhRENNU31uF0fBF0WVq24NLJf1pYbc2lZj8F+MI5uzL6/NOPE2cZO80mNFeaADEYF7+b2
	 qjlxbYRcP9S2Q8e8rk+UyXyYrYRid9Ks5GZFbOtloHhCmnpFVCX8qp3InU9ocP+GC3alr
	 MJ0lK58H5zYaxxJabM02kUeAC6MSNplet4PQMfJMC7Stl0P6LeNmmX1wVMuiyOoCfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMekMz1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980ED606A689
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMekMz1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73BE41F000DE;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681950;
	bh=laxCzlFL+yhlnY7UeoTEBJCPDByzn81RO01UaQc+sOY=;
	h=Date:From:To:Cc:Subject:References;
	b=BMekMz1WDJJIhSPgxZUarEsXKidFE2Ef3h+gyScC3rJ4HaoWGkwP7gbSU7jonx58K
	 hEFBRs6ZpxBhvbYerpWSo8CM6FEj45SzTvrsvR6Q78D0a95vdDoGexsC7mwG4dxpgW
	 +DA3c++p1+hcyrMdXehysppgNK/YvGS1VdunzTvekAZ3kiZoqkJV4en9eYbBeW5SVO
	 Bh8AOGevhDX6Ar2vGaevb9sZwnMZuanZduBuPEE2ny4G5u0HLXe7XuFVEa2J0bfEaM
	 c/6MSETtiSofQ/vtiHwePlrUjoIjt1MBFajVpyP1IklPy/8yKdsbgf5ZUi9qpIcqke
	 Kl4vCD3LPw1Vg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC9-00000006Mk4-3TW3;
	Sat, 19 Dec 2026 07:05:49 -0500
Message-ID: <20261219120549.639739257@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:29 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 David Carlier <devnexen@gmail.com>
Subject: [for-next][PATCH 05/16] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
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

From: David Carlier <devnexen@gmail.com>

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Make the local a u64.

Cc: stable@vger.kernel.org # 6.19+
Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Link: https://patch.msgid.link/20261218211701.130275-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_kdb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0a872da9bbbf 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,7 +23,7 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
-- 
2.53.0
