Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638457;
	b=Eu36kH2E8TjbRy+UBWhT40Q3km5HsAG95Ya1lju2mrSSid97mbAigJo8G3N8iNhGH6yv
	 w11M7M+LYLr8sWSLx/BFgayCDoN789ujVsRLp1jmvuptv+E0oAe7oWOHqco2jbsXKXck7
	 BU0IwnO5OwYrujjnizv+KlsElWhFUfqMnSqWKSQPhpJ73qnUj9OUZd9ox+BK0x0wmEjxW
	 a/mys5TftEL1uLa32nZE+6+OZtAbUTa/UdwtM8id1Y9gi0/p05VQTH/G52m3qiV+Ip09N
	 7ztF7yyyD50GcKn0h+NiNBOxpKYPLMdlKNlkxmh6qbkPmAxCzjejC+ivR5gPlvallcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638457;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QAOZ08L0++xeXSTQPQGRjb7L4XAYchTJiBcynAwXndg=;
	b=VNQ7ULjAMpQ+t6Omt1+U66o6RN/zVJGNrCisYPh8UFvhwF3IR9md7Gaq/DhBBK1tx77l
	 My0ExhXXpjkgI7e3OGX15QwICEID9RCEpiWO91xT/CoDzrAtojMjRNc0pu5KGRJtPHcP0
	 HC9GZ/xZ+IsX1bzR268iBgeYv6DmP7wC4FRC6no4nKuGafCbJWEdp8OQy2y8DNtLB2vU9
	 NAQoLurTvCdMRV2Yo/NguxqAZZcRqn1vMaBU8en94Vo6dRf6q1Y0YEzTu1W2mSlryp6vE
	 4jtRIH5PTUzF17uqWYpvjLY57rvRTfmYf0pWKU5IcXjPcwof8yUfNJmZNiIDslCpNcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G79K41LN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uhlKp3+V;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9127606A333;
	Mon,  7 Dec 2026 10:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9127606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=G79K41LN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uhlKp3+V
Date: Mon, 07 Dec 2026 10:14:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638455;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QAOZ08L0++xeXSTQPQGRjb7L4XAYchTJiBcynAwXndg=;
	b=G79K41LNrDo3yf9ig1/ZhFJ2ithM8l7TOnz/9T1gH7QKlv3/BPl2J7WnZj9bBFzKbpg53H
	jU/d+Zyro1jE3Zzo8shtj2AGWGk2HkTFYFp86RCYfEGeRdrh4XZsetq+zQtyPzE8HMLlXm
	VODuk7IfFOrZeajHoy0SLs8tMMckPycik7c8cBW1ACpapVm6WcodsOZyv/YtdDi24bCWh6
	IktrXojjHA/X4ozheyr052YeMoHPQnlpnUXx6vFhsJFP8UJH5FYaSjcI/XpumQPoNY0H2n
	WdDDHOKnsCe3lfVNXkahcyw6R7Tk6Kn1ud8OpBDnBxaDf5t5/cMrXjh1bX63Lw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638455;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QAOZ08L0++xeXSTQPQGRjb7L4XAYchTJiBcynAwXndg=;
	b=uhlKp3+V58hLbUARJYa3iwYN3gRvgc5fqftR6nk6TtxlSSuRipvOvN7agvycqEPwfC1XGk
	x+Q+esxdScN709CQ==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/fair: Use runnable task imbalance for
 asymmetric groups
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120014946.1355234-7-srikar@linux.ibm.com>
References: <20261120014946.1355234-7-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663845334.2286038.13820413808737808503.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     9e6c48298b59e929b7502bb666d3fe73fcfc8907
Gitweb:        https://git.kernel.org/tip/9e6c48298b59e929b7502bb666d3fe73fcf=
c8907
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:49 +05:30
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:43 +01:00

sched/fair: Use runnable task imbalance for asymmetric groups

The current load-balancing logic uses idle CPU counts to estimate
imbalance when SD_PREFER_SIBLING is not set. This works reasonably well
when groups within a sched_domain are symmetric, since the number of
idle CPUs closely tracks the distribution of runnable tasks.

However, idle CPU counts become misleading when groups contain different
numbers of cores. A larger group naturally has more idle CPUs than a
smaller group, even when its workload is proportionally heavier.

Consider a sched_domain containing two groups:

  Group A: 2 cores, 1 runnable task
  Group B: 4 cores, 4 runnable tasks

Although Group B is more heavily loaded, it may still report more idle
CPUs simply because it contains more cores. Balancing decisions based on
idle CPU counts can therefore favor the larger group and pull additional
work toward it.

The scheduler already uses runnable task distribution when
SD_PREFER_SIBLING is enabled, as this provides a more accurate view of
load distribution between groups. Apply the same approach when groups
have different numbers of cores and calculate imbalance based on
runnable tasks instead of idle CPU counts.

This improves load balancing on asymmetric topologies and avoids
overestimating the capacity available in larger groups.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261120014946.1355234-7-srikar@linux.ibm.com
---
 kernel/sched/fair.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index fa2b162..0f82317 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -13145,7 +13145,8 @@ static inline void calculate_imbalance(struct lb_env =
*env, struct sd_lb_stats *s
 			return;
 		}
=20
-		if (busiest->group_weight =3D=3D 1 || sds->prefer_sibling) {
+		if (busiest->group_weight =3D=3D 1 || sds->prefer_sibling ||
+				sds->busiest->cores !=3D sds->local->cores) {
 			/*
 			 * When prefer sibling, evenly spread running tasks on
 			 * groups.
