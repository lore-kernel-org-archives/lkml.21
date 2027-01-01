Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832945;
	b=H1WDAmGl72v34nxXsPJivl4l0qKRsuZ1Vmh5RhFi250MX5sxtUrMgMd7E1SQF25N6El6
	 bIo/IuKqeKOYhLMY9DMlC1UeGwpbdfpS02+XRzZJm47/wlRbPxGQImhfmOzM1SRXeJF7x
	 ZUnnAUBFhyIfP6Y3RRCyVWdZqOzgaF1wl3A1BvCbjP73Eez1p7L208GhbTSW+gTi3oqT8
	 eMRLD4d9InPKKF+Ld9zx+yNGYdQL5NKyLnIzr0NyHkfVml6/8AlPx13l9oBSizI1pnPMA
	 Q6JRRXrMErz0M+Vn5AZEU0sE+4G6dh12p3pvx5PNunmQeNBTo7tXL0LcjprnBSwNWaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
	b=MG+DlGAmLPHOF7NmKb0rbC0MErOCK73Yq6SJTiwlyhDsqS8yvRlM7oVYYk39ovSyB79I
	 vtHVgwgogQBFdAoH3t1vuwCYidljnFZpNzVtzDoTV9w91ZL6pW8ITv4tzQR46xr8Nc71i
	 iTac0gatKusubo3Id1H1UB2xC+NchpRLCQiUNKcoKVo6IH7cWwGiqvygNujEcAH9ODjls
	 PTdYv3kIP01hDJz9UQl/RnxzL5YWSBgr3XCkiEDuRZ63zXZGthR6vxr1qjCmehVu+hrX1
	 VdQmjLupENvxilDCI5/9t7Fyqh4pqbAK/WGKr0xFAYJXIx9w+mBWDsZfNMfVTNtJxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaZqfist;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C6E606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C6E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaZqfist
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b098d8ce5so706701485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832944; x=1799437744; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
        b=KaZqfists8iqW/Ib84jLShYft4mNlmLSt+8yRp7i3LfEVRfF+JKT7nFeZsJJ4zHE0S
         VKbqnPGD1S/RhGeRQ8UISsngKDjpsJ6V3nH31XufSqB1fGDAWAOax5fXChF5M1ioHXU5
         XsB5+Oth0u74OGg+ogSVTA1nRJeseWT4feY4joEjRr5c+YfgO6CsDCUFNdsBKnZaXBgW
         Caa2WxrnKNr/n0qPl8p9rOIsVmo1KLJdaZKa/Cjjq2dM6gYribaoEtOsrL67oFlCqZT8
         5LnpedehMet0MyukGeXzzjhiVIYfeAuXgEObgwXLp0PPv5mfxnfeQWNEqYKh5sCyB75x
         IBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832944; x=1799437744;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
        b=VZB6wLl5oYVkqIE96PTMuCw6C9vkz/Bf+Cooxqr1YKNF21fFMxBSHutLCTaHGpXoSQ
         sIj3kAY6ZzX2CVf2O+RuPBi7hi8UFTLUopGw+/GiYiYe0XhPIFqDlFCnkWnTGXKXFEXI
         shykgf/JJEYuz0YDZ+afDh/wuQWnIiqo83xNHQeXh8CeBchjPxPh6TljhjYiupqpsKjD
         ZXXR/zQ23DwDinLkgbRmO65FazqMKqOCXI/4llWCvhwb91ZXZU6D7fcN1+uezA3D9JSd
         zQZLNNNF5lmc6H8i3V61PcVMOZbkLhqMnOOw9hkk5uhBNxB6MVyaCUKbQijgdd8RSlnq
         xefg==
X-Forwarded-Encrypted: i=1; AL+hErFFZqTudaIlwEFDvP6pmK+3AMGya8Ol9R8247++7p1YOPyLzc5+1CfB1W0SvTIu5vc7gGkBJGDof4BVR2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8xD9N4qjpJU9upSplTVCYTPexJ1hDo9d+FeydvH1hIe1qJKe9
	3+ZknKFT8RpgR4AldA7uHwMVaL0xzrtf6HUerl7NFLHUoT8cz65NFieTw6J5jA==
