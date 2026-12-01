Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110867;
	b=OZ6Dy60vmUaer5j7q7C4ntTmy/DEnP3U01Tm8rO3dJaqIOKNhCgbfCHgSGXix3UJvbRV
	 em7cBS3LGEt465kcO9dNwXD0XAbg88aVNgMPa68o1OEXK7JC5gQZTl28B5mQwIDFaijTH
	 zfJnuJbBup6J8uEYuShTYHZq8vEPHZv+8AfOnIZwhe/Hq58qiNvcVBgDugxs8H2E99HwA
	 K2WtnqCdTabeqT3UEzBThGJU+H0/GK9oE8lncT9sPWMARHExJqLQVBwuyoD4SfTjGX4PX
	 7fqiz2TBKJewdaCHU31IDd0qAsi42JY/7NPeKGgfq/znQ6OjsJo4ERU9D1/CElgxs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110867;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Nq+WCtSdIyabBTQ4sjqU0TBJntDHgxHozME1f7iOVC8=;
	b=QJc3jjojHBvCHncvfNkuINM7NPuvankS29cla16SxzYcf6D3/LW7JSgzW7pBKEPgHxTN
	 iEZI+uifbqa+cd8uR3FQFhrIKuPHO25bfSDEcct0V51tU6ow8uXVUxXPezt7T7/r5lzkQ
	 P+9t5mSUS/JYDXSZyzCR2gbj+uJSCRcu59lQ7IZGTxyVxLcOWnCibU8RmgISuGPA5c85e
	 T6cOEq2apcLGrOV1x5eiVN7T0Jc1qwCCOumblgRZPYBZmgF4SJD0cZUbHo/G3LDiNrIMR
	 bD5qRp+MVxPPeGN5y2GuBPhbVg0MH3qzWGvWi3XOR0DMgDhMzE8Gwemrfa8nVO4Zd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Kz1zWH6D;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SNsE7GHk;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BE6606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BE6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Kz1zWH6D;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SNsE7GHk
Date: Tue, 1 Dec 2026 08:41:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796110864;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nq+WCtSdIyabBTQ4sjqU0TBJntDHgxHozME1f7iOVC8=;
	b=Kz1zWH6D95TyOpVDgwyTLzgsXURWOod4WWz6Gv/MNsQ4yNFadOqSZFjyBPwzvNgmgZlpZ6
	rNWoE6uvrSRRxZVJbwkEa7qcqMgmVmGcLjS3z3TKUtesUHuosUfXGRadGLjW3KvAz0wmh9
	gK1eyafdFASD/nw0h39FimizAgGkT65o2hqhjCR7Hlg2YpPlQ0biJnYNjgCKfdf1Mz547s
	jhGbtPfjCd2vXBJKQTieX4znjzyXjNtb3feyfRNGoEVuV8NUQ34eTr/RK/VR0GDyn4O0W2
	OlX3luAKDBJA/YxI0n7Q25nKrFY8XOSvAQFJanR6QRcsCUMzrojeZkBpduHhBw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796110864;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nq+WCtSdIyabBTQ4sjqU0TBJntDHgxHozME1f7iOVC8=;
	b=SNsE7GHkQUA7tt5oy+uOn9Tqcmv5gVZv7ntRztMZ1rmHF7B73ilQsFwMsY1zLSUL+ceMBX
	BRSGTZd5Kd0GioBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, Harry Yoo <harry@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	linux-rt-devel@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	linux-kernel@vger.kernel.org,
	Florian Bezdeka <florian.bezdeka@siemens.com>
Subject: Re: [PATCH v2] irq_work: Fix use-after-free in irq_work_single on
 PREEMPT_RT
Message-ID: <20261201074102.kypEt88L@linutronix.de>
References: <20260330073234.303732-1-jiayuan.chen@linux.dev>
 <16fda1b1-2c72-4d05-b1c8-f424ac2848c6@siemens.com>
 <20260819105259.7ENaDrl2@linutronix.de>
 <60887e69-ae28-495c-a6d7-7d0a94fd1aa8@siemens.com>
 <5c553fca-3a7a-4bd6-b41a-00594f854440@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5c553fca-3a7a-4bd6-b41a-00594f854440@kernel.org>

On 2026-11-27 21:44:52 [+0100], Vlastimil Babka (SUSE) wrote:
> Hi, 
> 
> for slab we recently got proposed the AI fix below. While it seems correct
> to me, it feels wrong to do such an ad-hoc workaround. I'd expect there
> would be other cases where the work is static and no UAF can exist. Can we
> accomodate them in a generic way? Thanks.

Something like the below with the move of static_obj() to somewhere in
mm/?

diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50c..4e26a4ecdad8c 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -305,7 +305,8 @@ void irq_work_sync(struct irq_work *work)
 		 * after removing IRQ_WORK_BUSY. It is always
 		 * accessed within a RCU-read section.
 		 */
-		synchronize_rcu();
+		if (!static_obj(&work->irqwait))
+			synchronize_rcu();
 		return;
 	}
 
diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
index fdae495bf918b..08dbdcbc46687 100644
--- a/kernel/locking/lockdep.c
+++ b/kernel/locking/lockdep.c
@@ -840,7 +840,7 @@ static int very_verbose(struct lock_class *class)
  * Is this the address of a static object:
  */
 #ifdef __KERNEL__
-static int static_obj(const void *obj)
+int static_obj(const void *obj)
 {
 	unsigned long addr = (unsigned long) obj;
 

Sebastian
