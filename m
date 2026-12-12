Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097760;
	b=1WT0tHmFHPKnJJ7Lek8PNF3xVxDLnHJwI96Pf2YibXSXr2Rrf1PSqHuc65/zlPkB7bVw
	 Opt55TxfabpjgKborWN15j3RselLOuXGZa4bUZ1oStkI489MgukRB/1eq77yEYrhyc915
	 hMfkUkVKZDuDBTzrpj1GL6ibRcwYIhy2SLfvqY1jO0wXrsulXL5QA6NORs6OhFCjp3Adw
	 QdxxVR3UIyIA0eVKMHMbinMPy2LZIr/mf7cvyCJhiQcKN3wzzlQDbki4vGBGRT8J3+ltS
	 J4lZZzQwqKQGB8matYqdBnoi/KxrYlwxu+Q6sM88PDBaxxt3QNZ5wt+35vVTA4AZUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
	b=ASph04sOaPXUXmq1OlEwTJz8YMpzEOsvvHtQxTVL+0ZQDsuJ80GV3GSPVknqq47+O0lE
	 s1go1Lfh6+mfK1baRMJQM5Bmb9DZ8/v/Wuh3sbPZFw4t2hsNKI/ghsBNwAX3dXTkYhpau
	 0ihBzdsXNJvAEA9ROxtMMAOHtWAaP12xA1jEa3m7FUInw0Y/ojFUQ1nGxeiY7Jy/uTir7
	 XR6ou9G6q9monovwc42T8KxDYQKnCYzRl8VW7cTGylOx1PKP4mH80pGKaLi6Xa/mTsmk0
	 UjWyvnncOeQKDMrG/zcl7YhWj2gqC42Z9LqBIMuwU2eSHZePqccoFNKOoUK5UD27myA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3OVbmyg;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38146606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38146606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3OVbmyg
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so3224218c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097759; x=1797702559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
        b=g3OVbmyg+FS4aBa9Y9A7YTPzr+kH3DKmkNj2v/WpNIuXwXbxy+I8OWD9/61W0cLSd4
         2xqIDRpr3+qLC5hXhpMfRXy36klmsE/Sj4Onn4ugtyxa+XDxICNGa6RJHeRDZ/qsaJXR
         Uc7S9sAVc/MVPCQiHfU+PBmIqznEpfnN85At41S03F7HjSBLc5DlS7C7SA/9Mql+tj4X
         moqi2WWLRg0/mu4gCVlTMsdVMyszQM9FKdRT68SvLNV40iTaIj+xqJOjzspyxzmIU8N6
         q5v0WfhKAN40oc7ZnJshnYxGhdevoivfkZSrlzMa1LpdQGYFBNh+viLbzcXgavmZHYUQ
         G9rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097759; x=1797702559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
        b=o0b5Wq/Xs2N7psv9vQl3IESMPfsrOL6R0L0bSSHfz0+WloTGHakxE7RXygTphX92Rt
         NqwauYuOI0MYtx0Hj7+kNtnEw/676NkJ/j68KUlnDGz2kB5WWXHpb7L+La1+qTj/1JPI
         yBpYIIeMvo3Y+lDCPvQxG3iCuPxyWopX3Cr4lTiR8/wq5CVgS8Tibmkn/iaPUlgsAlYZ
         jcZ6HIrb5PifU8QIzXhNBnW4iY6w6q2wePM9d+tKgMCL91Ym84MaRBC0APwRQHVnm/xJ
         3fiXWlxf1quEsGyXcuIvObopJgk5NCrepw01sgYqIDIjXFEkUeKV8bwJ12QwiazOUEzz
         9ldA==
X-Gm-Message-State: APuU4Z8Fu5/+IEfw4yCkvM+OwNHiFifI8UxY/2c55gsXO7Ce0MTLqDkK
	hkc/aped0l0pee36/rGe39t9fgtUNaq0LM8zmC4E3TKSOZNISDT2wgxK
