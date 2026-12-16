Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415987;
	b=NM2ThOutLnOz/AaQqMCK7wpis5wLuG6SfvLXXtQ5JfGe5C0ixJjIoAlTIhWw8OUNJoO5
	 t59VkLpX86HqvvmVir0O0WfcfryI7Ys8gQNEShTukYmnu+HZze/DKsV2NqBl7+DPpqNgk
	 DgJ2fU9ydWn1eRUZj599Bb8NyCm2+Icz6zfkrro+nFdQuHkBhqd9/UfOzW39APHOmxzVA
	 2fvd2gzPFNO4eGrcJ39PgLHZwWYIsMcq5pNZzNu+sv/plufNTps9/xXDYqdNih5bfiyW+
	 J2MjkCeDDUyS+5RY74SGJS8JDblH//vU3Rb8j4/He81pqbt4h0JxOG2wayEKcBE8Tsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=oZelZedjn6UYybaIwGlHpVT1GWTxDIoFYbkhCpi1L1M=;
	b=FrMeN1o4uYyYktQDIT9994LMe3Cg4GDLflod/woUyO/8bNZEHNcBQa2/U1gVwIZNMKiJ
	 Brx9AYGYzZFwElepxnxxwUwAEjFuX6SpAJXUib/lUx4dBGs3k243sZRO+rNfQEwVcwsQ6
	 CeGKX4ULEPZbg+1EmXDUKg9hx96ueabmAUwtJOLDkguyEenxapsN3hFZhRcPFNt3uvu7G
	 KOgpzeUx1Q8FCtRh0oFqdcvB6MK+Fbvg1hj4SnUA4jCqgQuZiA8Atd/LLTQJm6tA/cQLg
	 +oaW0hsRvB+itERrm2Up2zQmeGYX1PTHeKl1OBrlPCj3t5BYZn7U942Y93LjhHsX1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=my6dTcb7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2kdZd3HM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18A6606A699;
	Wed, 16 Dec 2026 10:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18A6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=my6dTcb7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2kdZd3HM
Date: Wed, 16 Dec 2026 10:13:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oZelZedjn6UYybaIwGlHpVT1GWTxDIoFYbkhCpi1L1M=;
	b=my6dTcb7A+myq02FH5Em/DZKGbt2Pufp5skX7q0TyOZdnbINwfhMaYsf6kNhT6MQB1i+8e
	M/vpbseS6+lPknCtslLrBD/DIe1KHpcrzHoSgFzVCEJDjjGHN/x3BaJIxi2Sq3DW6Shqr2
	UZwvki/LGhKagydrWjVXeXRyOVN5s+MaM6F2sXUHS7OHuEgTznZaxAvBKXgOUcqTR/n01X
	x3M0ThZiVMwk8MRDR1w50zM+JY5KoOhSI1GNHX/m8pdFvLROaIOSd6vBdp1p+Pw8VmpTdH
	gHYMthaNR+L+k7wfrKBM9OkXdNCXLZYOSu2RHpceUuY40eL8VNeON91OA6GYpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oZelZedjn6UYybaIwGlHpVT1GWTxDIoFYbkhCpi1L1M=;
	b=2kdZd3HMtGsQoIVJjScKxLuHCNER0oo31tc2vZrJHn/vZACLwAaeZn5z0adf/mn3pLVKY5
	EfjNJY8aSQOmrQCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Set PERF_EV_CAP_SIBLING for pure
 branch counter events
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-16-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-16-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598190.3929465.9635835826574008548.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     6f5aeaf0f89d219c5e6b5b5fed6f9bbf5811f390
Gitweb:        https://git.kernel.org/tip/6f5aeaf0f89d219c5e6b5b5fed6f9bbf581=
1f390
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:44 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:43 +01:00

perf/x86/intel: Set PERF_EV_CAP_SIBLING for pure branch counter events

A pure branch counter event (i.e. an event which only applies
PERF_SAMPLE_BRANCH_COUNTERS without requiring the branch stack itself)
doesn't set up the LBR on its own. It relies on being grouped with a
normal branch event, which configures the LBR for it. Such an event
cannot work standalone.

Set the PERF_EV_CAP_SIBLING flag for pure branch counter events, so
that the generic perf core schedules them out once the group leader is
removed from the group.

Opportunistically refine the code style.

Fixes: 33744916196b ("perf/x86/intel: Support branch counters logging")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-16-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 173bf37..5e5efb9 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -5140,10 +5140,17 @@ static int intel_pmu_hw_config(struct perf_event *eve=
nt)
 		 * require any branch stack setup.
 		 * Clear the bit to avoid unnecessary branch stack setup.
 		 */
-		if (0 =3D=3D (event->attr.branch_sample_type &
-			  ~(PERF_SAMPLE_BRANCH_PLM_ALL |
-			    PERF_SAMPLE_BRANCH_COUNTERS)))
-			event->hw.flags  &=3D ~PERF_X86_EVENT_NEEDS_BRANCH_STACK;
+		if (!(event->attr.branch_sample_type &
+		      ~(PERF_SAMPLE_BRANCH_PLM_ALL | PERF_SAMPLE_BRANCH_COUNTERS))) {
+			event->hw.flags &=3D ~PERF_X86_EVENT_NEEDS_BRANCH_STACK;
+			/*
+			 * A pure branch counter event doesn't set up the LBR
+			 * itself. It must stay grouped with a normal branch
+			 * event which configures the LBR for it. Otherwise,
+			 * the LBR cannot be configured correctly.
+			 */
+			event->event_caps |=3D PERF_EV_CAP_SIBLING;
+		}
=20
 		/*
 		 * Force the leader to be a LBR event. So LBRs can be reset
