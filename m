Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022217;
	b=C7imu7iz8HS3TGMOtp0VtS1KCbcIBV8wSLDz7TFvoz9wAkbo8Gjnm2Afhj49puXPQabg
	 uPfS8xT8TGvdNJjQj+xlgX4G6O5fsG4yFppLFCxHg9h+6fqQRRs2EIUeFfJaiw73dHLms
	 ewZf3Vf4W0LUlty/KgnRjaHYBs7YRwJ3dcXjhP0oP0k2HqWa2CesoEpbqHxn/r/9Hsk3R
	 llwgjYXsFH+iIP5uRmBUnoVO+yEZf0+gM5f7fNgUn8MQLc1XuCNPIDbjv/ogWVp8JFYAc
	 CshFO22ZVrpzCkt7Oj2v0fZdTLv/JJca0I2yJxmaH2yCZKCLOPeB1CS/wZrwE+YqDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022217;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=W6Ffz9SVEgbDPMtPXNuKiQjDJH1s7AZKWETJwX+/HfQ=;
	b=W6SZHES5Luj1YQFa1CsOOIzHp7Mh4Mn1BFDr83HnbyMp+8NrbzgXGGHlfYOzvwIeBC5x
	 hfoATAv0oHu2saMidyxqne44NGqXMp2ka+efTYwS8zURxRdmqG/3rw6ceLUh0os5KzfFZ
	 wvkzDQPkQllhRUQhL4pR6T+Ts/M6xFU9ZhVXK/OySrcChQmAmCwFwlJYLo3GTCe/NoZIW
	 Yy0PYXtrXlFCHL4YCv+nY36Ads5uKE16bl0NJaWbxxd3/s12EhiVRj4Z3TwrmLQebbYSW
	 dG5zX7sGu4IK1fVqMpLN/tAo8AruuJQjLzLvc949TtrCewpnMVxhDBS0ugWuU0hEGqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZrcn+ie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52920606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZrcn+ie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11781F01563;
	Fri, 11 Dec 2026 20:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022216;
	bh=W6Ffz9SVEgbDPMtPXNuKiQjDJH1s7AZKWETJwX+/HfQ=;
	h=Date:From:To:Cc:Subject:Reply-To;
	b=cZrcn+iet+8uytJu273fuPc24CMLxH00JHsaLGXotBG02EIxHPUFHbEZHXxeGL1Ol
	 HytpeCtoivF835dIYLYY71cUuTqAC3Lb509ik5Srz1TzQduxvhUmne9aCNNGdwuVWZ
	 ioRyM+DDmefEyXuSWE+Vi5u1vrQQ+TrkPLLFVZuYphtrBZHTbN9S4tzV6MmvNP1PAD
	 i2unmngS6r5XaDYGN7crRxYY+2lYGyEvqZFvxN+Woa57SB+/sLjM23rbktICJzqV7h
	 1RZxOBlOH9YeweF0GDugigSLRtr90aDe09Iw5tETJROe04KRiXLgtBnxC1tAvxAhE9
	 KSXN87oV5Vg3w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 966AECE04F5; Fri, 11 Dec 2026 12:50:16 -0800 (PST)
Date: Fri, 11 Dec 2026 12:50:16 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: [PATCH v4] x86/nmi: Use existing NMI handlers to detect too-long FW
 handlers
Message-ID: <0a6488fd-9bbe-4196-9505-ee018b7f4fe7@paulmck-laptop>
Reply-To: paulmck@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Firmware, device-driver, and configuration issues can result in firmware
handlers running for excessive lengths of times, as in durations in
excess of 21 seconds have been observed via the combination of NMI
handlers and RCU CPU stall warnings.  These were initially diagnosed to
be due to firmware handlers because they occurred in a range of types
of NMI handlers:  In contrast, a bug in an NMI handler would affect
only that NMI handler.  Further investigation tracked these down to a
bug in a particular release of firmware.  We therefore need tests for
such handlers.

Although real-time systems are tested for too-long firmware handlers,
these CPU-bound tests are not appropriate for datacenter environments,
especially given those datacenter environments that cannot maintain a
fixed system/kernel configuration for long periods of time due to the
need to update and upgrade hardware, firmware, and software components.
This need to frequently update is driven in part due to the fact that
datacenter systems must be connected to the Internet.

For these datacenter environments, it is necessary to detect too-long
firmware handlers while the systems are running production workloads,
which again rules out the traditional real-time CPU-bound tests.

