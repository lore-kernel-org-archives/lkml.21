Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326016;
	b=sNEeRasDn38WjctqOkRcNk+sMCndIp9v2g5TsSCdA1793zH+ML5+BR6aNgvJt9YiEB6+
	 KGkGz/2RsuZVwRzrQ5/gYRlI8AXOvzlQVrapV9EspW/BF0axMqYEQ7wJGzS+AjfAz3jOS
	 VbYgzKTS+aYw0d720ZOJW6ljWD3g8lt/IjZ809nXvQVfBe3bU+bkLBTpCAL75/DTyBWo3
	 EDRLdjbL72DOZBGaraq0ne+yiMRYMb6d8LJQOriNpk9zj/yZCDBCwv3Gbcl2fJMCdRRFy
	 omsP08c95c/4S+sZXURYXyi90K9c5ewkZdrUtoGb1Tj7az7pwA7MfT6YV1Sh38tQbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326016;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=BZ2/UCiEjArmPWjGWuwX3+ZW4NfSgIdWro0kbvLtG18=;
	b=uag7MrTJ0D/6RyXQINsDWTvCj+lgB7TipOlKH3U8h5SKI8qhP2Y8/87QpiBFpfsh1cCU
	 8Z/tRi/TV9yTLQRUsAn6flDATqtUIBjhqKevAI9mX/oCOzW7gc2KzwXNwI/04n4Mir5PK
	 qgh4jeamGti0znbL7M8ekwCA2w+A2PbWKP8ceFlE2VDeH6DT5gsLSd+7ZFhBmV3FqEwUL
	 r9biu0lJc0ADOrC3UKa++Dp0/X9Z0IzRe7z47Cj+qLwaGBt90fWoP7uceVhYFiUKE6p+N
	 SItoDVvRvCDrzBamB5f7sV8tgeEcBVjgD0y+X9m7YQsEdDNkC3fys/3kv3Z1hlgDf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ms7NpSUS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ftYaWJzR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58AF606A69B;
	Tue, 15 Dec 2026 09:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58AF606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ms7NpSUS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ftYaWJzR
Date: Tue, 15 Dec 2026 09:13:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BZ2/UCiEjArmPWjGWuwX3+ZW4NfSgIdWro0kbvLtG18=;
	b=Ms7NpSUSPZKP8fWyPIupfdG9ztDk3sgQ8dp3mRHkuuy6UH2ulg3PyPijTNKvlBBzihYwJe
	x4KqUjgY+BJe00obY7Ma/vPx9dcnqErpa83cSFJdDfO39Z766MgXhSYRmL4VQZBK1m4Na9
	IJUagVqG9s1lfIf2UeEWCTtADw3eFH4QQiapHwjhzaZosfWIsScGc7iO/dRSFLL3n7O1H/
	LwCjAnY9Kul2ocgMoZ8lKodIkXLKFCvQPgDIUAt9dX5OTNgIwwwRbFYuKZ/2191dTcbQyf
	aGq6gdrXAS/AF7YNB1jMEDRlOoxB0/akb8brL9kASVaTXEdQo0OXOdpEGzGMtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BZ2/UCiEjArmPWjGWuwX3+ZW4NfSgIdWro0kbvLtG18=;
	b=ftYaWJzRwrcM+e6vmByq5Scj8h4/bdLMGDbFs4yxcsA/eOrXQl1y6BwORlzWBxIDFr3u+d
	u0EJ8LA3QETKesDg==
From: "tip-bot2 for Qing Wang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Fix missing namespace and cgroup
 sideband records
Cc: Qing Wang <wangqing7171@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261214125223.3150-1-wangqing7171@gmail.com>
References: <20261214125223.3150-1-wangqing7171@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600787.3375513.17512579732389262451.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     cc05e85ba2dd931b20c2b30ed3246e4bcc49fb29
Gitweb:        https://git.kernel.org/tip/cc05e85ba2dd931b20c2b30ed3246e4bcc4=
9fb29
Author:        Qing Wang <wangqing7171@gmail.com>
AuthorDate:    Mon, 14 Dec 2026 20:52:23 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:02 +01:00

perf/core: Fix missing namespace and cgroup sideband records

When a per-CPU event opened with pid =3D -1 and cpu >=3D 0 requests only
namespace or cgroup records but never added to the per-CPU sideband
list. It therefore misses those records.

Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().

Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespaces =
related info")
Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261214125223.3150-1-wangqing7171@gmail.com
---
 kernel/events/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d603784..466f76b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5397,7 +5397,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
=20
 	return false;
