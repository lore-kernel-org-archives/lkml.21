Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577632;
	b=Rx7hrF4En7MGtJNKmNqmvFq+t060uxp2h7Ca+XISgCLL6jP5UD0tfsM90sRVNnNNsVSx
	 2kgIaTyhLeAa34XXDSv4QlDgvKnmyhIPwNL1ljcX6EQFDdjsiNDz1/dLS7DNDQ/XyzO3y
	 fJ4ZumhuAIr1U+zIOK7x3bbUo49+Ife0wr3I3E+gGvCRBC2snSMWkKNx3YXPm4CLsil0I
	 5i5v6cif2W5OHXrwC79JQUoWE1PfCTn9O/NlULCzo68lGONKJV5Wkc8UWfW0ZrmNJI0P8
	 8r+IfqWhz1drYdakLEp387/NhGruZFEDXLUpFqVLOT+zh44tWrqYF2GSsC7Bv4uABOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
	b=S/ds/lxW7s9tyNiwmSY3se9/3K3ql8XUqM/kY25XlBcJayhxQuLDSGVAgR/h+066Z3qJ
	 ZXQDcbX9/Zj3DI4xIoGkI5J/Sk7xc9Y4Kx2I68jm5fxhhI95dTy6QpcYM7Mr4tGChPBsq
	 VkSOI3YZp8l4TcZ6GGOnXjWpJKjBokRf5EKoQxR9N/UYVs/InInDne2XjCWNDOqlPCY3i
	 5eoxbrhTj3t5qatFuBtfSYjFOyFrfZs+v7LgY/HKvh3d7wEeIgINui9s2SHZr3fixaJWS
	 5GWeiqcnG6tyLMmspwnlKeZg/c+ZbURG109e3Iy1k0K0bCbbbz5Rv/GHdZukKK3qgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o0GHJgi0;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F294A606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F294A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o0GHJgi0
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso8381068eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577631; x=1797182431; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
        b=o0GHJgi06dPQnp3TbynAysopqcF398L0pz/z48AfgDbjTU8DJUXgH+nemToytiCp8K
         +2G1nD3Hxx0gtZdK7gmqhhwzFp1hYETSLtJ3i4+UjM/8pUzegfOHyMT02jwrnS+uoWxL
         2Mh58ecj3I4owxIyuxfmzKl7vJBzkMu/i7XcO42H6VK833DfIjttCoQ7RkW1TxbpkA4E
         9lCd2nZS2hqMrcdnRVPNWO9lyhwrHR1LO0JhW/X4icHDBrDM/GItQ7BwQbVTJO914TN3
         iAD94gXE2dZfd8k0PtWKhdFNM5Zivwnpsx3zLhMeY6+3daulpiqpBRTy9GIjbu4j15zm
         dkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577631; x=1797182431;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
        b=mv0HFe1Yt8b1LGkZz2fmuHC4a0aFWx6H0sh7J6QWJBhEQB8YIyMEBshw5OcgujgVM6
         eX6OVKLy8LgjEDjDYPWWrvNz5KSLqWVcGL7YfPwHolHQUWKMZI65zI4FtRsZmvS2oheb
         4CxSGhjFHt46HTYUmhkrrQMJ+i9IzzxwM5iSbag4HORcbxbrjwEIi89d1hhOSFXqSUTf
         VrvCmJJSCLQt6pMuv9uUF4hL3Ee5OwH4p8ezALkOr+jP78PkvYwA4zWFwOQS0GrQD5SB
         hLyATwF9/HKQUSj3d1N6fcoYX3+vUTN+RZMbMbjdg2ZY6HTR9LBertfQSkloO9MJ0vgM
         BHYw==
X-Forwarded-Encrypted: i=1; AL+hErEh0XeC4aO9y7WBSL+1FT5aESSO6dfJEMDu/5snTCKggXpPyAk4hzUywaQaArImaqkjxqYKO/QbnuyoRGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH18FkP2uzy1N+FOmQUoUkELG7Ts8yv7OiHdDS0qsQXp+hJY8t8
	XtqpjLjT/PHdkct5+a/sCtTGAdjjxOpivNuv742hnwJlzNN/m2qOkGDhge/LexrVUXBl2xNb7UH
	SqPH3fFhn7Q==
X-Received: from dybmt11.prod.google.com ([2002:a05:7300:d58b:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:3697:b0:387:3032:8cfe
 with SMTP id 5a478bee46e88-38752153c3fmr8200195eec.25.1796577630686; Sun, 06
 Dec 2026 09:20:30 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:28 -0800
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
Message-ID: <20261206172028.3905272-1-irogers@google.com>
Subject: [PATCH] platform/chrome: cros_ec_chardev: Set .owner = THIS_MODULE in chardev_fops
From: Ian Rogers <irogers@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

cros_ec_chardev_probe() registers a miscdevice using chardev_fops. When
userspace opens the device, misc_open() calls fops_get(iter->fops),
which executes try_module_get(fops->owner) to pin the owning module for
the lifetime of the open file descriptor.

Because chardev_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference. Although
cros_ec_chardev_remove() deregisters the miscdevice and uses kref plus
ec_dev_sem to drain open file descriptors across device unbind, nothing
prevents rmmod cros_ec_chardev (CONFIG_CROS_EC_CHARDEV=m) from unloading
the module while descriptors are still open, causing subsequent read(),
poll(), ioctl(), or release() calls to execute freed module text.

Set .owner = THIS_MODULE in chardev_fops so misc_open() pins
cros_ec_chardev.ko while any file descriptor remains open.

Fixes: eda2e30c6684 ("mfd / platform: cros_ec: Miscellaneous character device to talk with the EC")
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

Notes:
  An AI coding assistant helped scan call sites, verify Kconfig tristate
  eligibility and Fixes commits, and draft the changelog. Build-tested
  as a module with LLVM=1 (x86_64 allmodconfig) and checked with
  scripts/checkpatch.pl --strict; not runtime-tested on hardware.

 drivers/platform/chrome/cros_ec_chardev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/chrome/cros_ec_chardev.c b/drivers/platform/chrome/cros_ec_chardev.c
index 18763947aaa7..87b2f693f4c9 100644
--- a/drivers/platform/chrome/cros_ec_chardev.c
+++ b/drivers/platform/chrome/cros_ec_chardev.c
@@ -412,6 +412,7 @@ static long cros_ec_chardev_ioctl(struct file *filp, unsigned int cmd,
 }
 
 static const struct file_operations chardev_fops = {
+	.owner		= THIS_MODULE,
 	.open		= cros_ec_chardev_open,
 	.poll		= cros_ec_chardev_poll,
 	.read		= cros_ec_chardev_read,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
-- 
2.56.1.915.g69d5ec7298-goog

