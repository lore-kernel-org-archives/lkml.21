Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400404;
	b=xUdReQAan8P10h6ilpwenGPQDjNoQ/IKuhcXxWFz0LgxDAUqNfW0/XZu+X0Xvy9GWZ+v
	 6sPf+CkmPtyT644HjwkYo7cj0qGIxXjeoEgP5zKIC+p6TwJHnrCEcjWtYwcqdcKp7JaNI
	 YHv+eAxjnOvnwPUbdXE/YRvpeACP82eM44FLz66WUxOoz9De4aknIQTCz+zyuT1SiOKwx
	 Nv0a6ZlUuBttIxjaP7/6hRfGRP4OWmppH0T3ifFdLdOYlU0M44Ly6EBtg9dfmQ/xxPKL0
	 Ma2Npppdq2TqoWrDiOYOp2rRdPJ4R6CqeuE7VkZ8bobd3MhNPeHCzz5ToFZPHDRt0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
	b=grABWoAXzrLNR8Qs9iZZb1+vgGBYx6WU5IXR43R9ljJpH49NxUFZaWzXeAvdQFOjVEwC
	 nFC8HT/UNtqaZE49xNOfP74FqP8/yFlYzi9gyHPa5o/J4um4Y5aGIl7FF6Efmdx2jiwn1
	 o0TEFcGaLyPaxvMxPYF7Y49MyHbUsCKSe03CG5GHJIlzWjyJ2GDRLEa0CDH3YAsjn0BRJ
	 RfBSPtAE40dLiiNWQ+LhRJabOafbMX6U27TRxPAXitZfl2rafsiRx7aiziWL0EuGb/Ome
	 ZDs3YO/X87nbumlkiYpuyZpl6QmcVByVoMpIWGnn8ew/jYqZukPZ7u7XlcbEKQZuSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Tg/FvZ+n";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E995606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E995606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tg/FvZ+n
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so4133234c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400403; x=1798005203; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
        b=Tg/FvZ+nBQ7A1WZyLw/fDl28KQMB2VgBa3owPyda27v6vEmiy9bR7vGJONVbB0hh/c
         eVNNArGNW4fdNV9t1dDGRI64zUkX6WdbjGif7ZFxNLaDturjjXCL+f8Zi/un1HqMxxHT
         aOp2IUmBjcUbpJ4LxRpf56HM8jcWPZOeCwrChZZ5R/t6GicfnpSGri2YaOtix8EzNB09
         7pW0Qpe96Y/wQEkRpMuSjx9kAyGVNQmQK5HHm+OknGsa0i3/TeEK3etU6vPJR6rjESFb
         AlX/cIzBTr6P86yvSbgv9kHu2M5948Y1ktr4b14ljfZYV1HOubOWt2Nc3NC3rclHDwp/
         Ez6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400403; x=1798005203;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
        b=lcuK9G/JFVS6/4VJTUHMOJYALbHnF5FA4A15UQ/iWCQpEFvUtP5DlUq29/nle+biLD
         zgPQ1zpJRI8kSESQjE50TC6FTrxpTZgXItDrczj1kUs3gFBU7yHqp2WeGABUW0Pkfjaw
         Ocb634YrNtiesR1j3GWDVBSgOPziA/N3Z/BOdZT4E9cjnRGUpqGRhHkU9BztSnPQ/5mh
         FquCG+GUmdyp4nBUOTxLRZgLeXd44e/HdK3sSZTkXF56hnd96S2zNSv42396jSxqPKmb
         NPRG5/OhUuUgICUfa6OZ5Pjzd7XpYLssv1Dk7AQK39d+Tahd9YpLr26HJlSH46oxADkb
         EGOg==
X-Forwarded-Encrypted: i=1; AL+hErE/X1x6s94gB1efe7/RzVHFn1xDdU3As8vLj38hwHMFelQLSJ0us8WURJhr6ujLwdOmupfrgHZ7BhQI8qI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcXzvdUR4meb1La2Mql0nsJj8z2K04ldtHUmlPigZ3PMHXCiut
	oA45iB0ov63FQWeBDGK/PFqBfGrb///4jg77SCRxorunzIg449fO+bzzfdmHqDEzRCuSaiIm+32
	c3Qn0cixOxQ==
X-Received: from dloo22-n2.prod.google.com ([2002:a05:7023:a56:20b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c8:20b0:1b7:7f4e:7fd2
 with SMTP id a92af1059eb24-1b85aa484acmr1998547c88.32.1797400403073; Tue, 15
 Dec 2026 21:53:23 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:51 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-3-irogers@google.com>
Subject: [PATCH v14 02/24] perf callchain: Return cumulative hits from decay_callchain_node()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

decay_callchain_node() recurses through each child in node->rb_root_in,
summing the return values into node->children_hit, and then returns only
node->hit rather than callchain_cumul_hits(node).

For callchains of depth >= 2 where an intermediate node has zero or low
direct hits while deeper descendants have live hits, perf top periodic
decay sets the ancestor's children_hit without grandchild hits (often to
0), corrupting cumulative hit accounting and causing min_hit pruning to
drop live deeper branches.

Return callchain_cumul_hits(node) so node->children_hit accurately sums
the full decayed subtree.

Fixes: 42b276a23515 ("perf top: Decay periods in callchains")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..c904302f9683 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -1612,7 +1612,7 @@ static u64 decay_callchain_node(struct callchain_node *node)
 	node->hit = (node->hit * 7) / 8;
 	node->children_hit = child_hits;
 
-	return node->hit;
+	return callchain_cumul_hits(node);
 }
 
 void decay_callchain(struct callchain_root *root)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

