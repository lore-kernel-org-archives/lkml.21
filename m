Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718525;
	b=q+gbV2C8md9JoxoyxQY+xq4eucvDd++ftp2RxxvsjWEQMHv/1F05/Im5jR3OU9Eh/fnx
	 He4Rwyho/EgaG5bw3FwA03ZymO+fehWn8ufa1WVoL1x3RW9dKw7qe90rAq/RItK8/JARJ
	 BZANBMTuJJEiwL5pfJHmJqC8FGjiEBL0a6mPtmprpgvn+T+xCoag4bn+8QIH2USdQq3wX
	 H7U0HSIcwJoBGTfbqac+9cJOFpyekrpv1Oyfx56jdRzPhDIfcSxShV3UK08Aofs3XJ6dY
	 UKBDzg5Ce6TZuqOYIgOHT84I3R2F7+wmiwmkugfh+q9+bKOdh4f1mJpW1F+btQQMNLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718525;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=fFXgbMN57YFgq/nK2N9xtIbGfrvWSWU+3e1xVJERa0I=;
	b=ICEjD34uoJx0/8UY0A+U6QYDB0KfQmpEWy+XaTv5580GWyXfIfDS5gA3WdgMMIL/e+S/
	 SgLRbG5PDEDYDNGMV+DU//VNuE3f+ei2IZGdcZGFQlMZ+97h9Hx/QpSCSxk85Ndb+btgf
	 tWyhyja1sAiyM7tMISZNviBLgllPS2a4GZAdkGbhOLOlzC/rkCDcXDHbQS7dD8uxdTOH6
	 f3A6WR/H+6HguvLiJZunaaqkVkidKPU25+NE9GG7zzp3FoENnm9e3jez3IN4ykzhWmBIP
	 DoL1BauxbgNaNAJVmnP5X3y0BCgykzN5v3TshtbjIW0XnCgOdt6P2HYkqayCCJHRpSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=d20lSleQ;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB87606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=d20lSleQ
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jkBv71KyJzMlx5;
	Tue, 08 Dec 2026 09:28:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796718515;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fFXgbMN57YFgq/nK2N9xtIbGfrvWSWU+3e1xVJERa0I=;
	b=d20lSleQuFA4Rw5w9et9AR/NpmJIplBiThWQSDggQGSY6pxZwETJ32dVJT5DB13Up4O7cq
	GjYxEF+Dnfj73ULsYClE2QHwW5xyds5Q3OtqBlLT7pVBUDRoeu3bn2I7dtJwOakqc94CJM
	PphApYtb8ph4XdSPuOR8iG+c7pjeJ6udM9PR8aGL6umOYnSt0qam3onSCQiuwZZ5++n2GC
	/roOh5ncIRsSM/4Fc+Yjmuf9ubq2w8BNM1Z2KieYlvIocUjBdxLvxzOrW9Fa6E7uvCJuTV
	9PQbMDt+9ww1KVEbf3c/tKruOqSYNanlwlY/LdNgsd5rYAaRYllyCQFK/0+zoA==
From: Alexander Warth <alexander.warth@mailbox.org>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>,
	NvD Ss <nvd210@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] x86/tsc: Require a deviating refined calibration to be reproduced
Date: Tue,  8 Dec 2026 09:28:25 +0100
Message-ID: <20261208082825.2965621-1-alexander.warth@mailbox.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 7fh134uof7t3wg9ahttaackup58t1cjm
X-MBO-RS-ID: 71e7a9586955783d1d3

tsc_refine_calibration_work() measures the TSC against HPET or the ACPI PM
timer over one second and installs the result when it is within 1% of the
early calibration. One sample is final. The comment above the function
acknowledges that the window can be disturbed, but the 1% comparison is
the only defense.

That stopped being sufficient when the clocksource watchdog started to
enforce skew limits of a few hundred ppm. The refined value is installed
along with CLOCK_SOURCE_CALIBRATED, and the watchdog holds two calibrated
clocksources to SHIFT_500PPM. A refined value which is off by more than
~500ppm, but by less than 1%, is accepted and gets the TSC marked
unstable in the next watchdog period. The early calibration which it
replaced was usable: quick_pit_calibrate() only succeeds when its error
is below 2^-11.

