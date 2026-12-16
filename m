Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415987;
	b=M2juWkt1s9UZEKELTQCM99l66CVhDAhulValGgRNAtk0Qnv0+CBRArIpOgZi/EEzom87
	 fBFhHV9vYow6dbNSM5NojGEwVt/qy0zJikUyTvzcx+XbSo0mG5O79M56C4cXv3pQvdcCx
	 qAxXJLeSEYpnegztFhh0ScUGC098/PxOl2I1OU16GrAtyisY0emrZljmk6MkxHOtfZyXa
	 TqXkcPwpu97LuaFWZmobrpj/eZft8kKNFSFZXOSiCBPrZSzHZ3DV4b9MnPaJJUcGI4uuM
	 8UUu7f/qOY2S5l//0CFKj8nwSEjjGYX+PbBbYWexiVWrrgr8MH6wVkdqAX5k7tc/F6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KkE5q/rpfx0J1T+fJHrxIpAa572hby3+kkED6Q1zlIE=;
	b=pvwwQDEkHeHMDTskRpL06cK6JB6C18Yl022S3HyPvsoFKvMp0OOZ+Ldp4C5g1jKnKYj7
	 dTIAnuJK55OQ5oCq3gh81AbGO08P9fyqWKv9XjV5lFZBT46Y7nCjDaZfufPJA1FhRVJe6
	 EYmgZ+WtzB1koJHjSkB07lZ62YeI7l1h87mbpQNaWNkgcE93EghAO2YCZY0FS3ut7b0Zp
	 0ozi//GdZucEPiTrhrtIyFKRFcT5cuQQlVF6sfAqUDPo76k21KFiJXunRrLtpc/ANc7RJ
	 4NZoDaNqilFJFO3NctPKvFiduYpzmkMLTOllMPF6UnrIoH+YjkuUgn6F8ZXG8mcJBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ralIgmhf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uGpOTwTl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9659606A331;
	Wed, 16 Dec 2026 10:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9659606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ralIgmhf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uGpOTwTl
Date: Wed, 16 Dec 2026 10:13:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KkE5q/rpfx0J1T+fJHrxIpAa572hby3+kkED6Q1zlIE=;
	b=ralIgmhfy5+Ob2J03dlkucuY8t/kt8Iruj0hokLt3kOI2q/gyHZm/qSX9VhKJ0Y/ovlqjR
	8n3Zd8Gtui/Vze7LcSPe3cqPekUuoNpICV6gy2uK/chgWh+KaI9YwC18EJ5ZXX6i+vpgik
	6YrO0DabK4su0HpY8Fo0N9y+Rzl/nUfUcKQJP056kfTohdwYxzwpXifmm4cgtoa2hOckvu
	dub6uJf0IwuwTOVnvbXKRnUpffeLR50uxyLgE3XsV/Adl/gWDC/6vGBPqI0Axw2D6Czsbz
	y1zSvJ58hVUmygNX95yyg6WKljKs/BfPGC2tfeWAZByOkrpJu4uQsuyg+4fKng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KkE5q/rpfx0J1T+fJHrxIpAa572hby3+kkED6Q1zlIE=;
	b=uGpOTwTlFFYtkcRfhBsDPolxt1jHBYK4jPrqx4Gt0YqWssDoQxyUh66awJYoAs3ozGIPBL
	Go2u5ufDyshfoADQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Always snapshot live hardware LBR
 state for BPF
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-14-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-14-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598229.3929465.8433430965549023681.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     3149b710c99f51106b750ed5d4d2c0978ade1fac
Gitweb:        https://git.kernel.org/tip/3149b710c99f51106b750ed5d4d2c0978ad=
e1fac
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:42 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:42 +01:00

perf/x86/intel: Always snapshot live hardware LBR state for BPF

__intel_pmu_snapshot_branch_stack() is intended to capture the current
live hardware LBR state for the BPF path. However, that snapshot is
currently skipped when all LBR users are PEBS events.

BPF LBR snapshotting now uses its own dedicated LBR stack, so there is
no longer a risk of clobbering the shared default LBR stack. Move the
lbr_pebs_users check into the PMI handler, which is the only caller that
relies on it, so the BPF path always snapshots the live hardware LBR
state.

Fixes: c22ac2a3d4bd ("perf: Enable branch record for software events")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-14-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c |  7 ++++++-
 arch/x86/events/intel/lbr.c  |  9 ---------
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 6c607d6..173bf37 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4072,7 +4072,12 @@ static int intel_pmu_handle_irq(struct pt_regs *regs)
=20
 	loops =3D 0;
 again:
-	intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
+	/*
+	 * No need to read the LBR stack when all LBR users are PEBS events,
+	 * since the PEBS handler updates it.
+	 */
+	if (cpuc->lbr_users !=3D cpuc->lbr_pebs_users)
+		intel_pmu_lbr_read(cpu_lbr_stack(cpuc), cpuc->lbr_counters);
=20
 	/*
 	 * Keep the LBR state frozen throughout PMI handling so that the PMI
diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index b60719a..6c7123c 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -1042,15 +1042,6 @@ void intel_pmu_lbr_read(struct perf_branch_stack *lbr_=
stack,
 		return;
 	}
=20
-	/*
-	 * Don't read when all LBRs users are using adaptive PEBS.
-	 *
-	 * This could be smarter and actually check the event,
-	 * but this simple approach seems to work for now.
-	 */
-	if (cpuc->lbr_users =3D=3D cpuc->lbr_pebs_users)
-		return;
-
 	x86_pmu.lbr_read(cpuc, lbr_stack);
=20
 	intel_pmu_lbr_filter(cpuc, lbr_stack, lbr_counters);
