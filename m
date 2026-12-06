Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577769;
	b=OaJQKby+zAOzkM8MiQ3s+KnJ73rdezG3/0LySpDzDCEDLmcSn1rkDa48LRMm0imIrxDo
	 HGc+2aQCQtrnuVPV9d//djNPzf26bkvx+fxU0JqxYbmxREc4lWg+ov3s+pGmgw+uaC1Py
	 LgtkCg4h866WVmGPD7oINYeyqW5VP4rTejnI2ejbz3drfqEF5Q4ZoFG3h4uqcxv7PuV6z
	 7Aarg2DUUH7urQUDsxv9hR+9nP7Az4t+I66l7B1TaMaFdk6vbl9EJJFcd4hZ2k8Yx3KlB
	 bKEClSuxhRQifBcNY31rQoBVbSnDU16ng9eVPPIRbKlymDwxqR1HCBH3vCZwLqcf3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oem0LlmFCwFwJ+En3V4N1TW8PkDSpbVu2im9JcNVfys=;
	b=TZoNUuAjue5HIPuSqm440tdGM+4ZIQX4giofORm5xu020V6waIhoImluvMQ7EblsRaQ8
	 rpQUKwOVW+rZM1vgSG7YNpbIlLZJaD90DWTxekmY/OE5B0p0PJd8FZ811oTwHiekYP1X6
	 O9m6HsS27jvPwsjU2XLiCntFxsdLP40Y32GZBVq1RtIpobuL69RdyZBiUytyciywZacAZ
	 6uAM+PLB9qKh6mkcdE0eueSBcp1f9k67vTvYtxKp7jehI4SVvjCmGHlBeREtxDOXCNHGy
	 yGJa9eajyEFiOHO4MEBwFgfGu9/DtI6fXMwApNOBYS7pj0XPhYDFMqbDmjrLOfCfP1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QvcTfjab;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6E2606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6E2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QvcTfjab
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so4364546eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577768; x=1797182568; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oem0LlmFCwFwJ+En3V4N1TW8PkDSpbVu2im9JcNVfys=;
        b=QvcTfjabS0LIHLRnrig8T/v+M1WWu962eq3nIrORlIhPxB1yoREQlX0wJcQBpnslc/
         gV6lqjJ0lNxNEt2aW0+caSZ0UJ65wzGCMcc3IK8o1qy0stqz3WVquo5XqXeME8QB3wA/
         ccxtl3pwjFX3FynzCzRmkaUPv5owfVMHhaJqmYbGfZ7KmdR7xgMFYbIRtjvMIk59timm
         3lwwaY0BToVNDlvEWuRZdTj1HmWbRGUdZHdytUnvq0zHQMkP8b7gAGfzQ/MdJd6gxFmW
         RwSTLMeQUuTVmmfdSBhXAOk/7W+VIkKMIi/doejB6xrAwgU5tZSECFzAtgcKCz5IeX+d
         9N6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577768; x=1797182568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oem0LlmFCwFwJ+En3V4N1TW8PkDSpbVu2im9JcNVfys=;
        b=hqYiYzO4NJWkYYJO8kO9mtvQT4cho/lpiomCOWRd+XXclSv+oFhbtVQHo4UtGv5cpN
         lv2TyAa7UOes8KpblcD8XvIdFQXuZO6jhSXQg8x6WaXnkDndaAQ3m5GBBn7ncWXSi9I0
         0S6nvJsEX32ajCOGMZcEj+v4eBozrTPh8zZdpZIZoX2BbMyBq9BjCy2RBmgazTWtwrQN
         1O1ZgbRlbaD5+guYKR0LCiGzrBAX9Cpm3QJwnDmGnk4hPTId+u+UyKFnCAEHe/VQ8AVR
         Xl4gIAcN/h7BcGe5h3KKT+PMpBqS6yICg+1gyXmRdXVNR1b/XpNbHkWEMHCBSYGjakvg
         CvWg==
X-Forwarded-Encrypted: i=1; AL+hErHsjIbVOkZr5SSsRcsI7VyHjZ39ua/t+87PB+4L05pbgOtRilb28foXWpc38j2NwFV6uVjwhW7KXoYhLtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhDRvoy4GSP0GqxevoQD5avU4IXQqbHNXseWsOPHcNsydr6fjz
	b/o6z0HwnpRhbe0+Br88zYxEZStPikn2RAEcQPgM/i3PzoBDaK2v/zcxrVUfvrguZD/pR2DjML6
	/S5WBvHQaKg==
X-Received: from dycaq2.prod.google.com ([2002:a05:7301:7e02:b0:386:ca3f:244f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:106:b0:384:d59d:199c
 with SMTP id 5a478bee46e88-38751fc30d4mr8381605eec.1.1796577767524; Sun, 06
 Dec 2026 09:22:47 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:40 -0800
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
Message-ID: <20261206172242.3911853-1-irogers@google.com>
Subject: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject release
 on teardown
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Following the Linux Plumbers Conference discussion [1], commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro") and commit
45eeed1f8094 ("kobject: Require explicit initialization of struct
kobj_type::release") have been queued in driver-core-next for v7.5-rc1.
Commit 45eeed1f8094 marked three amdgpu kobj_types (xcp_cfg_res_sysfs_ktype,
xcp_sysfs_ktype, and ualink_xcp_info_ktype) with FIXME comments because
their enclosing structures (struct amdgpu_xcp_cfg and adev->xcp_mgr) can
be freed before final kobject cleanup finishes (for example under
CONFIG_DEBUG_KOBJECT_RELEASE=y).

This two-patch series resolves those FIXME sites:
  1. amdgpu_xcp: add completion-based release callbacks for
     xcp_cfg_res_sysfs_ktype and xcp_sysfs_ktype, wait on teardown and
     error unwind, and key amdgpu_xcp_sysfs_entries_fini() off
     xcp->kobj.state_in_sysfs rather than xcp->valid.
  2. amdgpu_ualink: add a completion-based release callback for
     ualink_xcp_info_ktype and wait in amdgpu_ualink_xcp_sysfs_remove()
     and the amdgpu_ualink_xcp_sysfs_add() error path.

[1] https://lpc.events/event/20/contributions/2392/

Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
let us know whether you prefer to Ack these for driver-core-next ahead
of v7.5-rc1 or take them via drm-next after v7.5-rc1.

Tooling note: An AI coding assistant helped audit teardown/error paths
and locking, verify Fixes commits, and draft the changelogs. Both files
were build-tested as part of amdgpu with LLVM=1 (x86_64 allmodconfig)
and checked with scripts/checkpatch.pl --strict; not runtime-tested on
hardware.

Ian Rogers (2):
  drm/amdgpu: Wait for xcp sysfs kobject release on fini
  drm/amdgpu: Wait for ualink xcp sysfs kobject release on remove

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 29 ++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c    | 57 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h    |  4 ++
 3 files changed, 57 insertions(+), 33 deletions(-)


base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
prerequisite-patch-id: a49888d5ad816edb2081746af3e4fdaa642f819f
prerequisite-patch-id: e3f207b10ba4584add241557597d6105c6c851a6
prerequisite-patch-id: f1720b5d072379ec2605eefbb78ff28e20e3ad72
prerequisite-patch-id: a5fd6ea78746efaaf98efcddf7af7d3d0a3ed90e
-- 
2.56.1.915.g69d5ec7298-goog