X-Gm-Gg: AZFdTZf6TPqYqM/H8+p5kBMl0A+h854aoRuXMrKgNtoRtcb1hB69sEWSRJFLdHKEyTh
	d6FsgdBYTvEpjcooC5dijE/3sDmOOT6IWkQbn3/JUcWNBt30xzXVTym3O247xwERYkbw6pwPHLM
	XX7ccOIedRwVE5EJckvDu+O0295h9RedHFE+2JoiNxhB1xh2av+keBdEvePl5+yVq6PsQU74ekA
	627zslH2vezqwGgYHByRyZCa9zsV5C9UkBnhP5IoO1OoIOj9O+NfpJFEwG6n+VuV91sx01TojC1
	EksIR7aLIL1G4ygvN+sAEsEwY5mwl+j4UKx4Cj1X1JA3IAp8hONl5l4jguZH89W6jcaQCq3Pfp8
	s8HCYuAcRcCC+0rvQHZb9F1cbsw99vlkQNvxHdwByU+/mNJEDRq6kYqmRq79BEk4CYwtVNHqUtf
	fZO2c1sgnhYL8QHDlYirp36YXlncFEFgsHsgRFJ9SvQQ61PZist1vYfukKwtm23Vk1NQf32kxlN
	cN/FkW3gtPL5dgX42f5jxSmXizAa51ZvpXi6lJfaP+A742f4LeagjVDxLVowTnBCXMgQ3jJ9NTY
	hq5ZoiK+1Rs73C4Z062Q0aaSjJ8LSJmDB+3bGlC1VbN2B2p66LV7wPueeVadK9fEXAQLuXJjX7Z
	jEPUbR8nCLrmEbCTC
X-Received: by 2002:a05:620a:454d:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-9562ec8dc2cmr5779485685a.77.1798832943801;
        Fri, 01 Jan 2027 11:49:03 -0800 (PST)
Received: from [192.168.25.201] (ool-4355b2e5.dyn.optonline.net. [67.85.178.229])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm3067229785a.15.2027.01.01.11.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:49:03 -0800 (PST)
From: Aleksandr Alekseenko <alexan.sergeev@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] MIPS: SMP: do not wait for the other CPUs in smp_send_stop()
Date: Fri, 01 Jan 2027 14:48:54 -0500
Message-ID: <179883293408.4136585.8863038640727984791@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When one CPU hangs with interrupts off, the hard lockup detector on
another one panics, and panic() calls smp_send_stop() before it writes
the crash record. smp_send_stop() uses smp_call_function(), which first
waits for the per-CPU call data of the previous cross call to be free. If
the hung CPU has not finished an earlier call from this CPU, that wait
never ends: no kmsg_dump(), no pstore record, no reboot by panic=.

It is easy to get there. The detector's timer interrupt had interrupted
smp_call_function_many() waiting for the hung CPU, as anything that
flushes a cache or a TLB on all CPUs does.

Queue the stop with smp_call_function_single_async() and call data of its
own, which does not wait. A CPU that hangs does not take the call, as
before.

Tested in QEMU, Ingenic T41, two CPUs, with a module that spins on CPU 1
with interrupts off, hardlockup_panic=1 and panic=2. Before: the panic is
announced and the machine stays there until the watchdog resets it,
nothing in pstore. After: it reboots by itself and pstore holds the whole
record, 55 KB with the register dump.

On a Wyze Cam v4 (T41NQ) with CPU 1 hung the same way, a panic on CPU 0
without the change neither reboots nor leaves a record; the watchdog
resets the camera after 48 s. With it the camera reboots by itself and
pstore holds 54 KB.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Aleksandr Alekseenko <alexan.sergeev@gmail.com>
---

Applies to mainline 4282ca8931bb; compiled there for maltasmvp_defconfig
with W=1. The tests in the changelog were run on a 7.4.0 based kernel
with the same code in this place.

It is merged in the thingino camera kernel, where gtxaspec reproduced the
hang and the fix in QEMU and on an Ingenic A1 board:
https://github.com/thingino/thingino-linux/pull/1

"[PATCH v2 2/3] MIPS: SMP: Wait for secondary CPUs to stop in
smp_send_stop()" (20261214162648.19704-3-rany_hany@riseup.net) changes the
same function. It adds a bounded wait after smp_call_function(); this patch
is about the wait inside smp_call_function(), which has no bound. The two
are independent but touch the same lines. I can rebase on that series.

Not tested: other SoCs, and both CPUs hung at once.

 arch/mips/kernel/smp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/mips/kernel/smp.c b/arch/mips/kernel/smp.c
index a8c749e..c4d8dd1 100644
--- a/arch/mips/kernel/smp.c
+++ b/arch/mips/kernel/smp.c
@@ -436,9 +436,21 @@ static void stop_this_cpu(void *dummy)
 	while (1);
 }
 
+static DEFINE_PER_CPU(call_single_data_t, stop_csd) = CSD_INIT(stop_this_cpu, NULL);
+
+/*
+ * panic() comes here with interrupts off, and the CPU to stop may be the one
+ * that hangs. smp_call_function() would wait for that CPU to finish an earlier
+ * call, for ever, and the panic would never reach kmsg_dump().
+ */
 void smp_send_stop(void)
 {
-	smp_call_function(stop_this_cpu, NULL, 0);
+	int cpu, self = get_cpu();
+
+	for_each_online_cpu(cpu)
+		if (cpu != self)
+			smp_call_function_single_async(cpu, &per_cpu(stop_csd, cpu));
+	put_cpu();
 }
 
 void __init smp_cpus_done(unsigned int max_cpus)
