Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892896;
	b=WSFZ+Z018oA8BAOmdpvafM3A6qeaNfgRf6HSS1bhaec3/zZI/qyy0L5WYt8xBvbzrL3C
	 r55ywuZNgAjrOoPLIumvgvII/95pIVTzh6qnauEZscujVcXjd/9/jItTSoSlVaet9yt1g
	 6r+18U63LueRlztCnk/1ss15f0FjpXWlT5pIM9Z+2b5b9I+pGg5p/hSN/YXVDPWK3XcNp
	 eN2Mwx/dP4rLGBtWATV35S87uXmXecKTjXd1RTmjaQCEDzqasuFOjiIVpDEym7b9ti4Q6
	 MyAIe2uDstqBSD9WMFGQYINiqzTIyQ7t2WItaVHYnpu+9D6Dv20C+viVHXsFkySWbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892896;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=g+wsL9rfXUd+JVO696mIXJ+Z4PExlq6K3CSQBDvtJOU=;
	b=SpfJAVMI9Sj22IYqA7Cow/2phquXP52Ksq3kUCup1VCFgKkWpWHh32GPLj39D0ZKltYV
	 ooJWWYqF9FsCLLclG78z48a9tqX4AH3Db2NZKezMfZbjY5ekx7wxwfWuz8ldN26Uacc2d
	 Bbkq0eUcoFZWGUkHY+Q8vrZ86hCEKMPnoy/h0CVVYUC0TPZhiTCbMIQzfx9gnIzHd6G5N
	 WaYhVdCKhaVi6NortOuJv15CpEA9KENhXiBIeJIqQIg61Tcz1MLaW3Aq6zNNZtKnuxnOG
	 2xEJnglRCkszQM8ZJxMCgs8Wi/IDM2dU8o0CxiYO5ncei8aowCKGmmJZhSzPyzdGBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=X6hFpS5+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DJzv1KUG;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5C9606C1C5;
	Thu, 10 Dec 2026 08:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5C9606C1C5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=X6hFpS5+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DJzv1KUG
Date: Thu, 10 Dec 2026 08:54:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892894;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+wsL9rfXUd+JVO696mIXJ+Z4PExlq6K3CSQBDvtJOU=;
	b=X6hFpS5+cQ0dpOujCT7Zgrm5NZ6mghDPWsW7l11gY/imLHu6k+KkdbypGvvNUDFCB4Xrxo
	BTolxuP2rfh3MuDgQCHw8LFcn613Rfi7aM0mqfuTNly2KvqTZO5jRMMMbhThDPQVh5BQ6F
	Fn0k+Z8UwOEKS6FjP46QuGN40N7aftFI2AfdZwiQemP3B1iZgp5srJPcCPfl4v/gFcZdNb
	w7b+ZYB5421sPsOZJxDb4I5jZxIExk5YuiM8S8avptEWrmkzE6dZK/YDlZfnxsO3+9p6xH
	4R/7nYhlDvNnzYx7X9VRnJZXb1fonzxpNOKSghx1bE3EY0r9+Lf2ctHf8wZeWA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892894;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g+wsL9rfXUd+JVO696mIXJ+Z4PExlq6K3CSQBDvtJOU=;
	b=DJzv1KUG6yWPsnE28Aww3tfAEFDxbhsUPcysGWDk4BKqnq/6LJVpGlZqXp5+Mc8B03DbkM
	xTojtt+zxjRUi8Dw==
From: "tip-bot2 for Qing Wang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Preserve parent lost counts in
 inherited group reads
Cc: Qing Wang <wangqing7171@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210055944.3521579-1-wangqing7171@gmail.com>
References: <20261210055944.3521579-1-wangqing7171@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689289309.2286038.16626671083530023447.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     ec8f9151f5ccc4403ee0e8687104b9bff193d389
Gitweb:        https://git.kernel.org/tip/ec8f9151f5ccc4403ee0e8687104b9bff19=
3d389
Author:        Qing Wang <wangqing7171@gmail.com>
AuthorDate:    Thu, 10 Dec 2026 13:59:44 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:02 +01:00

perf/core: Preserve parent lost counts in inherited group reads

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

__perf_output_begin() only increments the parent lost_samples count,
and all the child lost_samples count should be 0. So fix it by the
easier code '+=3D'.

Selftest result, by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
`+=3D`        496         496     496

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of los=
t samples")
Suggestions-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261210055944.3521579-1-wangqing7171@gmail.com
---
 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0adb02f..629ecee 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6181,14 +6181,14 @@ static int __perf_read_group_add(struct perf_event *l=
eader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] =3D primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] =3D atomic64_read(&leader->lost_samples);
+		values[n++] +=3D atomic64_read(&leader->lost_samples);
=20
 	for_each_sibling_event(sub, leader) {
 		values[n++] +=3D perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] =3D primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] =3D atomic64_read(&sub->lost_samples);
+			values[n++] +=3D atomic64_read(&sub->lost_samples);
 	}
=20
 unlock:
