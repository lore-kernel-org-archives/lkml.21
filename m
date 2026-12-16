Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415985;
	b=GK3HYQG6qAEfypSfg8uQ7i7e5B6ouRFjWVQNLhQJezI+piIHlUvS2uasSZbOj/DSias/
	 hmtokYaA4d6cJGW7Td45ylY9rFPe36NeS5xDfSFFXBi8H7NWYyJaHp3kGRkgfjGXUPET8
	 GZoeo5vA/M06JTEtLPRex+2j8uaWfU11t61JISSHYWZa5UP5/9L4Z1MQLRZASbeRgnSoz
	 gAPWNs9e8xzdh6c+BGUsshsyQ0Z5ZM7wzPM3K7dmpGIjgtykp0HaTdxX7FnryUT2b/Iy+
	 EIr8NIfYIyhTwkHdafFBF3tExbjYD0AGlfiz20xYY46IeiDsjopwx4hxHWGTd9mE9JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=U5C+rdeCkMUFOoYNGejqfG9UBe69KfMZxyGvvQGQDx8=;
	b=wHv6gs8hmWWUL7xcJgKn7PHROXNrsopWUS7qqkD1PPgm2q3LzxMY9LphEzP+jtioI/O8
	 j2a5Ry2isB1lniP5k4uPGOMS339GVXFiTQziRj75mKWf6Wh5lqIBvUr0YxmpbtHMQtvOg
	 erG+ofBYn4My7C+ts9wiMiMfRKVc3d8YvMCYd8xlIAZFzLAlzy9K7jk0nOhVsdK22bJDz
	 lMo4bxzbdC2AqKsZWgHF2ixi9xkcGZ+PazG7JqM60KTBSJOSmf5G29eAFsxayvy7m7CMG
	 r9Fg8AqvknB8dBYb0y4foUUCP8OPT84T0a/rWaViebs48DDCRm1dvFLNRBAzUjOhtxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4JylzJ+j;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0Thd8wox;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE49606A31F;
	Wed, 16 Dec 2026 10:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4JylzJ+j;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0Thd8wox
Date: Wed, 16 Dec 2026 10:12:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U5C+rdeCkMUFOoYNGejqfG9UBe69KfMZxyGvvQGQDx8=;
	b=4JylzJ+jXFV4Vx6EmoFUuPm+n8McR4FByP8h0hr7sllsM0lUNgnm0HEuCxMOVf2Iq10Dyp
	b4Q7e8WyHGPLwDavGjQyT8S/b6Z+YflcZYF3SHviMWb3uJwW1QEfSIcOOGztv1E1gSiTlu
	OG9vApVBtEeyazWyQDo6dG6RXVrTkxtdjQV3mOehdW9zFqnoj9VIrGyYhSsojHb0i9dyiS
	qktvj28SwO0VdKrgHvfo1wHwjtuvsPY382xWMCpsWnCO/mLzL11CtYhFdj18X7S1F5Qq6+
	rWvfFAUlfaL28oyxZRRj3cjv1/q7d/i1QouiLF94EM4zj/T+iPJVTByNFUoYkw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U5C+rdeCkMUFOoYNGejqfG9UBe69KfMZxyGvvQGQDx8=;
	b=0Thd8woxjxikvd6V7tAsLZMc80AOAwvO0hzAE6psolLIuDe835Ai/PxJPvVrdqocFdH9VG
	w4bTKsVWnIEGsDAA==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Fix incorrect PERF_METRICS overflow
 bit clearing
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-25-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-25-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741597964.3929465.10641714454460937759.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52
Gitweb:        https://git.kernel.org/tip/d3d51ef346fbc48a34b08a2e551a1fcb0bf=
f7a52
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:53 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:46 +01:00

perf/x86/intel: Fix incorrect PERF_METRICS overflow bit clearing

The overflow status bit for PERF_METRICS is cleared incorrectly in
handle_pmi_common(). The code clears the raw bit index value instead of
the corresponding BIT_ULL(...) mask, which leaves the overflow flag in
an incorrect state.

Define GLOBAL_STATUS_PERF_METRICS_OVF as the proper bit mask and use it
when clearing the PERF_METRICS overflow bit in handle_pmi_common().

Fixes: a5f5e1238f4f ("perf/x86/intel: Don't clear perf metrics overflow bit u=
nconditionally")
Fixes: d21954c8a0ff ("perf/x86/intel: Process arch-PEBS records or record fra=
gments")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-25-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c      | 4 ++--
 arch/x86/include/asm/perf_event.h | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 9561b2e..a61af5f 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3972,7 +3972,7 @@ static int handle_pmi_common(struct pt_regs *regs, u64 =
status)
 		 */
 		if (cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS] &&
 		    is_pebs_counter_event_group(cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS]))
-			status &=3D ~GLOBAL_STATUS_PERF_METRICS_OVF_BIT;
+			status &=3D ~GLOBAL_STATUS_PERF_METRICS_OVF;
 	}
=20
 	/*
@@ -3987,7 +3987,7 @@ static int handle_pmi_common(struct pt_regs *regs, u64 =
status)
=20
 		if (cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS] &&
 		    is_pebs_counter_event_group(cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS]))
-			status &=3D ~GLOBAL_STATUS_PERF_METRICS_OVF_BIT;
+			status &=3D ~GLOBAL_STATUS_PERF_METRICS_OVF;
 	}
=20
 	/*
diff --git a/arch/x86/include/asm/perf_event.h b/arch/x86/include/asm/perf_ev=
ent.h
index 5c92d43..63e1d1b 100644
--- a/arch/x86/include/asm/perf_event.h
+++ b/arch/x86/include/asm/perf_event.h
@@ -452,6 +452,7 @@ static inline bool is_topdown_idx(int idx)
 #define GLOBAL_STATUS_ARCH_PEBS_THRESHOLD_BIT	54
 #define GLOBAL_STATUS_ARCH_PEBS_THRESHOLD	BIT_ULL(GLOBAL_STATUS_ARCH_PEBS_TH=
RESHOLD_BIT)
 #define GLOBAL_STATUS_PERF_METRICS_OVF_BIT	48
+#define GLOBAL_STATUS_PERF_METRICS_OVF		BIT_ULL(GLOBAL_STATUS_PERF_METRICS_O=
VF_BIT)
=20
 #define GLOBAL_CTRL_EN_PERF_METRICS		BIT_ULL(48)
 /*