X-Gm-Gg: AZFdTZfHeHqx07MhFDMj0RamGInHxmTE6pQSg3nvRk2HOjPjmrx/CY4muw/z1TnNwq5
	Z/vTzt1QS0J2SHTq2cyy9vdqFUitP+hVQJd1pgco0QsnQRAv5sh+RwUCmDFwlcn2AUbMojp6m62
	CCa82BqoMCbJT24oGqGi+V0HjbYK9m+YiC5eWupCKZXcV9DCJDYOWWvawdRqibelB+GLYqrobni
	ZA+Zfl9c3Gjl/EFyubK1KcqNag46OYrXkAnKmUtIl9lV0d6d1lm1ae+qu+DDRlMTjmyv6mqP0Zu
	qDmdUeZe9yvyTNE5ZeuGGe3pq879AXi4fMSOTMV1RjzAgFwkbBdnC5XMWkARLgdJtXtiiO4+nGR
	UXLjXaZ7+XwdBikrJp5M0lY1rkFJ+nG9A3dbp55s8ve/D11nEYBl3w99rxdDGNo3znnJcvbgl67
	SiQb+uD+imBQ2Uua05bUEC1tDdxJ8T1BGZnv7Ti8mhQO2VBAIP50HiYH7EbJjbC0DneGBag/tbo
	I67vWZbCAbK5OC8uWp3MrqxcQq7Z2V/7RprQwBZJh8d5xdmguW21oru6eNmOysz65ULNhdSZFy1
	pyntG1vB3qZBM08uUDjWkZUjbQTilfhssyQhjL87IR9oksSqgKB5
X-Received: by 2002:a05:7300:e402:b0:386:b070:6f1c with SMTP id 5a478bee46e88-389f63830c1mr2948729eec.21.1797097759221;
        Sat, 12 Dec 2026 09:49:19 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:18 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 0/4] platform/x86: hp-wmi: fix platform profile values, fan freeze, boot initialization profile and s2idle Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:17:59 +0530
Message-ID: <20261212174803.19785-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123152917.14260-3-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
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

changes for v3:
made patches seprate for clean merge (thought it would be better?)

- v3 changes are mainly for fan freeze pointed out by ilpo,
- added a bool in fan profile params struct 'hp_wmi_fan_speed_auto_reapply'
created a new victus_s_ec_fan_profile_prams with new bool. 
- also made that bool a wraper and re-made the 'if' statement with it

changes for v4:
as per feedback from ilpo,

- drop tested-by tags from both commits.
- redo of commit msg for 'fix fan freeze during load for Victus 15-fb0xxx'.
- redo of commit comment added (on check no warnings were produced).

changes for v5:
add two new commits from disscussion on thread related to boot profile
state and s2idle handling.
https://lore.kernel.org/all/GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com/

- add a seprate check for mapping distinct profiles and add fixes tag,
  ("platform/x86: hp-wmi: fix platform profile values for Victus 
  15-fb0xxx (8A3D)")
  - From feedback of Radhey, Fixes: dcabd63cd12c11 ("platform/x86: 
    hp-wmi: Add Victus 15-fb0xxx support")
- add a guard(mutex)(&active_platform_profile_lock) for ("platform/x86:
  hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)")

New Patches:
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- reorder thermal_profile_setup() to start before hp_wmi_hwmon_init() for 
  ("platform/x86: hp-wmi: fix boot initialization order for Victus 
  15-fb0xxx (8A3D)")
  - expects zero regression

Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- handle resume and platform_device -ENVAL in ("platform/x86: hp-wmi: 
  handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)")

Sourav Nayak (4):
  platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix boot initialization order for Victus
    15-fb0xxx (8A3D)
  platform/x86: hp-wmi: handle active platform profile in s2idle on
    Victus 15-fb0xxx (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 84 ++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 4 deletions(-)

-- 
2.56.1

