Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848445;
	b=l1kmm/9mdAYuxUv4mH0drKNooDmBorGCj6GB/vNkOuc/2AcTefHEIymkvwa9k7igp8B0
	 rwdKvG3PygANWAJcWLxyYVnXtXhCZyEb1zYQZJ3Bh2PHZ+qopUxweWjurXdZz5PofKX0G
	 fHwpPje8ek7+sGcLx00xUZu+BQK7M0F69fz116FHUXEBMQQ3+WrrbPXJ2Ut4wPYldiCTZ
	 SV6z8heEvjT0du5QzrSvxWlkBgCsh0ZUEEpYaJShUEbk5RgtsqNouB3a79ka8DaTVUQfI
	 dAd4dAN7L8zyllaLaFDE/isFhPZkQqTMfWM3r3u6EqLIMEibPhKYAfrYzK+q+Yelrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848445;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=oqZghjwSvScKCgRTWKNlmtpO48PXaKIwg8woHZkBzj0=;
	b=nr0e1Yw+ScM7HOH+5yVjp9BfxTmKkniOwG+Le3IYjRoqbIp36UIrnUs2KRUPe3HdIRr0
	 rvbg5+3Sxjk2uhuPmdY8Qya7oBSBwnqrs6sZqOONGFNfcRbiF7wf2iZaCwTVwj+3ChZyh
	 g/NIGt+XUAofzxJrj8gWO0M2xu4HZsuWDCv4twTQwOsNwZLLbL+C66Z0kcOU5I46z4WKE
	 SS7iBt+iBkpFw9AqXBiGhTKedZAPqa+yyullkZ0Mk46+yYqfkmVPgN+hTJKzu1ryX6gOm
	 rOVt/3YBFh1YEomSp9PeLZByFtccULVFEB2kj3TLYL1uxxgp6FB/y+QZ+oHCjiO9RXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wKFmB9QE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="q/WDLeCB";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6277F606A31A;
	Wed,  9 Dec 2026 20:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6277F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wKFmB9QE;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=q/WDLeCB
Date: Wed, 09 Dec 2026 20:34:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796848443;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oqZghjwSvScKCgRTWKNlmtpO48PXaKIwg8woHZkBzj0=;
	b=wKFmB9QEEIfpIeGgaDtDcZxNiWUXGFX60e6SfOJJLn5cAG8J9yGNF2YXJn5hwvqdCzk061
	oGfYCUiJ+gqZq3Azi6q19vWL15pNRf7lIjkHfdXY7pYyPBMFzgu+5CMwuVGC9ud8KRfuHq
	k3jmy1S71p5TxSuSLh9xPR6wEGN/ln+OwJMS3EJUNv24NaRVrpdVzYz6W/KOntrSf6DKGU
	1D06JmdX4mHXR05Wk++A/lVaqdqF7SFvD4nxmQ/CWt0kDEyQ1v7gdwkyqMLKf9TIj1llRT
	dvI7Z90QltfurKi6mKcTxOvzoI3kNP00ekdgzkAwwYXTzUZMPzeIU01jz2sLtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796848443;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oqZghjwSvScKCgRTWKNlmtpO48PXaKIwg8woHZkBzj0=;
	b=q/WDLeCBfBy0WF5MpSB0FYKP8nQoDUm4j7M8fYV4dbyd4cbI9bSt3+OC2k+tooIOEnfvxL
	nJijSz00N2pBxLAA==
From: "tip-bot2 for Yiyang Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/core] softirq: Limit the BH count warning to RT BH lock users
Cc: Yiyang Chen <cyyzero16@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, x86@kernel.org,
 linux-kernel@vger.kernel.org, maz@kernel.org
In-Reply-To:
 <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
References:
 <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179684844167.2286038.10386105005229360540.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/core branch of tip:

Commit-ID:     db1f5947682a9766305c56ba32f74c4b21b3d3aa
Gitweb:        https://git.kernel.org/tip/db1f5947682a9766305c56ba32f74c4b21b=
3d3aa
Author:        Yiyang Chen <cyyzero16@gmail.com>
AuthorDate:    Tue, 24 Nov 2026 01:42:11 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Wed, 09 Dec 2026 21:27:02 +01:00

softirq: Limit the BH count warning to RT BH lock users

__local_bh_disable_ip() warns if a non-preemptible task first disables
BHs while the per-CPU BH count is nonzero. Without the RT BH lock,
this check can turn off lock debugging on a valid call sequence.

With CONFIG_PREEMPT_RT_NEEDS_BH_LOCK=3Dn, task A calls local_bh_disable()
from preemptible context. Task B preempts A on the same CPU, disables
preemption, and then calls local_bh_disable(). B therefore reaches the
warning while the per-CPU count still includes A's BH-disabled section.

  Task A          Task B
  ------          ------
  local_bh_disable()
    softirq_ctrl.cnt +=3D SOFTIRQ_DISABLE_OFFSET
    current->softirq_disable_cnt +=3D SOFTIRQ_DISABLE_OFFSET
  <preempted by B>
                  preempt_disable()
                  local_bh_disable()
                    B's softirq_disable_cnt is zero
                    preemptible() is false
                    WARN on nonzero softirq_ctrl.cnt
                    softirq_ctrl.cnt +=3D SOFTIRQ_DISABLE_OFFSET
                    current->softirq_disable_cnt +=3D SOFTIRQ_DISABLE_OFFSET
                  local_bh_enable()
                  preempt_enable()
  <resumes>
  local_bh_enable()

The warning relies on the per-CPU BH lock serializing BH-disabled
sections on the same CPU. With CONFIG_PREEMPT_RT_NEEDS_BH_LOCK=3Dy, A
still holds that lock when B runs. Since B is non-preemptible, it skips
the lock acquisition. The nonzero count then exposes B entering the
section while A holds the lock.

With CONFIG_PREEMPT_RT_NEEDS_BH_LOCK=3Dn, there is no BH lock for B to
bypass. The same nonzero count simply records A's active BH-disabled
section, which may legitimately overlap B's.

Guard the warning with CONFIG_PREEMPT_RT_NEEDS_BH_LOCK for as long as
the lock is optional. If the lock is removed, as discussed earlier,
the check can go away with it.

Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREEMPT_=
RT")
Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Link: https://lore.kernel.org/lkml/20260310115534.3477871-1-jackzxcui1989@163=
.com
Link: https://patch.msgid.link/4103eb7e6caea1afad16e5523ded3f2a30c40ee8.17954=
55101.git.cyyzero16@gmail.com
---
 kernel/softirq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200..f64f6b5 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -195,7 +195,7 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int=
 cnt)
=20
 			/* Required to meet the RCU bottomhalf requirements. */
 			rcu_read_lock();
-		} else {
+		} else if (IS_ENABLED(CONFIG_PREEMPT_RT_NEEDS_BH_LOCK)) {
 			DEBUG_LOCKS_WARN_ON(this_cpu_read(softirq_ctrl.cnt));
 		}
 	}
