Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955217;
	b=i+1AyVx0zTdT7T47opFbAEpW9aTHPyRRUHJTOMV3a73nt76vhr6ajjeqfiz6umVkNjai
	 vsoaC4tVEBueTJKlSstCGvJlcY2EYZbEtq1Fb8bCPVbngexTUJUmxJJ+qU9dekKB+NjlE
	 1H1+tn4fgnj6P97FwwIpoRP3Q8DEkV+P6kijUXjcy88gq6o5AYM9/4wWqeBcdtA/fQ7eb
	 y4s8YYahPz5RaDvqVt8T7ybOuqWIiRh/aGES+xCHS4eGfdFbHoTKzRAnrcBTt0KzrtEFb
	 8RgE0KbLW59JipfGVkT0i5tNjokKcigOOg/bCPAuejdOEXaw+fBeYMpCgTm0W1pl9sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
	b=qZA9qGljTAcBiiPQZ+NohtbjkZDTHeld2AafE6NTw0GHJsOE9SahFFfu0C02ZDHsmS9x
	 LTPQw5IAAer8ZHUOsay4/3HPzMgjHFb8cKO3xeC3sFUbY/EkAd3gyQaAXUx73K3oyDNIt
	 z+eDxpQEkAaucrFoXt2GLGXtxlDzuyuXpzLfiBJOlKNxAMESCMGkaK18PrUyjyUGPd6yh
	 3C++D1xjNKZvBd7wReW0kHetJoLmLvVjA4TFa8aBhsG7b4e/R4xa6hq0t4VLghzv2j+xr
	 x9//fFnpSkJKKXqDBEZ36q8l1v0SvACMJcCin7mUqva0glBsSc7mEGNONZVPefkQ1Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyms7BK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC92E606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC92E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyms7BK8
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b0d330acfso6989899eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955216; cv=none;
        d=google.com; s=arc-20260327;
        b=Ao3VufbOSBZtTi05Glxy60+mswXl+ym2zDRjbiODLRr97P6K+dxlTyR9yvCRN/FZWa
         WzbDxoER0xUcFQefQacYukVjY0XfXJmEPKJbE89PIZH7m3e/bVSsp/+puyubm3vOkzmb
         1RgsbRwPUiJrE+f32Eorxtrc0OzGFOy72kBO2BFldqYC/YNDAx/TJyd3+xWL5PWRQklR
         Oi3/wA3TRTY6L/gxBfxH0h4oJgJ65xuJiXNfz7NwouJAjJJOG8YaEicQ9CNaKD6vDORx
         pYGJwExyVMuDWGIaXrtd+PjzxmYYTFjeRWAJ+cPxi2LyNZW4agQyUb87XWVSTFUG4LIl
         qmsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        fh=gCq99vzWhDb+p0YdfvehRRLhUQ9xNH6ncvpEDzxjeAQ=;
        b=YfPMkb52mECXF/e/Psr6FJwJTmmy2H2PDqz1RicGT8uxczKwbls4t/Ci/ipkcVDrlX
         eUxVPnvyXZkHWaDPIPeHcjLjfXzklXnDnCIC6nnHgYd5QVmJ6TwQxZxAhAJhd2jwcrHl
         +CmSLP/uLW3HrXBNW5Ka4ytv3jTKGRSqncbE++nxxlQpH6AV7MLjrPxZJwop94Rsep25
         fzwHZsWupgYwMq62/zFIC3OZ2/xa9LGoPB36lNJkBUvgE57HLUrM5oxTHMYFQx6z6WT5
         EZDFWBCLAwtB9/oFKnDZMhwtRXqxQlWPwa39E5AaiQvU0DAk/g+yTODiKYsnmhduaQSZ
         67aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795955216; x=1796560016; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=lyms7BK8/1PgUDIBDBWiREvH7eh7YlmTjfq23ddTFNsJVLkiTWt9Xu7TCAuLHfs445
         0ishITB9SVL3rW7TgpHNOOCQAC8bJv+iF/sFjCDaVk0YKLHT2K+6vykmQO9LIvSkoHh/
         8N3Q8p/YfWr2mbrADUtN/6lbPBhZGK+fMG9N4OEhcAJnsaVqUDxiRfZMRvKdXmvIibrT
         2BHsENwXP52TTLY49JRBVuyHLD41g74vxMmV/27kdexXxH6/M6Zid5juyfEipWxwdLZ2
         TWFMjCaS/fTuHALKlmy3Sox7DMbmrUJMEuwrmhd8dDesuLc2koYS2DiMgtjhV/BYq4dq
         6Kvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955216; x=1796560016;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=a5KZL8DE1ziyVPIa7a4uXkCeAZ1n9R7u3v1jzFPM6DwhU/u3wGlvkoDuXRjl1tgovx
         CKHAuLm+iw+bCMWJr8062h2hQ92uI/EnJmcnqGKuq/LcTYI3Wzkm2uDIZqDrR+HSfgxM
         L3FwpkFUWg620JirKaEyc1BvY/r07E7UtZ19UpcaW8ULpfKDcb/H76QMWG8J8ojFHTZH
         BHi8GtRUXDZ2feHbf6WNUZ3g8L3dvHO6/TI84wO8u51JCtm7YiguJqFTxZOeP68+wHBG
         TUtFJ50khitP69dqqmffSs7UqsKPpwKxcDCo/r1xST5Zj8tMvcUS7QqEzdb/Rbp79Nse
         ppjw==
