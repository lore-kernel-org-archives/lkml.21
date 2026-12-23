Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067647;
	b=MWiYd6BJQVjRUh0eUUHVD4/ipSqitPU3lYtWBHKIYxbiviG8HuCegDXLZq9hXa/GpLOi
	 FGvUsZbA+WTlEd7OnZvh+JeTN5zxaCI8nHSRVZDwmhyF8lb4qFiF1hj9oYcWWfFXj9Gzd
	 xo6KTMd77XfaAaJxC2Te9YI02P7oIRR+/yPQAUoXSkBuQvu8wYsG7EtxzuqFWGNtDq9li
	 5VL1BVO9CEM9Doa2VWyZneEtbHPHF9xKp6C2aHrLLM+acS6g6JzuvPOoAq5MOgx4Ku5Ra
	 EZvp2NS9IREQj+i9/spQZHf7stjGt8GaDG8RAWNEbwcpCnuHo2T0gvXuBQIig0AzTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=K9TURPVB91u0JfvNs+jr0pb9G82fN313RH1SkVoPvtQ=;
	b=I3iYAITAAuDkeHqX4czefJ6rdNH81CTqsNL1HjVkKspYpjD0kknnxtateA1W759TW7V1
	 GWxK1kS5Gv5yEFUJaIxn9ya2fxjsA1llg7cuUIcdFbNWmsgZEJ+bLtvKlNKwW/1K80kxa
	 FVsK+FABhqZxPMuCY1sk6Nsq6TXmMTxcTWhF5A+XqX0hOwiL3xEp1OIoRhT53PK8kjL3F
	 YQuneGw92Y3PQYQf2a8Qk++EV6OAUAceR9Fzzglx1i8pqBT0O/rpPVmoBF9VAsnrbiyc+
	 hyriBxTZ/N5hQq+02w9yjUCexlBKuzddDASruGNHgKHVYbcrybGp63kxE3FTwUsv8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TldS6TwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77231606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TldS6TwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D5A1F000D9;
	Wed, 23 Dec 2026 23:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067647;
	bh=K9TURPVB91u0JfvNs+jr0pb9G82fN313RH1SkVoPvtQ=;
	h=Date:From:To:Cc:Subject:References;
	b=TldS6TwTSqYaL0YOA5qVm7NBXlnkISZTc7vDYvgNYEp9s5vBBZUIz/VPRP+z65ZA5
	 029BYGkYM9wBR4sMMUcEALtkxiLwjtJvealtnjCw1vQaFmDMrypOniHPSebuihygka
	 jf0Mt2KYts4qHmGE3EOOTF8GEXh3ecVv3z6baKQPUBvyVTosQyobm/USHkFtTD1pjO
	 t98R/RLnzNeBhfboAmZhXC1GBsANfYCwgOqYsQvaA4jZqCplyVzAd8ZAvDISvat6KW
	 MEauroSFxv42sMgAfel9iKOayzoLowwfxI4vdSZzUs3jegk08Q04eFJxqtzQyeuXDF
	 1p4o3o+MdnvYg==
Date: Thu, 24 Dec 2026 00:14:04 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] timers/core for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758818.2122741.15175534029716636639.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest timers/core branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-core-2026=
-12-23

up to:  136b61adb9b8: alarmtimer: Do not abort suspend when pm_trace has over=
written the RTC


Updates for the timekeeping and timer core code:

   - Set the initial TAI offset to 37 seconds.

     This reflects resolution 5 of the 28th CGPM which makes continuous UTC
     effective on 20 May 2027. Before that date there are no leap seconds
     pending, so today's state is frozen.

   - Use the clocksource under test in the clocksource watchdog for
     timeouts because ktime_get*() might be still using jiffies and the
     timeout poll loop runs with interrupts disabled, which prevents time
     moving forward.

   - Allow tick length changes to be applied between ticks.

     adjtimex() adjustments to the theoretical tick length are propagated
     at tick boundaries. That introduces a delay which can cause rippling
     effects and can prolong the settlement period by an order of magnitude
     or more.

     The timekeeping code can deal with immediate adjustments so there is
     only a historical reason to delay to the tick boundary. Remove that
     historical burden and allow to apply the change immediately which
     makes NTP adjustments more efficient.

   - Recalculate the skew delta immediately when the NTP phase offset
     changes.

     Similar to the tick length changes this has been delayed to the
     seconds boundary for historical reasons. Apply the changes right away
     to remove the stale state propagation.

   - Bring proportional correction of the NTP error back.

     The NTP error correction mostly deals with the +/-1 dithering which is
     necessary to keep the NTP error close to zero once it reached that
     point. But it does not help to reduce accumulated errors caused by
     frequency or phase changes.

     This proportional error correction was there before NOHZ support hit
     the kernel and was disabled because the long NOHZ sleep periods caused
     large corrections oscillating back and forth.

     Though the maximum sleep length of a NOHZ kernel is bounded by the
     maximum deferrement of clocksource updates, which allows to make it a
     proportional correction depending on the sleep length. That ensures
     that tickless kernels when idle respond faster to NTP changes.

   - Increase the accuracy of PPS timestamps

     Use the snapshot mechanism to acquire the timestamps and extrapolate
     the NTP error into the correlated snapshots to minimize the
     inaccuracy.

   - Optimize the leap state handing in adjtimex()

     Avoid going through all update computations when the leap state is
     only read or if the write results in no change.

   - Support CLOCK_TAI in timerfd

     POSIX timers support CLOCK_TAI, but timerfd does not, which makes it
     awkward for user space programs to follow it like the other clocks
     through epoll() as it has to convert TAI to REALTIME with some
     uncovered corner cases.

     Add the required propagations to make it work like the other supported
     clocks.

   - Avoid 64-bit by 64-bit divisions in time64_to_tm() and replace the RTC
     lib copy of that function.

   - Serialize the enablement of auxiliary clocks with the timekeeper core
     lock to prevent a race against a concurrent clocksource change, which
     can result in a stale clocksource pointer in the auxiliary clocks.

   - Cleanup the alarmtimer code so it becomes more readable and avoids
     pointless locking which protects absolutely nothing.

   - Add support for multiple RTC wakeup sources in alarm timers

     Historically RTC wakeups from suspend rely on a RTC which can wake up
     from any sleep state. Though the infinite wisdom of hardware designers
     created a situation where a SoC requires a particular RTC to wake up
     from a specific suspend state.

     As the core registers only the first wakeup capable RTC this results
     in missed wakeups on those SoCs.

     Cure that by allowing multiple RTCs to register each with a
     information which suspend state it covers, use the matching RTC as a
     wakeup source on suspend and reject suspend attempts when there is a
     pending alarm timer but no wakeup RTC source for the chosen suspend
     state.

     That's an opt-in mechanism and all existing RTC registrations which do
     not have particular suspend states configured are registered as wake
     from all states as before.

   - Ignore alarmtimer wakeups when PM trace is enabled

     PM trace abuses the RTC to store state information which makes the RTC
     unsuitable for programming wake ups. Any attempt to do so results in
     an error code which aborts the suspend operation.

     That's counterproductive because it prevents tracing lower level
     failures.

     Enabling PM trace is an intentional operation by the developer or
     administrator and it's clear that the RTC is rendered disfunctional by
     that. So there is no point in trying to program a wakeup in the RTC in
     this case.

     Ignore it and emit a printk() to document the omission, which allows
     the suspend process to proceed into the lower - not covered by
     printk() - levels where the RTC [ab]use of PM trace is actually
     valuable.

   - Various fixes, updates and improvements as usual.

Thanks,

	tglx

------------------>
Andrea Parri (1):
      timekeeping: Mark auxiliary clock active under tk_core.lock

Avi Weiss (6):
      clockevents: Match the CPU when unbinding devices via sysfs
      hrtimer: Retrigger local timers after clock changes
      timer_list: Stop hrtimer queue traversal after seq_file overflow
      timers/itimer: Preserve nonzero remaining time for active timers
      hrtimer: Refresh softirq deadline after clock changes in low-res mode
      alarmtimer: Trace the requested expiry when starting an alarm

Beno=C3=AEt Monin (1):
      time/sched_clock: Call enable_sched_clock_irqtime() with IRQs enabled

Breno Leitao (1):
      timers/migration: Read jiffies only when the migrator walk needs it

Chris Down (2):
      timerfd: Support CLOCK_TAI
      selftests: timers: Add a test for CLOCK_TAI timerfds

Daniel Syauqi (1):
      selftests: timers: Skip raw_skew when adjtimex fails

David Woodhouse (6):
      timekeeping: Allow tick_length changes to apply mid-tick
      ntp: Recalculate skew_delta when the phase offset changes
      timekeeping: Bound idle sleep while a phase slew is in flight
      timekeeping: Reinstate proportional correction of ntp_error
      pps: Always use ktime_get_snapshot_id() for pps_get_ts()
      timekeeping: Apply extrapolated ntp_error to clock snapshots

Hagen Paul Pfeifer (1):
      timekeeping: Skip unchanged leap state publication in adjtimex()

Haoli Zhang (1):
      posix-clock: Initialize cdev state before publishing

Igor Velkov (3):
      alarmtimer: Replace alarmtimer_get_rtcdev() with alarmtimer_has_rtcdev()
      alarmtimer: Move the wakeup state into struct rtc_wakeup
      alarmtimer: Replace the freezer delta with per type expiry times

Kerem KIRMACI (1):
      posix-clock, ptp: Fix lockdep circular locking dependency in posix_cloc=
k_register()

Mani Tofigh (1):
      clocksource: Use the clocksource under test for the skew check timeout

Mateus Seiboth (1):
      alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC

Miroslav Lichvar (1):
      timekeeping: Initialize TAI offset to 37 seconds

Samuel Wu (4):
      alarmtimer: Bound wakeup source timeout on suspend abort
      alarmtimer: Extract alarmtimer_get_next_delta() helper
      alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
      alarmtimer: Hold wakeup source on resume for imminent alarms

Sasha Levin (2):
      selftests: timers: Print time values as long long
      selftests: timers: raw_skew: Initialize mon

Shashank Mohan Jain (1):
      alarmtimer: Reset the expiry time in alarm_init()

Thomas Gleixner (2):
      alarmtimer: Cleanup coding style and fix kernel doc
      timekeeping: Avoid plain 64-bit division

Thomas Wei=C3=9Fschuh (5):
      alarmtimer: Drop the spinlock around the rtcdev variable
      alarmtimer: Return early if platform_device_register_data() fails
      alarmtimer: Return early if try_module_get() fails
      alarmtimer: Initialize the device wakeup after the RTC device was chosen
      time: Gate the compat gettimeofday() definition behind CONFIG_COMPAT

Thomas Wei=C3=9Fschuh (Schneider Electric) (10):
      time: Avoid 64-bit by 64-bit division in time64_to_tm()
      time: test: Avoid unnecessary divisions in time64_to_tm() test
      rtc: lib: Implement rtc_time64_to_tm() in terms of time64_to_tm()
      rtc: test: Remove test_rtc_lib.c
      timekeeping: Move timekeeper_is_core_tk() up in the file
      timekeeping: Use timekeeper_is_core_tk() in timekeeping_update_on_shado=
w()
      timekeeping: Remove the unnecessary tk_is_aux()
      timekeeping: Introduce and use timekeeper_is_clock_valid()
      timekeeping: Drop the clockid_is_aux_clock() check in aux_get_res()
      timekeeping: Drop the aux_tkd checks in aux_clock_set() and aux_clock_a=
dj()


 drivers/power/supply/charger-manager.c             |   3 +-
 drivers/ptp/ptp_clock.c                            |   5 +-
 drivers/ptp/ptp_vclock.c                           |   7 -
 drivers/rtc/Kconfig                                |   9 -
 drivers/rtc/Makefile                               |   2 -
 drivers/rtc/lib.c                                  | 117 +-------
 drivers/rtc/test_rtc_lib.c                         | 106 -------
 fs/timerfd.c                                       |  20 +-
 include/linux/alarmtimer.h                         |   7 +-
 include/linux/posix-clock.h                        |  30 +-
 include/linux/pps_kernel.h                         |   4 +-
 include/linux/timekeeper_internal.h                |  11 +-
 kernel/time/alarmtimer.c                           | 313 ++++++++++++-------=
--
 kernel/time/clockevents.c                          |   3 +-
 kernel/time/clocksource.c                          |  32 ++-
 kernel/time/hrtimer.c                              |   6 +-
 kernel/time/itimer.c                               |   2 +-
 kernel/time/ntp.c                                  | 144 ++++++----
 kernel/time/posix-clock.c                          |  16 +-
 kernel/time/sched_clock.c                          |   5 +-
 kernel/time/tick-internal.h                        |  18 ++
 kernel/time/time.c                                 |   2 +-
 kernel/time/time_test.c                            |   6 +-
 kernel/time/timeconv.c                             |   4 +-
 kernel/time/timekeeping.c                          | 281 +++++++++++++++---
 kernel/time/timer_list.c                           |   2 +
 kernel/time/timer_migration.c                      |  11 +-
 tools/testing/selftests/timers/.gitignore          |   1 +
 tools/testing/selftests/timers/Makefile            |   2 +-
 .../testing/selftests/timers/alarmtimer-suspend.c  |   9 +-
 .../testing/selftests/timers/inconsistency-check.c |   5 +-
 tools/testing/selftests/timers/leap-a-day.c        |  28 +-
 tools/testing/selftests/timers/raw_skew.c          |  14 +-
 tools/testing/selftests/timers/rtcpie.c            |   4 +-
 tools/testing/selftests/timers/threadtest.c        |   6 +-
 tools/testing/selftests/timers/timerfd-tai.c       | 183 ++++++++++++
 tools/testing/selftests/timers/valid-adjtimex.c    |  14 +-
 37 files changed, 896 insertions(+), 536 deletions(-)
 delete mode 100644 drivers/rtc/test_rtc_lib.c
 create mode 100644 tools/testing/selftests/timers/timerfd-tai.c

diff --git a/drivers/power/supply/charger-manager.c b/drivers/power/supply/ch=
arger-manager.c
index b688623a20d0..a8b3d92f9a29 100644
--- a/drivers/power/supply/charger-manager.c
+++ b/drivers/power/supply/charger-manager.c
@@ -1450,8 +1450,9 @@ static int charger_manager_probe(struct platform_device=
 *pdev)
 	psy_cfg.drv_data =3D cm;
=20
 	/* Initialize alarm timer */
