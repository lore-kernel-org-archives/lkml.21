Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577648;
	b=P9eJ777Elt9CcE4eZhjzexxsGIdxCDQsm+NNwRVZmNllldEt50oc7HoSVExz9urDdK4n
	 7oP2CdkchVQJ7LWM4gOgDSc/8amKmNvmFNVSf2vYJJwzxqNjx+EKDKI99FbH/MoQnDLbp
	 FfrBR2O2bizsiSPObuImoz5Ldp0rPZnjdXqa6mr7xbDjYE/vVXjNmgwSgCsYrIjRr5i4S
	 6HUd1Z9xnagyUkCXy22XfBT2bFx/eChrJjQHnsRqtvKyAheqf0YvKb4ypayK0nAolOcow
	 jJgpYCJkyMqVgZQeIAUH/NMnCwClnd/2OpLwaMC+mVVm3kzoMZevoaEEmuTlzL+evjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DBejXkFnVUTOW0cWqI4VaJwt2pENqXp3ndcv69k328c=;
	b=cUoIcDELgm4/wiCy+f0hTPOZuhjuI5vC48v06W8F5WlOQbM3d2/GqQ2T/2QS8zHRVCyS
	 gXxb3XNT+JkAQIaOkWCC5qM47KH/by1pjrttBh6mdc7VWy/cdv8qio8fpK+q1iwKdiah2
	 nF/NKV4hKSLWeB6DSXd2JC18+iaak/8D+K9jeKq0Pfff7s2MIBU0KmxP1yJrnDgrHg19J
	 4tFFzOF3OYpjuKcpLUL/hsE/6RYSwK6FHtQQvtJ/sMNSthPKMye+CMO/vxBES00eP8fEr
	 YBc2nW36c6Ot1iw3rmWp5Zn3H5fepugaDcrZKiZ9vx+eIAp13+svzMFMoVAOjK/vWlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RwpGy40f;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AB1606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AB1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RwpGy40f
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so5502032eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577648; x=1797182448; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBejXkFnVUTOW0cWqI4VaJwt2pENqXp3ndcv69k328c=;
        b=RwpGy40fuTWyure98WF3hSfFluFeqxHiPDIvLT3Zsun8NskH9+bNAD+cqXzFGhzSpc
         YJpt7zd196chUxXJHSn3WlLfX3pqtUlBIGHzugd4eJPiAZpyW6LYgGx7qvhVAMC7BIpl
         +mSgsRWl5QGe7qO4AqGPAshPiDpX04956QcZZLdGVKBO2pxG/bzuO8LDGP7Gb3EsPaGW
         Lja3KPtrejP6Y8mfQ6zKJTT9KlHpVysA2LFCNskwuJ0YBWne1ph6dzVksZajwHQ2OVFz
         GCB5eEu8+Pkq3O8/8fcyXr2nwnWjFwEe8n+08Yv43z1d9ltuR4yIGHqmvDybMTM72dYo
         S06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577648; x=1797182448;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBejXkFnVUTOW0cWqI4VaJwt2pENqXp3ndcv69k328c=;
        b=dJlipJjE8Mzx875FzgQQduhZMKCm/kp61HdNQAJKZACrITZj8NexUiT0oDXgm49Yjl
         g0RkDH+39so58jrzeN3RNB7oQVmCuE+4zOdGClrtM7d4Jr47ND+AQyvaZXAlCjrlkj3/
         odSuaX7LTDmZub+xsmQQRZNVkTB+GZIkz5ce4bE8trADTi7J26MD/ez7fEE2Hm1u1b8U
         xO3b1W3w4PR0GKhI0SDF8S0h+CruQFTJ8srt4kwdTMOYDZ5AX7dVeocE2p5zi61UOH5h
         EQjIqf+KwNjsdn6L7k8wLkY8jkff1FUO9ipfSe29ehqz0bTb8+vx354lYz5zdYI0aDEf
         rmyA==
X-Forwarded-Encrypted: i=1; AL+hErG7+IC2YRl2pujfyZz2pNQ81uvnD8RKTT7bPw2qDNmkOPZFh9biOD0kFdasGt6IB4yoOfAxnp6Ccm96NSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5S99neskQUKgC6vUj40WcyYo7HxnzR9j0ZRYPN9KnJ/r2LWEw
	8lI0Dcr6Iy05hUFYzf0YzOu1Zxw4T4/LOH+m+vyHiiltJdP3MISVfrG+CUJ0pXq6JtsdrzXhdoi
	uYzzdOO7jyQ==
X-Received: from dyp6.prod.google.com ([2002:a05:693c:65c6:b0:380:c63f:6b75])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5f8a:b0:387:4e3b:1f69
 with SMTP id 5a478bee46e88-38752139c13mr10772806eec.14.1796577647211; Sun, 06
 Dec 2026 09:20:47 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:42 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172044.3906249-1-irogers@google.com>
Subject: [PATCH 0/2] auxdisplay: Set missing .owner = THIS_MODULE in
 miscdevice fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Two modular auxdisplay drivers register miscdevices without setting
.owner = THIS_MODULE on their struct file_operations:

  1. panel (CONFIG_PARPORT_PANEL=m) registers /dev/keypad with
     keypad_fops, allowing rmmod panel while /dev/keypad is open.
  2. charlcd (CONFIG_CHARLCD=m) registers /dev/lcd with charlcd_fops,
     allowing rmmod charlcd after frontend detach while /dev/lcd is
     still open.

Because misc_open() relies on fops_get(iter->fops) ->
try_module_get(fops->owner), omitting .owner lets try_module_get(NULL)
succeed without pinning the module.

Background: Following the Linux Plumbers Conference discussion [1], the
__must_init macro (wrapping Clang's require_explicit_initialization
attribute) has been queued in driver-core-next for v7.5-rc1 (commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
its initial user on struct kobj_type::release). These standalone fixes
were found while auditing .owner fields across kernel registration
structures and miscdevice/chrdev file_operations ahead of follow-up
__must_init work after v7.5-rc1.

[1] https://lpc.events/event/20/contributions/2392/

Tooling note: An AI coding assistant helped scan call sites, verify
Kconfig tristate eligibility and Fixes commits, and draft the
changelogs. Both drivers were build-tested as modules with LLVM=1
(x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
not runtime-tested on hardware.

Ian Rogers (2):
  auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
  auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops

 drivers/auxdisplay/charlcd.c | 1 +
 drivers/auxdisplay/panel.c   | 1 +
 2 files changed, 2 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
-- 
2.56.1.915.g69d5ec7298-goog

