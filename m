Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515967;
	b=BBQtEljFTEa+e8ThKJteLtFy/cIRQJ9yI7IOJrqe0sLGy8MYreqmqdnIkbkJt/jmz+99
	 HCX4Ca43q5xhyRcpet+H8oayBsI2zkL1IbbL+perorjsv+SDmf5iHK63fwX+H8ys6g0SL
	 r18Zj82zJcStR42I8HhRjVnFvmLI2Ewgl5kKx+Y2sSsA0IjVWSFvSOxldjNKK3ivwUc2E
	 kLWZNY26IzWRDTzxrqfAHD79zHnntpFK6HD5xQtgnObaTTSYGrVGro1YkFs1OxoPuASc6
	 LK2DXV1fIb7LigekECqSpgtlLoy54kTfDf/UgEI2qARBok2eHqPesM3yzZvyISUICww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515967;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=fLs86hY2ytP2BLtgJf/KKAK7/wHB+D7FK/3wkb+yXIw=;
	b=L9j7AmvLsL3FoE+MbVM/OXoOoecgFHHPKOVrStDPu90+YjO4WAKI6wHlWmU9tlPOfWx8
	 p8pc9G8anhLFhJfOuVcBNWbVaRWYCl+veypbllJqpzI764ae+triDO9UJf2YjPArhscub
	 Up7M56X7kQBIlqcyb3+BuX/BwCrDlS5kearHeInc/Zfd76S5z+4Wn3NJ1yA1yfXfksJLK
	 +Hmhggk2MqqzthiEYc3HE9PPdofSgFGIgKcpfS1kOWStx0q0uwRG6v478iJyF9z1mtjDm
	 5f5Yhpzxs2cKSsiQDU4s4fTqocKkdA93jEkMt/93Fi7wikDTPOKf/PDGKaoP4vPvEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=VwpKq+0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qf+ZSUHZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA368606A32D;
	Thu, 17 Dec 2026 13:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA368606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=VwpKq+0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qf+ZSUHZ
Date: Thu, 17 Dec 2026 13:59:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797515963;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fLs86hY2ytP2BLtgJf/KKAK7/wHB+D7FK/3wkb+yXIw=;
	b=VwpKq+0Fd3ZBbS1HhSerkFgQDoNOqYuecKtT/j8JI/ygHxWx/tNQelt66igBlVw1dIP4gj
	i+4/SzqRwHZHfmGr3e6UHy/gQiOCYginaTxdkzkldkesD/jUeTVtDyYujV8vIn6ykJPHFB
	WQKEW/y0cTxSTQVNWJ+oT0YBPFYSMOPuQcqTVglPhPglwkHw7JTr3LNkMeDerp80eXzcJR
	bZInghfQuIBTd9b3ywsphggABftjNjO4O8D6D1vYApNOZUq+en6uOeC6AD0EHQF6RlLiNo
	mqR7vFtzOcttOL906YD+mHBJDGgA5e5a4u2a5N57cAQB4PY79CgNRzdE1d1lSg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797515963;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fLs86hY2ytP2BLtgJf/KKAK7/wHB+D7FK/3wkb+yXIw=;
	b=qf+ZSUHZzHk5jwoJnv0ruGX1peO5FOEp49C/Eef1rSUXxxkHX6Kp7ajvSMNVpqxth3SW4a
	sLMJCku8n6IfmDAg==
From: "tip-bot2 for Ingo Molnar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/cpufreq: Fix typos, grammar and a stale
 function name in the CONFIG_SCHED_HW_PRESSURE help text
Cc: Ingo Molnar <mingo@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Lukasz Luba <lukasz.luba@arm.com>, Qais Yousef <qyousef@layalina.io>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179750475436.3929465.9204261203712411680.tip-bot2@tip-bot2>
References: <179750475436.3929465.9204261203712411680.tip-bot2@tip-bot2>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179751596329.3929465.3776745317146829231.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     152de753e0289460245cbd68b4dac57f05eaccd2
Gitweb:        https://git.kernel.org/tip/152de753e0289460245cbd68b4dac57f05e=
accd2
Author:        Ingo Molnar <mingo@kernel.org>
AuthorDate:    Thu, 17 Dec 2026 11:12:07 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Thu, 17 Dec 2026 14:53:22 +01:00

sched/cpufreq: Fix typos, grammar and a stale function name in the CONFIG_SCH=
ED_HW_PRESSURE help text

Fix a few grammar issues and refresh the SCHED_HW_PRESSURE help text:

 - "capacity resulted from" -> "capacity resulting from" and
   refresh the phrasing.

 - Update the arch_scale_thermal_pressure() function name to
   arch_scale_hw_pressure(), which got renamed in:

      d4dbc991714ee ("sched/cpufreq: Rename arch_update_thermal_pressure() =
=3D> arch_update_hw_pressure()")

Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Qais Yousef <qyousef@layalina.io>
Link: https://patch.msgid.link/179750475436.3929465.9204261203712411680.tip-b=
ot2@tip-bot2
---
 init/Kconfig |  9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa..c4ef0d3 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -443,15 +443,16 @@ config SCHED_HW_PRESSURE
 	help
 	  Select this option to enable HW pressure accounting in the
 	  scheduler. HW pressure is the value conveyed to the scheduler
-	  that reflects the reduction in CPU compute capacity resulted from
-	  HW throttling. HW throttling occurs when the performance of
-	  a CPU is capped due to high operating temperatures as an example.
+	  that reflects the reduction in CPU compute capacity resulting
+	  from HW throttling. HW throttling occurs when the performance
+	  of a CPU is capped, for example due to high operating
+	  temperatures.
=20
 	  If selected, the scheduler will be able to balance tasks accordingly,
 	  i.e. put less load on throttled CPUs than on non/less throttled ones.
=20
 	  This requires the architecture to implement
-	  arch_update_hw_pressure() and arch_scale_thermal_pressure().
+	  arch_update_hw_pressure() and arch_scale_hw_pressure().
=20
 config BSD_PROCESS_ACCT
 	bool "BSD Process Accounting (DEPRECATED)"
