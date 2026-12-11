Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005779;
	b=OzExaGilw4t7Z0/OKFoJauXViX65elgAnZEs3pQoXVFTnuE33+svOhWi1xpVhnp5Tyfj
	 4KfK7jxqbWt3gsfU6X7LOuxQq48GPgE7Az2AhAYGuAmTdds3uiK9xBNtQyOnIcjsxVrBN
	 LslWUaxn/2IiNVGeeZB7WWv/2hdmNf+s592a0BYqnLizoZGIV2HQ67deLSlsogjzCi9O1
	 cj6SDbVD7M3Bx0dvG/kVUelFiWJTW/JGKEXwdoiZ0lCXV0iqIa5amurJtjTdhPuxQZmA7
	 94K1y61XIzwSf0UeKsmLc/oXuu95fBpMIl+nMFm4pkAjZnWfhFnkCqHVG7jbgTCSCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
	b=iHUgqzmol9k8HOE3xdy++MPUA0YeeTaxJ86mBo8ue/j1AQ9ZHX6v8hWoEw1jUEIvQ8NX
	 pBlIE9+atVMoTSejWg7STKYoRJ9L7LV1mdexlyPIhEjr5lU3E4eqx8RJXptscE3TH/QTJ
	 aQJQSm363tFXH2MZLfMPnzs/SfcGDuDvMGzsQWYr4wfTT3g2wzmfMHMnOOHl99BaJH4yu
	 cxsFWKjF5C/m9oyPViEMA3xcvaqhf0M2+hd0lQcmll1fTNLkWjNmeedwdNCFnxAVQTomF
	 Cpv3JTc3k0VeoxunoNW9Etjkl7ZII4Wxf6QMVptYPksgtkIw90fgGiWLWDOErHVDybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMuYFzwQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6B7606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMuYFzwQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso552627f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005777; x=1797610577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
        b=lMuYFzwQg+42e87RKAtrghWQ98POBOJs7dlNl0vkeRGsoooeziBqm0N4Opvr0g0dtd
         vIyHWKRdL+aBDXU40eyDVYKMURbDt9T2B3bg3GfgpUvF5CzcqzoNptx3VXHW87RB5LeI
         6HZQwR1cMjz+NuRq4//AT3zIHmDyHDpLoP5svT2KIO4DRExzDgBJ9IqmfmyHP3hLPqNi
         Tty7iU76nv+mhBavmROJVtF6gJdUOJukZfbG4rckjaG/vU9oOYrXr1hRVun2RcPRwUXy
         GsUmsFOmc/LgZccTVysvIZd8Yh+ssgvZPe0KI3KJhv7BYfX79DnSn+vl/nMEJ3XuUm6t
         G0FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005777; x=1797610577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
        b=AiXkJmks8N/SKAY4ULgrmLp8BYr56Mns07Wwb5/9yd2x/HwP20/Y7foXNI8XrMGxEo
         WBdJKKV3vUT+tbM2ZcHq3YD51/cs/Z/eGnLli0mOwBTdTcfs7cPK6J5DJP65WiY6SfW9
         AJuuj4W74zWAzRYr7OF/MGrmzpAIA6W85acfMVvxp2wQbUpwe7AQaLTkqEfhhhx+A3LJ
         fGnSuIjekeRf/fcUg6RpIh57Ullek/pfLXtxoy26ejF5DgH3aSaQI1hb7ANkiV9BAFly
         pr4c7HCNQ+PZtxLPtB0ND1fsBKbkbU80jG0Si1OD7/vbzpkuFdwVlnSouDWZOn0BRhDT
         yHDg==
X-Forwarded-Encrypted: i=1; AL+hErGoPLIGHL2EjQr6jz7w46tA2JrIczPW+u+SaZioGYaMQeFSx7t41dUse3i/5w1SOoXtWIJvrsTLcc7+OPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J0/YlOeCobHWQPxUUQxo4IZD7V+yVJsdGzhkVDocPvvoA2Sa/
	5a38sCg4TbEzea7cS0HGY58gbFXX0ci5aS8eytL+1OG3PFmtxE+cEf9I
