Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026292;
	b=OE4ZqU0q+K0ALk3Xph3s1Rqh/612hOFHwtGW5zS36CBvLARJHueILAJ2BMjuJYN/KCxl
	 N9APWKu2RUPM+KjCJrk6JJFpZA8Jjt7tc/k7cPxK+Nl5YjFb4whqUmdxRLEEz32qk6cwU
	 pJEY72LCqD6Kt9SKXPu6UgooHq9Mg/C+mP3j06B1P/oWtJtOSAA0HwmMNeI90t4+unBa9
	 gxCpbPp8+3IIN1MOAUo4fnfhbnK37KZkibEj2elIS7QVvfg9Zn+hDBQNlcfkSsZsYz55y
	 C443UkGxDrwQwkmVlQliCalZC39z4fcMKBZcoQzdnuMgkYcNNh7hPEQdEfY/pKYxe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LF1p8Yo4g3ruvqk1atOgvTdRA/0aGkQ7TKicEs569wM=;
	b=yK8tuilAeD4ISHHmnvweuyJ42pt69CHUInpkqmGj6EUAxPP+4uEr+Pd74CS72REFRJDA
	 KM28rK596p5fLI9Z5S4nAh7RvgARqd2fFaFSzkMdWD3wvFplCMtYruc2/RI7QVz99cUf6
	 TnU/IfkSzvLG8hebOLp8f/OUrymdehJx1c8qHg1wRvC/SBR3GmIAwgorgRYxmU+ZeXwDl
	 yp2GXiwUuaL0Y9fKLA5Qcot7JoFKiSad2rta+o0HKc2MdJuwf118nk9SatuJu2mI0S12m
	 EZNojiQFNufA17F0LkA4wqCM73jiGGYvJSHxNz1BFvlemUq80QpqrI+uZ9BXiTUhEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT2ymvS6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78657606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78657606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT2ymvS6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so17427095e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026290; x=1798631090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LF1p8Yo4g3ruvqk1atOgvTdRA/0aGkQ7TKicEs569wM=;
        b=uT2ymvS6fqEjnKtHILzH/ZvVI3BvHa7dz/cJIYgzx8F2eA6icvi05VbUSpstZpWm0w
         FuB23KzEeLG5prmPbDkGpSJsuF9jJJHUtgt5ifvukBjMi4n4Pb/7L7u6lvbMTv8SFjG+
         5J3n9M+ypc7+kpF9h11rdMg7uec652KCtxACgn4IXalsaWX32nO9ZgTk5kNJxs6mCgMe
         /4AZacu/Oam07arhu2D2cMkXMzhT4otOfNWOroRprW8cFXfIC//h5HbSxj6EAk10zCKN
         J4WSc1cC30iccj7dkZusoNHHNPxPogoW5oAFSjLyUUSoq6xceMi7jQpN6GgSwRmVRUSH
         q5yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026290; x=1798631090;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LF1p8Yo4g3ruvqk1atOgvTdRA/0aGkQ7TKicEs569wM=;
        b=vrBjHP09YV8aq6vGV2PzpuSYq7SgXhpwYb+roRRzgUo//1Wns3ONgOIjsiBCjov/nQ
         kBx4rcM+CW4F22RNKx5/wYXmpzaLrOsg2vPX/EqLA6gu9jVz17j6bCjuhFAgG6sUwqZf
         0TpY1GpKIzCt/D5ZUb+jRpr36sJN4jhJu7YP4uhYewZij7xRvtGrH0o1Ma8FF7mDoyuc
         P9mUvOT5uZSlncoMbKi+WR7CU3x36Xyp74OtT522I8Z7zmAS38gokyNsQedUy2ZtVZ/O
         Y2xoYLq+YRWxrlQC2krI5Nz/HX0jl8SkdbQddgQOQUyK2phmp6aRxqw6kExEbFi6knkX
         AegA==
