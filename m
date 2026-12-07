Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638455;
	b=k9OJ5v4DfktjU535/GucfAV7p3ZAHOBFah3dg68RFza9FpLI7QOn3KMvq/y3xjYmjbrH
	 mdoH1Jmk4mYDUZklrd8kDCcaECKO/WtOml+3j+34TKrkLkee76tlxyshUruTC+924PV5u
	 R7c1p8DzR0/2njfAzcUbs/sozXPBQquVxmdfuP+AlP3YG4KQl7IouQo06xFhaFvirPMVA
	 dBb511Hv3OyQYsdyeLuLrgBfXL2CZEFXc+JQB25VS45FFhFNqcYQb7O9J2vb6Xgicf4br
	 //5rOSeV70bzrzlzXcnvC/bMoauzVVTR5kXGi2HfW0T4+NmzsXNh79WThPg3nyIYeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638455;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=b+mGqAL0w/2/gxRFYPie/74dX905/DWqf37FbMNW1IM=;
	b=TtST6AsEcgPAmiFpyaKQwU7boYdty4ctHImUCdDngReQcYuM1wO8LIlf3HZ7rFKrfmnv
	 wiclGv52L31c/IOwUo63r617zjGmuRMExsKGZgvLkc09BjmEtJz7MB26IVcxwWBVFINeB
	 FT+elXiLv6zPDxuW53nLHdphREzIsfbZoSxwA6xVcy60G1ECCnr98DFxoXXdYISflBYr0
	 4qHwnyrvN5hkqXdzel6EFRjy4LXSbeMmyKLJ14nJoPYpRDi3yqY1rZdWkW1fIiQ2hy18y
	 RarC/9CplOrf7ykyKkPHQ6zcDIHcc0oFUkqLY+UHA29+/hVqcOu+4Sl5ymdtXVlH77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oHTwV1fR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JdCzV2Uo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B58606A31D;
	Mon,  7 Dec 2026 10:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oHTwV1fR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JdCzV2Uo
Date: Mon, 07 Dec 2026 10:14:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b+mGqAL0w/2/gxRFYPie/74dX905/DWqf37FbMNW1IM=;
	b=oHTwV1fRO2PfLlVGrdMPZGlqKpbotm3dd/o26l0GQfsqeK67rTA3kRoowDBaCqLYdN3aCr
	VPsY+oMRcdMwgdBrw7vfvRRUksO4xQIZ+DTT2atknZA8WiXef6BMiinSRYnLFCXjzF7FPe
	LlUpKPZ9xhR17tvWF4zaPpy/K5Qf+G9gZX3qmMoo9zGmUG0/vxEyfCBBBLr2MRKXkGcFfd
	q+nzYkyDe/uI0pN9fZ4XALdjEtXmtGfSPLZ5A9wGCTJcn++D3mtrUu3dlsN0YrBAXCse3y
	6HA7wYLfupGtl2b27bv/lkqJKXoPeFdJM7IVN3V5B+KjLM+5GB17IwrSJNRcxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b+mGqAL0w/2/gxRFYPie/74dX905/DWqf37FbMNW1IM=;
	b=JdCzV2Uo+xZeAKvRT5HJ2pQA0UlJ5Igf8g/cz5mS+lrXDPYoevev00FfncXfp0XRQfTtzb
	V088EcjWmjHL8lBQ==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/topology: Simplify cache_nice_tries initialization
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120014946.1355234-8-srikar@linux.ibm.com>
References: <20261120014946.1355234-8-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663845155.2286038.17133148824275837965.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     63eb60d84ef15ea1b6fe2dd9d8ec48c56ef08fb2
Gitweb:        https://git.kernel.org/tip/63eb60d84ef15ea1b6fe2dd9d8ec48c56ef=
08fb2
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:50 +05:30
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:43 +01:00

sched/topology: Simplify cache_nice_tries initialization

sched_domain initialization currently starts with cache_nice_tries =3D 0
and later updates it based on the domain type. Most sched domains
eventually end up with cache_nice_tries set to 1, with LLC-sharing
domains and most non-NUMA domains explicitly overriding the initial
value.

As a result, the current code initializes cache_nice_tries to a value
that is not the common case and subsequently reassigns it during domain
setup.

The only domain type that retains a value of 0 is a
SD_SHARE_CPUCAPACITY domain, while NUMA domains use a value of 2 and
most remaining domains use a value of 1.

Initialize cache_nice_tries to 1 by default and only override it for
the special cases that require a different value. This reduces the
number of assignments required during sched-domain construction and
makes the resulting configuration easier to follow.

No functional change is intended. The resulting values remain unchanged:

	SD_SHARE_CPUCAPACITY : 0
	SD_SHARE_LLC         : 1
	other non-NUMA       : 1
	SD_NUMA              : 2

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261120014946.1355234-8-srikar@linux.ibm.com
---
 kernel/sched/topology.c |  9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 528897a..6b9f829 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -1979,7 +1979,7 @@ sd_init(struct sched_domain_topology_level *tl,
 		.busy_factor		=3D 16,
 		.imbalance_pct		=3D 117,
=20
-		.cache_nice_tries	=3D 0,
+		.cache_nice_tries	=3D 1,
=20
 		.flags			=3D 1*SD_BALANCE_NEWIDLE
 					| 1*SD_BALANCE_EXEC
@@ -2018,10 +2018,7 @@ sd_init(struct sched_domain_topology_level *tl,
 	 */
 	if (sd->flags & SD_SHARE_CPUCAPACITY) {
 		sd->imbalance_pct =3D 110;
-
-	} else if (sd->flags & SD_SHARE_LLC) {
-		sd->imbalance_pct =3D 117;
-		sd->cache_nice_tries =3D 1;
+		sd->cache_nice_tries =3D 0;
=20
 #ifdef CONFIG_NUMA
 	} else if (sd->flags & SD_NUMA) {
@@ -2036,8 +2033,6 @@ sd_init(struct sched_domain_topology_level *tl,
 		}
=20
 #endif /* CONFIG_NUMA */
-	} else {
-		sd->cache_nice_tries =3D 1;
 	}
=20
 	sd->private =3D sdd;
