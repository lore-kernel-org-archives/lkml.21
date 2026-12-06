Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577638;
	b=LSaRP+LbWckTtC53nFlELPmyHjwzPNkXKjliBMEoyfxm2Wgf4Yj4hJdw1R90Dzq3jNUY
	 4ejP4g1WiKNNYiyKNwkSLmGoTIS6dNKL8lfg+9hYrxFErLYKzNmGM2jvmAh9dGbBlOuHG
	 19bWZUdzVWpIKLjFEoik7h2hxd5JTYQKtwh1peC4DiQ3XGGVatwQHkO1o6il4hP3EW316
	 68lWjBLSqInodoiYVnuPTFfKOkGRjtkmxFD9xJ99JpoxcOHV3N1uMYfI505ISxrD3GzdY
	 bpStk3Vg5+I1iAROCmI00N/y2txf9wabiKrbe3L9eaijeANYJFu6OMNtCZ4RIwf0oDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
	b=BhiaxIol7SwHMoNw5azOMjuZEwqgMVFRpt2DyZM9iyyv3dMVK6lcd43PvDnbtTacEFsQ
	 KJkICmsEOmwG1g7M+jVq6MuTKmISioE80jeI5abc5MxuB4J+B4uX6teyoBC39apO0GWNT
	 DaLnHe7gZg64kDQqKFruFgzf6+Jj8ATfXCKgAel4tIGmXvOgUCkxRxvnXAblKIXeVTkqE
	 YB3ygid4lIh6mIlktwvNKFvYzkrDEh/6MC/R7Un7LmK4Cp4/XcLSETFnNHM1eJ+WGw/z9
	 qrwkAq6ESXqMCgPb+cFzJA4FX8vrCHdmbUx2pXmriEfYitqwjUmkAiMdLkEv1Hmv8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmH7z2NY;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F1F606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F1F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmH7z2NY
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-458326d2d9aso3047450fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577637; x=1797182437; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
        b=LmH7z2NYAnbitgmc1oZMXR4I/YfmnQxFbpmgtBAmtRsQzTABY6TDRTLf5q1JY20PhU
         iJV02eK76vMt5L/PwQ7C4dvrxvMum6TjGnnuaPt8Dr2XdY0y9uDi7BQ0YyBDCbx+5sYu
         UGl/1x6H4IjuZpYsZOk1TnWOqj58/fVcpzQTeiNaIK0siaYA1kAw1MhMxem2KnY/LU5d
         fguP0Qy+1hG6nRIBNrh22Lc1x5jWUWB0v7CKe7qp73uOwix3yZV5SMl72hE9z0JDoW/x
         AgVMGu3yd9+bFslL+QwW/Fmf7pZBwuksnXOtX+CdhS3h94Q1KWeLhSalWgqfoUd8UpzJ
         SXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577637; x=1797182437;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgBFxEsehIrBmMsGzyxyFNjakyjPgwwd+TzvPIDBmv4=;
        b=tIVAFE6sxwAk1TC1524LuL4C4WU5YwVbEZNYNd+0s0Y/VdE2DXXqmKlUlhi7v5hYGV
         PcshZauGI1KFo4gia/+tma738OfUXSl4D9aJfAWDTPVmRgMBdhjvn/P7GMDbwVMjF1eh
         EsXC+vhOSMNNte0nf87JPhdY3c/7kqADKkRb6lyGyXFvrHgkY5MMXt6IA9kRQ5NIdkF7
         igk3cI3EX59ss193sh4YQOvxtNCEkZwPGDLY1bNYYshPc7Onaew1PZjjllWtc70CJ2xx
         yM3/eRb/ru0v1r9as5ao72lpj+5BG3gGA4JDuidYwMf333VUWK4CcQtDsHLLPvbiNi9Q
         1LNA==
X-Forwarded-Encrypted: i=1; AL+hErGKrXxhPvcj0Y6gb/NRYrpHAfl4ZwhMHrrMaKrXzJikSK75H+gZjsR3dL9R0unvaQHsvZ+oR1coso6hzWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNCUL0puT0Uqx9wwdbtPDpZpN3k7A+0ICQ5lJv5SMvWwqA+Aas
	HufaQbPH+pNuPs4O7GtmhKzAS7ECzrHQmfgfxtQuEYxbU3F8fhqcEamr9rpB7v5qhMoo4AawaSV
	QvJ4C8sdahw==
X-Received: from oacwa11-n1.prod.google.com ([2002:a05:6870:b40b:10b0:4a7:348d:4121])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:9d15:b0:48f:e0f6:bd64
 with SMTP id 586e51a60fabf-4e3d72dbae8mr6007383fac.53.1796577636751; Sun, 06
 Dec 2026 09:20:36 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:30 -0800
In-Reply-To: <20261206172031.3905475-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172031.3905475-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172031.3905475-2-irogers@google.com>
Subject: [PATCH 1/2] platform/x86: ISST: Set .owner = THIS_MODULE in isst_if_char_driver_ops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

isst_if_common_init() registers /dev/isst_interface via misc_register()
using isst_if_char_driver_ops, and isst_if_common_exit() deregisters it
on module unload. When userspace opens /dev/isst_interface, misc_open()
calls fops_get(iter->fops), which runs try_module_get(fops->owner).

Because isst_if_char_driver_ops omits .owner, try_module_get(NULL)
silently succeeds without taking a reference on isst_if_common.ko
(CONFIG_INTEL_SPEED_SELECT_INTERFACE=m). While isst_if_open() calls
try_module_get(cb->owner) for any registered sub-driver callbacks, no
module reference is held on isst_if_common.ko itself when no sub-drivers
are registered (which is a valid configuration, e.g. for
ISST_IF_MSR_COMMAND handled directly by isst_if_common). In that case,
rmmod isst_if_common succeeds while /dev/isst_interface is still open,
causing subsequent ioctl() or release() calls to jump into unmapped
module text.

Set .owner = THIS_MODULE in isst_if_char_driver_ops so misc_open()
unconditionally pins isst_if_common.ko while /dev/isst_interface is
open.

Fixes: 35f2c14d2a07 ("platform/x86: ISST: Add common API to register and handle ioctls")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
index 4c04f0bc9b47..0ce5cc868ac5 100644
--- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
@@ -682,6 +682,7 @@ static int isst_if_relase(struct inode *inode, struct file *f)
 }
 
 static const struct file_operations isst_if_char_driver_ops = {
+	.owner = THIS_MODULE,
 	.open = isst_if_open,
 	.unlocked_ioctl = isst_if_def_ioctl,
 	.release = isst_if_relase,
-- 
2.56.1.915.g69d5ec7298-goog