X-Gm-Gg: AZFdTZfKtthvjrEXefu4BDfiWvuFv5CO/qdT0astt88sPokx/wBNAQjfapinlvM1dvZ
	b5PVw8HPutRi4EAxgufXVw6j0zJSNWPKbdOkH99vnmsZXcxzErL7z9t6Jd7Mks9jxkPc80I6yf8
	glBq9TEmSijAra9nb/0NE0r5IqvL8T+8Iich60RpkOVPZREl9Lu8V5fTtaEsDaLgfof8h0UOQWP
	8Vd/lLWlSBsx6Fo67IcSLWyZ86PMNSGHEkHc79v998tKiNvtlPjqkByQlG6JYmporfLHNsndytc
	uDTR+d9z7UF4Dx4sBH0Ox3OELP1iaWtQd5jQbu6gKRuK92XyJnDIKkjuGUbUv9RIjVquYvJ5hPA
	snialCrGqNd9UmHworNviLWVf6UeIy28mAayNVKSPL4m4AlSOv+FT1GJV5RSqiGNORurRnOqf4Y
	MLzj2+9O33rCIRWfqvdNc116RHdPjCmlo2CkTW9Vf5QazeP9yl5fA9eM1kbxHnOVfLdL1S48Qpb
	G1f8b4Bpj/iQuoOYpcYqP0+rnBt1yTeTrUBAbu2KLyH/tMioq2uBsSwkgoaE9K2A4VKpIQSEz6q
	udNNHwHk/xrBP4xF2uCSOG9tUPH5rUNVam/cfIq6NXUR475ECQOV5kXuT0zyXTd+M1UnBAwqSg=
	=
X-Received: by 2002:a05:600c:1382:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc2c9608aemr41499995e9.17.1797005777178;
        Fri, 11 Dec 2026 08:16:17 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm46153285e9.0.2026.12.11.08.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Fri, 11 Dec 2026 18:16:01 +0200
Message-ID: <20261211161608.1773-1-tvlad744@gmail.com>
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
Content-Transfer-Encoding: 8bit

The GLINK interrupt is not suspended, so PMIC GLINK clients receive
notifications while devices are suspended and can access suspended
hardware (hit on X Elite [1], SM8850 [2] and SM8750 [3]). Commit
c7c56b6ec077 ("soc: qcom: pmic_glink: Fix device access from worker
during suspend") fixed altmode as a stop-gap and left queueing and
wakeup filtering in pmic_glink for later.

- Patch 1 clears connector state in ucsi_unregister() and serializes
  ucsi_connector_change() with ntfy/connector updates.
- Patch 2 disables notifications after unregistering connectors.
- Patch 3 makes ucsi_glink handle a remote restart before register_work
  runs.
- Patch 4 delivers notifications and service state changes from
  system_freezable_wq.
- Patch 5 reports wakeup events on behalf of wakeup-enabled clients.
- Patch 6 enables wakeup for ucsi_glink [4].
- Patch 7 makes qcom_battmgr wakeup-capable for charger changes
  (disabled by default).

Based on next-20261127. Patches 6-7 depend on 5 and patch 3 depends on
1, so this is best merged through the Qualcomm SoC tree with USB Type-C
acks. Not covered: client work queued right before suspend can still
overlap device suspend. PMIC GIO [5] and RTC [6] notifications are also
held back.

Overlap: Zhendong Liu sent a patch resetting connector state in
ucsi_unregister() without a lock [7]; for ucsi_glink a concurrent
notification raced with ucsi_unregister() in 5/5 runs with an injected
delay without ntfy_lock and 0/5 with it. Jameson Thies's v2 [8] enables
notifications before registering connectors; patch 1 guards both ntfy
and ucsi->connector under ntfy_lock. Both authors are Cc'd.

Tested on OnePlus Pad 3 (SM8750, 7.3-rc5 based tree): s2idle unplug 6x /
plug 4x with no reset (vs 5/5 resets without). Simulated back-to-back
DOWN+UP restarts on the updated patches 1-3: 5/5 + 2/2 mid-unregister
DOWN+UP (single re-register each, ret=0, 0 errors), plus earlier 5/5 vs
0/5 race and unregister-timeout checks for patches 1-2. Real ADSP stop
resets the SoC on this setup with or without the series.

Changes since v2:
- New patches 1-2: reset ucsi_unregister() state under ntfy_lock and
  disable notifications after unregistering connectors (Sashiko; prior
  clear proposal in [9]).
- Patch 3 (was 1): re-read pd_running and clear pd_restarted after
  ucsi_unregister(), check ucsi_register() return, fix Fixes tag
  (Sashiko); dropped Konrad's Reviewed-by from v2 due to these changes.
- Patch 7 (was 5): also cover QCOM_BATTMGR_TAOYAO (Sashiko).
- Patches 4-7: add Tested-by from Joonhoe Kim [10] (patches 4-6
  unchanged; patch 7 unchanged for SM8550).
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
[9] https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.com/
[10] https://lore.kernel.org/all/20261129232907.451-1-26rote@gmail.com/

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

 drivers/power/supply/qcom_battmgr.c |  22 +++
 drivers/soc/qcom/pmic_glink.c       | 272 +++++++++++++++++++++++++---
 drivers/usb/typec/ucsi/ucsi.c       |  39 ++--
 drivers/usb/typec/ucsi/ucsi.h       |   3 +
 drivers/usb/typec/ucsi/ucsi_glink.c |  33 +++-
 include/linux/soc/qcom/pmic_glink.h |   2 +
 6 files changed, 332 insertions(+), 39 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

