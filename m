Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918781;
	b=01j4LvFctbxvpSDdmY75Arj6p7b3DkkGfX9beNLLW3nu7HqA0GLmd2E+BE+wOIYGSpL6
	 8krpWQ2bXrWwWrGZiaHNoRQfETnVMk2v4d/olrxXze1Tg65oyVEP5IjqKr4G2VQ+6urwZ
	 d8hHi9Wfnf2Up6bPhuNI15+zf0b0hnmEJLJadL3Ztj5FJn8ejs+2niMm4QJNR/+UJR2Ng
	 zrxnfF24sV2MbZgXSegY4esMk5iR8wEe9JY5Rbnc1X2OLoNFGhpora2mTEUNlMEz/fHQ1
	 2OzDZf255R5AVUerf7d/TYW8KvYX1kkyeAfu72VYesX7GbUNHjdkSZSdazqPLimMeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918781;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Date:Message-Id:
	 Mime-Version:X-Mailer:In-Reply-To:To:Cc:X-Original-From:
	 Content-Transfer-Encoding:References:From:Subject:X-Lms-Return-Path;
	bh=KZuETYvrTrhDyvT6UsPQCuEiPOfSPCVjwo6MmvObyY0=;
	b=XsMFWeCQroScPOvxC0/PK/n5vnMMmiLCtvbMeUUR72qZ03goXNdrNVryd/zGA2FuuwpG
	 brXvYhbE4sorGEuFqkkLV6Z7XuQsu9KsAK9FZelnecxocdIvaUyJNTn8oAVTcTbgtPL1M
	 MtN00D/qgEN3JubxshXLNNDDiZtd+JtwT5zybM6/kyJ6Q+5395ayXCbs0K26nr6hR/WEV
	 6xQIdKrWeP26gl/f2idEVuMkQe2bIZnxtNSU/kCIXU2FYPdUeHkhwNGc2axXTbjO0cHah
	 crT5uiwKNkf1PiyEBlSi/Y/O5C2tkZnbR4eMCgBm3m+c9/uApTfi7v1FHehILZm42qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SMam3p3o;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9E5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SMam3p3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796918776; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KZuETYvrTrhDyvT6UsPQCuEiPOfSPCVjwo6MmvObyY0=;
 b=SMam3p3oa+0UqtK/0kwVQDVVbmuq4jg2vM1jWb22lhb1rzOLB9rWXogu0FnX1ZvqgqJv8q
 c9+Ut5ZoO0RTnjtUHNd0bsBeRAk5uKA1aRgJ5B3FEmmk3vIvQWwGneWZ/rPNeB3YvdnBTk
 p/T4K2yRcoow2oW01YDhyQ633hJxzHmaQxmLUlGxW98g3on8tW8vobCua5MgprEhhguKFL
 CNPLnRDUhvTlRlmEfLa2LWsmHTbEBaxFunOxwEnUd6Z85p9u9YiSP952EgZPtCYSOR096D
 Ebd+BlXNExBc185lPweDeU7aImoCzB33o3eM37+ykVeM496B72Bsf8NnyqyJTg==
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:05:35 +0800
Message-Id: <20261210160535.54513-3-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261210160535.54513-1-zhaogongyi@bytedance.com>
To: <axboe@kernel.dk>
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH 2/2] io_uring/cancel: skip SQPOLL in group-exit scan
X-Lms-Return-Path: <lba+26b1acdf6+41ecd6+vger.kernel.org+zhaogongyi@bytedance.com>

On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
ring the task touched. This takes ->uring_lock and can wait behind a
busy SQPOLL thread even though that thread owns the ring's requests.

Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
other than the SQPOLL thread.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 io_uring/cancel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e6be391..e96faca 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -621,6 +621,9 @@ static s64 tctx_inflight_exit(struct io_uring_task *tctx)
 
 	inflight = tctx_inflight(tctx, false);
 	xa_for_each(&tctx->xa, index, node) {
+		/* the sqpoll thread cancels its own requests */
+		if (node->ctx->sq_data)
+			continue;
 		/* unlocked read is fine, the caller re-evaluates until done */
 		inflight -= data_race(node->ctx->nr_notifs);
 		/* takes ->uring_lock, we hold nothing on the group exit path */
-- 
2.39.5 (Apple Git-154)
