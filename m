Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079256;
	b=vQFhVmxLE7Vp+qx89MV3kdU0zq34y5DklpDdmmHEiVvDIw5tvqNXGFoLmppr/mnze9D9
	 DpcY97mtzmT+YZNZEpvEUg+ESl2rqvIeeYr47wW85D5FNz8G3xsxX2PHFLejzfElmb0Ec
	 0f+/87+MvCrEK+O3Ce9WqOSJlIeRoUG6aLKh3uKsJBDLG/NSITn8YDV/PZIPbJD7OZFGJ
	 t8zQ34+d0D3NcqV1PL68tnQVEN8jLmZcVbBFUTPUpr3lW8coGTnfaHVHikj2P334ysYdi
	 dL8yawmZspQw4dD28vn6jdvExtQxsYv3YpOGBR1eTB3l+c7Z2abddIZTHE0DzlDYSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
	b=b71jAEET3XJ8alpl4dH4mWay+mxDNUpr/DK5qck3lddyY2PwivkLHhqefUJ/QUWnjZrs
	 8Wi+418Y3fXwbRzcBVp4+c2VRpDzLlIbufVAnUvuc1kd79Kz1Au3tgGQXGE9CwIYE2AOq
	 DAK9cS4P5accqs2Ia7LN42UHqnBMdywt8PkZOmJHMhhtrOS+jdtgHLtym2C9NGMqsk/C+
	 2qEltJD8qng28hRy0LCm+sE/WEr9l4Ck3EHJB7+Pm/41KhPpshW03zqjMS9knQyD5TVYC
	 Um4X2pUcAjWd6VJcwWeA9J3PB6Ehv5sfP8AlQ61Zl10ZiFYy+XZgvV2QZBhjhXim86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RZ/anhKk";
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1F1606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ/anhKk
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad06319caso10229721eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079255; x=1796684055; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=RZ/anhKkJHaMevL24r9RNh7fz3rGRKkG4CO3qmqcuN3SRBPOcDguJIElbem7StLifD
         hOgWhb+afvE0yWaDdvBTkjyZfdmUM4LbVtkPBcTSTYvqz7w/Kp2nVk7f769ZOhQcBbMf
         W+PkpRNbJzjoGjE8MR41Z3A7riIPFc9UZGk0LOWBCKtj5O0v1VBkMgaRgeapC9mP3J8T
         IhS+ZRebpGMJaxkg/tp2IiWVaq3o4BJ1fha/OCssDQWnPFQlmiEIRs12HmpYsRgoEKXk
         14KHkICmkBNE9jv/M4AabcP5b6So8vMoo4ltsEMoF3ZmIPONcEig/maHmFcLLvLs/Gtx
         f4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079255; x=1796684055;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=BrcmS51EUM/9KP/YAX3n5nCiIwqbxnnP0YLcGsY4uG/7u+H7IXrw88w6qI+8c4PnvZ
         i28Ij9yH9ecrGQXXysgl/UGabqglcrKzL1cAYYgSFe1vdZKp1He2+cALAZj47Kug8VGK
         qhQdMzdt60b/cFXpQ1l0ko9cL0JccBtmuZnJxMIGdaJxvd46n5GWhHu+rhc/KFRoDwbx
         k2MvbjUyQ8nkXIP5qdoMIzUbdf/Bg700kjRi0VdK4n5feHJxOkSX8Ql3fW52wWIdipHb
         8skQJHDC9ZEDnouGsO7NbCIxrFHof3sp6MF+/+yJUnUO3tq62w8NlhTrvWVY7+7noBhO
         eYJA==
X-Forwarded-Encrypted: i=1; AL+hErFyNy4HT/ZXtyNVuSR0beB7TGuQOpIGrcWfkSC7Me7+X/WVFgB2MKiP3oOxzpT7e9n68e2OrQBWUcnwmv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+36LjeyyAOvwTKyHd8MwHqOKL++6n1IyCCwHkW82LLtIrirsfq
	/FXCOW8uE2fy/EWyL6+oe89LsSgq9spuKBLdEWv2RYzUTti73trpCee6JzVsll7bj0QNPJ+50vO
	prZNgfv/kpQ==
X-Received: from oobep8.prod.google.com ([2002:a05:6820:f48:b0:71a:e5ef:129])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:418c:b0:71b:36d:65b4
 with SMTP id 006d021491bc7-71b395cbaa7mr26188606eaf.54.1796079254678; Mon, 30
 Nov 2026 14:54:14 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:04 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-1-irogers@google.com>
Subject: [PATCH 0/5] watchdog: Set missing .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) so a modular
watchdog driver cannot be unloaded while /dev/watchdog is open. Five
modular watchdog drivers omit .owner = THIS_MODULE in their const struct
watchdog_ops definitions, leaving wdd->ops->owner NULL.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All five drivers were build-tested as
modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

 drivers/watchdog/arm_smc_wdt.c    | 2 ++
 drivers/watchdog/bd96801_wdt.c    | 1 +
 drivers/watchdog/ebc-c384_wdt.c   | 1 +
 drivers/watchdog/max77620_wdt.c   | 1 +
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 5 files changed, 6 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

