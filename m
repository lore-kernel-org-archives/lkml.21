Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504764;
	b=jLpo6GdThQQhq32LDZUUavk6LI8aydDm7EvEPoNAEeoVMgJ0OkB1+C6pZXAtn55MrmLf
	 VPKsm3IrQzY1z645vn92vqSsY2Z6zrLeCUGXlVNbl2VhM2b8F8nxl7eUVuLqsoZw+uRI6
	 6EuJaIoGog3vwJzSxuWkNus3WdllmvVT4XuIRpC42XQnyKD2xXYtThANQHEK2/E4VDb7k
	 /GKt9eFEVpzqDHwAVg0LfawUDzKr1KAkCJJq10a9OfL6RTOF/6SXOfVE1IJ24rbcfpZ6C
	 JBMPEMW1Ky+RU1uwfDX/wCmJT0hVf4p9eHHdTTpmMFBB5xLLOWW2LjR3kZON2jx4zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504764;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=q+uTcRLfPi+P9+EEv8GX+IdMm6KFA6NYoA5if1thonE=;
	b=1lXOSjlwN/vlgF/e8j+wkfLlbvw7j/LvhIPiLbgkG7fZi7v5vcntI4+7dUSgdXviYSaL
	 Jblu1p8WPKm+gXNAoKi7Og382V5URZzRNjmQSilsW9udGicH+3oRsORtysByawyEuUWTW
	 Srm2fPmvoQjhV3kzDyUEaW3ldJVyczFu83kad6nC/KqE5wtphYCmFusr7wqIzsYqi8gIa
	 D8VkLXE6Hb4bLjFuFU7ozc2xGo0LAv6aKh8Jjr0eMiiSs3P6JmF1Yxmd2kqlkNlcRwYZT
	 Lke8t7QtF1PZhwJBkJL1TeZitkmCAL4nA6hTen5tjh7cppOIhNQw/j8XilpiEsI3kkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=17a7Q59b;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KU1MN1jN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766D9606A329;
	Thu, 17 Dec 2026 10:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=17a7Q59b;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KU1MN1jN
Date: Thu, 17 Dec 2026 10:52:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797504754;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=q+uTcRLfPi+P9+EEv8GX+IdMm6KFA6NYoA5if1thonE=;
	b=17a7Q59bZfxPxSJA7P96eoXogD/c/g55jvi+a1KWgMnfbmYGEvlHoMKuiF+jrLP4XKYjvT
	6UZTgbd6m04saAuNtyjEtnD6LSB3b7OZA4DYUHSOF8YWArJVOj8GU1gaS9lJt81ujlL9cO
	JAlvGzNJYcz1Xeoj0WtsWcEdV61qUlQbKY1KlJZE0J61zI/kRhxFaCl2N+o3Q84POu3U/A
	1XwbenWnqhg9yz14EqqXSznOTHXQVNWnELHPTxAMdwZ+KQY1GsbY9DU1PC6Hng3gimAqxY
	NR3u0idw8GbL3yVoQAXR6oJuRt+6emmAT5VqyHDvBlV6/U8hRYKUM/nbr1igGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797504754;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=q+uTcRLfPi+P9+EEv8GX+IdMm6KFA6NYoA5if1thonE=;
	b=KU1MN1jNRKx/BrXODSRuofSNubHI4CGIr7Vm6u+2s+AFKz1Up4r0yFMUktlETE8MZeHr6k
	xLtt5zv7n8aoGFDQ==
From: "tip-bot2 for Ingo Molnar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/cpufreq: Fix typos, grammar and a stale
 function name in the CONFIG_SCHED_HW_PRESSURE help text
Cc: Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Lukasz Luba <lukasz.luba@arm.com>, Qais Yousef <qyousef@layalina.io>,
 x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179750475436.3929465.9204261203712411680.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     d07ccd50f53ca8fffc6f4800060ccab308fd831d
Gitweb:        https://git.kernel.org/tip/d07ccd50f53ca8fffc6f4800060ccab308f=
d831d
Author:        Ingo Molnar <mingo@kernel.org>
AuthorDate:    Thu, 17 Dec 2026 11:12:07 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Thu, 17 Dec 2026 11:47:07 +01:00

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
Cc: linux-kernel@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Qais Yousef <qyousef@layalina.io>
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
