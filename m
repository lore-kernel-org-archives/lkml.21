Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685427;
	b=tnuzFGcpE8u1paaAtt2uKJcP6YfzZfAzr0gGneQ3HNh/e2WXaonSwcKUo4u9B/dlVreA
	 jyY5dwzcWRtJ+iQwWLbW/yWXH6/zOzSLq0qtMOxUXchninv/dUZ1zm/jGKbPeqWy4946F
	 azbfiBZsKly5QMbmI8tlCk2Xelmgz7iUoHmQyiJynn8Y2YiRY9AgG+dZGYU12cHh79oo5
	 6vIK/py5Jwz15AeTBvKZGan0N+Dq/yH8mcc4gIteWU37JkADOlp+LN2RWmbgc8d8yce3X
	 L0fnr7HxrEP0cHgLJqrLnLI+beRLFH+TcbBD5QiHzK49tFCJoM1armbUVGMKldWT5og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
	b=Iskywtjcxx0QEYqUlHhaA+7Jff6znuYwK1YbyH+gm0KN7yEKtzzNIc/6vR6n6POS8M/m
	 XRwlkkosAk6GIpabH6k9lopPvSTf8zUDKUaINWGSgbyJxhnH4Rd+SzqeLOiQfaPOKQjmE
	 0b7pCRel4VHR9i+nfp7RoN4fGUboXo+I47SRgLTEmt0z44MHLgkRTVlzKwBkstE7in3Y8
	 pLekynOV4+sxvFh0rivPy6MAqZs09jL1TxBZpVPH5D1kkSj/lxdN/DmaKjuhLlWc9mpvy
	 DbJkIRlnWEUB6NOkvJBaMFXj6LN8SxKTwTSYTrNB91IHUX5YV6AsGYqygw7fbLoFwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMjcpQax;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF23606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF23606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMjcpQax
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so81689a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797685426; x=1798290226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
        b=PMjcpQaxdDDxMZerASWuxFmEDU6rZE/IgWlGu3Syu95hENwck8A8NgMIrzUCUldLMD
         11z680sGDFZq/xZuUq5Li1j0myIZGcG1IiK1EdPV9fSATRDM0cD9VX9DdzibQCP6KktP
         2q2i5Ys3JWFPVvRgaG9ab10Yk7hqn7LgufF3Nfrs7Y2ij+I9WWIAgPfhrFMxGe6WzA3e
         q+bRU6PMAYSBMiL188/ut2EeuBrQSRtEFqHBz4NnRSPAu39bzQeVkBHD0NgGG2cNti6e
         nIxO9wxfluhKiYGVt/z7OV+xqYbI2DHIE8n2gkn7v+PtxGDo88LHk4IG//KRm7rsh+af
         N5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797685426; x=1798290226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLk/oQwgdXbbkm0pv97RfbiiIW9afoJOwnuJHZKhDg8=;
        b=V1IHVCDtjqTIhsgQJ4WhRWZdcX13UB01PvJKw6sSrpgY9DN1ZWWgW9fkdSfCv55/7i
         u6ZpqkW47UTgbXklWwr0a7nhrPJar7Ra9pwlblXG/+NDFI3yIKzrnoY6ryUPRl1YZ0rT
         QISPpj6iN1YaY52kuAY+yUIt0CbyD4jS0y162G1T/uF964R/ANoJzrBtZFQfutwSvflC
         Pc5rjNhxH5Ji6DIrTpn3/9zYYq76V/U2VJaMJqHXBrWTgFG/PmHr7KP/M7LA3buiKu6D
         zxkYv6lQXWCWplUinR8IxUCuoXH5xmqw6bzMQbO4n2bWJM/zylyc4N/vrozY/dJiAP05
         xS+g==
X-Forwarded-Encrypted: i=1; AL+hErFPUMEJHV9IBhcCvtbAW6qrz7FnfYqBnW3pXKZ7WDuni8N5HXk7iHqR+0PtuLS6KRo0cI6QzlnMwd9xyi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzcECZ1WZqXr0UesFDtBKQLarPGU1UdABQBNUl7zxmdCpZoNRn
	u6nfauwiHkxMrFmPhXJHjiQ8zlBbfAAPEB9vNi+vGCuevcuQjRqeUo4i
X-Gm-Gg: AZFdTZf9d6Xjqg81yKMRSnxkCywoLUpJo9O9bNilKUhcvgUk5rx+iLc8Ve31US6dfyB
	vLO1bJsmo7H8gZ7YPT6ngCq+X1mb/iL4uwhUKXBpnwOSGBoiuvPoIvMiPRiBk1rbyVJRAY8KVCT
	yClyA9edcOnpiGp/b4ozkn2cEYe6Veel4n3C3UQbsvp/pyrZ/7yEIEQ6NtjKnUc8zaXCWQ7jK+t
	bv13LRmn9iey5Tjj/zOx9YSve/hPnFOvHCHnP5wcbm4aBvUAuKIqjSYdqdAYc4YYyN2tHYCLONe
	yxiNgHtYvi/6Y9GglU2bsAuMFPf+DhfNegxGGabhZTTjGhmzEfpOypfaIpR5wLiGIjxL3wJTvTk
	o6eXI4ASbTeYaJAw71AgQfgyS51oo0Oky3GEikrv17yNdTS1o/h/tYChm0HbmalMiUEEhAZ3pZI
	EfxV6JYrjUWC2FKrcUyYylIdeggf9duH7PQEoHeQKZuiVhhhAErdAc4uc4wRo+P1Qmazp+NAADQ
	6/DQudi+mbsgJINPnmnen7baksCREvWXTzeW4O4DfpyQ2sxi23OkoBaIN1FyxiNlzdbY4FOX6qq
	S5sCZqTBY8oCO5ABeRjiM8p4fM1jS6T8aA16W6wCmA==
X-Received: by 2002:a17:90b:3841:b0:3b5:81bd:3050 with SMTP id 98e67ed59e1d1-3b9b41bfc85mr1282733a91.47.1797685426228;
        Sat, 19 Dec 2026 05:03:46 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1311290b3a.26.2026.12.19.05.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:03:45 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v33 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sat, 19 Dec 2026 22:03:36 +0900
Message-ID: <20261219130337.3527051-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219130337.3527051-1-takano32@gmail.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
 <20261219130337.3527051-1-takano32@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

record__open() retries a weak group when a member fails with EINVAL or
EBADF: it calls evlist__reset_weak_group() and goes back to the start
of that group.  A member that cannot be taken out of the group, because
arch_evsel__must_be_in_group() holds it, fails again and is reset
again without end.  Require !pos->reset_group; the reset sets it on
every member of the group it walks, including one that
evsel__remove_from_group() leaves in the group.

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v33: Rebase onto perf-tools-next 05ea09167e4e.

     The tpebs ack handling follows resp_fd and tpebs_mtx, the perf record
     patch is now only the !pos->reset_group guard because
     perf_evlist__remove() updates group leader and nr_members itself, and
     the perf stat comment no longer cites a stale nr_members.

 tools/perf/builtin-record.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 14ed5097b0da..6b3d71103370 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
-- 
2.53.0

