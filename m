Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364136;
	b=BhDqzN+4g1LSsisfZT4hwKhnGU8TT3AT1kXztjIwfK0RU9RpS7WljGQYf+rqziOh6AJL
	 O+wIWdwQIWGoZfwJhsEkwfvOEnVYnNAtocOVlgXWVWXz32u5MLRl2Hdnh9qF8N/MbzA/S
	 bnpnB2q7qtEtRryXmthfh5VXMJGQSSfm2+5MllhjMNmvnXhgFjMRNRyueS9XnNvl+wEvv
	 o5zsYGAONgI0xPZOaK3Vsip1jBHj9S+iuN5Rc9bEDo/A/71V+3/TYSNBDscVc4t3cWfPw
	 vLmWcrl/fY4zIkvu7AV+ZOv5i9sFWq2Kdzb8lXKDTwDmxudBX+2OMM91QddC4N9l/Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
	b=PVOKT+fPkLriiONPl7QLzeeFPX9eOnJZcsK66JNBdhmcSIui9txAzCWF7AeJ8QFXeEKd
	 YFJfJQkuIywU4nHyre99Ip8ObgWmgfPhdBDOfVuudAAwBzyA3Wm2X5xn83sBKH6AkPc3o
	 EE6MwA6XkjaxAlt42rcFNOOGYmpnyuBb7SZzo/XirII/g2fd+WjISe27YLS+EYaeDfboH
	 S/9UBHDllq5s5zjbaN7LOfMmMgyU3RKBbMdpFBQxXfZAxExQa3PfNVLEVkYaLa14IkTcl
	 KUiAWWHgS9cGuxdX/l1xIiXwEptHCbJpRFeLg1qVH4enu+6+EkeF3gYeZiHz8Iaj9Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0zpqUNn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A25606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0zpqUNn
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0d126f631so4858387b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364135; cv=none;
        d=google.com; s=arc-20260327;
        b=oOOnIBAdkgelkwBKk2Jw+0lBytzjX3pEOS9BqTA8rw3s45UdAthTj0di73rbd2bBWm
         hSZCd4XHr7ZPXtf2sjwvja9ccbepaTaO+SUOnLYADjQGwaic/zDsSENyw8KdTY/E6sDV
         Iq3G6fGfuLcgLPIPQNJcspjZUTUVy+y4yBxcFqFY9Xl96BkZqiZigB5v4rTkwJcxT5Vr
         boo+PLwV45hO3J4Maff38Q+T42e+JWPMbDmfsdNXuWaFC1wOg86qJO3qcBYKzUqSy6DV
         Fvi1GacOCFPtdOqO3q2++BU1FDBw80murF+2KM8Mv+uV9ssPtm7Z0b+iSmFjNNNL41uA
         ULHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        fh=iSwZ4duewPRn8svNHG0lndTNQvBcANQbdsU0/dSYqNw=;
        b=cDNA2hn/ahMWZn4jcMpY6ipss2XU9UFlLfU7naTOTCox5GfdYzWiCCXai7qtpB4DJi
         me+7x4E2EiPJBlmVeljHy3R0tilp7bHy3tZQqmDJ+tpzqMRNQQFGIy6OfCYNP63mKyte
         k4W1kDBfHzsnhQt7/VRuusuUqNEv1Suk8qtwnQqC53gTgFoywTEN/tlFNG0bLG8AhVwV
         1wBm9dqt3gl6yh6vzPW8vj6BfNgAn8AgGAHzR8gny6PHmpv889EH3PQenKzm563lg7H/
         ZnEHzp0yGBwlSCwIHwplR66JsDvBt6nyqgzjzytc1mI4AEr/mYJEfPPvVhvAJQKrvcGR
         qELw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364135; x=1796968935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        b=u0zpqUNnb5rSeE3KNribAuF4YpXC+7a1l+cJzNhbOwMGtaot9OAs9WabvFFZGWpw6O
         vxIL0WEGtSih5c1s4//bDvTlOP0fDY0gEOOwg4mkKrxb0xIoLXBg4UsOLf94IL3onGux
         0VzDqYHT5yC7jDBqO7s8TVFo4e46Dcl2wv3qbqblxlx329W1RCNxGbzGiueliXulFaJY
         1ZGLUCGFdB/cbAZ/RTf/v9y7d7cBisvMWHXygms5t42rFFzAUpQssh9pdIOU7ok3VNDK
         yGFTJ3PjcBtGWIzuv8UzeSQp/WrcbUs74qkua6S/oiNzXBQQrizhkGlrUyeftK7S0f4H
         T5mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364135; x=1796968935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        b=VjK1fyLLBli3ia7rt22+k5BBG+a0lX3+D+mYBfy49pVHXgNsn1Rmi8hvnNh1jBX84d
         Y1HfVT6uxH4MtoAw1QP+8N7HrGWWT62bBXd3/bWerv5B3bXL3+uVqBWLuR3ZHmeAOys8
         FM9DcnY595BnjgNnjgTP5GLK1jFdMb9PFkUv0ghnst85Hl2TmyxIqYBkeSGZGTA1gUY1
         f5r8MKWOE/S2AcDYDbOMOfNyuXfoFEnArDw74d/Ccpr9rcEYxWF0LE2FY2guwZpi422y
         C+LxXDTRyWut4K6RxpQcEhd+H17rAeMzZgHIWrdmHNIag2/OW1mDtQGebDflyhjjyv9o
         fSHw==
