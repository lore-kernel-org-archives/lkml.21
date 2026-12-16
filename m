Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448133;
	b=zTAIjzT935oYWaNVN8N3xaP66wl7/+Av2dn/rQS5+pPk9SM0czVAh/BUGuN3xihLv5qS
	 4naUgPzh5Nc6X+mYoTuREM8Z93DPJxI5nCe3HQmsIIpH9xGZNwTnQGbfpHK/bdmgh0wNt
	 MQNbTQNoq1Q6KyinvTCtTj4PXj+ODB90tgSM1n2hd4Z31ZNlQ2+AJDtP/viitw9FxJAwD
	 PYv+p5S1L08QP9fzE5z4CJkAuX7uQFP8LCRnd9z+gDtVLJeRdKe3s9pvC19E589g9P1tU
	 VMAMPRFh0FWwNaHQ6BQXBOKyL7HmgsHpM8GS38HQsGI3iOhmKQXSMr7YJHldoky5KvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FH0SybiY4ny+P4KJbWaKcPjoLvi0dWtB4vdFxzMEqWM=;
	b=lEtGusZtpYc77jCaPo+YgDJpat/xSOI99oOte1eAX2ApW6ZcWH+QwafCvIAQaGOHGu6i
	 l3IC8xm3XwgyUj9PumB/yzJ6N/w3FSTeUk12D+N1/QsKKWE0pGY+h9bqSXZ+nu0NZMqjb
	 HRwy3gCP9KUJeEjubn+LGtw4K9mvR9gewGQa+8BbFoY5aCF65cjJ4zeyeKnJvmH/OwjQM
	 D1IoUGmR/vA8MbQzsujybaAMlFc9R8rt08iQ6aFc8x5/XfZr3N6KLtbkazOlJYxa4rQ31
	 lyu97xc9eNg+9jFda/I9zWJuL77tA9kk5e3Q/hoXevKIHHxkgnxFQRvQ+iG0AKoDsPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7rcA85F;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1B0606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7rcA85F
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b47eede22so1807169eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448132; x=1798052932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FH0SybiY4ny+P4KJbWaKcPjoLvi0dWtB4vdFxzMEqWM=;
        b=J7rcA85FpKMZZ9D5JL4dKNksQmynlonbR3LYabgf+45X9t8WLeWlunhnPrHdy+pAO6
         +pNN1tsX5z5uFXNmp98z4apiEX1mG78yNztvb11SqkV1AhrMk4DWOUhbmCetKLZ2Dqk6
         mTnhsXL3gvS6ed2j1qW4D3XJDdwGUQoORP1bA+wM++fmJl/PCZkTjnoD92kI56jfz/JV
         O2u+eaVy4Z9uetkjEaGbb/ZdeBbmi6evyKm4+jBkRgZDnis2qRT1V35Dh7aruDMre15I
         IBYLsntnGpHyghzxxt3GTD0L7huwTkPfrUbyIwBEk76lWPiwQaI4VHkod9N6FdR4vxYA
         O5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448132; x=1798052932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FH0SybiY4ny+P4KJbWaKcPjoLvi0dWtB4vdFxzMEqWM=;
        b=jAMxpzIsd9zq428Yka2b58j6SAmAOi8Sclom2FcpBiL56y4w8ldbRfOElU252mrxPt
         pN5EzmwXPwK42Cwm4TEXb5QaBBI2/IcEa7JUUHt0boObyJx0EKHOYB6mFocNHSekUe02
         Nr1IPIE0Q0hL3/eLHWW2kw4eVX0kN49nZCoEaJWAheKQRStWCRUnbiu4jQPoPq2XCPFL
         8DwK+dSNYqRvkP9lAa880pnS0WVsqGprY3QUQCDf9TI/TfOm+bSpgF0EJC8PHrwC3fv1
         /tdjmUmQVuqS5Iq+xrpWCH8fCAn75oqB9ZEXn6zvl0mPttAwS9WCgYJ/tCqG7eoNsqNQ
         ogFQ==