X-Forwarded-Encrypted: i=1; AL+hErHVWgHS3WQ9LEhKhk4ddg3EUjmBvutTrA/3llnuRDlXLIbPLoS/dEDBUXyjMzY97bsisa8A+uEyWMLGExw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4KnNNRVqIYR5Pa39SpuNNuODwxk2FRIy6qUpZ9E4Xel2EiWal
	1NVvpJ4Rjnny/P7a0jBIXCdR1CUq221GtCSRYcFFNa15jPNxMXBEyjXK
X-Gm-Gg: AZFdTZfBlo93JH/lilD4xRk8se91/zZemCtZiHpUeyOAkw6uDqtY0w23IO3nyErO8ZM
	sj94co0s4qFyOzhzeP6bYGteorpB/9HhNyn85T30l4Z2yeRjAymryStbg5QImujtLum8+IDQgRw
	MGAAZcin6jYADgceewdSRWSJ3ldRY2dtlMrKirNn8sTDqPWf51yP3u0glCYGH7JqGD75/DchGSI
	aqrgtqqtqIgxA+sOiStHQsIpESZlCqUBwbcSgdlukGGj+pt4/6xXaIToFw4EJZwNCluhJYfvWyR
	msA0TVCzS280ZBHmJi01PTrGT7ljtqn3zFjGDtYTADGMQdvcc33rZNMbhS/Li0iVAbCTz434iul
	nYUhzrG4M7XzlshPZp8Pg+ax2Vr7YtSxRBSSnhUjIDMOHvA/4ozSbYzkYbx0GWTJ21HI/y8yclw
	DN9rDRRo8r3zBXQQbPBAjzTVQ37tcs/hFq2SxCuU99ma1ftnpvvT66DAjKw9pPJs1WYZE622y4g
	uWfrNNxuh4xeXVvZcnLWIxKgZl351XTkC58Xr834koEMA3omMBqn8oVVS/Y0mNbgXRB5HM58xs7
	UsPPo3zHVL1ccHnhILypUvZaEbs4jaAyZrAxODTS8kuXHhszpoqpltpTlmA589JW2W5BtGhFZ7j
	wcxOjifluCUngAOqsO/w=
X-Received: by 2002:a05:600c:3554:b0:4bd:a1a6:70e1 with SMTP id 5b1f17b1804b1-4bdcf8aa2f5mr104890215e9.12.1798026289551;
        Wed, 23 Dec 2026 03:44:49 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm220995825e9.10.2026.12.23.03.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:44:49 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Wed, 23 Dec 2026 13:44:30 +0200