X-Forwarded-Encrypted: i=1; AL+hErFAuBSMElFPUplSwfAJuzIGAWA7z0ftB13MsZu1JCBnabtkgug3WO3CYK4XIIHRZWZlDCpcTJheKZyccHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHanCYHK6K6yY57m3U/SDz8Ick7hXD0fzS+3AwV2PeYXImthRoB
	a3imEu2aIQZdTHvwilkfkVLzTw28m9GYRh8lh/odymNsMDCTo29tX5qQLhGgg99TGwjrKKVNZWt
	S9uySqJJA/ogEQM0vs3ziCncv7PNrguNeRJooGZqvPg==
X-Gm-Gg: AZFdTZdNO01+4wKsenvcQFyDA1UF5xtf9JbUJ1fjnwOsCQpAdq3eWZoYnxletk1jySV
	JZ3jIkaKhbAE26ZoUUchGzalg4Dr9S9HE32YFUal7/93eJbt2Rtqxf0UotiJENOQ3LCPyxULAHF
	XQix1AYwqDGqPTnglixEnjzIUZy0kPRntj9doHnC9Qnmp/DuLyY21s3gDrLJdMWtv07bYf+L1Y+
	uPqD/VDZJE4oSSVNNEv7qf4e5u/D8OdfioPIGwVx9y5PssXZiowEEop7/iuwhLh6BsFGaa/4ejS
	jowmQaHL/ki8ERvL4878x911cdPZdbQ95UOBHQo2GN9wAh6+xwdsnOzTtO3hllrgPyJz6wduH2P
	M/XyU2e6RlqtUYZka6AQ7t/+GFjcEQcuTUw==
X-Received: by 2002:a05:690c:6b0a:b0:8b1:46a1:2893 with SMTP id
 00721157ae682-8b659dabfb4mr7159347b3.6.1796364135086; Thu, 03 Dec 2026
 22:02:15 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:14 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:14 -0800
X-Gm-Features: Aa3M54p45Gnqz2DiA20X97LRpY2V-Ehz3fUrCqqw3nk-tCB5kLOnA4RpkOa1Tvo
Message-ID: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
Subject: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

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

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v5:
 - patch 1: the defensive !yc_pdm_data path now clears the write-1-to-clear
   status bit and returns IRQ_HANDLED, so the level-triggered line cannot
   re-fire in a loop; the IRQ is left to devres instead of being released
   with devm_free_irq(), as pointed out by Vijendar Mukunda
 - rebased onto the ASoC for-next tree (7595ea9)


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1028 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  897 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   36 ++
 5 files changed, 945 insertions(+), 1019 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