tsc_read_refs() does not catch this. It bounds the latency of each
reference readout, but not what happens between the two readouts which
delimit the window.

The single sample within 1% has been accepted since 08ec0c58fb8a ("x86:
Improve TSC calibration using a delayed workqueue"). At that time the
watchdog tolerated 62.5ms per 0.5s interval, i.e. 12.5%, so such a
sample was merely inaccurate and was kept. 2e27e793e280 ("clocksource:
Reduce clocksource-skew threshold") brought the tolerance for a pair of
fine-grained clocksources down to a few hundred ppm, and 763aacf86f1b
("clocksource: Rewrite watchdog code completely") made the calibrated
case explicit with SHIFT_500PPM.

This is reproducible on an AMD Ryzen 3 PRO 2200GE (Raven Ridge, ASUS
PRIME A320M-K, BIOS 6254). Raw values of two consecutive refinement
windows of the same boot:

  ref=HPET ref_delta=15135866 tsc_cycles=3385560864 -> 3202.662 MHz
  ref=HPET ref_delta=14659748 tsc_cycles=3276343968 -> 3200.006 MHz

Measured against NTP over several days the TSC runs at 3199.995 MHz. In
the first window TSC and HPET disagree by 881us, in the second one by a
few microseconds. Across boots that disagreement is 881..888us and does
not scale with the window length: 833ppm in a 1.057s window, 853ppm in a
1.041s window, 838ppm in a 1.054s window, and 1757ppm in a 0.503s
watchdog interval. A nearly constant accumulated error over windows of
different length is inconsistent with a frequency error and indicates a
one-off step of ~885us. A sampler which compares TSC and HPET every 20ms
shows a single 883us window and nothing in the following 15 seconds.

The step is in the TSC. A debug kernel which timestamps TSC, HPET and the
ACPI PM timer on every falling UIP edge of the RTC, which has an
oscillator of its own, reports for the second containing the event and
the one after it:

  rtc: second 1 tsc=1000864480ns hpet=999992377ns pm=999992177ns
  rtc: second 2 tsc= 999986137ns hpet=999993843ns pm=999994133ns

HPET and the ACPI PM timer advance by 999.992ms against the RTC in the
affected second, the same as in the other 39 seconds of the run, while
the TSC advances by 1000.864ms. The reference counters keep running and
the TSC jumps forward once. RTC, HPET and PMTMR all sit in the FCH, but
only the RTC is driven by a separate crystal.

The jump requires both a warm reset and the first entry into ACPI C2. It
is present in 9 of 9 warm reboots which are allowed to reach deep idle,
absent in 2 of 2 warm reboots with one CPU kept busy or with
processor.max_cstate=1, and absent in 2 of 2 boots from power off, S5 and
G3, with the same kernel and command line minutes apart. It coincides
with the first time all CPUs are idle. That points at the TSC restore on
the first C6 exit, i.e. at firmware. With hpet=disable the ACPI PM timer
produces the same result.

So the TSC on this machine takes a single ~880us step early in boot and
then runs at 0.1ppm for days. The change below does not make that TSC
trustworthy and does not try to. It prevents one disturbed measurement
from becoming a permanent frequency error. Where the step lands decides
what happens today: in a refinement window it corrupts tsc_khz for the
rest of the boot, in a watchdog interval it marks the TSC unstable. Only
the former is addressed here.

As a result every warm reboot of this machine ends up with HPET as
clocksource, which makes clock_gettime() take 1878ns instead of 23ns.

Keep the 1% sanity limit as is. Within that limit accept a refined
sample only when it matches a previous measurement within 2^-11:

  - A sample which matches the early calibration confirms it and is
    installed right away. When the first refined sample agrees with the
    early calibration, no additional delay is introduced and the
    installed value is the same as before.

  - A sample which does not match is recorded and the measurement is
    repeated. A later sample is installed when it matches either the
    early calibration or any recorded sample. If two refined samples
    match each other, then the early calibration is the value which is
    discarded, i.e. the early calibration is not treated as
    authoritative. Each sample which leads to a repeated measurement
    is logged.

  - After three samples without a match keep the early calibration and
    do not set CLOCK_SOURCE_CALIBRATED. That is what already happens
    when the 1% check fails. Three samples because that is the minimum
    which still converges when both the early calibration and one
    refined sample are off.

In the worst case this delays the registration of the final TSC
clocksource by two seconds. clocksource_tsc_early stays in use
meanwhile.

On the affected machine the first sample after a warm reboot is
discarded and the second one is installed. The TSC stays the
clocksource.

The same happens on an AMD Ryzen 9 5900HS (Zen 3, Cezanne, ASUS ROG
Zephyrus G15 GA503QR). Without this change the first refined sample is
off by ~1600ppm and the TSC is marked unstable in 5 of 5 warm reboots.
With it the TSC stays the clocksource in 5 of 5, and the refined value,
which is logged one refinement window later than without it, matches
the early calibration. A third system, AMD Ryzen 5 2400G on an ASUS
PRIME A320M-C R2.0, shows the same signature but has not been tested
with this change.

The analysis, the instrumentation quoted above, this change and this
changelog were developed with the help of an AI assistant (Anthropic
Claude) in interactive sessions. All measurements are from the
machines named above.

Link: https://lore.kernel.org/all/6f02a36e-b399-47d7-a7eb-18e59d667a14@s.okayama-u.ac.jp/
Link: https://lore.kernel.org/all/CAKdy5es54GmBERrKEWw5Qf77fpi9KZp5aKoncW1naV45h_U6Zg@mail.gmail.com/
Signed-off-by: Alexander Warth <alexander.warth@mailbox.org>
---
Notes for reviewers, below the --- as this is a single patch.

Changes in v2
 - Log every refined sample which leads to a repeated measurement, e.g.
     tsc: Refined TSC calibration 3202.679 MHz not confirmed, repeating measurement
   In v1 such a sample left no trace, so a tester could only infer the
   retry from the later timestamp of the final calibration message.
 - Rebased onto v7.4-rc6. tsc.c is unchanged between v7.3-rc3 and
   v7.4-rc6, and the patch also applies to tip/master without offsets.
 - Changelog: added the Zen 3 result and links to both reports.
 - The Assisted-by: tag used in v1 is no longer documented as of v7.4.
   The changelog now states the use of the AI assistant instead, as
   described in Documentation/process/generated-content.rst.

v1: https://lore.kernel.org/all/20260922091740.344611-1-alexander.warth@mailbox.org/

Tested
 - v2 on v7.3.7 on the affected machine (Ryzen 3 PRO 2200GE, ASUS
   PRIME A320M-K), warm reboot:
     tsc: Detected 3200.025 MHz processor
     tsc: Refined TSC calibration 3202.679 MHz not confirmed, repeating measurement
     tsc: Refined TSC clocksource calibration: 3199.987 MHz
   The first sample was 829ppm off and was discarded, the second one
   was installed 1.02s later, and the TSC was still the clocksource
   after 2.7 days of uptime.
 - v1 on an AMD Ryzen 9 5900HS (Zen 3) by Ruka Yoshida, Ubuntu 7.0.14
   based kernel, five warm reboots each, alternating: without the patch
   the TSC was marked unstable in 5 of 5, with it the TSC stayed the
   clocksource in 5 of 5. Results and a link to the logs:
   https://lore.kernel.org/all/94734155-dc7f-4db6-a665-2f9ceff91c76@s.okayama-u.ac.jp/
   In code v2 differs from v1 only by the new log line; Ruka offered to
   test v2.
 - No new diagnostics compared to v7.4-rc6 with W=1 for x86_64
   defconfig, defconfig + x86_debug.config, allmodconfig, i386
   defconfig, and i386 defconfig without HPET_TIMER (gcc 15.3), and for
   x86_64 defconfig with clang 23.1.7. clang reports "variable 'have_art'
   set but not used" in tsc.c with and without this patch. sparse C=2
   reports nothing in tsc.c. checkpatch.pl --strict is clean.
 - The decision block was copied verbatim from the patched tsc.c into a
   userspace harness and run over nine cases: values from the logs of
   all three machines (for the Ryzen 5 2400G the second sample is the
   frequency implied by its watchdog interval, as it was not tested
   with this change), two refined samples agreeing against a wrong
   early calibration, an A-B-A sequence, the give-up path, and both
   sides of the 2^-11 boundary. All produce the expected result and
   log lines.

Not tested
 - The give-up path on hardware.
 - Virtual machines.
 - The Ryzen 5 2400G system with this change.

Open questions
 1. Three samples means up to two extra seconds before clocksource_tsc
    is registered on an affected machine, and no change at all on a
    machine whose first sample matches the early calibration. Is that
    trade acceptable, or should the retry be bounded differently?
 2. The give-up path deliberately leaves CLOCK_SOURCE_CALIBRATED unset,
    as the existing 1% path does, so the watchdog falls back to
    SHIFT_4000PPM. Setting it would be stricter on machines like mine,
    but it would change behaviour for every machine whose refinement is
    rejected, including those with no usable reference timer at all,
    and I have no data for those.
 3. Both new messages use pr_info(). The discard message appears at most
    twice per boot and only on machines where a sample is discarded,
    and it is the only visible trace of the retry. Keep, or pr_debug()?

Deliberately not addressed
 - The watchdog side. An earlier draft made the watchdog require a
   frequency skew to be confirmed by a second interval. The RTC
   measurement above rules that out: the watchdog is right when it sees
   this step, so forgiving the first interval would hide a real defect.
   Dropped.
 - Two refinement windows which are disturbed by the same amount would
   agree with each other and be installed. On my machine the step
   happens once per boot, and the logs of the other two are consistent
   with that, so this was not observed; in general it is no worse than
   accepting a single sample, as the code does today.
 - The root cause, which is firmware and not the kernel: the TSC is
   apparently not restored correctly on the first C6 exit after a warm
   reset. My board runs BIOS 6254 (01/2026), as does the Ryzen 5 2400G
   system. A vendor bug report is the actual fix. This patch is about
   not letting a single unconfirmed measurement become permanent, which
   is a generic problem.
 - If the conclusion is that hardware which steps its TSC like this
   should simply lose the TSC clocksource, then say so and I will drop
   this. I would argue the other way: a one-off 0.9ms phase step during
   boot, followed by 0.1ppm over days, is not worth trading a 23ns
   clock_gettime() for a 1878ns one for the whole uptime, and it is
   currently a matter of timing whether a given boot survives it at all.

Tool transparency (Documentation/process/generated-content.rst)
 - The symptom was found by hand on my own machine: the TSC clocksource
   was lost on every warm reboot. The analysis, the debug patches whose
   output is quoted above, this patch and this changelog were produced
   in long interactive sessions with Anthropic's Claude (v1 with Claude
   Fable 5.1, the v2 revision and its tests with Claude Opus 5.5) -
   many prompts over several days, not a single generated diff. I
   supplied the symptoms, logs and measurements, asked for hypotheses
   and counter-arguments, and had the debug patches and the test
   harness written. The tools used for checking are listed above.
 - I have read every line, built it, booted it, and I am answering
   review as its author.

 arch/x86/kernel/tsc.c | 62 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/tsc.c b/arch/x86/kernel/tsc.c
index 723347e2c..13a9c7827 100644
--- a/arch/x86/kernel/tsc.c
+++ b/arch/x86/kernel/tsc.c
@@ -341,6 +341,17 @@ __setup("tsc=", tsc_setup);
 #define MAX_RETRIES		5
 #define TSC_DEFAULT_THRESHOLD	0x20000
 
+/*
+ * Two frequency measurements are considered to describe the same clock
+ * when they agree within 2^-11 (~500ppm). That is the error bound of
+ * quick_pit_calibrate() and the skew which the clocksource watchdog
+ * tolerates between two CLOCK_SOURCE_CALIBRATED clocksources.
+ */
+#define TSC_FREQ_MATCH_SHIFT	11
+
+/* Maximum number of refined calibration samples */
+#define TSC_REFINE_MAX_SAMPLES	3
+
 /*
  * Read TSC and the reference counters. Take care of any disturbances
  */
@@ -1279,6 +1290,13 @@ int unsynchronized_tsc(void)
 	return 0;
 }
 