Message-ID: <cover.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GLINK interrupt is not suspended, so PMIC GLINK clients receive
notifications while devices are suspended and can access suspended
hardware (hit on X Elite [1], SM8850 [2] and SM8750 [3]).
Commit c7c56b6ec077 ("soc: qcom: pmic_glink: Fix device access from
worker during suspend") fixed altmode as a stop-gap and left queueing
and wakeup filtering in pmic_glink for later.

- Patch 1 clears connector state in ucsi_unregister() and serializes
  all ucsi->ntfy and ucsi->connector updates under ntfy_lock.
- Patch 2 disables notifications after unregistering connectors.
- Patch 3 makes ucsi_glink handle a remote restart before register_work
  runs.
- Patch 4 delivers notifications and service state changes from
  system_freezable_wq, keeping synchronous responses immediate via a
  client response filter. Other clients with the same owner (altmode on
  SC8180X) still get such a message in order.
- Patch 5 reports wakeup events on behalf of wakeup-enabled clients.
- Patch 6 enables wakeup for ucsi_glink [4] and reports connector
  changes that arrive during a command from notify_work, where CCI is
  known.
- Patch 7 makes qcom_battmgr wakeup-capable for charger changes
  (disabled by default) with devm cleanup on unbind.

Based on next-20261221. The patches build on each other across both
subsystems, so this is best merged through the Qualcomm SoC tree with
USB Type-C and power supply acks. PMIC GIO [5] and RTC [6] notifications
are also held back.

Not covered:
- Client work queued right before suspend, or by a message that the
  response filter accepts, can still overlap device suspend. Mingxuan
  Guo's report on SM8475 [9] may be this case. A separate UCSI series on
  top of this one moves the connector work and the delayed partner tasks
  to freezable workqueues.
- As Iván Ezequiel Rodriguez pointed out [10], ucsi_yoga_c630 reads
  ucsi->connector[0].port without ntfy_lock, and its notifier stays
  registered during ucsi_unregister(). That is not new and I cannot test
  it, so it is not changed here.
- When ucsi_glink is unbound, notify_work is disabled before
  ucsi_unregister(), so a command in flight at that point still has to
  time out. That is not new either.

Overlap: Zhendong Liu sent a patch resetting connector state in
ucsi_unregister() without a lock [7]; for ucsi_glink a concurrent
notification raced with ucsi_unregister() in 5/5 runs with an injected
delay without ntfy_lock and 0/5 with it. Jameson Thies's v2 [8] enables
notifications before registering connectors; patch 1 guards both ntfy
and ucsi->connector under ntfy_lock. Both authors are Cc'd.

Tested on OnePlus Pad 3 (SM8750, s2idle only) with this and the UCSI
series mentioned above applied to a 7.4-rc6 based tree plus debug hooks.
These runs predate the last changes to patches 1 and 6:
- 67 suspend cycles completed without a reset. Suspend was aborted only
  in the runs that were meant to do that. During 40 of the cycles UCSI
  did not answer, left over from the run without the response filter.
- Unplugging and plugging in the cable during suspend: the system woke
  up and the port state was right (2x each).
- Simulated remote restarts (DOWN+UP, back-to-back DOWN+UP+DOWN+UP, and
  DOWN+UP+DOWN with a late UP): the clients ended up in the right state
  and the next suspend worked.
- A UCSI command sent while suspending with no connector change pending
  completes in 1-3 ms and does not abort suspend, neither with nor
  without the wakeup_count protocol. A connector change injected into
  CCI during the command does. Without the response filter the command
  times out after 10 s, suspend is aborted and later UCSI commands fail
  too (3/3).
- ucsi_resume() called while the connectors are unregistered does not
  queue resume_work (10/10).
- The wakeup source stays active when another notification is queued
  while a connector change is reported (2/2).
With the code of this version, on the same setup:
- 22 suspend cycles completed, without a reset and without an aborted
  suspend. Unplugging (2x) and plugging in (1x) the cable during suspend
  worked, and so did the checks above that I repeated.
- A ucsi_init() that is made to fail with connector work queued: the
  work is canceled, the retry succeeds and the next connector change is
  handled (2/2). If EVENT_PENDING is not cleared, that change is ignored.
- The wakeup source becomes active when a notification arrives while
  notify_work is still queued for a command (3/3, before the change 0/3).
- Unloading ucsi_glink right after a notification and loading it again
  (2x).
Not tested on hardware: queueing a response for the other clients in
patch 4 (SC8180X, which I do not have), and a ucsi_init() that fails
while resume_work is running. That only ran on UML with a fake PPM:
there is a NULL pointer dereference in ucsi_resume_work() without
patch 1 and none with it. Without a forced failure, I got connector work
queued at that point only on UML, with frozen workqueues and without
CONFIG_POWER_SUPPLY; with it the retry fails before that.

v3 was also tested for resets: 5/5 unplugs in s2idle reset the SoC
without the series, 0/10 unplugs and plugs with it. A real ADSP stop
resets the SoC on this setup with or without the series.

Changes since v3:
- Rebased onto next-20261221.
- Patch 1: update Fixes: to c1b0bc2dabfa ("usb: typec: Add support for
  UCSI interface") per Heikki Krogerus's feedback on [7]; protect
  ucsi->ntfy reads in ucsi_role_cmd() and ucsi_resume_work() under
  ntfy_lock and guard ucsi->connector updates in ucsi_init() /
  err_unregister (Sashiko v3 review); clear ucsi->ntfy before canceling
  resume_work and check it in ucsi_resume(), so that cros_ec_ucsi cannot
  queue resume_work again during unregister or after a failed
  ucsi_init(); cancel the connector work and clear EVENT_PENDING after a
  failed ucsi_init(); dropped Iván Ezequiel Rodriguez's Reviewed-by due
  to code changes.
- Patch 2: added Fixes: 74ce3e412748 trailer; code unchanged, kept
  Iván Ezequiel Rodriguez's Reviewed-by.
- Patch 3: collected Konrad Dybcio's Reviewed-by; code unchanged.
- Patch 4: embed state-change nodes so state transitions cannot fail
  under OOM (and drop queued UP when DOWN arrives so DOWN->UP->DOWN
  collapses cleanly), allocate new notification before evicting the
  oldest, and add pmic_glink_client_set_response_filter() so in-flight
  synchronous requests in ucsi_glink and qcom_battmgr cannot stall when
  the freezable workqueue freezes (Sashiko v3 review). Only the client
  that waits gets the response immediately.
- Patches 5-7: replace direct <linux/pm_wakeup.h> include with
  <linux/device.h> and <linux/suspend.h> (Sashiko v3 review).
- Patch 5: dropped Joonhoe Kim's Tested-by due to code changes.
- Patch 6: hold ucsi->dev wakeup source from pmic_glink_ucsi_callback()
  until notify_work completes (Sashiko v3 review); notifications
  that pass the response filter do not hold it, notify_work reports a
  wakeup event for them if CCI has a connector change; dropped Joonhoe
  Kim's Tested-by due to code changes.
- Patch 7: drop the unverified SC8280XP/X1E80100 variant exclusion per
  Sebastian Reichel's question, and register devm cleanup calling
  device_init_wakeup(dev, false) before allocating the pmic_glink
  client so unbind leaves no stale wakeup state (Sashiko v3 review);
  dropped Joonhoe Kim's Tested-by due to code changes.
- Link to v3: https://lore.kernel.org/all/20261211161608.1773-1-tvlad744@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261129134442.579-1-tvlad744@gmail.com/
- Link to RFC v1: https://lore.kernel.org/all/20261022164151.592-1-tvlad744@gmail.com/

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/20250205-ucsi-schedule-conn-worker-on-freezable-wq-v1-1-107d1356b77b@linaro.org/
[2] https://lore.kernel.org/all/20261020132432.998-1-26rote@gmail.com/
[3] https://lore.kernel.org/all/20261111090122.134-1-tvlad744@gmail.com/
[4] https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com/
[6] https://lore.kernel.org/all/20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com/
[7] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com/
[8] https://lore.kernel.org/all/20261204012637.2469388-1-jthies@google.com/
[9] https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
[10] https://lore.kernel.org/all/20261211162758.2939006-1-ivanrwcm25@gmail.com/

Vladyslav Tymoshchuk (7):
  usb: typec: ucsi: Clear the connector state on unregister
  usb: typec: ucsi: Disable notifications after unregistering the
    connectors
  usb: typec: ucsi: glink: Handle a restart of the remote before the
    work runs
  soc: qcom: pmic_glink: Deliver notifications from a freezable
    workqueue
  soc: qcom: pmic_glink: Report wakeup events on behalf of clients
  usb: typec: ucsi: glink: Wake up the system on connector changes
  power: supply: qcom_battmgr: Allow charger changes to wake up the
    system

 drivers/power/supply/qcom_battmgr.c |  36 +++
 drivers/soc/qcom/pmic_glink.c       | 368 ++++++++++++++++++++++++++--
 drivers/usb/typec/ucsi/ucsi.c       |  75 ++++--
 drivers/usb/typec/ucsi/ucsi.h       |   3 +
 drivers/usb/typec/ucsi/ucsi_glink.c |  89 ++++++-
 include/linux/soc/qcom/pmic_glink.h |   4 +
 6 files changed, 527 insertions(+), 48 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

