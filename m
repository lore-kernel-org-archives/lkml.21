Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577629;
	b=UvWgAsxzzgnWY3SySgLd5y5k2L+ry9NesvMVwHu4X5OKYYFPbzHP2o8q1PXqxJa4Vc49
	 atq8y54GJUZWACk8KkA/FRkVXmJGh2J7RjPij2qyPvdkLTjawRwasEMczgycQcMGhHbMs
	 LDGrS+QwSyZ64wry/ntdQcfUP0geFo6MQwgT0Mta+bJkA4hS8uRZbh+0IMtmYX8FQmGUV
	 nmdNYkbijDV/e8EbhyshmeJBIBO5KFuly3676jZuaVtwQ1V9dhIhv2YBEDbRs6Ns5MvVD
	 yE5J4b6UsdsMBXUbBObqKk4VLNYpnhv0Fky0g9ALHMFJLzvKSyezNpJpIqOL3cD74JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
	b=U5Wt8/cfioXvJp2Lp2VveLqKhg7knnApd/PLlQxV9tYpgLwDKRXfxlGuZO4BSv6XYN6p
	 KL5Y9KJGuTfnPTUbSxocO8LXqIqKwKO+QoXki8UwszFK7A1II4RwWumdj/BYKi8kY09n2
	 /DQx158SWyNXHz6slDSqM3/f/2t0vxmI/R7cVH/S6nTF1ZwgUhv/ABLt45FPyqMYNxNRE
	 ar7KydNnpU0tSh761RompmJFlJ5sYeT7Y5NgEwmm4SrwLnG3aL33RUM/nGogw1uTHEM7v
	 atFALQg9SvHR1ZPL2IHcv+u4YnMjCntonOGSFNjrQ+Qz2cv1LOPZCG6g+B48hU4gULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ngrnzT2F;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B67606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ngrnzT2F
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so2601951eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577628; x=1797182428; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
        b=ngrnzT2FlbUTcL4FV7Mn96a3bhbFIGMpWyU0q5D6KnvIGyyzMelePhVg3tMFWEOPOB
         iMJ2ACgfgmyNlq8djilLqNAEc1p1pPsGZZ2vafB1rVa8ODn9SOFhKbw0N6fyUOMJNe6x
         Xg3FDNrZFb+ZCxNH5S3RDzQAOMy7zCBQ5oL4dHyXZMZ24tbR81i0V5NfGqkQgM4OVZfN
         /fOAGCupTaYa88pfR7Gb4muoWK35fb93R/dKP87qoUoES2DDxEg5NzzQLXlXuIgIN5Te
         cgbOfbzQe/Si/Y74aSuXRO/7HFRCd91/REsSYWSr6D5Tqfy082PPWL1/OmZJsvb0SR8T
         m60Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577628; x=1797182428;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
        b=m0lDJ0ttI5jXC5qy0k41opO6gwjFeh5W011eUFWTX/mVMt34ByMZL8avdCJgmtXLku
         VNU1oaS/ZJF4Q51yFCIA3rVvq5CevpXtfRQN+q6/IWzGVF3L9KoffI+5bJ1WhYdoQvzj
         fmATK1l7di07FoPjIGZuVqG8PkVk8kSvAaSlZsBjh5+pssaRpuN8yd/FLZQN3f8e+W8i
         LvOmkTW5P/VwxLz/wi6jJiRioLnEKGWGwrs18aC7JA8SEXxSGNY/jHgPANgw5gvNvIk/
         prm+3iNo32u2zYI54QMQPGhqEmz9+0ut7wMEvFgXClrOFx5pkuQMr4GIFBddNOnKiCag
         X/kg==
X-Forwarded-Encrypted: i=1; AL+hErFTsh4LQqRXT6hm+K/XQIxLzEWIfQ6yCgC9En5mNoC3qW+POCrIvIQ9VjzXvAaEfBgFSu22Ve8k4k/MM6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1TaZHjfPEqYJhqj7kNC9up9mKWLxVhsUncCyBQ++yRDUE/Sws
	Cfy+bVcZNFGJJacJCtvAfpDFc7AmwTNwdNX/RrkOPmF8OHSClHJQoOqKfd/JQocleWir824OCWn
	328oeYvKoCw==
X-Received: from dyjt21.prod.google.com ([2002:a05:7300:7b15:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65d1:b0:376:13e5:e8fe
 with SMTP id 5a478bee46e88-38751fe5019mr7537897eec.3.1796577627590; Sun, 06
 Dec 2026 09:20:27 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:22 -0800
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
Message-ID: <20261206172023.3905134-1-irogers@google.com>
Subject: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

fastrpc_device_register() registers /dev/fastrpc-* character devices via
misc_register() using fastrpc_fops. When userspace opens a miscdevice,
misc_open() calls fops_get(iter->fops), which runs
try_module_get(fops->owner) to prevent the owning module from being
unloaded while file descriptors remain open.

Because fastrpc_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference. Although
fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
unload the module while userspace still holds open file descriptors. Any
subsequent ioctl() or release() on those descriptors then jumps into
unmapped module text.

Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
path pins the module while any /dev/fastrpc-* fd is open.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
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

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..a8403bcb5a73 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2327,6 +2327,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.915.g69d5ec7298-goog

