Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152001;
	b=5B0GnEF0r2CWSH+IkidSqHIUmdzCk7Dm0/hUxFxWR6HaJpUnQ9j36N/w7Ex7YNUWBFDt
	 1Ti8fgsvEnJaMkG8I99k6qbFtIMUXkGMAy2mSNO31/dyNIaHH+kay3+g/0JXhfcSaX60k
	 7F91UwtTpQDDwNcMff99e6MjIzyLW7dE5rjLGob9/1lD7o3+jGOF5LMpqlaKoOY0MiBTW
	 I7zYijfY1ZNLiZPd7sWfb34/NPhwpExGLNXXhOpW3ZKeQbhvpqcMNqsoUZX/H7pyAoq/x
	 Ul11ImWg7RXmjTTCxXyTk3lJVgt+fxCduLQn9cJ/jLZ7CDwKx18wV+uOhtqIiUPmUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152001;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=HNtKGXgO2nmcTqkunqnEi8qK3BeVCLSytljgCWHAUjA=;
	b=SvXHOh4SYdwcFQ92uNQ7lEH6QDgjBtVSS6I6MFL2sRmn1uqwIRdv5hmm4OfPegAPR78j
	 0cWYkwaQ/wlf+EAiaHdwJ1amVNbJz+AyeFpU7pjFSXQGZpNx5ey8OY4hZFA2XPaLwH9OD
	 XLttn67LJxCjALxuCoQxZOnPKeSPvpSgne/ju6iin1/4bGhr8hlvQZvZgKr7cd4NN6BjE
	 j41JZsZdqa96Qy6BeEmkNlb05xPMHTi6NeogucY3HQqJnpkczsoMrb7B00DBW4mBlldmX
	 tvP8L317TDBLFQ8vOEmgCH6HIdjU9fIb85F2/8uRxdKCdlJMNBhf4nAk37wNzMPguMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+dQ6EgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBB8606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+dQ6EgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A4D1F00893;
	Tue,  1 Dec 2026 19:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152001;
	bh=HNtKGXgO2nmcTqkunqnEi8qK3BeVCLSytljgCWHAUjA=;
	h=Date:From:To:Cc:Subject:Reply-To;
	b=e+dQ6EgZ2dIJtmaywmN6s4mPPrXdl77j3IHa13/Hdn2AeL3cZuHaBxf7+toTe21X+
	 Ya/ZJZ4UWoOGlkXQPNDl/5/nXRKsaCs/zrHlbIjzOqsFLdSLnhxosNQ79zkH+XN2cp
	 JuY+nw6nyvtHDjvWNzDWsbahSBg+T+LpXazbXxj1csqyTfyU5RA6CmSBqnEROCD+9u
	 HTl7pDhtqMiowQE8mkN6KzOO3n+ydPs9JSXkCWA216tRKKAMFxFumIuxgX0e1BmlnZ
	 1a90Txb7rjqdQRKnYQbaqBFVdCw0/gXJ9qy6hkkPwdCnT/Hk6SGSIPltXiiGNx7JIM
	 0DtfL+NovBagw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id AD240CE0D08; Tue,  1 Dec 2026 11:06:40 -0800 (PST)
Date: Tue, 1 Dec 2026 11:06:40 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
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

Firmware, device-driver, and configuration issues can result in
long-running NMI handlers, for example, nmi_cpu_backtrace_handler()
running for more than two seconds, and with no console issues.  In this
case, this is not the fault of nmi_cpu_backtrace_handler(), but it is
the first symptom of the underlying problem.  These NMI handlers result
in various other problems, including CSD-lock warnings, clocksource
watchdog false positives, scheduler frequency invariance wobbliness,
systemd excessive-CPU complaints, and even the occasional RCU CPU
stall warning.  Eventually, the automation will take the system out of
service, but with quite a bit of noise obscuring the underlying issue,
and thus confusing both automation and human beings.

Therefore, provide a toolong_nmi_panic __setup() parameter that makes
nmi_check_duration() invoke nmi_panic() if the just-completed NMI handler
ran for more than the specified number of milliseconds.  This parameter
defaults to zero, which disables the nmi_panic().  As in, by default
you get the same behavior that you get today.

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