-	if (alarmtimer_get_rtcdev()) {
+	if (alarmtimer_has_rtcdev()) {
 		cm_timer =3D devm_kzalloc_obj(cm->dev, *cm_timer);
+
 		if (!cm_timer)
 			return -ENOMEM;
 		alarm_init(cm_timer, ALARM_BOOTTIME, cm_timer_func);
diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 47ffc773065a..8fdc12458725 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -449,7 +449,10 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_in=
fo *info,
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
=20
 	/* Create a posix clock and link it to the device. */
-	err =3D posix_clock_register(&ptp->clock, &ptp->dev);
+	err =3D posix_clock_register_subclass(&ptp->clock, &ptp->dev,
+					    ptp->is_virtual_clock ?
+					    PTP_LOCK_VIRTUAL :
+					    PTP_LOCK_PHYSICAL);
 	if (err) {
 		if (ptp->pps_source)
 			pps_unregister_source(ptp->pps_source);
diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index e9cf4da3ed8a..3b6bd2dcd2e7 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -192,11 +192,6 @@ static long ptp_vclock_refresh(struct ptp_clock_info *pt=
p)
 	return PTP_VCLOCK_REFRESH_INTERVAL;
 }
=20
-static void ptp_vclock_set_subclass(struct ptp_clock *ptp)
-{
-	lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
-}
-
 static const struct ptp_clock_info ptp_vclock_info =3D {
 	.owner		=3D THIS_MODULE,
 	.name		=3D "ptp virtual clock",
@@ -259,8 +254,6 @@ struct ptp_vclock *ptp_vclock_register(struct ptp_clock *=
pclock)
 		goto free_vclock;
 	}
=20
-	ptp_vclock_set_subclass(vclock->clock);
-
 	/* The initial sample predates registration; refresh without more delay. */
 	ptp_schedule_worker(vclock->clock, 0);
=20
diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..3fd586aef1ec 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -96,15 +96,6 @@ config RTC_DEBUG
 	  Say yes here to enable debugging support in the RTC framework
 	  and individual RTC drivers.
=20
-config RTC_LIB_KUNIT_TEST
-	tristate "KUnit test for RTC lib functions" if !KUNIT_ALL_TESTS
-	depends on KUNIT
-	default KUNIT_ALL_TESTS
-	help
-	  Enable this option to test RTC library functions.
-
-	  If unsure, say N.
-
 config RTC_NVMEM
 	bool "RTC non volatile storage support"
 	select NVMEM
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0fc2416..51e2ca2d2a57 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -15,8 +15,6 @@ rtc-core-$(CONFIG_RTC_INTF_DEV)		+=3D dev.o
 rtc-core-$(CONFIG_RTC_INTF_PROC)	+=3D proc.o
 rtc-core-$(CONFIG_RTC_INTF_SYSFS)	+=3D sysfs.o
=20
-obj-$(CONFIG_RTC_LIB_KUNIT_TEST)	+=3D test_rtc_lib.o
-
 # Keep the list ordered.
=20
 obj-$(CONFIG_RTC_DRV_88PM80X)	+=3D rtc-88pm80x.o
diff --git a/drivers/rtc/lib.c b/drivers/rtc/lib.c
index f7051592a6e3..ce7dec160bd9 100644
--- a/drivers/rtc/lib.c
+++ b/drivers/rtc/lib.c
@@ -46,110 +46,23 @@ EXPORT_SYMBOL(rtc_year_days);
  * rtc_time64_to_tm - converts time64_t to rtc_time.
  *
  * @time:	The number of seconds since 01-01-1970 00:00:00.
- *		Works for values since at least 1900
- * @tm:		Pointer to the struct rtc_time.
+ * @rtc_tm:	Pointer to the struct rtc_time.
  */
-void rtc_time64_to_tm(time64_t time, struct rtc_time *tm)
+void rtc_time64_to_tm(time64_t time, struct rtc_time *rtc_tm)
 {
-	int secs;
-
-	u64 u64tmp;
-	u32 u32tmp, udays, century, day_of_century, year_of_century, year,
-		day_of_year, month, day;
-	bool is_Jan_or_Feb, is_leap_year;
-
-	/*
-	 * The time represented by `time` is given in seconds since 1970-01-01
-	 * (UTC). As the division done below might misbehave for negative
-	 * values, we convert it to seconds since 0000-03-01 and then assume it
-	 * will be non-negative.
-	 * Below we do 4 * udays + 3 which should fit into a 32 bit unsigned
-	 * variable. So the latest date this algorithm works for is 1073741823
-	 * days after 0000-03-01 which is in the year 2939805.
-	 */
-	time +=3D (u64)719468 * 86400;
-
-	udays =3D div_s64_rem(time, 86400, &secs);
-
-	/*
-	 * day of the week, 0000-03-01 was a Wednesday (in the proleptic
-	 * Gregorian calendar)
-	 */
-	tm->tm_wday =3D (udays + 3) % 7;
-
-	/*
-	 * The following algorithm is, basically, Figure 12 of Neri
-	 * and Schneider [1]. In a few words: it works on the computational
-	 * (fictitious) calendar where the year starts in March, month =3D 2
-	 * (*), and finishes in February, month =3D 13. This calendar is
-	 * mathematically convenient because the day of the year does not
-	 * depend on whether the year is leap or not. For instance:
-	 *
-	 * March 1st		0-th day of the year;
-	 * ...
-	 * April 1st		31-st day of the year;
-	 * ...
-	 * January 1st		306-th day of the year; (Important!)
-	 * ...
-	 * February 28th	364-th day of the year;
-	 * February 29th	365-th day of the year (if it exists).
-	 *
-	 * After having worked out the date in the computational calendar
-	 * (using just arithmetics) it's easy to convert it to the
-	 * corresponding date in the Gregorian calendar.
-	 *
-	 * [1] Neri C, Schneider L. Euclidean affine functions and their
-	 *     application to calendar algorithms. Softw Pract Exper.
-	 *     2023;53(4):937-970. doi: 10.1002/spe.3172
-	 *     https://doi.org/10.1002/spe.3172
-	 *
-	 * (*) The numbering of months follows rtc_time more closely and
-	 * thus, is slightly different from [1].
-	 */
-
-	u32tmp		=3D 4 * udays + 3;
-	century		=3D u32tmp / 146097;
-	day_of_century	=3D u32tmp % 146097 / 4;
-
-	u32tmp		=3D 4 * day_of_century + 3;
-	u64tmp		=3D 2939745ULL * u32tmp;
-	year_of_century	=3D upper_32_bits(u64tmp);
-	day_of_year	=3D lower_32_bits(u64tmp) / 2939745 / 4;
-
-	year		=3D 100 * century + year_of_century;
-	is_leap_year	=3D year_of_century !=3D 0 ?
-		year_of_century % 4 =3D=3D 0 : century % 4 =3D=3D 0;
-
-	u32tmp		=3D 2141 * day_of_year + 132377;
-	month		=3D u32tmp >> 16;
-	day		=3D ((u16) u32tmp) / 2141;
-
-	/*
-	 * Recall that January 01 is the 306-th day of the year in the
-	 * computational (not Gregorian) calendar.
-	 */
-	is_Jan_or_Feb	=3D day_of_year >=3D 306;
-
-	/* Converts to the Gregorian calendar. */
-	year		=3D year + is_Jan_or_Feb;
-	month		=3D is_Jan_or_Feb ? month - 12 : month;
-	day		=3D day + 1;
-
-	day_of_year	=3D is_Jan_or_Feb ?
-		day_of_year - 306 : day_of_year + 31 + 28 + is_leap_year;
-
-	/* Converts to rtc_time's format. */
-	tm->tm_year	=3D (int) (year - 1900);
-	tm->tm_mon	=3D (int) month;
-	tm->tm_mday	=3D (int) day;
-	tm->tm_yday	=3D (int) day_of_year + 1;
-
-	tm->tm_hour =3D secs / 3600;
-	secs -=3D tm->tm_hour * 3600;
-	tm->tm_min =3D secs / 60;
-	tm->tm_sec =3D secs - tm->tm_min * 60;
-
-	tm->tm_isdst =3D 0;
+	struct tm tm;
+
+	time64_to_tm(time, 0, &tm);
+
+	rtc_tm->tm_wday		=3D tm.tm_wday;
+	rtc_tm->tm_year		=3D tm.tm_year;
+	rtc_tm->tm_mon		=3D tm.tm_mon;
+	rtc_tm->tm_mday		=3D tm.tm_mday;
+	rtc_tm->tm_yday		=3D tm.tm_yday + 1;
+	rtc_tm->tm_hour		=3D tm.tm_hour;
+	rtc_tm->tm_min		=3D tm.tm_min;
+	rtc_tm->tm_sec		=3D tm.tm_sec;
+	rtc_tm->tm_isdst	=3D 0;
 }
 EXPORT_SYMBOL(rtc_time64_to_tm);
=20
diff --git a/drivers/rtc/test_rtc_lib.c b/drivers/rtc/test_rtc_lib.c
deleted file mode 100644
index 0eebad1fe2a0..000000000000
--- a/drivers/rtc/test_rtc_lib.c
+++ /dev/null
@@ -1,106 +0,0 @@
-// SPDX-License-Identifier: LGPL-2.1+
-
-#include <kunit/test.h>
-#include <linux/rtc.h>
-
-/*
- * Advance a date by one day.
- */
-static void advance_date(int *year, int *month, int *mday, int *yday, int *w=
day)
-{
-	*wday =3D (*wday + 1) % 7;
-
-	if (*mday !=3D rtc_month_days(*month - 1, *year)) {
-		++*mday;
-		++*yday;
-		return;
-	}
-
-	*mday =3D 1;
-	if (*month !=3D 12) {
-		++*month;
-		++*yday;
-		return;
-	}
-
-	*month =3D 1;
-	*yday  =3D 1;
-	++*year;
-}
-
-/*
- * Check every day in specified number of years interval starting on 1970-01=
-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range(struct kunit *test, int years)
-{
-	/*
-	 * years	=3D (years / 400) * 400 years
-	 *		=3D (years / 400) * 146097 days
-	 *		=3D (years / 400) * 146097 * 86400 seconds
-	 */
-	time64_t total_secs =3D ((time64_t)years) / 400 * 146097 * 86400;
-
-	int year	=3D 1900;
-	int month	=3D 1;
-	int mday	=3D 1;
-	int yday	=3D 1;
-	int wday	=3D 1; /* Jan 1st 1900 was a Monday */
-
-	struct rtc_time result;
-	time64_t secs;
-	const time64_t sec_offset =3D RTC_TIMESTAMP_BEGIN_1900 + ((1 * 60) + 2) * 6=
0 + 3;
-
-	for (secs =3D 0; secs <=3D total_secs; secs +=3D 86400) {
-
-		rtc_time64_to_tm(secs + sec_offset, &result);
-
-		#define FAIL_MSG "%d/%02d/%02d (%2d, %d) : %lld", \
-			year, month, mday, yday, wday, secs + sec_offset
-
-		KUNIT_ASSERT_EQ_MSG(test, year - 1900, result.tm_year, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, month - 1, result.tm_mon, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, mday, result.tm_mday, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, yday, result.tm_yday, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 1, result.tm_hour, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 2, result.tm_min, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 3, result.tm_sec, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, wday, result.tm_wday, FAIL_MSG);
-
-		advance_date(&year, &month, &mday, &yday, &wday);
-	}
-}
-
-/*
- * Checks every day in a 160000 years interval starting on 1900-01-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range_160000(struct kunit *test)
-{
-	rtc_time64_to_tm_test_date_range(test, 160000);
-}
-
-/*
- * Checks every day in a 1000 years interval starting on 1900-01-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range_1000(struct kunit *test)
-{
-	rtc_time64_to_tm_test_date_range(test, 1000);
-}
-
-static struct kunit_case rtc_lib_test_cases[] =3D {
-	KUNIT_CASE(rtc_time64_to_tm_test_date_range_1000),
-	KUNIT_CASE_SLOW(rtc_time64_to_tm_test_date_range_160000),
-	{}
-};
-
-static struct kunit_suite rtc_lib_test_suite =3D {
-	.name =3D "rtc_lib_test_cases",
-	.test_cases =3D rtc_lib_test_cases,
-};
-
-kunit_test_suite(rtc_lib_test_suite);
-
-MODULE_DESCRIPTION("KUnit test for RTC lib functions");
-MODULE_LICENSE("GPL");
diff --git a/fs/timerfd.c b/fs/timerfd.c
index fb5b3d078c98..846822225b9a 100644
--- a/fs/timerfd.c
+++ b/fs/timerfd.c
@@ -55,6 +55,13 @@ static inline bool isalarm(struct timerfd_ctx *ctx)
 		ctx->clockid =3D=3D CLOCK_BOOTTIME_ALARM;
 }
=20
+static ktime_t timerfd_get_mono_offs(struct timerfd_ctx *ctx)
+{
+	if (ctx->clockid =3D=3D CLOCK_TAI)
+		return ktime_mono_to_any(0, TK_OFFS_TAI);
+	return ktime_mono_to_real(0);
+}
+
 static void __timerfd_triggered(struct timerfd_ctx *ctx)
 {
 	lockdep_assert_held(&ctx->wqh.lock);
@@ -98,14 +105,17 @@ static void timerfd_alarmproc(struct alarm *alarm, ktime=
_t now)
  */
 void timerfd_clock_was_set(void)
 {
-	ktime_t moffs =3D ktime_mono_to_real(0);
+	ktime_t moffs_tai =3D ktime_mono_to_any(0, TK_OFFS_TAI);
+	ktime_t moffs_real =3D ktime_mono_to_real(0);
 	struct timerfd_ctx *ctx;
 	unsigned long flags;
+	ktime_t moffs;
=20
 	rcu_read_lock();
 	list_for_each_entry_rcu(ctx, &cancel_list, clist) {
 		if (!ctx->might_cancel)
 			continue;
+		moffs =3D ctx->clockid =3D=3D CLOCK_TAI ? moffs_tai : moffs_real;
 		spin_lock_irqsave(&ctx->wqh.lock, flags);
 		if (ctx->moffs !=3D moffs) {
 			ctx->moffs =3D KTIME_MAX;
@@ -154,7 +164,7 @@ static bool timerfd_canceled(struct timerfd_ctx *ctx)
 {
 	if (!ctx->might_cancel || ctx->moffs !=3D KTIME_MAX)
 		return false;
-	ctx->moffs =3D ktime_mono_to_real(0);
+	ctx->moffs =3D timerfd_get_mono_offs(ctx);
 	return true;
 }
=20
@@ -162,7 +172,8 @@ static void timerfd_setup_cancel(struct timerfd_ctx *ctx,=
 int flags)
 {
 	spin_lock(&ctx->cancel_lock);
 	if ((ctx->clockid =3D=3D CLOCK_REALTIME ||
-	     ctx->clockid =3D=3D CLOCK_REALTIME_ALARM) &&
+	     ctx->clockid =3D=3D CLOCK_REALTIME_ALARM ||
+	     ctx->clockid =3D=3D CLOCK_TAI) &&
 	    (flags & TFD_TIMER_ABSTIME) && (flags & TFD_TIMER_CANCEL_ON_SET)) {
 		if (!ctx->might_cancel) {
 			ctx->might_cancel =3D true;
@@ -434,6 +445,7 @@ SYSCALL_DEFINE2(timerfd_create, int, clockid, int, flags)
 	    (clockid !=3D CLOCK_MONOTONIC &&
 	     clockid !=3D CLOCK_REALTIME &&
 	     clockid !=3D CLOCK_REALTIME_ALARM &&
+	     clockid !=3D CLOCK_TAI &&
 	     clockid !=3D CLOCK_BOOTTIME &&
 	     clockid !=3D CLOCK_BOOTTIME_ALARM))
 		return -EINVAL;
@@ -459,7 +471,7 @@ SYSCALL_DEFINE2(timerfd_create, int, clockid, int, flags)
 	else
 		hrtimer_setup(&ctx->t.tmr, timerfd_tmrproc, clockid, HRTIMER_MODE_ABS);
=20
-	ctx->moffs =3D ktime_mono_to_real(0);
+	ctx->moffs =3D timerfd_get_mono_offs(ctx);
=20
 	ret =3D FD_ADD(flags & TFD_SHARED_FCNTL_FLAGS,
 		     anon_inode_getfile_fmode("[timerfd]", &timerfd_fops, ctx,
diff --git a/include/linux/alarmtimer.h b/include/linux/alarmtimer.h
index 2014288ca2f4..3dd6d8762a73 100644
--- a/include/linux/alarmtimer.h
+++ b/include/linux/alarmtimer.h
@@ -6,8 +6,6 @@
 #include <linux/hrtimer.h>
 #include <linux/timerqueue.h>
=20
-struct rtc_device;
-
 enum alarmtimer_type {
 	ALARM_REALTIME,
 	ALARM_BOOTTIME,
@@ -58,10 +56,9 @@ u64 alarm_forward_now(struct alarm *alarm, ktime_t interva=
l);
 ktime_t alarm_expires_remaining(const struct alarm *alarm);
=20
 #ifdef CONFIG_RTC_CLASS
-/* Provide way to access the rtc device being used by alarmtimers */
-struct rtc_device *alarmtimer_get_rtcdev(void);
+bool alarmtimer_has_rtcdev(void);
 #else
-static inline struct rtc_device *alarmtimer_get_rtcdev(void) { return NULL; }
+static inline bool alarmtimer_has_rtcdev(void) { return false; }
 #endif
=20
 #endif
diff --git a/include/linux/posix-clock.h b/include/linux/posix-clock.h
index a500d3160fe8..2c9cec453f21 100644
--- a/include/linux/posix-clock.h
+++ b/include/linux/posix-clock.h
@@ -114,19 +114,37 @@ struct posix_clock_context {
 };
=20
 /**
- * posix_clock_register() - register a new clock
- * @clk:   Pointer to the clock. Caller must provide 'ops' field
- * @dev:   Pointer to the initialized device. Caller must provide
- *         'release' field
+ * posix_clock_register_subclass() - register a new clock with a lockdep sub=
class
+ * @clk:      Pointer to the clock. Caller must provide 'ops' field
+ * @dev:      Pointer to the initialized device. Caller must provide
+ *            'release' field
+ * @subclass: Lockdep subclass for @clk->rwsem (0 for default)
  *
  * A clock driver calls this function to register itself with the
  * clock device subsystem. If 'clk' points to dynamically allocated
  * memory, then the caller must provide a 'release' function to free
  * that memory.
  *
- * Returns zero on success, non-zero otherwise.
+ * Return: 0 on success, negative error code otherwise.
+ */
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *de=
v,
+				  unsigned int subclass);
+
+/**
+ * posix_clock_register() - register a new clock
+ * @clk:   Pointer to the clock. Caller must provide 'ops' field
+ * @dev:   Pointer to the initialized device. Caller must provide
+ *         'release' field
+ *
+ * Wrapper around posix_clock_register_subclass() using the default lockdep
+ * subclass.
+ *
+ * Return: 0 on success, negative error code otherwise.
  */
-int posix_clock_register(struct posix_clock *clk, struct device *dev);
+static inline int posix_clock_register(struct posix_clock *clk, struct devic=
e *dev)
+{
+	return posix_clock_register_subclass(clk, dev, 0);
+}
=20
 /**
  * posix_clock_unregister() - unregister a clock
diff --git a/include/linux/pps_kernel.h b/include/linux/pps_kernel.h
index 00b840970d56..35d6ac06a0c0 100644
--- a/include/linux/pps_kernel.h
+++ b/include/linux/pps_kernel.h
@@ -100,14 +100,12 @@ static inline void timespec_to_pps_ktime(struct pps_kti=
me *kt,
=20
 static inline void pps_get_ts(struct pps_event_time *ts)
 {
-#ifdef CONFIG_NTP_PPS
 	struct system_time_snapshot snap;
=20
 	ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
 	ts->ts_real =3D ktime_to_timespec64(snap.systime);
+#ifdef CONFIG_NTP_PPS
 	ts->ts_raw =3D ktime_to_timespec64(snap.monoraw);
-#else
-	ktime_get_real_ts64(&ts->ts_real);
 #endif
 }
=20
diff --git a/include/linux/timekeeper_internal.h b/include/linux/timekeeper_i=
nternal.h
index fe077d97b5f8..164672ccbd45 100644
--- a/include/linux/timekeeper_internal.h
+++ b/include/linux/timekeeper_internal.h
@@ -97,6 +97,13 @@ struct tk_read_base {
  * @ntp_error_shift:		Shift conversion between clock shifted nano seconds and
  *				ntp shifted nano seconds.
  * @ntp_err_mult:		Multiplication factor for scaled math conversion
+ * @err_drain:			Extra mult bias repaying ntp_error beyond the
+ *				dither's reach; sized at second boundaries
+ * @ntp_err_frac:		Fractional part of the per-cycle NTP-ideal mult that the
+ *				integer @mult truncates, as a fraction of 2^32 in
+ *				clock-shifted nanoseconds per cycle. Describes the
+ *				working point of the +0/+1 mult dither (or of the
+ *				@err_drain bias while a drain is in progress).
  * @cs_tick_adj:		Per-second adjustment handed to NTP via ntp_clear()
  *				accounting for the difference between the nominal
  *				NTP interval and the real time taken by the
@@ -186,7 +193,9 @@ struct timekeeper {
 	u64			ntp_tick;
 	s64			ntp_error;
 	u32			ntp_error_shift;
-	u32			ntp_err_mult;
+	s32			ntp_err_mult;
+	s32			err_drain;
+	u64			ntp_err_frac;
 	s64			cs_tick_adj;
 	u32			skip_second_overflow;
 	s64			skew_delta;
diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index ea5be5870e51..94946d4222e7 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -21,9 +21,11 @@
 #include <linux/alarmtimer.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm-trace.h>
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
+#include <linux/suspend.h>
 #include <linux/compat.h>
 #include <linux/module.h>
 #include <linux/time_namespace.h>
@@ -40,6 +42,8 @@
  * @get_ktime:		Function to read the time correlating to the base
  * @get_timespec:	Function to read the namespace time correlating to the base
  * @base_clockid:	clockid for the base
+ * @freezer_expires:	Earliest expiry per alarm type of the clock_nanosleep()
+ *			calls which the freezer interrupted, KTIME_MAX if none
  */
 static struct alarm_base {
 	spinlock_t		lock;
@@ -47,45 +51,41 @@ static struct alarm_base {
 	ktime_t			(*get_ktime)(void);
 	void			(*get_timespec)(struct timespec64 *tp);
 	clockid_t		base_clockid;
+	ktime_t			freezer_expires;
 } alarm_bases[ALARM_NUMTYPE];
=20
-#if defined(CONFIG_POSIX_TIMERS) || defined(CONFIG_RTC_CLASS)
-/* freezer information to handle clock_nanosleep triggered wakeups */
-static enum alarmtimer_type freezer_alarmtype;
-static ktime_t freezer_expires;
-static ktime_t freezer_delta;
-static DEFINE_SPINLOCK(freezer_delta_lock);
-#endif
-
 #ifdef CONFIG_RTC_CLASS
-/* rtc timer and device for setting alarm wakeups at suspend */
-static struct rtc_timer		rtctimer;
-static struct rtc_device	*rtcdev;
-static DEFINE_SPINLOCK(rtcdev_lock);
+/**
+ * struct rtc_wakeup - State for waking the system from suspend on alarms
+ * @rtc:	RTC programmed on suspend, NULL if none
+ * @timer:	RTC timer started on suspend
+ * @alarm_dev:	Pointer to the alarmtimer (platform) device
+ */
+struct rtc_wakeup {
+	struct rtc_device	*rtc;
+	struct rtc_timer	timer;
+	struct device		*alarm_dev;
+};
+
+static struct rtc_wakeup wakeup_ctl;
=20
 /**
- * alarmtimer_get_rtcdev - Return selected rtcdevice
+ * alarmtimer_has_rtcdev - Check whether an RTC can wake the system for alar=
ms
  *
- * This function returns the rtc device to use for wakealarms.
+ * Return: True when alarmtimer has an RTC to program on suspend
  */
-struct rtc_device *alarmtimer_get_rtcdev(void)
+bool alarmtimer_has_rtcdev(void)
 {
-	struct rtc_device *ret;
-
-	guard(spinlock_irqsave)(&rtcdev_lock);
-	ret =3D rtcdev;
-
-	return ret;
+	return !!READ_ONCE(wakeup_ctl.rtc);
 }
-EXPORT_SYMBOL_GPL(alarmtimer_get_rtcdev);
+EXPORT_SYMBOL_GPL(alarmtimer_has_rtcdev);
=20
 static int alarmtimer_rtc_add_device(struct device *dev)
 {
 	struct rtc_device *rtc =3D to_rtc_device(dev);
 	struct platform_device *pdev;
-	int ret =3D 0;
=20
-	if (rtcdev)
+	if (wakeup_ctl.rtc)
 		return -EBUSY;
=20
 	if (!test_bit(RTC_FEATURE_ALARM, rtc->features))
@@ -95,27 +95,27 @@ static int alarmtimer_rtc_add_device(struct device *dev)
=20
 	pdev =3D platform_device_register_data(dev, "alarmtimer",
 					     PLATFORM_DEVID_AUTO, NULL, 0);
-	if (!IS_ERR(pdev))
-		device_init_wakeup(&pdev->dev, true);
-
-	scoped_guard(spinlock_irqsave, &rtcdev_lock) {
-		if (!IS_ERR(pdev) && !rtcdev && try_module_get(rtc->owner)) {
-			rtcdev =3D rtc;
-			/* hold a reference so it doesn't go away */
-			get_device(dev);
-			pdev =3D NULL;
-		} else {
-			ret =3D -1;
-		}
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	if (!try_module_get(rtc->owner)) {
+		platform_device_unregister(pdev);
+		return -1;
 	}
=20
-	platform_device_unregister(pdev);
-	return ret;
+	device_init_wakeup(&pdev->dev, true);
+	WRITE_ONCE(wakeup_ctl.rtc, rtc);
+	/* Hold a reference so it doesn't go away */
+	get_device(dev);
+	/* Store it for the PM notifier check */
+	WRITE_ONCE(wakeup_ctl.alarm_dev, &pdev->dev);
+
+	return 0;
 }
=20
 static inline void alarmtimer_rtc_timer_init(void)
 {
-	rtc_timer_init(&rtctimer, NULL, NULL);
+	rtc_timer_init(&wakeup_ctl.timer, NULL, NULL);
 }
=20
 static struct class_interface alarmtimer_rtc_interface =3D {
@@ -173,7 +173,6 @@ static void alarmtimer_dequeue(struct alarm_base *base, s=
truct alarm *alarm)
 	alarm->state &=3D ~ALARMTIMER_STATE_ENQUEUED;
 }
=20
-
 /**
  * alarmtimer_fired - Handles alarm hrtimer being fired.
  * @timer: pointer to hrtimer being run
@@ -201,11 +200,71 @@ static enum hrtimer_restart alarmtimer_fired(struct hrt=
imer *timer)
 ktime_t alarm_expires_remaining(const struct alarm *alarm)
 {
 	struct alarm_base *base =3D &alarm_bases[alarm->type];
+
 	return ktime_sub(alarm->node.expires, base->get_ktime());
 }
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
=20
 #ifdef CONFIG_RTC_CLASS
+
+#define ALARMTIMER_MIN_SUSPEND_DELTA_NS		(2 * NSEC_PER_SEC)
+#define ALARMTIMER_WAKEUP_MARGIN_MS		100U
+
+static bool alarmtimer_keep_awake(struct device *dev, ktime_t delta)
+{
+	unsigned int timeout_ms =3D ALARMTIMER_WAKEUP_MARGIN_MS;
+
+	if (ktime_to_ns(delta) >=3D ALARMTIMER_MIN_SUSPEND_DELTA_NS)
+		return false;
+
+	if (delta > 0)
+		timeout_ms +=3D ktime_to_ms(delta);
+
+	pm_wakeup_event(dev, timeout_ms);
+	return true;
+}
+
+/*
+ * Return the delta to the soonest queued alarm, or KTIME_MAX if none is que=
ued.
+ * expires and type are written only when returning a value < KTIME_MAX.
+ */
+static ktime_t alarmtimer_get_next_delta(ktime_t *expires, int *type)
+{
+	ktime_t min_delta =3D KTIME_MAX;
+
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
+		struct alarm_base *base =3D &alarm_bases[i];
+		ktime_t next_expires =3D KTIME_MAX;
+		struct timerqueue_node *next;
+		int next_type =3D i;
+		ktime_t delta;
+
+		scoped_guard(spinlock_irqsave, &base->lock) {
+			next =3D timerqueue_getnext(&base->timerqueue);
+			if (next)
+				next_expires =3D next->expires;
+
+			if (base->freezer_expires < next_expires) {
+				next_expires =3D base->freezer_expires;
+				next_type +=3D ALARM_REALTIME_FREEZER;
+			}
+		}
+
+		if (next_expires =3D=3D KTIME_MAX)
+			continue;
+
+		delta =3D ktime_sub(next_expires, base->get_ktime());
+		if (delta < min_delta) {
+			min_delta =3D delta;
+			if (expires)
+				*expires =3D next_expires;
+			if (type)
+				*type =3D next_type;
+		}
+	}
+	return min_delta;
+}
+
 /**
  * alarmtimer_suspend - Suspend time callback
  * @dev: unused
@@ -217,57 +276,38 @@ EXPORT_SYMBOL_GPL(alarm_expires_remaining);
  */
 static int alarmtimer_suspend(struct device *dev)
 {
-	ktime_t min, now, expires;
+	ktime_t delta, expires, now;
 	struct rtc_device *rtc;
 	struct rtc_time tm;
-	int i, ret, type;
-
-	scoped_guard(spinlock_irqsave, &freezer_delta_lock) {
-		min =3D freezer_delta;
-		expires =3D freezer_expires;
-		type =3D freezer_alarmtype;
-		freezer_delta =3D 0;
-	}
+	int ret, type;
=20
-	rtc =3D alarmtimer_get_rtcdev();
+	rtc =3D READ_ONCE(wakeup_ctl.rtc);
 	/* If we have no rtcdev, just return */
 	if (!rtc)
 		return 0;
=20
-	/* Find the soonest timer to expire */
-	for (i =3D 0; i < ALARM_NUMTYPE; i++) {
-		struct alarm_base *base =3D &alarm_bases[i];
-		struct timerqueue_node *next;
-		ktime_t next_expires;
-		ktime_t delta;
-
-		scoped_guard(spinlock_irqsave, &base->lock) {
-			next =3D timerqueue_getnext(&base->timerqueue);
-			if (next)
-				next_expires =3D next->expires;
-		}
-		if (!next)
-			continue;
-		delta =3D ktime_sub(next_expires, base->get_ktime());
-		if (!min || (delta < min)) {
-			expires =3D next_expires;
-			min =3D delta;
-			type =3D i;
-		}
-	}
-	if (min =3D=3D 0)
+	delta =3D alarmtimer_get_next_delta(&expires, &type);
+	if (delta =3D=3D KTIME_MAX)
 		return 0;
=20
-	if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
-		pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
+	if (alarmtimer_keep_awake(dev, delta))
 		return -EBUSY;
-	}
=20
 	trace_alarmtimer_suspend(expires, type);
=20
 	/* Setup an rtc timer to fire that far in the future */
-	rtc_timer_cancel(rtc, &rtctimer);
-	rtc_read_time(rtc, &tm);
+	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
+	ret =3D rtc_read_time(rtc, &tm);
+	/*
+	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
+	 * the time and rtc-cmos refuses to read it. No alarm can be set
+	 * against it, so suspend without the wakeup alarm rather than
+	 * failing every suspend.
+	 */
+	if (ret =3D=3D -EIO && !pm_trace_rtc_valid()) {
+		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wake th=
e system\n");
+		return 0;
+	}
 	now =3D rtc_tm_to_ktime(tm);
=20
 	/*
@@ -278,12 +318,12 @@ static int alarmtimer_suspend(struct device *dev)
 	 * the alarmtimer exceeds the time that the rtc device can be programmed
 	 * for.
 	 */
-	min =3D rtc_bound_alarmtime(rtc, min);
+	delta =3D rtc_bound_alarmtime(rtc, delta);
=20
-	now =3D ktime_add(now, min);
+	expires =3D ktime_add(now, delta);
=20
 	/* Set alarm, if in the past reject suspend briefly to handle */
-	ret =3D rtc_timer_start(rtc, &rtctimer, now, 0);
+	ret =3D rtc_timer_start(rtc, &wakeup_ctl.timer, expires, 0);
 	if (ret < 0)
 		pm_wakeup_event(dev, MSEC_PER_SEC);
 	return ret;
@@ -293,29 +333,52 @@ static int alarmtimer_resume(struct device *dev)
 {
 	struct rtc_device *rtc;
=20
-	rtc =3D alarmtimer_get_rtcdev();
-	if (rtc)
-		rtc_timer_cancel(rtc, &rtctimer);
+	rtc =3D READ_ONCE(wakeup_ctl.rtc);
+	if (rtc) {
+		rtc_timer_cancel(rtc, &wakeup_ctl.timer);
+		alarmtimer_keep_awake(dev, alarmtimer_get_next_delta(NULL, NULL));
+	}
 	return 0;
 }
=20
-#else
-static int alarmtimer_suspend(struct device *dev)
+static int alarmtimer_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *unused)
 {
-	return 0;
+	struct device *dev;
+
+	if (mode !=3D PM_SUSPEND_PREPARE)
+		return NOTIFY_DONE;
+
+	/* Clear stale freezer expiries. The freezer has not yet run. */
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++)
+		alarm_bases[i].freezer_expires =3D KTIME_MAX;
+
+	dev =3D READ_ONCE(wakeup_ctl.alarm_dev);
+	if (!dev)
+		return NOTIFY_DONE;
+
+	if (alarmtimer_keep_awake(dev, alarmtimer_get_next_delta(NULL, NULL)))
+		return notifier_from_errno(-EBUSY);
+
+	return NOTIFY_DONE;
 }
=20
-static int alarmtimer_resume(struct device *dev)
+static void __init alarmtimer_pm_notifier_setup(void)
 {
-	return 0;
+	pm_notifier(alarmtimer_pm_notify, 0);
 }
+
+#else
+static int alarmtimer_suspend(struct device *dev) { return 0; }
+static int alarmtimer_resume(struct device *dev) { return 0; }
+static inline void alarmtimer_pm_notifier_setup(void) { }
 #endif
=20
-static void
-__alarm_init(struct alarm *alarm, enum alarmtimer_type type,
-	     void (*function)(struct alarm *, ktime_t))
+static void __alarm_init(struct alarm *alarm, enum alarmtimer_type type,
+			 void (*function)(struct alarm *, ktime_t))
 {
 	timerqueue_init(&alarm->node);
+	alarm->node.expires =3D 0;
 	alarm->function =3D function;
 	alarm->type =3D type;
 	alarm->state =3D ALARMTIMER_STATE_INACTIVE;
@@ -351,10 +414,9 @@ bool alarm_start_timer(struct alarm *alarm, ktime_t expi=
res, bool relative)
 	if (relative)
 		expires =3D ktime_add_safe(expires, base->get_ktime());
=20
-	trace_alarmtimer_start(alarm, base->get_ktime());
-
 	guard(spinlock_irqsave)(&base->lock);
 	alarm->node.expires =3D expires;
+	trace_alarmtimer_start(alarm, base->get_ktime());
 	alarmtimer_enqueue(base, alarm);
 	if (!hrtimer_start_range_ns_user(&alarm->timer, expires, 0, HRTIMER_MODE_AB=
S)) {
 		alarmtimer_dequeue(base, alarm);
@@ -398,6 +460,7 @@ int alarm_cancel(struct alarm *alarm)
 {
 	for (;;) {
 		int ret =3D alarm_try_to_cancel(alarm);
+
 		if (ret >=3D 0)
 			return ret;
 		hrtimer_cancel_wait_running(&alarm->timer);
@@ -450,31 +513,14 @@ EXPORT_SYMBOL_GPL(alarm_forward_now);
=20
 static void alarmtimer_freezerset(ktime_t absexp, enum alarmtimer_type type)
 {
-	struct alarm_base *base;
-	ktime_t delta;
-
-	switch(type) {
-	case ALARM_REALTIME:
-		base =3D &alarm_bases[ALARM_REALTIME];
-		type =3D ALARM_REALTIME_FREEZER;
-		break;
-	case ALARM_BOOTTIME:
-		base =3D &alarm_bases[ALARM_BOOTTIME];
-		type =3D ALARM_BOOTTIME_FREEZER;
-		break;
-	default:
-		WARN_ONCE(1, "Invalid alarm type: %d\n", type);
+	if (WARN_ON_ONCE(type >=3D ALARM_NUMTYPE))
 		return;
-	}
=20
-	delta =3D ktime_sub(absexp, base->get_ktime());
+	struct alarm_base *base =3D &alarm_bases[type];
=20
-	guard(spinlock_irqsave)(&freezer_delta_lock);
-	if (!freezer_delta || (delta < freezer_delta)) {
-		freezer_delta =3D delta;
-		freezer_expires =3D absexp;
-		freezer_alarmtype =3D type;
-	}
+	guard(spinlock_irq)(&base->lock);
+	if (absexp < base->freezer_expires)
+		base->freezer_expires =3D absexp;
 }
=20
 /**
@@ -599,7 +645,7 @@ static bool alarm_timer_arm(struct k_itimer *timr, ktime_=
t expires,
  */
 static int alarm_clock_getres(const clockid_t which_clock, struct timespec64=
 *tp)
 {
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	tp->tv_sec =3D 0;
@@ -618,7 +664,7 @@ static int alarm_clock_get_timespec(clockid_t which_clock=
, struct timespec64 *tp
 {
 	struct alarm_base *base =3D &alarm_bases[clock2alarm(which_clock)];
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	base->get_timespec(tp);
@@ -636,7 +682,7 @@ static ktime_t alarm_clock_get_ktime(clockid_t which_cloc=
k)
 {
 	struct alarm_base *base =3D &alarm_bases[clock2alarm(which_clock)];
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EINVAL;
=20
 	return base->get_ktime();
@@ -652,7 +698,7 @@ static int alarm_timer_create(struct k_itimer *new_timer)
 {
 	enum  alarmtimer_type type;
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EOPNOTSUPP;
=20
 	if (!capable(CAP_WAKE_ALARM))
@@ -712,6 +758,7 @@ static int alarmtimer_do_nsleep(struct alarm *alarm, ktim=
e_t absexp,
=20
 	if (freezing(current))
 		alarmtimer_freezerset(absexp, type);
+
 	restart =3D &current->restart_block;
 	if (restart->nanosleep.type !=3D TT_NONE) {
 		struct timespec64 rmt;
@@ -771,7 +818,7 @@ static int alarm_timer_nsleep(const clockid_t which_clock=
, int flags,
 	ktime_t exp;
 	int ret;
=20
-	if (!alarmtimer_get_rtcdev())
+	if (!alarmtimer_has_rtcdev())
 		return -EOPNOTSUPP;
=20
 	if (flags & ~TIMER_ABSTIME)
@@ -827,14 +874,14 @@ const struct k_clock alarm_clock =3D {
=20
 /* Suspend hook structures */
 static const struct dev_pm_ops alarmtimer_pm_ops =3D {
-	.suspend =3D alarmtimer_suspend,
-	.resume =3D alarmtimer_resume,
+	.suspend	=3D alarmtimer_suspend,
+	.resume		=3D alarmtimer_resume,
 };
=20
 static struct platform_driver alarmtimer_driver =3D {
 	.driver =3D {
-		.name =3D "alarmtimer",
-		.pm =3D &alarmtimer_pm_ops,
+		.name	=3D "alarmtimer",
+		.pm	=3D &alarmtimer_pm_ops,
 	}
 };
=20
@@ -852,9 +899,6 @@ static void get_boottime_timespec(struct timespec64 *tp)
  */
 static int __init alarmtimer_init(void)
 {
-	int error;
-	int i;
-
 	alarmtimer_rtc_timer_init();
=20
 	/* Initialize alarm bases */
@@ -864,22 +908,23 @@ static int __init alarmtimer_init(void)
 	alarm_bases[ALARM_BOOTTIME].base_clockid =3D CLOCK_BOOTTIME;
 	alarm_bases[ALARM_BOOTTIME].get_ktime =3D &ktime_get_boottime;
 	alarm_bases[ALARM_BOOTTIME].get_timespec =3D get_boottime_timespec;
-	for (i =3D 0; i < ALARM_NUMTYPE; i++) {
+	for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
 		timerqueue_init_head(&alarm_bases[i].timerqueue);
 		spin_lock_init(&alarm_bases[i].lock);
+		alarm_bases[i].freezer_expires =3D KTIME_MAX;
 	}
=20
-	error =3D alarmtimer_rtc_interface_setup();
+	int error =3D alarmtimer_rtc_interface_setup();
 	if (error)
 		return error;
=20
 	error =3D platform_driver_register(&alarmtimer_driver);
-	if (error)
-		goto out_if;
+	if (error) {
+		alarmtimer_rtc_interface_remove();
+		return error;
+	}
=20
+	alarmtimer_pm_notifier_setup();
 	return 0;
-out_if:
-	alarmtimer_rtc_interface_remove();
-	return error;
 }
 device_initcall(alarmtimer_init);
diff --git a/kernel/time/clockevents.c b/kernel/time/clockevents.c
index 62ad7c000386..05e9d966b024 100644
--- a/kernel/time/clockevents.c
+++ b/kernel/time/clockevents.c
@@ -756,7 +756,8 @@ static ssize_t unbind_device_store(struct device *dev,
 	mutex_lock(&clockevents_mutex);
 	raw_spin_lock_irq(&clockevents_lock);
 	list_for_each_entry(iter, &clockevent_devices, list) {
-		if (!strcmp(iter->name, name)) {
+		if (!strcmp(iter->name, name) &&
+		    cpumask_test_cpu(dev->id, iter->cpumask)) {
 			ret =3D __clockevents_try_unbind(iter, dev->id);
 			ce =3D iter;
 			break;
diff --git a/kernel/time/clocksource.c b/kernel/time/clocksource.c
index 58c0ca11cdc5..5dfa72a2db68 100644
--- a/kernel/time/clocksource.c
+++ b/kernel/time/clocksource.c
@@ -250,6 +250,7 @@ enum wd_result {
 	WD_FREQ_RESET,
 	WD_FREQ_SKEWED,
 	WD_CPU_TIMEOUT,
+	WD_CPU_STALLED,
 	WD_CPU_SKEWED,
 };
=20
@@ -305,11 +306,16 @@ static bool watchdog_wait_seq(struct watchdog_cpu_data =
*wd, u64 start, int seq)
 		if (READ_ONCE(wd->result) !=3D WD_SUCCESS)
 			return false;
=20
-		/* Prevent endless loops if the other CPU does not react. */
+		/*
+		 * Prevent endless loops if the other CPU does not react.  The
+		 * timeout uses the clocksource under test because the timekeeping
+		 * clocksource can be jiffies, which doesn't advance while this CPU
+		 * waits with interrupts disabled.
+		 */
 		if (cnt =3D=3D 5000) {
-			u64 nsecs =3D ktime_get_raw_fast_ns();
+			struct clocksource *cs =3D wd->cs;
=20
-			if (nsecs - start >=3Dwd->timeout_ns) {
+			if (cycles_to_nsec_safe(cs, start, cs->read(cs)) >=3D wd->timeout_ns) {
 				watchdog_set_result(wd, WD_CPU_TIMEOUT);
 				return false;
 			}
@@ -322,12 +328,13 @@ static bool watchdog_wait_seq(struct watchdog_cpu_data =
*wd, u64 start, int seq)
=20
 static void watchdog_check_skew(struct watchdog_cpu_data *wd, int index)
 {
-	u64 prev, now, delta, start =3D ktime_get_raw_fast_ns();
+	u64 prev, now, delta, start;
 	int local =3D index, remote =3D (index + 1) & 0x1;
 	struct clocksource *cs =3D wd->cs;
=20
 	/* Set the local timestamp so that the first iteration works correctly */
-	wd->cpu_ts[local] =3D cs->read(cs);
+	start =3D cs->read(cs);
+	wd->cpu_ts[local] =3D start;
=20
 	/* Signal arrival */
 	atomic_inc(&wd->seq);
@@ -392,7 +399,7 @@ static void __watchdog_check_cpu_skew(struct clocksource =
*cs, unsigned int cpu)
=20
 	wd =3D per_cpu_ptr(&watchdog_cpu_data, cpu);
 	if (atomic_read(&wd->remote_inprogress) || wd_csd_locked(wd)) {
-		watchdog_data.result =3D WD_CPU_TIMEOUT;
+		watchdog_data.result =3D WD_CPU_STALLED;
 		return;
 	}
=20
@@ -584,11 +591,16 @@ static void watchdog_print_freq_skew(struct clocksource=
 *cs)
 	pr_warn("Clocksource %20s interval: %16lluns\n", cs->name, watchdog_data.cs=
_delta);
 }
=20
-static void watchdog_handle_remote_timeout(struct clocksource *cs)
+static void watchdog_print_remote_timeout(struct clocksource *cs)
 {
 	pr_info_once("Watchdog remote CPU %u read timed out\n", watchdog_data.curr_=
cpu);
 }
=20
+static void watchdog_print_remote_stall(struct clocksource *cs)
+{
+	pr_warn("Watchdog remote CPU %u stalled\n", watchdog_data.curr_cpu);
+}
+
 static void watchdog_print_remote_skew(struct clocksource *cs)
 {
 	pr_warn("Marking clocksource %s unstable due to inter CPU skew\n", cs->name=
);
@@ -629,9 +641,13 @@ static void watchdog_check_result(struct clocksource *cs)
=20
 	case WD_CPU_TIMEOUT:
 		/* Remote check timed out. Try again next cycle. */
-		watchdog_handle_remote_timeout(cs);
+		watchdog_print_remote_timeout(cs);
 		return;
=20
+	case WD_CPU_STALLED:
+		watchdog_print_remote_stall(cs);
+		break;
+
 	case WD_CPU_SKEWED:
 		watchdog_print_remote_skew(cs);
 		break;
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index a9dc2d53aa92..d48ffa4946ee 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -1000,7 +1000,7 @@ void clock_was_set(unsigned int bases)
 				cpumask_set_cpu(cpu, mask);
 		}
 		scoped_guard(preempt)
-			smp_call_function_many(mask, retrigger_next_event, NULL, 1);
+			on_each_cpu_mask(mask, retrigger_next_event, NULL, 1);
 	}
 	free_cpumask_var(mask);
=20
@@ -2293,6 +2293,7 @@ void hrtimer_run_queues(void)
 	struct hrtimer_cpu_base *cpu_base =3D this_cpu_ptr(&hrtimer_bases);
 	unsigned long flags;
 	ktime_t now;
+	unsigned int seq;
=20
 	if (hrtimer_hres_active(cpu_base))
 		return;
@@ -2310,7 +2311,10 @@ void hrtimer_run_queues(void)
 	}
=20
 	raw_spin_lock_irqsave(&cpu_base->lock, flags);
+	seq =3D cpu_base->clock_was_set_seq;
 	now =3D hrtimer_update_base(cpu_base);
+	if (seq !=3D cpu_base->clock_was_set_seq)
+		hrtimer_update_next_event(cpu_base);
=20
 	if (!ktime_before(now, cpu_base->softirq_expires_next)) {
 		cpu_base->softirq_expires_next =3D KTIME_MAX;
diff --git a/kernel/time/itimer.c b/kernel/time/itimer.c
index f7de39769095..38ffbc514bc0 100644
--- a/kernel/time/itimer.c
+++ b/kernel/time/itimer.c
@@ -36,7 +36,7 @@ static struct timespec64 itimer_get_remtime(struct hrtimer =
*timer)
 	 * then we return 0 - which is correct.
 	 */
 	if (hrtimer_active(timer)) {
-		if (rem <=3D 0)
+		if (rem < NSEC_PER_USEC)
 			rem =3D NSEC_PER_USEC;
 	} else
 		rem =3D 0;
diff --git a/kernel/time/ntp.c b/kernel/time/ntp.c
index d22b532ec536..b8b0bf1d94e7 100644
--- a/kernel/time/ntp.c
+++ b/kernel/time/ntp.c
@@ -593,6 +593,82 @@ ktime_t ntp_get_next_leap(unsigned int tkid)
 	return KTIME_MAX;
 }
=20
+/*
+ * ntp_update_skew_delta - Recompute the per-tick skew rate for the
+ * current second from the pending time_offset / time_adjust phase.
+ *
+ * The rate is in the same units as time_offset: (ns << NTP_SCALE_SHIFT)
+ * / HZ. If the result is so low that the skew imparted would round to
+ * zero, pass the bare minimum +-1 to ensure that it *does* actually
+ * drain completely to zero. It won't overshoot because
+ * logarithmic_accumulation() only drains what it can from time_offset
+ * or time_adjust, and the rest ends up in ntp_error which drives the
+ * selection of 'mult' immediately each tick.
+ *
+ * Called from second_overflow() at each second boundary (@settle =3D
+ * true), and directly by the writers of time_offset / time_adjust so a
+ * change takes effect at the next timekeeping advance rather than
+ * persisting a stale rate until the end of the second. @settle gates
+ * ntp_transfer_offset_adjust(): settling the opposing overlap is paced
+ * at one chunk per second by design and is the only mutation here, so
+ * with @settle false the call is a pure recompute, safe at any rate.
+ *
+ * The timekeeper lock is held on all paths, serializing ntp_data.
+ */
+static void ntp_update_skew_delta(struct ntp_data *ntpdata, bool settle)
+{
+	if (ntpdata->time_offset || ntpdata->time_adjust ||
+	    ntpdata->time_adjust_frac) {
+		s64 off_chunk =3D ntp_offset_chunk(ntpdata, ntpdata->time_offset);
+		s64 adj_chunk =3D 0, net;
+
+		/*
+		 * Once the exponential chunk rounds to zero, deliver the last
+		 * remaining offset this second so it converges to zero instead
+		 * of stalling just above it.
+		 */
+		if (!off_chunk)
+			off_chunk =3D ntpdata->time_offset;
+
+		if (ntpdata->time_adjust || ntpdata->time_adjust_frac) {
+			s64 adj;
+
+			if (ntpdata->time_adjust >=3D MAX_TICKADJ)
+				adj =3D MAX_TICKADJ * ONE_US_NS;
+			else if (ntpdata->time_adjust <=3D -MAX_TICKADJ)
+				adj =3D -MAX_TICKADJ * ONE_US_NS;
+			else
+				adj =3D ntpdata->time_adjust * ONE_US_NS +
+					ntpdata->time_adjust_frac;
+
+			adj_chunk =3D div_s64(adj, NTP_INTERVAL_FREQ);
+			if (!adj_chunk)
+				adj_chunk =3D signof(ntpdata->time_adjust_frac);
+		}
+
+		/*
+		 * If the two slews oppose, only their net would drive the
+		 * per-tick drain, so the cancelling part would never drain from
+		 * either tracker and an exact cancellation would stall both.
+		 * Settle that overlap directly between them (no clock motion).
+		 */
+		if (settle && off_chunk && adj_chunk &&
+		    signof(off_chunk) !=3D signof(adj_chunk)) {
+			s64 conflict =3D min(abs(off_chunk), abs(adj_chunk));
+
+			ntp_transfer_offset_adjust(ntpdata, signof(off_chunk) * conflict);
+		}
+
+		/* Net is what the clock delivers; reduce to per-tick, then floor. */
+		net =3D off_chunk + adj_chunk;
+		ntpdata->skew_delta =3D div_s64(net, NTP_INTERVAL_FREQ);
+		if (!ntpdata->skew_delta && net)
+			ntpdata->skew_delta =3D signof(net);
+	} else {
+		ntpdata->skew_delta =3D 0;
+	}
+}
+
 /*
  * This routine handles the overflow of the microsecond field
  *
@@ -669,65 +745,8 @@ int second_overflow(unsigned int tkid, time64_t secs)
 	/* Check PPS signal */
 	pps_dec_valid(ntpdata);
=20
-	/*
-	 * Set the per-tick skew rate for the next second. This is in
-	 * the same units as time_offset: (ns << NTP_SCALE_SHIFT) / HZ.
-	 * If the result is so low that the skew imparted would round
-	 * to zero, pass the bare minimum =C2=B11 to ensure that it *does*
-	 * actually drain completely to zero. It won't overshoot because
-	 * logarithmic_accumulation() only drains what it can from
-	 * time_offset or time_adjust, and the rest ends up in ntp_error
-	 * which drives the selection of 'mult' immediately each tick.
-	 */
-	if (ntpdata->time_offset || ntpdata->time_adjust ||
-	    ntpdata->time_adjust_frac) {
-		s64 off_chunk =3D ntp_offset_chunk(ntpdata, ntpdata->time_offset);
-		s64 adj_chunk =3D 0, net;
-
-		/*
-		 * Once the exponential chunk rounds to zero, deliver the last
-		 * remaining offset this second so it converges to zero instead
-		 * of stalling just above it.
-		 */
-		if (!off_chunk)
-			off_chunk =3D ntpdata->time_offset;
-
-		if (ntpdata->time_adjust || ntpdata->time_adjust_frac) {
-			s64 adj;
-
-			if (ntpdata->time_adjust >=3D MAX_TICKADJ)
-				adj =3D MAX_TICKADJ * ONE_US_NS;
-			else if (ntpdata->time_adjust <=3D -MAX_TICKADJ)
-				adj =3D -MAX_TICKADJ * ONE_US_NS;
-			else
-				adj =3D ntpdata->time_adjust * ONE_US_NS +
-					ntpdata->time_adjust_frac;
-
-			adj_chunk =3D div_s64(adj, NTP_INTERVAL_FREQ);
-			if (!adj_chunk)
-				adj_chunk =3D signof(ntpdata->time_adjust_frac);
-		}
-
-		/*
-		 * If the two slews oppose, only their net would drive the
-		 * per-tick drain, so the cancelling part would never drain from
-		 * either tracker and an exact cancellation would stall both.
-		 * Settle that overlap directly between them (no clock motion).
-		 */
-		if (off_chunk && adj_chunk && signof(off_chunk) !=3D signof(adj_chunk)) {
-			s64 conflict =3D min(abs(off_chunk), abs(adj_chunk));
-
-			ntp_transfer_offset_adjust(ntpdata, signof(off_chunk) * conflict);
-		}
-
-		/* Net is what the clock delivers; reduce to per-tick, then floor. */
-		net =3D off_chunk + adj_chunk;
-		ntpdata->skew_delta =3D div_s64(net, NTP_INTERVAL_FREQ);
-		if (!ntpdata->skew_delta && net)
-			ntpdata->skew_delta =3D signof(net);
-	} else {
-		ntpdata->skew_delta =3D 0;
-	}
+	/* Set the per-tick skew rate for the next second */
+	ntp_update_skew_delta(ntpdata, true);
=20
 	return leap;
 }
@@ -1003,6 +1022,10 @@ static inline void process_adjtimex_modes(struct ntp_d=
ata *ntpdata, const struct
=20
 	if (txc->modes & (ADJ_TICK|ADJ_FREQUENCY|ADJ_OFFSET))
 		ntp_update_frequency(ntpdata);
+
+	/* A changed phase target invalidates the current skew rate */
+	if (txc->modes & (ADJ_OFFSET | ADJ_TIMECONST | ADJ_STATUS))
+		ntp_update_skew_delta(ntpdata, false);
 }
=20
 /*
@@ -1023,6 +1046,7 @@ int ntp_adjtimex(unsigned int tkid, struct __kernel_tim=
ex *txc, const struct tim
 			ntpdata->time_adjust =3D txc->offset;
 			ntpdata->time_adjust_frac =3D 0;
 			ntp_update_frequency(ntpdata);
+			ntp_update_skew_delta(ntpdata, false);
=20
 			audit_ntp_set_old(ad, AUDIT_NTP_ADJUST,	save_adjust);
 			audit_ntp_set_new(ad, AUDIT_NTP_ADJUST,	ntpdata->time_adjust);
@@ -1264,6 +1288,8 @@ static void hardpps_update_phase(struct ntp_data *ntpda=
ta, long error)
 		/* Cancel running adjtime() */
 		ntpdata->time_adjust =3D 0;
 		ntpdata->time_adjust_frac =3D 0;
+		/* The previous correction's skew rate is stale; recompute */
+		ntp_update_skew_delta(ntpdata, false);
 	}
 	/* Update jitter */
 	ntpdata->pps_jitter +=3D (jitter - ntpdata->pps_jitter) >> PPS_INTMIN;
diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index dab37295c8c2..474dd73aa521 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -7,6 +7,7 @@
 #include <linux/device.h>
 #include <linux/export.h>
 #include <linux/file.h>
+#include <linux/lockdep.h>
 #include <linux/posix-clock.h>
 #include <linux/slab.h>
 #include <linux/syscalls.h>
@@ -157,25 +158,32 @@ static const struct file_operations posix_clock_file_op=
erations =3D {
 	.release	=3D posix_clock_release,
 };
=20
-int posix_clock_register(struct posix_clock *clk, struct device *dev)
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *de=
v,
+				  unsigned int subclass)
 {
 	int err;
=20
 	init_rwsem(&clk->rwsem);
+	if (subclass)
+		lockdep_set_subclass(&clk->rwsem, subclass);
=20
 	cdev_init(&clk->cdev, &posix_clock_file_operations);
+	/* cdev_device_add() can expose the cdev before it returns. */
+	clk->cdev.owner =3D clk->ops.owner;
+	clk->dev =3D dev;
 	err =3D cdev_device_add(&clk->cdev, dev);
 	if (err) {
 		pr_err("%s unable to add device %d:%d\n",
 			dev_name(dev), MAJOR(dev->devt), MINOR(dev->devt));
+		down_write(&clk->rwsem);
+		clk->zombie =3D true;
+		up_write(&clk->rwsem);
 		return err;
 	}
-	clk->cdev.owner =3D clk->ops.owner;
-	clk->dev =3D dev;
=20
 	return 0;
 }
-EXPORT_SYMBOL_GPL(posix_clock_register);
+EXPORT_SYMBOL_GPL(posix_clock_register_subclass);
=20
 void posix_clock_unregister(struct posix_clock *clk)
 {
diff --git a/kernel/time/sched_clock.c b/kernel/time/sched_clock.c
index f3aaef695b8c..b4e317b8a585 100644
--- a/kernel/time/sched_clock.c
+++ b/kernel/time/sched_clock.c
@@ -238,12 +238,13 @@ void sched_clock_register(u64 (*read)(void), int bits, =
unsigned long rate)
 	pr_info("sched_clock: %u bits at %lu%cHz, resolution %lluns, wraps every %l=
luns\n",
 		bits, r, r_unit, res, wrap);
=20
+	/* Restore interrupts now as enable_sched_clock_irqtime() might sleep */
+	local_irq_restore(flags);
+
 	/* Enable IRQ time accounting if we have a fast enough sched_clock() */
 	if (irqtime > 0 || (irqtime =3D=3D -1 && rate >=3D 1000000))
 		enable_sched_clock_irqtime();
=20
-	local_irq_restore(flags);
-
 	pr_debug("Registered %pS as sched_clock source\n", read);
 }
 EXPORT_SYMBOL_GPL(sched_clock_register);
diff --git a/kernel/time/tick-internal.h b/kernel/time/tick-internal.h
index 65680db95053..9328582b1eb7 100644
--- a/kernel/time/tick-internal.h
+++ b/kernel/time/tick-internal.h
@@ -23,6 +23,23 @@ DECLARE_PER_CPU(struct tick_device, tick_cpu_device);
 extern ktime_t tick_next_period;
 extern int tick_do_timer_cpu __read_mostly;
=20
+/*
+ * The bound on idle sleep imposed by timekeeping_max_deferment() is only
+ * evaluated by the do_timer duty CPU (or its last holder) when it stops
+ * its tick. If the duty is vacant and its last holder is already asleep
+ * on a timer programmed before the bound became necessary, nothing will
+ * honour it. Claim the vacant duty for the current CPU, exactly as if
+ * its tick had fired: when it next stops its tick, it becomes the
+ * duty-last CPU and applies the bound. Racing with a real tick taking
+ * the duty is benign, as in tick_sched_do_timer().
+ */
+static inline void tick_nohz_claim_do_timer(void)
+{
+	if (IS_ENABLED(CONFIG_NO_HZ_COMMON) && !tick_nohz_full_enabled() &&
+	    READ_ONCE(tick_do_timer_cpu) =3D=3D TICK_DO_TIMER_NONE)
+		WRITE_ONCE(tick_do_timer_cpu, smp_processor_id());
+}
+
 extern void tick_setup_periodic(struct clock_event_device *dev, int broadcas=
t);
 extern void tick_handle_periodic(struct clock_event_device *dev);
 extern void tick_check_new_device(struct clock_event_device *dev);
@@ -101,6 +118,7 @@ static inline void tick_set_periodic_handler(struct clock=
_event_device *dev, int
 #else /* !GENERIC_CLOCKEVENTS: */
 static inline void tick_suspend(void) { }
 static inline void tick_resume(void) { }
+static inline void tick_nohz_claim_do_timer(void) { }
 #endif /* !GENERIC_CLOCKEVENTS */
=20
 /* Oneshot related functions */
diff --git a/kernel/time/time.c b/kernel/time/time.c
index 079ab34f61db..9d179ba93111 100644
--- a/kernel/time/time.c
+++ b/kernel/time/time.c
@@ -232,6 +232,7 @@ SYSCALL_DEFINE2(settimeofday, struct __kernel_old_timeval=
 __user *, tv,
 	return do_sys_settimeofday64(tv ? &new_ts : NULL, tz ? &new_tz : NULL);
 }
=20
+#ifdef CONFIG_COMPAT
 #ifdef CONFIG_COMPAT_32BIT_TIME
 COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
@@ -253,7 +254,6 @@ COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32=
 __user *, tv,
 }
 #endif /* CONFIG_COMPAT_32BIT_TIME */
=20
-#ifdef CONFIG_COMPAT
 COMPAT_SYSCALL_DEFINE2(settimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
 {
diff --git a/kernel/time/time_test.c b/kernel/time/time_test.c
index 8b718767b3ba..41e504aa2883 100644
--- a/kernel/time/time_test.c
+++ b/kernel/time/time_test.c
@@ -69,12 +69,12 @@ static void time64_to_tm_test_date_range(struct kunit *te=
st)
 	time64_t secs;
 	s64 days;
=20
-	for (secs =3D -total_secs; secs <=3D total_secs; secs +=3D 86400) {
+	for (secs =3D -total_secs, days =3D div_s64(secs, 86400);
+	     secs <=3D total_secs;
+	     secs +=3D 86400, days++) {
=20
 		time64_to_tm(secs, 0, &result);
=20
-		days =3D div_s64(secs, 86400);
-
 		#define FAIL_MSG "%05ld/%02d/%02d (%2d) : %lld", \
 			year, month, mdday, yday, days
=20
diff --git a/kernel/time/timeconv.c b/kernel/time/timeconv.c
index aed3af950fa0..d6ae53f67521 100644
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
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index be72cfd2b1ca..c5fe88f32076 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -34,6 +34,8 @@
=20
 #define TK_UPDATE_ALL		(TK_CLEAR_NTP | TK_CLOCK_WAS_SET)
=20
+#define TK_INITIAL_TAI_OFFSET	37
+
 enum timekeeping_adv_mode {
 	/* Update timekeeper when a tick has passed */
 	TK_ADV_TICK,
@@ -64,10 +66,6 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, stru=
ct timespec64 *ts)
 	return ktime_get_aux_ts64(CLOCK_AUX + tkid - TIMEKEEPER_AUX_FIRST, ts);
 }
=20
-static inline bool tk_is_aux(const struct timekeeper *tk)
-{
-	return tk->id >=3D TIMEKEEPER_AUX_FIRST && tk->id <=3D TIMEKEEPER_AUX_LAST;
-}
 static inline struct tk_data *aux_get_tk_data(clockid_t id);
 #else
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
@@ -75,10 +73,6 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, stru=
ct timespec64 *ts)
 	return false;
 }
=20
-static inline bool tk_is_aux(const struct timekeeper *tk)
-{
-	return false;
-}
 static inline struct tk_data *aux_get_tk_data(clockid_t id)
 {
 	return NULL;
@@ -91,6 +85,16 @@ static inline void tk_update_aux_offs(struct timekeeper *t=
k, ktime_t offs)
 	tk->monotonic_to_aux =3D ktime_to_timespec64(offs);
 }
=20
+static inline bool timekeeper_is_core_tk(struct timekeeper *tk)
+{
+	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->id =3D=3D TIMEKEEPER_COR=
E;
+}
+
+static inline bool timekeeper_is_clock_valid(const struct timekeeper *tk)
+{
+	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->clock_valid;
+}
+
 /* flag for if timekeeping is suspended */
 int __read_mostly timekeeping_suspended;
=20
@@ -326,6 +330,22 @@ static inline void clocksource_disable_inline_read(void)=
 { }
 static inline void clocksource_enable_inline_read(void) { }
 #endif
=20
+/*
+ * The proportional ntp_error drain engages when the error exceeds
+ * TK_NTP_ERR_THRESH seconds' worth of the +0/+1 dither's delivery (so
+ * noise the dither handles alone never wakes the CPU), and then
+ * repays over ~TK_NTP_ERR_HORIZON seconds. The drain rate is capped
+ * at TK_NTP_ERR_MAX_PPM: in correct operation it is unreachable (the
+ * worst error ever observed, 83=C2=B5s from a since-fixed accounting bug,
+ * drains at 8.3ppm), so it exists purely to bound the frequency
+ * excursion any future accounting bug could inflict on NTP daemons
+ * measuring the clock. Errors above 500=C2=B5s just take proportionally
+ * longer than the usual horizon to repay.
+ */
+#define TK_NTP_ERR_THRESH	60
+#define TK_NTP_ERR_HORIZON	10
+#define TK_NTP_ERR_MAX_PPM	50
+
 /**
  * tk_setup_internals - Set up internals to use clocksource clock.
  *
@@ -423,6 +443,8 @@ static void tk_setup_internals(struct timekeeper *tk, str=
uct clocksource *clock)
 	tk->tkr_mono.mult =3D clock->mult;
 	tk->tkr_raw.mult =3D clock->mult;
 	tk->ntp_err_mult =3D 0;
+	tk->ntp_err_frac =3D 0;
+	tk->err_drain =3D 0;
 	tk->skip_second_overflow =3D 0;
 	tk->skew_delta =3D 0;
=20
@@ -736,9 +758,16 @@ static inline void tk_update_leap_state(struct timekeepe=
r *tk)
  */
 static void tk_update_leap_state_all(struct tk_data *tkd)
 {
+	struct timekeeper *tks =3D &tkd->shadow_timekeeper;
+
+	lockdep_assert_held(&tkd->lock);
+
+	tk_update_leap_state(tks);
+	if (tkd->timekeeper.next_leap_ktime =3D=3D tks->next_leap_ktime)
+		return;
+
 	write_seqcount_begin(&tkd->seq);
-	tk_update_leap_state(&tkd->shadow_timekeeper);
-	tkd->timekeeper.next_leap_ktime =3D tkd->shadow_timekeeper.next_leap_ktime;
+	tkd->timekeeper.next_leap_ktime =3D tks->next_leap_ktime;
 	write_seqcount_end(&tkd->seq);
 }
=20
@@ -831,6 +860,7 @@ static void timekeeping_update_from_shadow(struct tk_data=
 *tkd, unsigned int act
=20
 	if (action & TK_CLEAR_NTP) {
 		tk->ntp_error =3D 0;
+		tk->err_drain =3D 0;
 		ntp_clear(tk->id, tk->cs_tick_adj);
 	}
=20
@@ -838,14 +868,14 @@ static void timekeeping_update_from_shadow(struct tk_da=
ta *tkd, unsigned int act
 	tk_update_ktime_data(tk);
 	tk->tkr_mono.base_real =3D tk->tkr_mono.base + tk->offs_real;
=20
-	if (tk->id =3D=3D TIMEKEEPER_CORE) {
+	if (timekeeper_is_core_tk(tk)) {
 		tk_update_ns_to_cyc(tk, &tkd->timekeeper);
 		update_vsyscall(tk);
 		update_pvclock_gtod(tk, action & TK_CLOCK_WAS_SET);
=20
 		update_fast_timekeeper(&tk->tkr_mono, &tk_fast_mono);
 		update_fast_timekeeper(&tk->tkr_raw,  &tk_fast_raw);
-	} else if (tk_is_aux(tk)) {
+	} else {
 		vdso_time_update_aux(tk);
 	}
=20
@@ -1233,6 +1263,57 @@ static inline u64 tk_clock_read_snapshot(const struct =
tk_read_base *tkr,
 	return clock->read(clock);
 }
=20
+/*
+ * snapshot_ntp_error - record how far a snapshot's ::systime is from the
+ * ideal NTP-disciplined time at @now, in signed nanoseconds, so a caller
+ * can land exactly on the ideal line by adding it to ::systime.
+ *
+ * The value is summed in ns << NTP_SCALE_SHIFT from four parts:
+ *
+ *  - tk->ntp_error, the deviation accumulated as of the last timekeeping
+ *    update (tkr_mono.cycle_last);
+ *  - (cycle_delta * ntp_err_frac), the fractional-mult drift accrued over
+ *    the cycles read since then -- at most a tick on a tickful kernel, but
+ *    potentially many ticks' worth under NO_HZ;
+ *  - (cycle_delta * ntp_err_mult), subtracting the applied mult bias (the
+ *    +1 dither, or the larger signed err_drain bias while a drain is in
+ *    progress) over the same span;
+ *  - the sub-nanosecond fraction that ::systime dropped when the read was
+ *    truncated to whole ns (the low @shift bits, exact even though the
+ *    multiply overflows).
+ *
+ * CLOCK_MONOTONIC_RAW is not NTP-disciplined and carries no error. Every
+ * other clock id uses its own timekeeper @tk -- including the AUX clocks,
+ * which each have their own NTP instance.
+ */
+static s64 snapshot_ntp_error(const struct timekeeper *tk, clockid_t clock_i=
d,
+			      u64 now)
+{
+	u64 cycle_delta;
+	u32 nes;
+	s64 tmp, err;
+
+	if (clock_id =3D=3D CLOCK_MONOTONIC_RAW)
+		return 0;
+
+	cycle_delta =3D (now - tk->tkr_mono.cycle_last) & tk->tkr_mono.mask;
+	nes =3D tk->ntp_error_shift;
+
+	/* Insane deltas from marginal clocksources: skip the extrapolation */
+	if (unlikely(cycle_delta > tk->tkr_mono.clock->max_cycles))
+		return (tk->ntp_error + (1LL << (NTP_SCALE_SHIFT - 1))) >>
+			NTP_SCALE_SHIFT;
+
+	err =3D tk->ntp_error;
+	err +=3D ((s64)mul_u64_u64_shr(cycle_delta, tk->ntp_err_frac, 32) -
+		(s64)cycle_delta * tk->ntp_err_mult) << nes;
+
+	tmp =3D (s64)(cycle_delta * tk->tkr_mono.mult + tk->tkr_mono.xtime_nsec);
+	tmp &=3D (1ULL << tk->tkr_mono.shift) - 1;
+	err +=3D tmp << nes;
+
+	return (err + (1LL << (NTP_SCALE_SHIFT - 1))) >> NTP_SCALE_SHIFT;
+}
=20
 /**
  * ktime_get_snapshot_id -  Simultaneously snapshot a given clock ID with
@@ -1256,6 +1337,7 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct s=
ystem_time_snapshot *syst
 {
 	ktime_t base_raw, base_sys, offs_sys, *offs, offs_zero =3D 0;
 	u64 nsec_raw, nsec_sys, now;
+	s64 ntp_error;
 	struct timekeeper *tk;
 	struct tk_data *tkd;
 	unsigned int seq;
@@ -1300,7 +1382,7 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct s=
ystem_time_snapshot *syst
 		seq =3D read_seqcount_begin(&tkd->seq);
=20
 		/* Aux clocks can be invalid */
-		if (!tk->clock_valid)
+		if (!timekeeper_is_clock_valid(tk))
 			return;
=20
 		now =3D tk_clock_read_snapshot(&tk->tkr_mono, &chs);
@@ -1318,10 +1400,12 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct=
 system_time_snapshot *syst
=20
 		nsec_sys =3D timekeeping_cycles_to_ns(&tk->tkr_mono, now);
 		nsec_raw =3D timekeeping_cycles_to_ns(&tk->tkr_raw, now);
+
+		ntp_error =3D snapshot_ntp_error(tk, clock_id, now);
 	} while (read_seqcount_retry(&tkd->seq, seq));
=20
 	systime_snapshot->cycles =3D now;
-	systime_snapshot->systime =3D ktime_add_ns(base_sys, offs_sys + nsec_sys);
+	systime_snapshot->systime =3D ktime_add_ns(base_sys, offs_sys + nsec_sys) +=
 ntp_error;
 	systime_snapshot->monoraw =3D ktime_add_ns(base_raw, nsec_raw);
=20
 	/*
@@ -1573,6 +1657,7 @@ int get_device_system_crosststamp(int (*get_time_fn)
 	ktime_t base_sys, base_raw, *offs;
 	u32 clock_was_set_seq =3D 0;
 	u64 nsec_sys, nsec_raw;
+	s64 ntp_error;
 	u8 cs_was_changed_seq;
 	unsigned int seq;
 	bool do_interp;
@@ -1642,9 +1727,10 @@ int get_device_system_crosststamp(int (*get_time_fn)
=20
 		nsec_sys =3D timekeeping_cycles_to_ns(&tk->tkr_mono, cycles);
 		nsec_raw =3D timekeeping_cycles_to_ns(&tk->tkr_raw, cycles);
+		ntp_error =3D snapshot_ntp_error(tk, xtstamp->clock_id, cycles);
 	} while (read_seqcount_retry(&tkd->seq, seq));
=20
-	xtstamp->sys_systime =3D ktime_add_ns(base_sys, nsec_sys);
+	xtstamp->sys_systime =3D ktime_add_ns(base_sys, nsec_sys) + ntp_error;
 	xtstamp->sys_monoraw =3D ktime_add_ns(base_raw, nsec_raw);
=20
 	/*
@@ -1741,11 +1827,6 @@ int do_settimeofday64(const struct timespec64 *ts)
 }
 EXPORT_SYMBOL(do_settimeofday64);
=20
-static inline bool timekeeper_is_core_tk(struct timekeeper *tk)
-{
-	return !IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || tk->id =3D=3D TIMEKEEPER_COR=
E;
-}
-
 /**
  * __timekeeping_inject_offset - Adds or subtracts from the current time.
  * @tkd:	Pointer to the timekeeper to modify
@@ -1982,6 +2063,22 @@ u64 timekeeping_max_deferment(void)
=20
 		ret =3D tk->tkr_mono.clock->max_idle_ns;
=20
+		/*
+		 * Skew introduced for phase offset is intended to be
+		 * recalculated each second, as is the proportional
+		 * ntp_error drain. Ensure a tickless kernel wakes up
+		 * for that and does not overshoot.
+		 */
+		if (abs(tk->skew_delta) > 1 ||
+		    tk->ntp_err_mult < 0 || tk->ntp_err_mult > 1) {
+			u64 nsec_in_sec =3D tk->tkr_mono.xtime_nsec >>
+					  tk->tkr_mono.shift;
+			u64 remaining =3D NSEC_PER_SEC - min_t(u64, nsec_in_sec,
+							     NSEC_PER_SEC);
+
+			ret =3D min_t(u64, ret, max_t(u64, remaining, TICK_NSEC));
+		}
+
 	} while (read_seqcount_retry(&tk_core.seq, seq));
=20
 	return ret;
@@ -2095,6 +2192,8 @@ void __init timekeeping_init(void)
=20
 	tk_set_wall_to_mono(tks, wall_to_mono);
=20
+	__timekeeping_set_tai_offset(tks, TK_INITIAL_TAI_OFFSET);
+
 	/*
 	 * Use TK_UPDATE_ALL so the NTP layer picks up the clocksource's
 	 * cs_tick_adj via ntp_clear(). Clearing NTP here is otherwise
@@ -2243,6 +2342,7 @@ void timekeeping_resume(void)
 	tks->tkr_raw.cycle_last  =3D cycle_now;
=20
 	tks->ntp_error =3D 0;
+	tks->err_drain =3D 0;
 	timekeeping_suspended =3D 0;
 	timekeeping_update_from_shadow(&tk_core, TK_CLOCK_WAS_SET);
 	raw_spin_unlock_irqrestore(&tk_core.lock, flags);
@@ -2440,6 +2540,7 @@ static void timekeeping_adjust(struct timekeeper *tk, s=
64 offset)
 {
 	u64 ntp_tl =3D ntp_tick_length(tk->id);
 	s64 skew =3D ntp_get_skew_delta(tk->id);
+	u64 dividend;
 	u32 mult;
=20
 	/*
@@ -2451,6 +2552,8 @@ static void timekeeping_adjust(struct timekeeper *tk, s=
64 offset)
 		/* Revert to the base mult rate. */
 		mult =3D tk->tkr_mono.mult - tk->ntp_err_mult;
 	} else {
+		u64 old_ntp_tick =3D tk->ntp_tick;
+
 		tk->ntp_tick =3D ntp_tl;
 		tk->skew_delta =3D skew;
 		/*
@@ -2458,8 +2561,42 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 		 * scale it back up to the full per-tick rate for the mult bias.
 		 */
 		skew *=3D NTP_INTERVAL_FREQ;
-		mult =3D div64_u64((tk->ntp_tick + skew) >> tk->ntp_error_shift,
-				 tk->cycle_interval);
+		dividend =3D (tk->ntp_tick + skew) >> tk->ntp_error_shift;
+		mult =3D div64_u64(dividend, tk->cycle_interval);
+		/*
+		 * Stash the fractional part of the per-cycle ideal mult that
+		 * the integer @mult discards, scaled by 2^32, in clock-shifted
+		 * ns per cycle.
+		 */
+		dividend -=3D (u64)mult * tk->cycle_interval;
+		tk->ntp_err_frac =3D div64_u64(dividend << 32, tk->cycle_interval);
+
+		/*
+		 * In timekeeping_apply_adjustment(), the mult_adj value is
+		 * retrospectively applied as if it had come into effect at
+		 * the *start* of the current tick.  Any discrepancy due to
+		 * the fact that time has *actually* been counted at the old
+		 * mult rate between the start of the tick and now ('offset'
+		 * cycles into that tick) is dumped into ntp_error.
+		 *
+		 * When tick_length is changed by a large amount, that can
+		 * lead to tens of microseconds of ntp_error being accrued.
+		 *
+		 * Fix this by conceptually applying the tick_length change
+		 * now (at 'offset'), rather than the start of the tick.
+		 *
+		 * That means calculating what 'mult' would have been with
+		 * the old ntp_tick length (but the *current* value of skew),
+		 * and pre-adjusting ntp_error to compensate.
+		 */
+		if (tk->ntp_tick !=3D old_ntp_tick) {
+			u64 old_dividend =3D (old_ntp_tick + skew) >> tk->ntp_error_shift;
+			s64 old_base_mult =3D div64_u64(old_dividend, tk->cycle_interval);
+			s64 mult_delta =3D (s64)mult - old_base_mult;
+
+			tk->ntp_error -=3D ((s64)offset * mult_delta)
+					 << tk->ntp_error_shift;
+		}
 	}
=20
 	/*
@@ -2468,7 +2605,16 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 	 * tick division, the clock will slow down. Otherwise it will stay
 	 * ahead until the tick length changes to a non-divisible value.
 	 */
-	tk->ntp_err_mult =3D tk->ntp_error > 0 ? 1 : 0;
+	/* Drop the ntp_error drain the moment it overshoots */
+	if (tk->err_drain &&
+	    (((s64)tk->err_drain ^ tk->ntp_error) < 0 || !tk->ntp_error))
+		tk->err_drain =3D 0;
+
+	if (tk->err_drain)
+		tk->ntp_err_mult =3D tk->err_drain;
+	else
+		tk->ntp_err_mult =3D tk->ntp_error > 0 ? 1 : 0;
+
 	mult +=3D tk->ntp_err_mult;
=20
 	timekeeping_apply_adjustment(tk, offset, mult - tk->tkr_mono.mult);
@@ -2500,6 +2646,29 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 	}
 }
=20
+/* Re-size the proportional ntp_error drain for this second */
+static inline void tk_resize_err_drain(struct timekeeper *tk)
+{
+	s64 lsb_sec =3D ((s64)tk->cycle_interval << tk->ntp_error_shift) * NTP_INTE=
RVAL_FREQ;
+
+	tk->err_drain =3D 0;
+	if (abs(tk->ntp_error) <=3D lsb_sec * TK_NTP_ERR_THRESH)
+		return;
+
+	s32 max_drain =3D (s32)div_u64((u64)tk->tkr_mono.clock->mult * TK_NTP_ERR_M=
AX_PPM, 1000000);
+
+	tk->err_drain =3D clamp_t(s64, div64_s64(tk->ntp_error, lsb_sec * TK_NTP_ER=
R_HORIZON),
+				-max_drain, max_drain);
+
+	/*
+	 * This accumulation may be running from an idle CPU's interrupt
+	 * (jiffies catch-up). Make sure some CPU will honour the per-second
+	 * deferment bound while the drain is active.
+	 */
+	if (tk->err_drain)
+		tick_nohz_claim_do_timer();
+}
+
 /*
  * accumulate_nsecs_to_secs - Accumulates nsecs into secs
  *
@@ -2511,6 +2680,7 @@ static inline unsigned int accumulate_nsecs_to_secs(str=
uct timekeeper *tk)
 {
 	u64 nsecps =3D (u64)NSEC_PER_SEC << tk->tkr_mono.shift;
 	unsigned int clock_set =3D 0;
+	bool crossed =3D false;
=20
 	while (tk->tkr_mono.xtime_nsec >=3D nsecps) {
 		int leap;
@@ -2543,7 +2713,18 @@ static inline unsigned int accumulate_nsecs_to_secs(st=
ruct timekeeper *tk)
=20
 			clock_set =3D TK_CLOCK_WAS_SET;
 		}
+
+		crossed =3D true;
 	}
+
+	/*
+	 * Core timekeeper only; aux timekeepers are not covered by the
+	 * timekeeping_max_deferment() wakeup which re-sizes the drain each
+	 * second before it can overshoot.
+	 */
+	if (crossed && tk->id =3D=3D TIMEKEEPER_CORE)
+		tk_resize_err_drain(tk);
+
 	return clock_set;
 }
=20
@@ -3017,7 +3198,7 @@ static int __do_adjtimex(struct tk_data *tkd, struct __=
kernel_timex *txc,
=20
 	guard(raw_spinlock_irqsave)(&tkd->lock);
=20
-	if (!tks->clock_valid)
+	if (!timekeeper_is_clock_valid(tks))
 		return -ENODEV;
=20
 	if (txc->modes & ADJ_SETOFFSET) {
@@ -3042,9 +3223,34 @@ static int __do_adjtimex(struct tk_data *tkd, struct _=
_kernel_timex *txc,
 		tk_update_leap_state_all(tkd);
 	}
=20
-	/* Update the multiplier immediately if frequency was set directly */
-	if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK))
+	/*
+	 * Update the multiplier immediately if the frequency was set
+	 * directly, and refresh the cached skew_delta for anything
+	 * which may have changed the skew rate =E2=80=94 mirroring the
+	 * condition in process_adjtimex_modes() =E2=80=94 so that it bounds
+	 * idle sleep while the slew is in flight.
+	 *
+	 * In the old-style ADJ_ADJTIME form the mode bits mean
+	 * different things (ADJ_OFFSET_READONLY aliases ADJ_NANO);
+	 * only the write form of adjtime() starts a slew.
+	 *
+	 * Also claim the do_timer duty if it is vacant, so that the
+	 * deferment bound is honoured even if every other CPU is
+	 * already sleeping on a timer programmed before the slew
+	 * began (not for the aux clocks, which are not bounded).
+	 */
+	if (txc->modes & ADJ_ADJTIME) {
+		if (!(txc->modes & ADJ_OFFSET_READONLY)) {
+			if (!aux_clock)
+				tick_nohz_claim_do_timer();
+			result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
+		}
+	} else if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK | ADJ_OFFSET |
+				 ADJ_TIMECONST | ADJ_STATUS)) {
+		if (!aux_clock)
+			tick_nohz_claim_do_timer();
 		result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
+	}
=20
 	return ret;
 }
@@ -3132,7 +3338,7 @@ static void tk_aux_update_clocksource(void)
 		struct timekeeper *tks =3D &tkd->shadow_timekeeper;
=20
 		guard(raw_spinlock_irqsave)(&tkd->lock);
-		if (!tks->clock_valid)
+		if (!timekeeper_is_clock_valid(tks))
 			continue;
=20
 		timekeeping_forward_now(tks);
@@ -3151,7 +3357,7 @@ static void tk_aux_advance(void)
 		struct tk_data *aux_tkd =3D &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
=20
 		guard(raw_spinlock)(&aux_tkd->lock);
-		if (aux_tkd->shadow_timekeeper.clock_valid)
+		if (timekeeper_is_clock_valid(&aux_tkd->shadow_timekeeper))
 			__timekeeping_advance(aux_tkd, TK_ADV_TICK);
 	}
 }
@@ -3179,7 +3385,7 @@ bool ktime_get_aux(clockid_t id, ktime_t *kt)
 	aux_tk =3D &aux_tkd->timekeeper;
 	do {
 		seq =3D read_seqcount_begin(&aux_tkd->seq);
-		if (!aux_tk->clock_valid)
+		if (!timekeeper_is_clock_valid(aux_tk))
 			return false;
=20
 		base =3D ktime_add(aux_tk->tkr_mono.base, aux_tk->offs_aux);
@@ -3211,9 +3417,6 @@ EXPORT_SYMBOL_GPL(ktime_get_aux_ts64);
=20
 static int aux_get_res(clockid_t id, struct timespec64 *tp)
 {
-	if (!clockid_is_aux_clock(id))
-		return -ENODEV;
-
 	tp->tv_sec =3D aux_clock_resolution_ns() / NSEC_PER_SEC;
 	tp->tv_nsec =3D aux_clock_resolution_ns() % NSEC_PER_SEC;
 	return 0;
@@ -3233,8 +3436,6 @@ static int aux_clock_set(const clockid_t id, const stru=
ct timespec64 *tnew)
=20
 	if (!timespec64_valid_settod(tnew))
 		return -EINVAL;
-	if (!aux_tkd)
-		return -ENODEV;
 	ret =3D security_settime64(tnew, NULL);
 	if (ret)
 		return ret;
@@ -3242,7 +3443,7 @@ static int aux_clock_set(const clockid_t id, const stru=
ct timespec64 *tnew)
 	aux_tks =3D &aux_tkd->shadow_timekeeper;
=20
 	guard(raw_spinlock_irq)(&aux_tkd->lock);
-	if (!aux_tks->clock_valid)
+	if (!timekeeper_is_clock_valid(aux_tks))
 		return -ENODEV;
=20
 	/* Forward the timekeeper base time */
@@ -3276,9 +3477,6 @@ static int aux_clock_adj(const clockid_t id, struct __k=
ernel_timex *txc)
 	struct tk_data *aux_tkd =3D aux_get_tk_data(id);
 	struct adjtimex_result result =3D { };
=20
-	if (!aux_tkd)
-		return -ENODEV;
-
 	/*
 	 * @result is ignored for now as there are neither hrtimers nor a
 	 * RTC related to auxiliary clocks for now.
@@ -3319,6 +3517,12 @@ static void aux_clock_enable(clockid_t id)
 	/* Mark it valid and set it live */
 	aux_tks->clock_valid =3D true;
 	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+
+	/*
+	 * Mark it active before tk_core.lock is dropped, so that any later
+	 * clocksource change rebinds it in tk_aux_update_clocksource().
+	 */
+	set_bit(id - CLOCK_AUX, &aux_timekeepers);
 }
=20
 static void aux_clock_disable(clockid_t id)
@@ -3351,7 +3555,6 @@ static ssize_t aux_clock_enable_store(struct kobject *k=
obj, struct kobj_attribut
=20
 	if (enable) {
 		aux_clock_enable(CLOCK_AUX + id);
-		set_bit(id, &aux_timekeepers);
 	} else {
 		aux_clock_disable(CLOCK_AUX + id);
 		clear_bit(id, &aux_timekeepers);
diff --git a/kernel/time/timer_list.c b/kernel/time/timer_list.c
index 0406bf4488e9..84275b6cd2c9 100644
--- a/kernel/time/timer_list.c
+++ b/kernel/time/timer_list.c
@@ -64,6 +64,8 @@ static void print_active_timers(struct seq_file *m, struct =
hrtimer_clock_base *b
 	unsigned long flags;
=20
 next_one:
+	if (m && seq_has_overflowed(m))
+		return;
 	i =3D 0;
=20
 	touch_nmi_watchdog();
diff --git a/kernel/time/timer_migration.c b/kernel/time/timer_migration.c
index f920e73fff51..dfa936bc485f 100644
--- a/kernel/time/timer_migration.c
+++ b/kernel/time/timer_migration.c
@@ -1195,7 +1195,6 @@ bool tmigr_requires_handle_remote(void)
 	if (tmigr_is_not_available(tmc))
 		return ret;
=20
-	data.now =3D get_jiffies_update(&jif);
 	data.childmask =3D tmc->groupmask;
 	data.firstexp =3D KTIME_MAX;
 	data.check =3D false;
@@ -1208,11 +1207,21 @@ bool tmigr_requires_handle_remote(void)
 	 * set only by the local CPU.
 	 */
 	if (!tmc->idle) {
+		/*
+		 * Bail out early when not the migrator, to avoid reading
+		 * jiffies_seq, which the timekeeper writes on every tick.
+		 */
+		if (!tmigr_check_migrator(tmc->tmgroup, data.childmask))
+			return false;
+
+		data.now =3D get_jiffies_update(&jif);
 		__walk_groups(&tmigr_requires_handle_remote_up, &data, tmc);
=20
 		return data.check;
 	}
=20
+	data.now =3D get_jiffies_update(&jif);
+
 	/*
 	 * When the CPU is idle, compare @tmc->wakeup with @data.now. The lock
 	 * is required on 32bit architectures to read the variable consistently
diff --git a/tools/testing/selftests/timers/.gitignore b/tools/testing/selfte=
sts/timers/.gitignore
index bb5326ff900b..ef56c8bbcc35 100644
--- a/tools/testing/selftests/timers/.gitignore
+++ b/tools/testing/selftests/timers/.gitignore
@@ -20,3 +20,4 @@ valid-adjtimex
 adjtick
 set-tz
 freq-step
+timerfd-tai
diff --git a/tools/testing/selftests/timers/Makefile b/tools/testing/selftest=
s/timers/Makefile
index 0e73a16874c4..7a978064e3fb 100644
--- a/tools/testing/selftests/timers/Makefile
+++ b/tools/testing/selftests/timers/Makefile
@@ -9,7 +9,7 @@ TEST_GEN_PROGS =3D posix_timers nanosleep nsleep-lat set-time=
r-lat mqueue-lat \
=20
 DESTRUCTIVE_TESTS =3D alarmtimer-suspend valid-adjtimex adjtick change_skew \
 		      skew_consistency clocksource-switch freq-step leap-a-day \
-		      leapcrash set-tai set-2038 set-tz
+		      leapcrash set-tai set-2038 set-tz timerfd-tai
=20
 TEST_GEN_PROGS_EXTENDED =3D $(DESTRUCTIVE_TESTS)
=20
diff --git a/tools/testing/selftests/timers/alarmtimer-suspend.c b/tools/test=
ing/selftests/timers/alarmtimer-suspend.c
index 120b3ce8b39e..c1d87cbfee27 100644
--- a/tools/testing/selftests/timers/alarmtimer-suspend.c
+++ b/tools/testing/selftests/timers/alarmtimer-suspend.c
@@ -60,8 +60,8 @@ void sigalarm(int signo)
 	delta_ns =3D timespec_sub(start_time, ts);
 	delta_ns -=3D NSEC_PER_SEC * SUSPEND_SECS * alarmcount;
=20
-	printf("ALARM(%i): %ld:%ld latency: %lld ns ", alarmcount, ts.tv_sec,
-							ts.tv_nsec, delta_ns);
+	printf("ALARM(%i): %lld:%ld latency: %lld ns ", alarmcount,
+	       (long long)ts.tv_sec, (long)ts.tv_nsec, delta_ns);
=20
 	if (delta_ns > UNREASONABLE_LAT) {
 		printf("[FAIL]\n");
@@ -103,8 +103,9 @@ int main(void)
 		}
=20
 		clock_gettime(alarm_clock_id, &start_time);
-		printf("Start time (%s): %ld:%ld\n", clock_name(alarm_clock_id),
-				start_time.tv_sec, start_time.tv_nsec);
+		printf("Start time (%s): %lld:%ld\n", clock_name(alarm_clock_id),
+				(long long)start_time.tv_sec,
+				(long)start_time.tv_nsec);
 		printf("Setting alarm for every %i seconds\n", SUSPEND_SECS);
 		its1.it_value =3D start_time;
 		its1.it_value.tv_sec +=3D SUSPEND_SECS;
diff --git a/tools/testing/selftests/timers/inconsistency-check.c b/tools/tes=
ting/selftests/timers/inconsistency-check.c
index d7982ac4bd18..e8012fed2280 100644
--- a/tools/testing/selftests/timers/inconsistency-check.c
+++ b/tools/testing/selftests/timers/inconsistency-check.c
@@ -86,8 +86,9 @@ int consistency_test(int clock_type, unsigned long seconds)
 			for (i =3D 0; i < CALLS_PER_LOOP; i++) {
 				if (i =3D=3D inconsistent)
 					ksft_print_msg("--------------------\n");
-				ksft_print_msg("%lu:%lu\n", list[i].tv_sec,
-							list[i].tv_nsec);
+				ksft_print_msg("%lld:%ld\n",
+					       (long long)list[i].tv_sec,
+					       (long)list[i].tv_nsec);
 				if (i =3D=3D inconsistent + 1)
 					ksft_print_msg("--------------------\n");
 			}
diff --git a/tools/testing/selftests/timers/leap-a-day.c b/tools/testing/self=
tests/timers/leap-a-day.c
index b93cb5714b37..e932e13071ed 100644
--- a/tools/testing/selftests/timers/leap-a-day.c
+++ b/tools/testing/selftests/timers/leap-a-day.c
@@ -139,20 +139,21 @@ void sigalarm(int signo)
 	ret =3D adjtimex(&tx);
=20
 	if (tx.time.tv_sec < next_leap) {
-		printf("Error: Early timer expiration! (Should be %ld)\n", next_leap);
+		printf("Error: Early timer expiration! (Should be %lld)\n",
+		       (long long)next_leap);
 		error_found =3D 1;
-		printf("adjtimex: %10ld sec + %6ld us (%i)\t%s\n",
-					tx.time.tv_sec,
-					tx.time.tv_usec,
+		printf("adjtimex: %10lld sec + %6lld us (%i)\t%s\n",
+					(long long)tx.time.tv_sec,
+					(long long)tx.time.tv_usec,
 					tx.tai,
 					time_state_str(ret));
 	}
 	if (ret !=3D TIME_WAIT) {
 		printf("Error: Timer seeing incorrect NTP state? (Should be TIME_WAIT)\n");
 		error_found =3D 1;
-		printf("adjtimex: %10ld sec + %6ld us (%i)\t%s\n",
-					tx.time.tv_sec,
-					tx.time.tv_usec,
+		printf("adjtimex: %10lld sec + %6lld us (%i)\t%s\n",
+					(long long)tx.time.tv_sec,
+					(long long)tx.time.tv_usec,
 					tx.tai,
 					time_state_str(ret));
 	}
@@ -291,7 +292,8 @@ int main(int argc, char **argv)
 		printf("Scheduling leap second for %s", ctime(&next_leap));
=20
 		/* Set up timer */
-		printf("Setting timer for %ld -  %s", next_leap, ctime(&next_leap));
+		printf("Setting timer for %lld -  %s", (long long)next_leap,
+		       ctime(&next_leap));
 		memset(&se, 0, sizeof(se));
 		se.sigev_notify =3D SIGEV_SIGNAL;
 		se.sigev_signo =3D signum;
@@ -339,17 +341,17 @@ int main(int argc, char **argv)
=20
 			if (tai_time) {
 				clock_gettime(CLOCK_TAI, &tai);
-				printf("%ld sec, %9ld ns\t%s\n",
-						tai.tv_sec,
-						tai.tv_nsec,
+				printf("%lld sec, %9ld ns\t%s\n",
+						(long long)tai.tv_sec,
+						(long)tai.tv_nsec,
 						time_state_str(ret));
 			} else {
 				ctime_r(&tx.time.tv_sec, buf);
 				buf[strlen(buf)-1] =3D 0; /*remove trailing\n */
=20
-				printf("%s + %6ld us (%i)\t%s\n",
+				printf("%s + %6lld us (%i)\t%s\n",
 						buf,
-						tx.time.tv_usec,
+						(long long)tx.time.tv_usec,
 						tx.tai,
 						time_state_str(ret));
 			}
diff --git a/tools/testing/selftests/timers/raw_skew.c b/tools/testing/selfte=
sts/timers/raw_skew.c
index dfca3e2d50d2..5f43b0319b2f 100644
--- a/tools/testing/selftests/timers/raw_skew.c
+++ b/tools/testing/selftests/timers/raw_skew.c
@@ -19,7 +19,9 @@
  *   GNU General Public License for more details.
  */
=20
+#include <errno.h>
 #include <stdio.h>
+#include <string.h>
 #include <unistd.h>
 #include <stdlib.h>
 #include <sys/time.h>
@@ -89,7 +91,7 @@ void get_monotonic_and_raw(struct timespec *mon, struct tim=
espec *raw)
=20
 int main(int argc, char **argv)
 {
-	struct timespec mon, raw, start, end;
+	struct timespec mon =3D {}, raw, start, end;
 	long long delta1, delta2, interval, eppm, ppm;
 	long tick_nom;
 	struct timex tx1, tx2;
@@ -102,7 +104,8 @@ int main(int argc, char **argv)
 	}
=20
 	tx1.modes =3D 0;
-	adjtimex(&tx1);
+	if (adjtimex(&tx1) < 0)
+		ksft_exit_skip("adjtimex failed: %s\n", strerror(errno));
 	get_monotonic_and_raw(&mon, &raw);
 	start =3D mon;
 	delta1 =3D diff_timespec(mon, raw);
@@ -117,7 +120,12 @@ int main(int argc, char **argv)
 	get_monotonic_and_raw(&mon, &raw);
 	end =3D mon;
 	tx2.modes =3D 0;
-	adjtimex(&tx2);
+	if (adjtimex(&tx2) < 0) {
+		int saved_errno =3D errno;
+
+		printf("\n");
+		ksft_exit_skip("adjtimex failed: %s\n", strerror(saved_errno));
+	}
 	delta2 =3D diff_timespec(mon, raw);
=20
 	interval =3D diff_timespec(start, end);
diff --git a/tools/testing/selftests/timers/rtcpie.c b/tools/testing/selftest=
s/timers/rtcpie.c
index 4ba42d198b7e..5d88c78e3bdb 100644
--- a/tools/testing/selftests/timers/rtcpie.c
+++ b/tools/testing/selftests/timers/rtcpie.c
@@ -111,8 +111,8 @@ int main(int argc, char **argv)
 			timersub(&end, &start, &diff);
 			if (diff.tv_sec > 0 ||
 			    diff.tv_usec > ((1000000L / tmp) * 1.10)) {
-				fprintf(stderr, "\nPIE delta error: %ld.%06ld should be close to 0.%06ld=
\n",
-				       diff.tv_sec, diff.tv_usec,
+				fprintf(stderr, "\nPIE delta error: %lld.%06lld should be close to 0.%06=
lu\n",
+				       (long long)diff.tv_sec, (long long)diff.tv_usec,
 				       (1000000L / tmp));
 				fflush(stdout);
 				exit(-1);
diff --git a/tools/testing/selftests/timers/threadtest.c b/tools/testing/self=
tests/timers/threadtest.c
index 60b8b21bf782..fbf5d4cd8079 100644
--- a/tools/testing/selftests/timers/threadtest.c
+++ b/tools/testing/selftests/timers/threadtest.c
@@ -63,7 +63,8 @@ void checklist(const struct timespec *list, int size)
 			for (j =3D 0; j < size; j++) {
 				if (j =3D=3D i)
 					printf("---------------\n");
-				printf("%lu:%lu\n", list[j].tv_sec, list[j].tv_nsec);
+				printf("%lld:%ld\n", (long long)list[j].tv_sec,
+				       (long)list[j].tv_nsec);
 				if (j =3D=3D i+1)
 					printf("---------------\n");
 			}
@@ -162,7 +163,8 @@ int main(int argc, char **argv)
 	start =3D time(0);
 	strftime(buf, 255, "%a, %d %b %Y %T %z", localtime(&start));
 	printf("%s\n", buf);
-	printf("Testing consistency with %i threads for %ld seconds: ", thread_coun=
t, runtime);
+	printf("Testing consistency with %i threads for %lld seconds: ",
+	       thread_count, (long long)runtime);
 	fflush(stdout);
=20
 	/* spawn */
diff --git a/tools/testing/selftests/timers/timerfd-tai.c b/tools/testing/sel=
ftests/timers/timerfd-tai.c
new file mode 100644
index 000000000000..803937d9e354
--- /dev/null
+++ b/tools/testing/selftests/timers/timerfd-tai.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for timerfd timers on CLOCK_TAI.
+ *
+ * The TFD_TIMER_CANCEL_ON_SET tests run on CLOCK_REALTIME too, because a
+ * change of the TAI offset has to cancel the timers on one clock but not on
+ * the other. They step CLOCK_REALTIME and change the TAI offset, and put bo=
th
+ * back afterwards.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <time.h>
+#include <unistd.h>
+#include <sys/timerfd.h>
+#include <sys/timex.h>
+
+#include "clock-helpers.h"
+#include "kselftest.h"
+
+static int tai_offset;
+
+static void set_tai_offset(int offset)
+{
+	struct timex tx =3D { .modes =3D ADJ_TAI, .constant =3D offset };
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex(ADJ_TAI)");
+}
+
+static void step_realtime(int sec)
+{
+	struct timex tx =3D { .modes =3D ADJ_SETOFFSET, .time.tv_sec =3D sec };
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex(ADJ_SETOFFSET)");
+}
+
+static long long timespec_to_ns(const struct timespec *ts)
+{
+	return ts->tv_sec * NSEC_PER_SEC + ts->tv_nsec;
+}
+
+static void check_expiry(void)
+{
+	struct pollfd pfd =3D { .events =3D POLLIN };
+	struct itimerspec its =3D {};
+	struct timespec now;
+	uint64_t ticks;
+	bool pass;
+
+	pfd.fd =3D timerfd_create(CLOCK_TAI, 0);
+	if (pfd.fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+
+	if (clock_gettime(CLOCK_TAI, &its.it_value))
+		ksft_exit_fail_perror("clock_gettime()");
+	its.it_value.tv_sec++;
+
+	if (timerfd_settime(pfd.fd, TFD_TIMER_ABSTIME, &its, NULL))
+		ksft_exit_fail_perror("timerfd_settime()");
+
+	pass =3D poll(&pfd, 1, 5 * MSEC_PER_SEC) =3D=3D 1 &&
+	       read(pfd.fd, &ticks, sizeof(ticks)) =3D=3D sizeof(ticks) && ticks =
=3D=3D 1;
+
+	if (clock_gettime(CLOCK_TAI, &now))
+		ksft_exit_fail_perror("clock_gettime()");
+	pass &=3D timespec_to_ns(&now) >=3D timespec_to_ns(&its.it_value);
+
+	close(pfd.fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(CLOCK_TAI));
+}
+
+/* Arm a timer which is too far away to expire while the test runs */
+static int arm_timer(clockid_t clockid)
+{
+	struct itimerspec its =3D {};
+	int fd;
+
+	fd =3D timerfd_create(clockid, TFD_NONBLOCK);
+	if (fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+
+	if (clock_gettime(clockid, &its.it_value))
+		ksft_exit_fail_perror("clock_gettime()");
+	its.it_value.tv_sec +=3D 3600;
+
+	if (timerfd_settime(fd, TFD_TIMER_ABSTIME | TFD_TIMER_CANCEL_ON_SET, &its, =
NULL))
+		ksft_exit_fail_perror("timerfd_settime()");
+
+	return fd;
+}
+
+/*
+ * A cancelled timer is readable and the read fails with ECANCELED. One which
+ * was left alone is not readable.
+ */
+static bool check_timer(int fd, bool cancelled)
+{
+	struct pollfd pfd =3D { .fd =3D fd, .events =3D POLLIN };
+	bool readable =3D poll(&pfd, 1, 0) =3D=3D 1;
+	uint64_t ticks;
+
+	if (readable !=3D cancelled)
+		return false;
+
+	if (read(fd, &ticks, sizeof(ticks)) >=3D 0)
+		return false;
+
+	return errno =3D=3D (cancelled ? ECANCELED : EAGAIN);
+}
+
+static void check_clock_step(clockid_t clockid)
+{
+	int fd =3D arm_timer(clockid);
+	bool pass;
+
+	/* CLOCK_TAI is stepped along with CLOCK_REALTIME */
+	step_realtime(1);
+	pass =3D check_timer(fd, true);
+	step_realtime(-1);
+	pass &=3D check_timer(fd, true);
+
+	/* Injecting no offset counts as setting the clock, but it moves nothing */
+	step_realtime(0);
+	pass &=3D check_timer(fd, false);
+
+	close(fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(clockid));
+}
+
+static void check_tai_offset(clockid_t clockid)
+{
+	/* The TAI offset only moves CLOCK_TAI */
+	bool cancelled =3D clockid =3D=3D CLOCK_TAI;
+	int fd =3D arm_timer(clockid);
+	bool pass;
+
+	set_tai_offset(tai_offset + 1);
+	pass =3D check_timer(fd, cancelled);
+	set_tai_offset(tai_offset);
+	pass &=3D check_timer(fd, cancelled);
+
+	close(fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(clockid));
+}
+
+int main(void)
+{
+	struct timex tx =3D {};
+	int fd;
+
+	ksft_print_header();
+
+	fd =3D timerfd_create(CLOCK_TAI, 0);
+	if (fd < 0 && errno =3D=3D EINVAL)
+		ksft_exit_skip("timerfd does not support CLOCK_TAI\n");
+	if (fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+	close(fd);
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex()");
+	tai_offset =3D tx.tai;
+
+	/* Setting the TAI offset to what it already is only checks permissions */
+	tx.modes =3D ADJ_TAI;
+	tx.constant =3D tai_offset;
+	if (adjtimex(&tx) < 0 && errno =3D=3D EPERM)
+		ksft_exit_skip("Changing the clocks needs CAP_SYS_TIME\n");
+
+	ksft_set_plan(5);
+
+	check_expiry();
+	check_clock_step(CLOCK_REALTIME);
+	check_clock_step(CLOCK_TAI);
+	check_tai_offset(CLOCK_REALTIME);
+	check_tai_offset(CLOCK_TAI);
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/timers/valid-adjtimex.c b/tools/testing/=
selftests/timers/valid-adjtimex.c
index f641d5fb0902..c666a327d058 100644
--- a/tools/testing/selftests/timers/valid-adjtimex.c
+++ b/tools/testing/selftests/timers/valid-adjtimex.c
@@ -136,8 +136,8 @@ int validate_freq(void)
 		tx.modes =3D 0;
 		ret =3D adjtimex(&tx);
 		if (tx.freq !=3D valid_freq[i]) {
-			printf("Warning: freq value %ld not what we set it (%ld)!\n",
-					tx.freq, valid_freq[i]);
+			printf("Warning: freq value %lld not what we set it (%ld)!\n",
+					(long long)tx.freq, valid_freq[i]);
 		}
 	}
 	for (i =3D 0; i < NUM_FREQ_OUTOFRANGE; i++) {
@@ -156,8 +156,8 @@ int validate_freq(void)
 		ret =3D adjtimex(&tx);
 		if (tx.freq =3D=3D outofrange_freq[i]) {
 			printf("[FAIL]\n");
-			printf("ERROR: out of range value %ld actually set!\n",
-					tx.freq);
+			printf("ERROR: out of range value %lld actually set!\n",
+					(long long)tx.freq);
 			pass =3D -1;
 			goto out;
 		}
@@ -218,7 +218,8 @@ int set_offset(long long offset, int use_nano)
=20
 	ret =3D clock_adjtime(CLOCK_REALTIME, &tmx);
 	if (ret < 0) {
-		printf("(sec: %ld  usec: %ld) ", tmx.time.tv_sec, tmx.time.tv_usec);
+		printf("(sec: %lld  usec: %lld) ", (long long)tmx.time.tv_sec,
+		       (long long)tmx.time.tv_usec);
 		printf("[FAIL]\n");
 		return -1;
 	}
@@ -238,7 +239,8 @@ int set_bad_offset(long sec, long usec, int use_nano)
 	tmx.time.tv_usec =3D usec;
 	ret =3D clock_adjtime(CLOCK_REALTIME, &tmx);
 	if (ret >=3D 0) {
-		printf("Invalid (sec: %ld  usec: %ld) did not fail! ", tmx.time.tv_sec, tm=
x.time.tv_usec);
+		printf("Invalid (sec: %lld  usec: %lld) did not fail! ",
+		       (long long)tmx.time.tv_sec, (long long)tmx.time.tv_usec);
 		printf("[FAIL]\n");
 		return -1;
 	}

