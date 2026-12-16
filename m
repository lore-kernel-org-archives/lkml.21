Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448131;
	b=yr1Bb5jmJkxi1wwZ36htOi1lTPBmwFLMi5KwFEA0OrXQa+PszYtvjSiBqdooGkq+l0Ub
	 9x/7cEqKLF64tU/n2wC3xSkVI5vhn3JRs4wMNAkEg06hdNG1AO1ELYl2lMZZXPDn2dWC9
	 KjQZAgoBvlLQNLYgXFHJ/hL8GKQOCouuTN8a6iISJ44S+4tvKa7bfvxkQbWj7A2q4222d
	 tpfVYE9b0DD4Mk+moOjS0e5qx8RBm0kBi8uvniqYOmZtm3pvn1QvmCBZRXMwRKnsC91Ye
	 2DydkuCI6Vksdt2LvczUKdhFAAEgg1FV8xREqaFYiOTgr0KWOkJrBo5JmdJMLikyUGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rIU4DP3XTvPLXo1AClMKg15JX4eUSyedlnPyeRAhnHE=;
	b=jTrDuKvzBLIPNxY9Qhrj0p3NoWjicxrbod0i2nImYlHa4EQ6NnTo6xY7WVe7n0h2S6yG
	 CioLYbSu97+Bx1py9aGOBBKgQ+qePvQUqFBWBAVpVjpEBRkEp0vBW9VJeaeXwXT1KI2A9
	 jcM9f3XHdrrfKsLHsnSZmGYQIZLjsfc/XnvZdgPz4EgW8YyxInqqRaBQ95m+SagSBkeYO
	 EGzD8FqsEZ/hsSy8Dl1Y6xORNn28rIDv+9GavrVe5uObQdLhjEBKtsvOOG8+Y9B1XBveE
	 2YJsCCz4Ap7/5Luc0qZu12ND9+qJTg61L1PsKWznKyHy0MAwhZ22wri+S4Ys2FC/Uhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdDA1d25;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6EF606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdDA1d25
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4f5baa543baso1488726fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448130; x=1798052930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIU4DP3XTvPLXo1AClMKg15JX4eUSyedlnPyeRAhnHE=;
        b=mdDA1d25yVdvV0gtKegvrcNPGvZ7kvpJ3p6BcBFYqs5dFYBsfSOj8YfGD50E8A49MY
         c1Z9u4QJJP2kD7FEJfw7ILPfvMDYg24/EYiyMruLvu0R1hcrvyyaczOYlfK1z57DQ9hm
         Sqs7xrEhDOGrO0vjmxlH7hDiSBT4cShyKbskmvCDmnfHmUaC7d+U8b2MGB4nj75tdycW
         Q3sYbWHJ8lPMer2Yg2MEUnnl2RAwOp29pE3wbbFzwn8tksGDWC3qvzMYCepAMwy9aLix
         HR99pRRcrzFIuQRt+WyT+c3VZ5rVY88QSL46Yr7whA8ndt88613JvXfxScPf2hQA8XOj
         kHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448130; x=1798052930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIU4DP3XTvPLXo1AClMKg15JX4eUSyedlnPyeRAhnHE=;
        b=EuOsY4mq99cdvT/2jgKF9LyxroI1h0O+OsgbzopCAPtB//YtWKmK6kPoenO3J5Z2K4
         kM1XnWfsOhpvNllAqwBeVMt+xo4RdMXbNUp9blK5cPimqZFVRT0Y+lbvR8LcdUJJ1A6q
         LRneSY6KDiquINi755O2XKnFgfY35paEy4oc9aHAiuLdSZG6E1V4lmEy2jUBCkzD0h9d
         dJiqGPGtWPIsx+D+9aXA/gTs4BdigHqsX5976k0bkvAImTbEYA1vYKL45uCEf+NFy1Q3
         6mPHhvh9n/4/jp6AttDYIJCRw3Gen7gSgsThp2kFx0d9IGnUnDYvQk59LTmRJ+WXjL8X
         2qnQ==
X-Forwarded-Encrypted: i=1; AL+hErG4NZ9sxzQNalyvX8YIQzmME+S/M1okI7VPrEbXpx7MHdXeNUsl0oC8AQyiGuSDajmgONwLKWv4Dd81x9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk+vBCAtuygpt8HMNzoxizrtJUnIWeVxiodJkPB3mQ6HMf5cPE
	z+eWOndrg/hjPBzlIyDpctzyEHd0GJ1b9wjiLGk9IjuyGKT5SDvUaTC4
