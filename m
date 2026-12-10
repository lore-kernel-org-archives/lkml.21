Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892894;
	b=u57cWkv4EdkJKDRGXYBY5DJ+5bBy5x8rZ3IrsFLFUpfFXrDGw4u+ktyQwweCBK+2OFTH
	 /e1n7434R8m7/AuMRhswDJQbs4Pn5kPRpuFhngZCT1++MP5GqrRmUfLU7TUQePSEFhE0e
	 KDd4A1RdZga1+D/7M3CMXJnBbfmKVqyU8W7m4B3pbeG17ufsH3UuexLETBTTh2VN4EY6g
	 HXayw4ED/D2NngUKI9WgZlpzYtb05Xc3iYrJjtuv9GZp15bGKrKF37pHxlopKhDJwuKql
	 7mDu62XMYSRP6cmkE7h6MMT0oG0eTQn2OFwOp48i1qPCYWI69wwZnbIYxym/GdKKvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892894;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pt+UXOnPZs5tatIJsAXopx7eYD+9T89/MR08sCVKYC8=;
	b=yi024ZmoQoUrTFIqKZsqYqkH4unTRnzoX343ObcOkMpVciw+3J49q+CGRHszdilzkBwY
	 NxMS4m4xjFGh6G9kIrIohJ/Srp8I4dTfO4V7ympfBreE9FbcrGZNm5JsqfpM20+/qMBCG
	 8+2ImjKLgoyH6bZbMGJlwDpXcIfQAQnR2K8n3tT/JWUnuKEUl/yzeQx4QsZT/g3v7Ux/8
	 D7KGyS2fbNv/AYu6lOTOXVgori7MNpj5WTrdVlE3y7vuQWd0D2swMEaw1UY56ZYSRuPLx
	 R7HA2IU9/eREyIBFNihXiG6Dj4wNrSOZRt00vBAw3HGdA6xk4E5MYoxqaHi3AMnm0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wzuZsCrc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qbGUT05s;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B07C60A6F44;
	Thu, 10 Dec 2026 08:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B07C60A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wzuZsCrc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qbGUT05s
Date: Thu, 10 Dec 2026 08:54:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+UXOnPZs5tatIJsAXopx7eYD+9T89/MR08sCVKYC8=;
	b=wzuZsCrcYoW6b5QY7MVydWeLHZ4r2ZH7gEzr9sBwQh3K3C8XyYvbURk5/5ssBgBMO4z77Q
	CS/uL6MY3nIU/FtICX0aYYhkCaqiNKaXfMj97jYdZ0qDYEgCgPdKdshHMWbP+TeaMVcnCR
	aJ38OKE6MkD3/PhWKgmrv9oT0/NbjtLX/L3i2tZ9d3WIy1Ige9YVz5WM8ryBQGzw4VI+UU
	ajPc7m+RZ2efaFg8Q0JbMIPCOWtvxsqdbMPimmISLy43UdYnu697WfDlBRUOkWLk9U4AtE
	gx49DfRjRSa/mHF9gwHi2TnT9X0I7AQ+8d79eZPrCZphS5CczHqgr5S8+15nNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pt+UXOnPZs5tatIJsAXopx7eYD+9T89/MR08sCVKYC8=;
	b=qbGUT05sU88xysl3T3EPB0Rc/5ND1A50KQRMdgR8G+TaauD7RUXgAHGFg7QK+9Vqi8jJCf
	zINHDtfi8TkiDbBg==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf: Fix refcount_t underflow / UAF in
 detach_task_ctx_data()
Cc: dangyuyan0427@gmail.com, vineash <vineash30640@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208093645.GT2668564@noisy.programming.kicks-ass.net>
References: <20261208093645.GT2668564@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689288833.2286038.13150092123454177085.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     4ce5a917c2c09bdf0891365634514a9461629045
Gitweb:        https://git.kernel.org/tip/4ce5a917c2c09bdf0891365634514a94616=
29045
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Tue, 08 Dec 2026 10:36:45 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:03 +01:00

perf: Fix refcount_t underflow / UAF in detach_task_ctx_data()

Both Yuyan and Vineash found a refcount underflow race between
__detach_global_ctx_data() and perf_event_exit_task(); both can observe
cd->global and cause a double decrement.

  CPU0                               CPU1 (task T exiting)
  __detach_global_ctx_data()
    cd->global =3D 0;
    detach_task_ctx_data(T)
      refcount_dec_and_test() =3D=3D true
                                     perf_event_exit_task(T)
                                       detach_task_ctx_data(T)
                                         cd =3D T->perf_ctx_data;
                                         // still set: underflow
                                         refcount_dec_and_test()
      try_cmpxchg(&T->perf_ctx_data,
                  &cd, NULL)

The observation is that since the task is exiting the refcount is immaterial,
the ctx data needs to get freed unconditionally. So ignore the refcount and
simply free the data on the exit path.

Reported-by: dangyuyan0427@gmail.com
Reported-by: vineash <vineash30640@gmail.com>
Tested-by: vineash <vineash30640@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208093645.GT2668564@noisy.programming.kic=
ks-ass.net
---
 kernel/events/core.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index aa60e71..0b015a8 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5610,7 +5610,17 @@ detach_task_ctx_data(struct task_struct *p)
=20
 	scoped_guard (rcu) {
 		cd =3D rcu_dereference(p->perf_ctx_data);
-		if (!cd || !refcount_dec_and_test(&cd->refcount))
+		if (!cd)
+			return;
+
+		/*
+		 * When called from perf_event_exit_task(); the refcount is
+		 * immaterial; simply free the cd.
+		 */
+		if (p =3D=3D current && p->flags & PF_EXITING)
+			break;
+
+		if (!refcount_dec_and_test(&cd->refcount))
 			return;
 	}
=20