Although these too-long handlers could execute at any time interrupting
any CPU running in any userspace or kernel context, the lowest-overhead
detection method currently available is to monitor NMI-handler durations.
This works especially well on bare-metal systems because NMI handlers
cannot be interrupted by anything other than firmware handlers.
NMI handlers that are correctly designed and written execute quickly,
so if an NMI handler takes more than (say) a few hundred milliseconds
to complete on a bare-metal system, there is a high probability that
the culprit is a too-long firmware handler.  It is of course possible
that there is a bug in a particular NMI handler, but in that case, it
will always be that particular buggy NMI handler that will be running
for too long.  In contrast, a too-long firmware handler will make itself
felt across a range of NMI handlers.

It is difficult to diagnose a firmware issue within the kernel, but
panicking the system permits correlation against firmware versions.
In addition, the resulting crash dump can in some cases provide valuable
clues, for example, where the firmware problem occurs when it is
attempting to service a particular request or exception from the kernel.

Therefore, provide a toolong_nmi_panic __setup() parameter that
makes nmi_check_duration() invoke nmi_panic() if the just-completed
NMI handler ran for more than the specified number of milliseconds,
which should normally be set to some number of hundreds or thousands.
This parameter defaults to zero, which disables the nmi_panic().  As in,
by default you get the same behavior that you get today.

[ paulmck: Apply kernel test robot feedback, add documentation. ]

Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: <x86@kernel.org>

---
 Documentation/admin-guide/kernel-parameters.txt |    6 ++++++
 arch/x86/kernel/nmi.c                           |   21 +++++++++++++++++++--
 2 files changed, 25 insertions(+), 2 deletions(-)

Changes since v3:

o	Rip and replace the commit log, including the subject line.

Changes since v2:

o	Forward-port to v7.4-rc1

Changes since v1:

o       Add documentation of new toolong_nmi_panic kernel boot parameter.

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd94..13e9b3856ce2b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7631,6 +7631,12 @@ Kernel parameters
 			Format: {ipi}
 			ipi: switch to IPI-based TLB flushing
 
+	toolong_nmi_panic= [X86]
+			Cause a panic upon return from an NMI handler
+			that took longer than the specified number
+			of milliseconds.  The default value of zero
+			suppresses these panics.
+
 	topology=	[S390,EARLY]
 			Format: {off | on}
 			Specify if the kernel should make use of the cpu
diff --git a/arch/x86/kernel/nmi.c b/arch/x86/kernel/nmi.c
index 3c9f60d6ca5a7..aae7254774680 100644
--- a/arch/x86/kernel/nmi.c
+++ b/arch/x86/kernel/nmi.c
@@ -85,6 +85,7 @@ static DEFINE_PER_CPU(struct nmi_stats, nmi_stats);
 static int ignore_nmis __read_mostly;
 
 int unknown_nmi_panic;
+static unsigned long toolong_nmi_panic;
 int panic_on_unrecovered_nmi;
 int panic_on_io_nmi;
 
@@ -101,6 +102,20 @@ static int __init setup_unknown_nmi_panic(char *str)
 }
 __setup("unknown_nmi_panic", setup_unknown_nmi_panic);
 
+static int __init setup_toolong_nmi_panic(char *str)
+{
+	int ret;
+
+	ret = kstrtoul(str, 0, &toolong_nmi_panic);
+	if (ret) {
+		pr_alert("%s: %s on '%s', disabling to zero.\n",
+			 __func__, ret == -ERANGE ? "Overflow" : "Parse error", str);
+		toolong_nmi_panic = 0;
+	}
+	return 1;
+}
+__setup("toolong_nmi_panic=", setup_toolong_nmi_panic);
+
 static u64 nmi_longest_ns = 1 * NSEC_PER_MSEC;
 
 static int __init nmi_warning_debugfs(void)
@@ -111,7 +126,7 @@ static int __init nmi_warning_debugfs(void)
 }
 fs_initcall(nmi_warning_debugfs);
 
-static void nmi_check_duration(struct nmiaction *action, u64 duration)
+static void nmi_check_duration(struct nmiaction *action, u64 duration, struct pt_regs *regs)
 {
 	int remainder_ns, decimal_msecs;
 
@@ -126,6 +141,8 @@ static void nmi_check_duration(struct nmiaction *action, u64 duration)
 
 	pr_info_ratelimited("INFO: NMI handler (%ps) took too long to run: %lld.%03d msecs\n",
 			    action->handler, duration, decimal_msecs);
+	if (toolong_nmi_panic && duration >= toolong_nmi_panic)
+		nmi_panic(regs, "Panic per toolong_nmi_panic");
 }
 
 static int nmi_handle(unsigned int type, struct pt_regs *regs)
@@ -165,7 +182,7 @@ static int nmi_handle(unsigned int type, struct pt_regs *regs)
 		delta = sched_clock() - delta;
 		trace_nmi_handler(a->handler, (int)delta, thishandled);
 
-		nmi_check_duration(a, delta);
+		nmi_check_duration(a, delta, regs);
 	}
 
 	rcu_read_unlock();