X-Forwarded-Encrypted: i=1; AL+hErGTzTuF76TRksNL5s2ys/UFfwD1BMDxYUBuQQOEORgyDraQ0spk+IDY5E81MN3ii/EP/TcFCTZS0QNoXrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OTY1N32IT/YPs/WlcblNCqyvn8lsI9wRZRzs16Uvs/lLpxHrO
	aT4RXHhClV9ETkePz+InJJxjGHhDOpY6g3fRoMttmSv9pQjd4SZBUjRO0sCWO/MRDN9P2dIcm2Y
	hznbf8x5NCzMrJbWRHxqfnkKznu2ZvdM=
X-Gm-Gg: AZFdTZdh2hCoz7KSqW7Y/238hDPLs7uvXdrvVBYneRGxMoYG0hNXOZNioMivq703NPU
	eb0VypQki+jAEevknZ0aJE1Kqb9sytO6xsjm2Dpe1nTmQjxh8QvSGdGrQMkVToSkV0a3yWS5aib
	fw+3LSFrDmhLnL/6g1WssMmHSLEeaWiNSSSdF1jhQuaULmN7WBSpOPc4gINSMR72HdoljTl3P1a
	LUGGvrWhjwipx5HOuOQP2+y1SNfKF6g+IoXiEcey8l0NmWLya447vX+PtWHW1Ng+hJi/CBAhHrm
	9Aa4AH9PHoZaTFDxoFb3bnyALyUsxKBC1AcJjbyhwzOCJyvQWTlWBu8RHkOvY3v9+QfIngc31IX
	R/FG+ZQU3Yha7WnmxY9iN93XPZLGRcE4lKPlPVkPysZbVrolNH4pifoE7a4KizbX7GaY=
X-Received: by 2002:a05:6820:a001:b0:71a:f98b:3be7 with SMTP id
 006d021491bc7-71b3956f157mr18784198eaf.26.1795955215734; Sun, 29 Nov 2026
 04:26:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 07:26:55 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: YoungJoon Lee <getfeus@gmail.com>
Date: Sun, 29 Nov 2026 07:26:55 -0500
X-Gm-Features: Aa3M54qDkdOYnr1VMd4ydQF6aeALG9XnxJPgTDAHKtQ3-htJEUlrmRBRBteg5sU
Message-ID: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
Subject: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: ulfh@kernel.org
Cc: rafael@kernel.org, daniel.lezcano@linaro.org, christian.loehle@arm.com, 
	krzk@kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
does not resume successfully when the SC8280XP cluster idle state
with PSCI suspend parameter 0x4100c344 is used.

Match the board compatible and the parsed PSCI idle state parameter.
Let the default system governor select a state first, then reject
power-down if it selects the affected state during s2idle. Keep the
DT state and runtime governor so runtime idle and the RPMh
next-wakeup lookup retain their configuration.

On the same GK-W7X, a power-button test without an RTC alarm
resumed in the same boot after about 122 seconds. The cluster idle
counter advanced from 130 to 1014 across the observation window,
while its s2idle count stayed at zero. This test kernel also
contained the separate RPMh KTIME_MAX guard.

Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
Changes in v3:
- Replace the DT node-name check with the parsed PSCI suspend parameter.
- Check the selected state after the default governor runs.

--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -18,6 +18,7 @@
 #include <linux/psci.h>
 #include <linux/slab.h>
 #include <linux/string.h>
+#include <linux/suspend.h>

 #include "cpuidle-psci.h"
 #include "dt_idle_genpd.h"
@@ -44,6 +45,40 @@
 	return 0;
 }

+#define GAOKUN3_CLUSTER_SUSPEND_PARAM	0x4100c344
+
+static bool gaokun3_cluster_idle_state(const struct genpd_power_state *state)
+{
+	const u32 *param = state->data;
+
+	return param && *param == GAOKUN3_CLUSTER_SUSPEND_PARAM;
+}
+
+static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domain *pd)
+{
+	unsigned int i;
+
+	for (i = 0; i < pd->state_count; i++)
+		if (gaokun3_cluster_idle_state(&pd->states[i]))
+			return true;
+
+	return false;
+}
+
+static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *pd)
+{
+	struct generic_pm_domain *genpd = pd_to_genpd(pd);
+
+	if (!pm_domain_cpu_gov.system_power_down_ok(pd))
+		return false;
+
+	/* The firmware fails to resume from this state during s2idle. */
+	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE ||
+	       !gaokun3_cluster_idle_state(&genpd->states[genpd->state_idx]);
+}
+
+static struct dev_power_governor gaokun3_cluster_gov;
+
 static int psci_pd_init(struct device_node *np, bool use_osi)
 {
 	struct generic_pm_domain *pd;
@@ -76,6 +111,13 @@

 	/* Use governor for CPU PM domains if it has some states to manage. */
 	pd_gov = pd->states ? &pm_domain_cpu_gov : NULL;
+	if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3") &&
+	    gaokun3_has_cluster_idle_state(pd)) {
+		gaokun3_cluster_gov = pm_domain_cpu_gov;
+		gaokun3_cluster_gov.system_power_down_ok =
+			gaokun3_cluster_system_power_down_ok;
+		pd_gov = &gaokun3_cluster_gov;
+	}

 	ret = pm_genpd_init(pd, pd_gov, use_osi);
 	if (ret)
