Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242241;
	b=pApzWPaeeCuA9PlAV+DNd2detOui3nW3SPzExy2M+IVoj/MTX6SvdKHS0exR2eeWjv7y
	 PCe6rrU22TzGH5A7+8vruh+w7Mnl21MY1O+0DZYDrWVVw+LG8A15ORmu0ZAXeMGgFt656
	 i4a5vEuAQ1ztjaLajR1IBm+L8Cqep+WLqau+MpaSF6GhcySv3TvQDPrA3n4Sb9FVfo+0m
	 wX3W/tgKzGsJ+gVlbCrJsFwvOfui/Krw11jGpVClhFDOEMOlF86UU2oY8QtscPb1IOlu4
	 r5ceE+r2uNOt9UhKMCVftliPTAKTdwCZNfSbuhbUtMFlnqUf7Us4vRE2RyO6rgfAmLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
	b=pA9XNZnbANdAEI8tQZTkykGeeSErMZPyx4rtInL/rMNE9TAWb05GBUjkCVqr+hIinVhj
	 u4oKEJ0CXKq1UTVkjVLZRK17JM4ONoRcZ+gmkPtkF8zDxbssnKAqDkjBGSCmSZaxPVhNN
	 p0e9a1qRn+iTxe91Ay2yeYzeq+j3uSpnSdEG4pn7dAdckFfWsuGQ8k45m2vwg1cxukl/2
	 byIWtLhilkPPiHL2EL8DzdA2apnoHWmn8RMWubtYpB+5f1lmuHvoCyEOKSlnf3IOPCAxw
	 XOjuoIPMNav5MglfcwJUnRXhmL08UeWzAmFe6YkLG5lMb2dmY/AhBCEgfWiSBZrPCFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4+P8wSk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57055606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57055606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4+P8wSk
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d543b6b6so83455277b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242238; cv=none;
        d=google.com; s=arc-20260327;
        b=k3cdvCl8opiTjJe2Oc05p9E2ZR5MfQ0uqxyHozL/JCkaakjhLLfnJYu+M9qZnZTk+I
         6Hy24raoCk51ScSJRh+L8jIsjmgLMcDQHsjEleuwKNYzfw5Tvr4aIZJJ19IqNGV6qLaf
         F2TKtKtGWfbIIbxZ1X8x2QM7nFcbAAYTCk92mAggJc7L5SnzPBWsJz3IG67PMVpuIh2K
         6pKPm7rEeaVzY7FBf5s1FxiWPBwY6iFZDu6D7zTBESGeFgaTuwKcNj+DTBDQ4hCSyy5R
         qEJGpNZ4E74QOlObGuzDqQazvdhvixVvsLLRTdWtBPPcVB+hqrT9aDLld6PQouxMED1E
         K9Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        fh=iYlHGP544ukYdkbO5Q0vLjAx7KFjoGI6uPfiwyiy3/I=;
        b=Tz+v6AjWJlcBhD4ROjsBrAvj2pTk/akhJFuaPnYohl/hSbQwIh9XaYz2AiC5LSxqHB
         LVpKwATzQPVs/z3lkN9pp65Vq/pj1q4sptH4BLsKtsoS3h+ANBz7srDDCPEK0OzICCCP
         JugcFfPh0eyPjVX4jI5i+T4KLaHPn3LywKc8NG5iiLAAqF6CADwjsTtFOf//5AjIFvR+
         05YyxUUrG7onqkEnLvrL8oUgx/swXvad7MpJil4b0NigHYvp9bu+fnCyKnKCpX7xRAq9
         dTbbjmtDIcXjVkS9AI13ZzvCH6ENEdA1+IFeUJQR1O4AGYydXjHGP4F17R0FYKnC4cBz
         DO1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242238; x=1796847038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        b=N4+P8wSkW3J9Tibw4YKDHsn5pYF+hZAaO4exgLbt31DxIjBr3yecXMvzov5WX7P9OD
         YnowWNzVxmjPQLZEO5U9iWUJ14Dc9hWkVr+clKKtfW1Eqd6w6i7ua1+ceNlx3Bz0lBXt
         0RYIu7sDp2QGaT9ETQum8hnZBJOspuAQqshjM+28wIwjVvxhy2EZVSH3/JrevAMp8JVW
         sfLsDRxzwmL4544vl7U8pzqm+tg8dMF4kVzaPYZB7FURORyKqCd3gMz5o4BYTbJVQCi6
         /urjhKGCR5RWgm2vTGYPmwhbEgWs+qrNHGjD9LlPWNgiaqj/SbqRtrYG5whX2QZE2ECa
         JmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242238; x=1796847038;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fGe65b/XPxinD+J4NVh4AGBNSeEHhJB7hAX+F1uvM78=;
        b=jVPIhdFhJoGF9R1c4nXGDM3w/CxdE6QQc9mXm7BjyWE9101Wf3u9EsePMSLbkFRAwN
         egWTp5OVOZkI/msZ7O3DHoQlH/zc1XT8lFQD7lLzaeckNrEpArYL/2h3h09tjs/x19YN
         jrcVUiPkH8c2uGnz78caDvsy39/MecniMTkwbG4aNXewHGm/Mdydz3oHYykUZ3VfnwMe
         9o2bwx/QUrflu1WeGF8qgerzJdmJ/6Hht53rxJFmLmOqOSOchH/OcXCL98LSs8ZXday5
         szDM5ZQN6q4W5qmCMCrDZ5v+fVC+jC1+6ifVGphGJ8HVm3yzQDNpbGqDZj2gDyJ4+djK
         3ljQ==