X-Forwarded-Encrypted: i=1; AL+hErEeZNHGM9hZOdryTi1FjvWXQFSI5TnPtPg5w9bV2jz3A12AJ+s6IrhA5g+vZun3M4klcGMNYKk13M2ppZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWbkWz2LitIPo3hhsL+khGDqCu0GsmwplFLQxC9bUAmrDruEhl
	iIQTRlu63eadBCnSFVNJvA0ukbv5KxqH533byWFwCvlYKwOrjDgKQEFwtS7ZoA==
X-Gm-Gg: AZFdTZesFUoaK7FPVcnrnxWc8iXKSlKtXLDyePz4SSYKwQDVOaIY0YHzuRukcd2JfGr
	A+Nh73++BxlrhuxlMPNrcEJu0OwYlpGVqVw3gbyWjIwNIuZQB3OcSNlHIeCSXu97axkaYDVV43Q
	kyMRVJFZW9lg11Ih+Y4dntneJNzUUaKiuPAA0RstKlFIPisHm7Jg6ufMul7+k365ARDETijHqDd
	4bDVmySp43lQvGyqT+VapRcJ/vq+MaTalYJ56EARGCLmnBRx5onzzCKWRlu/6MqXZQh69x9NNa+
	2CML3NFjROaJjP50X6f8kq07gqz1SL49bzcK4J+YhdFVcm1rujX05tbws+Wr/CGdjHc7M4xaHA2
	65mGqfHkHDipz1lhQ/9HNg4CKImIPkbxL+MWjONtC1MUBomg8VO3G3uheS/gB5ciVY/vSXF/BPz
	m7ck8k2w97dGw6RILdYHHT5fehNmv41bPajNy21Wve8qaWBZ67hSH0YUm2EvM8DqK3fp3l32FSt
	l4whMj6l/P2d6L0Ov3Hc+LNlrOO3icdT3bJIbP4YyTskDXy04Jw9bcc48yAC1xzT2wwAG4TM+QI
	Mj+PEZx/b6NhWVxOK3UIkh3hZb0v0fZYvKAArZiL4Y52H203/NWPxf3fJuqXCd3hQjp8O/o2mNq
	gAatCNg+QRoD7RzAg3LV6WYWLr5aDBHPiA6zfTdS5Eq4nCPoFT1EV9stoTepGotJmgXiPDId2R2
	nMefBDt5gEQWg9
X-Received: by 2002:a05:6820:f1ab:b0:6cd:3ffc:acf7 with SMTP id 006d021491bc7-72424f7f6cbmr472859eaf.71.1797448131890;
        Wed, 16 Dec 2026 11:08:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1730bsm5987201fac.3.2026.12.16.11.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:08:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Fei Li <fei1.li@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 3/3] virt: acrn: Pause the VM before destroying it on release
Date: Wed, 16 Dec 2026 19:06:14 +0000
Message-ID: <20261216190841.4149960-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216190841.4149960-5-oss.patchbox@gmail.com>
References: <20261216190841.4149960-5-oss.patchbox@gmail.com>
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

The hypervisor only destroys a paused VM. If the device model exits
without pausing the VM first, for example because it crashed,
hcall_destroy_vm() fails in acrn_dev_release() and the VM is leaked.

Pause the VM in acrn_dev_release() before destroying it, unless it has
already been destroyed. A VM that still cannot be paused or destroyed,
such as a real-time VM, is leaked as before.

Suggested-by: Fei Li <fei1.li@intel.com>
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
v2: new patch, suggested by Fei in the v1 review.

 drivers/virt/acrn/hsm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/virt/acrn/hsm.c b/drivers/virt/acrn/hsm.c
index c72d7e74a658..e0685a4af147 100644
--- a/drivers/virt/acrn/hsm.c
+++ b/drivers/virt/acrn/hsm.c
@@ -427,6 +427,14 @@ static int acrn_dev_release(struct inode *inode, struct file *filp)
 {
 	struct acrn_vm *vm = filp->private_data;
 
+	/*
+	 * The hypervisor only destroys a paused VM. Pause it here in case
+	 * the device model exited without doing so.
+	 */
+	if (vm->vmid != ACRN_INVALID_VMID &&
+	    !test_bit(ACRN_VM_FLAG_DESTROYED, &vm->flags))
+		hcall_pause_vm(vm->vmid);
+
 	/*
 	 * If the hypervisor refused to destroy the VM, it is still on
 	 * acrn_vm_list and its ioreq clients and irqfds still use it, so
-- 
2.56.1

