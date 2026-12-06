Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577641;
	b=jk37NkKIdts9gomzTMHYXsWlVnSdK/5GO28dLjpQfyVMJFiKwejiVF6D3utCFm0VDHUS
	 MQDQBnBCL7D7fhDp6YdG8LB9O0EQBube/kz2c3xSziFOijmtyq+B4t3s4Sk9C4EjK7LsA
	 bNg3KgO14e4XFz5Qa7Apl7Gv6+BVwEig/9f//8m8wMoOwYH5z9lBKUGAqMNI6paPYwcvu
	 DObIbeisnYDXS0qzEwNP8f1dH78mVlRjToC/zpyMufY/Iy3gNpXVm6KdLmOzgOaBXLQK7
	 DC7V5GOWS3df1VPSegQCK2jLb0V/MnYXHdN1BGHUoMjdneGU+Ss79PbLltNFQ9rZyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
	b=IzpZuR0Y4lqT74qazwBwuHJxezAhmLXLcg+K+u0tVtefE+KsBoajYHVCnqQM6hBlmzbD
	 gqCjvdbTT3k52llzg+srJPBKGV3KYE3dTOR7Q+t3Ka0SpMkNvhHO3HbNq3p2ALnAhfQH+
	 M2miDyI8Ey5IlX04zvnjNfRADpHvjDb8pLdqslGEe7PlTuGAGViHDLn4NzyXjWdD261Nm
	 4OEFzzmQoefFU0EEWzhpRERaiBKBcTOHkckOhnpHgJmAYiTBVAg97iNcm0OO1nHmcS23a
	 T2FnjPocC4/rEHb089ooijR3EBg3bbpEoyv6EbERQMHIVqVPODHDcZQSIepdLasVUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdoz++Qj;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59500606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59500606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jdoz++Qj
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49e5451d6a5so2468239fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577640; x=1797182440; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
        b=Jdoz++Qjtfex6p5owRm4S6dwlx5BrHkVlO0DiwUdUIHJ72hydtmSV3Dqyxy8Syhfvd
         RRiwBWfmvyI8eZfnXOfcKsHKwfh0H6oJ9BvVhlrIsx9hpZSfeimqNHTk26pqOqnDiIgn
         YAM/CGcd5UigD9QLT65jP3TOz5K+AR09875xpBbmx4qTBR1bIBDSl+OhW6d5hySBtCmh
         VF5b7NAL3mXlwBonyQctJjSPm7HWznCkcisMULpeUYsFWNsSuqMl//YxHcg7B0i2Sb+B
         rjJWYtZN/EK9dRbo3ScynommNzVFOLeUY87oG8GwyU7RjS84YwwLUwxEM8HxDmDFXixB
         ak5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577640; x=1797182440;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtG8cH/+r0YQluLYUBKhLEgAQA0gQhkf9dN4/kRcau0=;
        b=jryZelVk90TGGIpvGeFGDk2Qo3TZiaAukpoS/4CF6h1JhkcTiI92AXcEMBc5eTqxE+
         GpTvtVq2xr9rYgGRvqZa9CDf1IciPglKqk5y1VcPGP58j9KllXKTTpvwPFCUmqCBuukt
         qA2MBVHMw/j31SD9FCYL2VFvCpPojPfwNkYK0w6lHSbiR5jcia7cuNNa6MR9eHKyuPxW
         T8AZpHQ3ql342PCjt2GhGgPhnp7YxW3h7pjBH0SJh+QFc5Mn/oYZ/s2WXVNGpLUjdNdt
         B5HjGbF/LHFyhc1pPVmRDTv7de8ai4thG6oG69FvBF0jicRZyitVpgS6QLZTMLOKqW5x
         AL6A==
X-Forwarded-Encrypted: i=1; AL+hErFo5EDo9zeXFccF4Ys+7SOVlu3s9GDNHn/ohA3l7WCa/EEd95Cfp/tIZP7adwlvsMd2T4OstEiNr5OgMdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwpO9z7cldvWtFrs32cQ7EqudGuDMkEJmuRw+AyS0GPLQqhxiS
	L62RM070SAOHzeH7vFJDxA+/sLbfxB3K5Lpymi2gG3Lfn5XfUAvcnT/V8CgZpqtPxc7CxLS0ra6
	DtsQzSdopcA==
X-Received: from oaccu26.prod.google.com ([2002:a05:6871:c69a:b0:46a:e400:19f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:1c7:b0:4b5:9cb:5a1e
 with SMTP id 586e51a60fabf-4e3cb7dfb03mr6653514fac.0.1796577640019; Sun, 06
 Dec 2026 09:20:40 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:31 -0800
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
Message-ID: <20261206172031.3905475-3-irogers@google.com>
Subject: [PATCH 2/2] platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE
 in scu_ipc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

ipc_module_init() registers a character device via register_chrdev()
using scu_ipc_fops, and ipc_module_exit() unregisters it on module
unload. __register_chrdev() sets cdev->owner = fops->owner, and
chrdev_open() uses both cdev->owner and fops->owner to pin the module
while the device is open.

Because scu_ipc_fops omits .owner, both cdev->owner and fops->owner are
NULL. Although scu_ipc_open() calls intel_scu_ipc_dev_get(), that pins
the underlying SCU IPC provider module rather than intel_scu_ipcutil.ko
(CONFIG_INTEL_SCU_IPC_UTIL=m). Consequently, rmmod intel_scu_ipcutil
succeeds while userspace holds an open file descriptor, leaving
subsequent ioctl() or release() calls to execute freed module text.

Set .owner = THIS_MODULE in scu_ipc_fops so the character device core
pins intel_scu_ipcutil.ko while the device is open.

Fixes: 5369c02d951a ("intel_scu_ipc: Utility driver for intel scu ipc")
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

 drivers/platform/x86/intel_scu_ipcutil.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel_scu_ipcutil.c b/drivers/platform/x86/intel_scu_ipcutil.c
index 69b36ce41fa2..42092b4bf1f5 100644
--- a/drivers/platform/x86/intel_scu_ipcutil.c
+++ b/drivers/platform/x86/intel_scu_ipcutil.c
@@ -125,6 +125,7 @@ static int scu_ipc_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations scu_ipc_fops = {
+	.owner = THIS_MODULE,
 	.unlocked_ioctl = scu_ipc_ioctl,
 	.open = scu_ipc_open,
 	.release = scu_ipc_release,
-- 
2.56.1.915.g69d5ec7298-goog