X-Gm-Gg: AZFdTZdGqjq2UlPdj2x+FNV7KhtpsUC2ZMqbb1bYhzyHCmvlSVSWPJ/FSi28RhXWs4L
	AdpgOZc0xkLmQe9kbfJWxKnl2t8HyxlbQ7QZL6yymrmZwAtgvKyZQ98XOKUd0wkCV0310FNro26
	1SeWCbJ1cSSukwNEl8YK5IDzc6uf6mnhOJGDhL+uYwzjMLjM/I05uL2C6q0u6Q2o7JGvyORGr6v
	Cu9+zootRei6wXQw+5nLauEDTv5NMFO4Pg6Cz6w3W9Q1RobnutnZtbuGD6vLeEUF6r8W2lkLX50
	4umeb/vT2cybMByrwclf8lL9RKk4LdaRMyBgqeq8dEYKLxMTOsYLGN0fVjaTOoQJKc20Gjc83Sa
	lCi9UEPthbWbZ9z9hN+5M/oKf6ovkKiBsiJkGSrlzAWxX84hEArWwHU5rXCqskfgqxjc52WRT1v
	eNF1UEB21fIspLozRMaRrypP13m1klhliLkqHVwHghInfSr1AexS0ZSUkjolGJgDuFVhRDoTIR0
	Obvcph5uTfRcbhk8mClTIqbaxlVR36MlcObKcEP77WxQ/Q7Tmrh5J2DmhCNmRWxfNOdIrVg0DpV
	e2jP0eh1rzV/5XVvJ44FOoVKCtQWoPw7CH9CsiKLZ7Ny2X6UGQ20/9AvxPfYgs7Iw2yfkyWlg9D
	lKtKxzNA+CWa7nW01z1DxpnXJR0OwiIP5aWfYQX2cas+DhBQqWk6Qayb6AHq1GYnAfpSufTp/YC
	JsY57yTUPKGRf3
X-Received: by 2002:a05:6870:16ee:b0:49d:c9ed:21f2 with SMTP id 586e51a60fabf-508c38f7f1emr3542729fac.18.1797448130146;
        Wed, 16 Dec 2026 11:08:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1730bsm5987201fac.3.2026.12.16.11.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:08:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Fei Li <fei1.li@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 2/3] virt: acrn: Keep the module loaded while a VM exists
Date: Wed, 16 Dec 2026 19:06:13 +0000
Message-ID: <20261216190841.4149960-7-oss.patchbox@gmail.com>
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

A VM that the hypervisor refuses to destroy is leaked together with its
ioreq client threads and irqfd callbacks. They run code of this module
and hsm_exit() does not stop them, so unloading the module would leave
them running freed code.

Take a module reference in acrn_vm_create() before the VM id is set, so
that a destroy always has a reference to drop, and give it back if the
ioreq setup fails. Drop it when the VM is destroyed. The open file
already holds a reference, so __module_get() cannot fail.

Suggested-by: Fei Li <fei1.li@intel.com>
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
v2: new patch, suggested by Fei in the v1 review. The reference is taken
with __module_get() because the open /dev/acrn_hsm file already holds one.
It is taken before the VM id is set, so that a DESTROY_VM on the same file
cannot drop it first, and it is given back if the ioreq setup fails.

 drivers/virt/acrn/vm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/virt/acrn/vm.c b/drivers/virt/acrn/vm.c
index 3753b27c5312..2d354dda37ce 100644
--- a/drivers/virt/acrn/vm.c
+++ b/drivers/virt/acrn/vm.c
@@ -10,6 +10,7 @@
  */
 #include <linux/io.h>
 #include <linux/mm.h>
+#include <linux/module.h>
 #include <linux/slab.h>
 
 #include "acrn_drv.h"
@@ -34,6 +35,16 @@ struct acrn_vm *acrn_vm_create(struct acrn_vm *vm,
 		return NULL;
 	}
 
+	/*
+	 * A VM that cannot be destroyed is leaked along with its ioreq client
+	 * threads and irqfds, which run code in this module. Keep the module
+	 * loaded until the VM is destroyed. The open file the ioctl came
+	 * through already holds a reference, so this cannot fail. Take it
+	 * before the VM id is set: a destroy ioctl may run from then on and
+	 * drops it.
+	 */
+	__module_get(THIS_MODULE);
+
 	mutex_init(&vm->regions_mapping_lock);
 	INIT_LIST_HEAD(&vm->ioreq_clients);
 	spin_lock_init(&vm->ioreq_clients_lock);
@@ -43,6 +54,7 @@ struct acrn_vm *acrn_vm_create(struct acrn_vm *vm,
 	if (acrn_ioreq_init(vm, vm_param->ioreq_buf) < 0) {
 		hcall_destroy_vm(vm_param->vmid);
 		vm->vmid = ACRN_INVALID_VMID;
+		module_put(THIS_MODULE);
 		return NULL;
 	}
 
@@ -90,6 +102,7 @@ int acrn_vm_destroy(struct acrn_vm *vm)
 
 	dev_dbg(acrn_dev.this_device, "VM %u destroyed.\n", vm->vmid);
 	vm->vmid = ACRN_INVALID_VMID;
+	module_put(THIS_MODULE);
 	return 0;
 }
 
-- 
2.56.1

