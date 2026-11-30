Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051535;
	b=Ogia8PcH7mghj5zEL5SkBv8qWcayQavXVwG8xuV0ZRF4WsWyQAbG+CWQKDcl3XmZ8QYD
	 EIgji9ae3TifT38xarzO0Y49Srgoz2WGfhF0Q5Bucvoetg3+o0aSk9IlMZ40xe9Pfgy+I
	 hlG3ylJS8RaDjRFSM/ym2rwK8ax4VDiKXTJmmDiTYMPlVnmo8LNZda6fVo1BxnpJAPlo4
	 yIFiRQTdnfINd2loz5eUf66xd3q8bvlfCowtFN3BQtKG4k4UvHqNpqR+V1Ng3JjxrUGFo
	 wg6I0C/P8fNy31IRiayIcGElOt97veYVRV+tAfR2T27gzGHyhMBAK5Pc+TpCS03JJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051535;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VlGJ5btcpd2/sWl6AEXcGWyY4xzqRDN9eNsyIKIM7w4=;
	b=ZRK6aw4J+Jb1BgNDCgO65Yfhy9G6Xs+D0CK9RuKfZZmmNP6GWEmIi9VsboRbfuIIxEkn
	 gvZFnR/nh2QnOOUgzG/6DgMlnhiHaEyPbfcSDiktaO+CpXVF0ukb98cKgmOjutYQR3cvQ
	 tduwy4aCOjkCQswAJCYNxRyB8rDg3me21iTBVepZKmzoz71ZCzciTtD0HEtHxcGHZ0kPs
	 2hOaupQqGxpCGooCT7U4NHaqtHPHyuika0lSXTpI3SbiwPozlkUR9AA64yT+t/RUf4yJ9
	 XE0gDuaHLwL8gb6kcjjN+4PDHcq+DSNWzJsIsRO+2ImEbnp7wTyzwm5qY3u6xMFS2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZmbRc7kD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iWNLVAVr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81253606A32E;
	Mon, 30 Nov 2026 15:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81253606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZmbRc7kD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iWNLVAVr
Date: Mon, 30 Nov 2026 15:12:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051532;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VlGJ5btcpd2/sWl6AEXcGWyY4xzqRDN9eNsyIKIM7w4=;
	b=ZmbRc7kDqmIADrt8bu7lSeo0QPI5Ppb0km5vQ8FHfCjMm68A4OROfr7E7lFDvdCgA24qi0
	WQsLwBv+YykuJ5ZSK3yZs2ORI2e2Uzu2QSSEkiI7Cjhrng2wRzJ2/wQNrHsbbCt98fjbMH
	Q4vzzzjY65ISr+m1PJ202q4CT79R89EBprBi+p16QbBr2Om6XWbdmfrNFoAnkwvcJyfY2Y
	xgQSudh18FM271cpXbnLSqNozcrHsN2pqe06ZlP8xvfLPDtJTel3kQEgPa1/lZdRF/tgvv
	DhwE2qQj1oMen47akpLQ58iqJUihOYC8mQjli9W4G3SBwtZWli6ulBa2SDwy4Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051532;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VlGJ5btcpd2/sWl6AEXcGWyY4xzqRDN9eNsyIKIM7w4=;
	b=iWNLVAVrC6T53P8GU5NYujjLkLl5WtzJPNsve8wR2pgoYmv+2wj66OuZhSn2/Kz5CmuqDN
	fZRquuylEMSeepCQ==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] time: Avoid 64-bit by 64-bit division in time64_to_tm()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 Cassio Neri <cassio.neri@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-time-time64-to-tm-v3-1-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-1-f68748ad4118@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605153120.1190409.1581392221549877893.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     655d3e730e1bc36c5214214a883fd98dafa97aee
Gitweb:        https://git.kernel.org/tip/655d3e730e1bc36c5214214a883fd98dafa=
97aee
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 15:20:47 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

time: Avoid 64-bit by 64-bit division in time64_to_tm()

As the divisor is static and known to fit into 32 bits, a 64/32 division
is enough. The 64/64 is unnecessary and very expensive on architectures
without native 64/64 division instructions.

This brings the time64_to_tm_test_date_range() runtime from 45 seconds
down to 30 seconds in an emulated 32-bit ARM machine.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
Link: https://patch.msgid.link/20261130-time-time64-to-tm-v3-1-f68748ad4118@l=
inutronix.de
---
 kernel/time/timeconv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/time/timeconv.c b/kernel/time/timeconv.c
index aed3af9..d6ae53f 100644
--- a/kernel/time/timeconv.c
+++ b/kernel/time/timeconv.c
@@ -107,8 +107,8 @@ void time64_to_tm(time64_t totalsecs, int offset, struct =
tm *result)
 	udays	=3D ((u64) days) + 2305843009213814918ULL;
=20
 	u64tmp		=3D 4 * udays + 3;
-	century		=3D div64_u64_rem(u64tmp, 146097, &u64tmp);
-	day_of_century	=3D (u32) (u64tmp / 4);
+	century		=3D div_u64_rem(u64tmp, 146097, &u32tmp);
+	day_of_century	=3D u32tmp / 4;
=20
 	u32tmp		=3D 4 * day_of_century + 3;
 	u64tmp		=3D 2939745ULL * u32tmp;