+static bool tsc_freq_matches(unsigned long a, unsigned long b)
+{
+	unsigned long hi = max(a, b), lo = min(a, b);
+
+	return hi - lo <= (hi >> TSC_FREQ_MATCH_SHIFT);
+}
+
 static void tsc_refine_calibration_work(struct work_struct *work);
 static DECLARE_DELAYED_WORK(tsc_irqwork, tsc_refine_calibration_work);
 /**
@@ -1292,15 +1310,19 @@ static DECLARE_DELAYED_WORK(tsc_irqwork, tsc_refine_calibration_work);
  *
  * If there are any calibration anomalies (too many SMIs, etc),
  * or the refined calibration is off by 1% of the fast early
- * calibration, we throw out the new calibration and use the
- * early calibration.
+ * calibration, or it deviates from the early calibration and
+ * cannot be reproduced, we throw out the new calibration and use
+ * the early calibration.
  */
 static void tsc_refine_calibration_work(struct work_struct *work)
 {
+	static unsigned long seen[TSC_REFINE_MAX_SAMPLES];
 	static u64 tsc_start = ULLONG_MAX, ref_start;
+	static unsigned int nr_seen;
 	static int hpet;
 	u64 tsc_stop, ref_stop, delta;
 	unsigned long freq;
+	unsigned int i;
 	int cpu;
 
 	/* Don't bother refining TSC on unstable systems */
@@ -1364,6 +1386,42 @@ static void tsc_refine_calibration_work(struct work_struct *work)
 	if (abs(tsc_khz - freq) > tsc_khz/100)
 		goto out;
 
+	/*
+	 * tsc_read_refs() bounds the latency of the individual readouts, but
+	 * not what happens between them. If either counter is disturbed in the
+	 * middle of the window, e.g. the TSC steps forward once, then all
+	 * readouts are valid and the result is nevertheless off by hundreds of
+	 * ppm.
+	 *
+	 * The refined value is installed along with CLOCK_SOURCE_CALIBRATED,
+	 * which makes the clocksource watchdog apply its 500ppm limit. A
+	 * disturbed sample beyond that limit gets the TSC marked unstable in
+	 * the next watchdog period, which is worse than not refining at all.
+	 *
+	 * Therefore accept a sample only when it matches a previous
+	 * measurement, which is either the early calibration or an earlier
+	 * sample of the refinement. If no two measurements match, keep the
+	 * early calibration and leave the clocksource uncalibrated.
+	 */
+	if (!nr_seen)
+		seen[nr_seen++] = tsc_khz;
+
+	for (i = 0; i < nr_seen; i++) {
+		if (tsc_freq_matches(seen[i], freq))
+			break;
+	}
+
+	if (i == nr_seen) {
+		if (nr_seen == ARRAY_SIZE(seen)) {
+			pr_info("Refined TSC calibration not reproducible, using early calibration\n");
+			goto out;
+		}
+		pr_info("Refined TSC calibration %lu.%03lu MHz not confirmed, repeating measurement\n",
+			freq / 1000, freq % 1000);
+		seen[nr_seen++] = freq;
+		goto restart;
+	}
+
 	tsc_khz = freq;
 	pr_info("Refined TSC clocksource calibration: %lu.%03lu MHz\n",
 		(unsigned long)tsc_khz / 1000,

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3