X-Forwarded-Encrypted: i=1; AL+hErG6+csFV8pL72LrYxbssymnKLHPqvNi6j6mkNYW0NDnISpsRbQ8x8PIBwdB0LN3kdFagjQibUEOoHHiDW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mOdZk/w04wKlmHFKiFhot4iVcgzXCXNqLUXgAm+h/jlb+oioe
	Gzr//4fhj+0UG1yoFiu+SJu9xzyv9LEDEL7UX5WtGMjLLXQE3fN+jjbGJl9aNbhJKXOyV6aXK36
	detpFpWLhcPlDKFAOztlFdjgL2I4kUhY=
X-Gm-Gg: AZFdTZc0IDCmpRkqu65z9/n/uAID0KwGEc8DCJhKCB8EKG6WgS2qqw+dS8xx/A5W0lX
	GmJaVmOXvQ2Q1Vq8euAQAFWGRPcstxOSdS9PBQILE9PkKuHbLG+XW4ZPqUmD1KOgHHwfWqsbwe6
	AGD73kn1CtcfnlOekdfymzDNLlvWAMi1Kqupn/LRIlVDq6EvG1XQtgn3zkIyhKn/Nnp6c5JvQ18
	J9ljG6I4avl8wbMZbgiFmM+AqfDYql/ES5GxpywlqnaweeM5xdBoXhzug5pxbgNKUx4Nqtl8tb/
	NhjvOpsM3LhPG9B/kM6bGhm1XCqK9kY1eMabvbqeyZvrXkfLi7vOiKWARNHNAzf3zGAObgKhC8+
	Uak4Fggy2j0zhSZ5jSnC6qJDqIVghZnyP0Wwm
X-Received: by 2002:a05:690c:29a:b0:8b3:5b88:a20a with SMTP id
 00721157ae682-8b5204a9987mr164073057b3.61.1796242238472; Wed, 02 Dec 2026
 12:10:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:37 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:37 -0600
X-Gm-Features: Aa3M54rB4rhkeAUMojvMdDo5flJY5AqQO59BCdn-CRCo7wqTXXXp7qQY2KFwptU
Message-ID: <CA+gYdc2MNSZT+W7X-_2X027U-vNP6B_xj6ShvJ4b6dup+MHUpQ@mail.gmail.com>
Subject: [PATCH 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item linked above, which contains the amd-s2idle reports for
df4148a5a3cf with and without the commit on this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only: the board list moves next to the
driver that owns the device, and the decision is evaluated once and
handed to the machine driver through platform data.

Patch 4 makes the probe decline unlisted boards.  Patch 5 adds a
read-only module parameter for boards the list gets wrong; it can be
dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |   2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 958 +-------------------------------
 sound/soc/amd/yc/acp6x-quirks.c | 842 ++++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |   1 +
 sound/soc/amd/yc/pci-acp6x.c    |  28 +
 5 files changed, 882 insertions(+), 949 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
