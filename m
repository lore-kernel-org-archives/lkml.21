Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738877;
	b=SjGG4w+ajMDo5umCQJL/Nv029JK/1wsv0QLA1Gtt/ZpzOogX1pHCtRhGqWsfyE5i2oxT
	 RJH6G/oDNKXS9VpfAxC5BOwiwhOhNtMUB/FVbRkfOBpcF6VToeBuxAtnBaNtoav2VUMBM
	 D8iG4obpxVwYtVdsxzux5yLw12Ax3VSlV6HfGnku64gXpx4PCgOjGWkledKjRqJqmTF9M
	 /TnhFTRlCz9C6xI1Dhh2HBi3iasiWm2iKaLue7B7k9I8y796rplMC1ImnG7UhOujcj/m2
	 UxnJ9GxQQM4PnvP+1En42vewfYzeXYewv/RcVDLHUOj1z1sTOj1r8PcOmGoxtAEUeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738877;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+AeZTx0FRnpY5JYSxfGNfn8w6ulOsMf4kq5Qcg5RrYs=;
	b=f3DAXGqr9ZWla+DDvHEQz5SbWf33ZkwrpS5tcj40k4Habqv61E3SvHIdijrUkYztHMFv
	 D5DwtFxhOXR/CxkGqk/PSZlNpuo+2zJ4KkAXBr3Fm6k9sdQrkhE6IHZZtIo6rKPFuoARN
	 sxr2nMRgeoVdp6BHXfxNYgF71mqBWuManMeELLb2RScy+YjQG5mI0Ibid67z7D4Jl1VVu
	 zosTn8fwEGa1hPJzl92x0zFM7m0Hkw4YQCvL58iwi0TsJeCCNEGHSErdDvgbdd3VvEvzB
	 fvyBXyx/bIGyOAvmXeszM138lSATlWsowACWRlkEnNQ6JMxd25Jb0M31NGNhBn1+4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vdmIxIec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=meoqNfBJ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532F260A5BFC;
	Tue,  8 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532F260A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vdmIxIec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=meoqNfBJ
Date: Tue, 08 Dec 2026 14:07:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738872;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+AeZTx0FRnpY5JYSxfGNfn8w6ulOsMf4kq5Qcg5RrYs=;
	b=vdmIxIeceG10ZjA28EqsGrLv5ZnSDt6fBavbG3uKtDSGtOX4uePeYDzRgtHW6t+pwZUqvo
	OnRpArc8DAlSIcFuyCz8G9Zu1QR5Xz1+G8xyt036VHOSH9PlQI5hw9hQtfjtBMLPFBNSgl
	/dIS9GG2mWu101DuCregVooLfFpPP6/+FPjF0EgB/nMuiRI8/G1rlr6bl4AoaymecqRmZm
	nVjlU4AZhYSMQ08CHYwySVNWZARXvi+FcAChMAj/6JclZs1h5yRXLN5hX7eseH5ZYnyEQH
	x1vbeKeq/yu2nM27SbCv7Ls75fZPc+gJCmJG3DmsyobF0ih4thIbrpVgtJ5Tdw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738872;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+AeZTx0FRnpY5JYSxfGNfn8w6ulOsMf4kq5Qcg5RrYs=;
	b=meoqNfBJ2mMGC53NmRXkz+CtNwBzKxcQA4l/qANuTkUSR4IqOFxr7DT0mkxLS+rcb1f8Gd
	jVMpHRT+iyU6uQDw==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/topology: Simplify cache_nice_tries initialization
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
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
Message-ID: <179673887104.2286038.5078735831225599678.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     3115c36860633602bf0b9e99e74dd5c83d0e457d
Gitweb:        https://git.kernel.org/tip/3115c36860633602bf0b9e99e74dd5c83d0=
e457d
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:50 +05:30
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:53:43 +01:00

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
Signed-off-by: Ingo Molnar <mingo@kernel.org>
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
