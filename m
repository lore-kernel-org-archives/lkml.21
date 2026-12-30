Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662106;
	b=Mpjhh6c5IV+3KpPjJcyW9HCE9sQSb8dqS2nGe4MXNuODB4bBgT7az4fjs1kFUAgiM1r0
	 TxgqCEB8O2BM7+kpuY/JUuAEP3f8b+jccZQvyDZ5Cf2yHp6PxE8nxFIUXD2zcX8TsWWcX
	 0N3VcF9y/UyV0jJGVYfKOrBgqiE2dVlyrejE9OVlPJ9YQScuHZRfe9GVttqknUFEnKAPV
	 MqM+Z0lV0ThKOnvo8wB+HJ1dlDudrmr/uyrmJan+dWLMBEFdFzDmr+LLDR0EsePsbav8s
	 G/PXTewxzAz+TTMAREG3qylp3nj+3YQ4uaTMSUYRbxkavEEspuPcz7XBYU2e6Kxe0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=K6mxkA9CYIfcyV5lmf0uV0HkHqnmJCFCWXRgpsiW3EA=;
	b=JTuZyEoLfEL7EKTpzH5rdwO8qp4gr7nFyJULNyHDMYW8MRFSr39OurjKto7J/ngPX8yK
	 T1SfhXiQQz3wb4LvnUY7GPE1pd/mEHtcp8lmpi8aIA5MqSG2UzyDDBjnBDn/ZNyFNpJOt
	 oFGSDjftOAs7ZbJ8hrVzT65+hpD8lFMRq7Zk4PygO0KbpkcHEJ2Dlw5JlJt/zb0NyzAl7
	 EVIKKXWUD6KVNPy4SXgv5SczlQRLybMcZJgUuaT105Tfn0yoSVUgGPNQxhAhgdQVO7grU
	 tpEsH0aam7wo+lG1qNGURaFLNr1GOt6+h1FG7fmLkBjng1D1cqTRN5pUIpoEx7NbLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WMCTU7K4;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A44606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WMCTU7K4
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so10086741eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798662105; x=1799266905; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6mxkA9CYIfcyV5lmf0uV0HkHqnmJCFCWXRgpsiW3EA=;
        b=WMCTU7K4pJnrGBHrq3QjP5xmM8nuyOjHLUKNIsSYTDTrivGMZjROAYDqcj5bBB3Gnv
         qHnFwhyHT7nrs7Wh015mXIJ8ilJ2aUOL9TMVFnVEXDErliJKIRcMsCwQhhKJvqoqwj3h
         CgOtuSKKXl7dK2wYT3H+wXhqykLKvl2u03/bCS/0a5dyJ8xHBuFwgdb0yBnHx/EiGqEp
         bUwG7EvSY5RQbHBJ1wKQEEOuRHnEl/JDUnBL3/62QBt9bpsLG6VHLN0dxHVE/uBdGYEB
         rlzvgY5WIEwA4Ce9ZJfTnhajWfZjirwgYJig6KINVnUdjOcJFMX5vMk/sUj06aVPyYV+
         0AHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662105; x=1799266905;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6mxkA9CYIfcyV5lmf0uV0HkHqnmJCFCWXRgpsiW3EA=;
        b=bN9dEU8tdRLxfKFWjQEUSd5EFBiWn5oV9D6vWiu2UCbhOYVYJk/cUsrrYEaV5G9U6u
         YKtIb3RirWvAAZRZJGePA+kSiuazpwKZ6EdvN6A+FLvz1FM14mqiiyIuq6KQYGqXbha1
         TU5ZFO0aGu/ygt3GI1BZ0eWS1JKw0MMh3ROpiiDWhw44g3mF/FTW3YJscBLjbRarRy3D
         cK7jhSeSSxoCAEzEjuMeMix5TBkamUasH3lVMlYYTMBwT2BeimToXYAkSwm0A0SPQ2fT
         T7/BQfDdbHRpodayedk3uHDtK9wyhXUu2Ss/fQNxXwXJrPKbE2GW3CjbPX/2vVGYTOFY
         MUUA==
X-Forwarded-Encrypted: i=1; AL+hErEfWtlmHe9HPnExrR25D16M2J/bSXFcJmOtPjCBFLs3cDjyQudd3cBJj09S2COFmpQ6Z17RtjUa+j22FYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv4cpbYgq/UUMB/6ELWW4zqHi7YmxdQtH242w3WqVgOKmoMVUO
	f+LFL+Cm40w9XTkceNbY12p6r8ryt1Eoz5smgcJUVUd24Ya0wrlSBgxh1A85S6OogcumB/ejYBI
	320VtODYEmT8C4xeG1/Hu2mrPzjYeEg==
X-Received: from dybsq14.prod.google.com ([2002:a05:7301:710e:b0:381:e4bb:7fb7])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr10103404eec.27.1798662104699;
 Wed, 30 Dec 2026 12:21:44 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:42 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230202142.2953011-1-samagazaryan@google.com>
Subject: [PATCH v2] i3c: hub: Use i3c_master_set_info() in bus_init
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

i3c_hub_master_bus_init() assigns controller->this directly to
hub->hub_dev->desc instead of calling i3c_master_set_info(), and
i3c_hub_master_bus_cleanup() clears controller->this back to NULL.

This causes several lifetime and NULL-pointer bugs:

1. controller->bus.cur_master is never initialized, so reading the
   current_master or hotjoin sysfs attributes of a virtual hub
   controller immediately dereferences a NULL pointer.

2. controller->this aliases the hub's descriptor on the parent bus.
   When a parent-bus DAA re-adds the hub, the core frees olddev and
   updates hub->hub_dev->desc to newdev, leaving every virtual
   controller's controller->this dangling. Reading the virtual
   controller's bcr, dcr, pid, dynamic_address, or hdrcap sysfs
   attributes then results in a use-after-free.

3. i3c_hub_master_bus_cleanup() runs in i3c_master_unregister() before
   device_unregister(&master->dev) tears down sysfs, so clearing
   controller->this = NULL exposes a NULL pointer to concurrent sysfs
   readers. If i3c_master_rpm_get() fails and bus_cleanup() is skipped,
   i3c_masterdev_release() frees master->this, which still points to
   the parent bus's descriptor.

Copy the hub's device info via i3c_device_get_info() and bail out with
-ENODEV if the hub has no dynamic address. Pick a free address on the
virtual bus, preferring the hub's own dynamic address so sysfs matches
and skipping any address claimed by downstream I3C boardinfo entries
since i3c_master_bus_init() reserves DT-requested init_dyn_addr slots
only after ->bus_init() returns and fails with -EBUSY on collision.
Register a dedicated descriptor with the core via i3c_master_set_info(),
isolating the virtual controller's descriptor from parent-bus DAA churn
while leaving transfer, CCC, DAA, and IBI forwarding through
hub->hub_dev untouched.

Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this
before i3c_master_detach_free_devs() would make the master->this != dev
checks succeed for the virtual controller's own descriptor, calling
i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
master->this before i3c_masterdev_release().

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Tested-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
Changes in v2:
- Split out as a standalone patch and dropped v1 patch 2/2. Lakshay
  Piplani's v24 patch 01/11 already guards current_master_show() and
  hotjoin_show() against a NULL cur_master, so the remaining
  hotjoin_store() locking and i3c_master_bus_init() cur_master check
  will be sent separately once that patch lands.
- Carried Tested-by from Lakshay Piplani on FRDM-i.MX93 with a P3H2x4x
  I3C hub and downstream P3T1755 sensor.
- Rebased onto i3c/next commit 8704e453a745.
- Link to v1: https://lore.kernel.org/all/20261221204400.3701054-1-samagazaryan@google.com/

 drivers/i3c/hub.c | 82 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 72 insertions(+), 10 deletions(-)

diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
index 539028768084..474b76120bf0 100644
--- a/drivers/i3c/hub.c
+++ b/drivers/i3c/hub.c
@@ -84,18 +84,73 @@ i3c_hub_controller_depth(struct i3c_master_controller *controller)
 	return depth;
 }
 
+static bool
+i3c_hub_addr_reserved_by_boardinfo(struct i3c_master_controller *controller,
+				   u8 addr)
+{
+	struct i3c_dev_boardinfo *boardinfo;
+
+	list_for_each_entry(boardinfo, &controller->boardinfo.i3c, node) {
+		if (boardinfo->init_dyn_addr == addr ||
+		    boardinfo->static_addr == addr)
+			return true;
+	}
+
+	return false;
+}
+
+static int
+i3c_hub_alloc_controller_addr(struct i3c_master_controller *controller,
+			      u8 preferred_addr)
+{
+	int addr, start;
+
+	/*
+	 * i3c_master_bus_init() reserves DT-requested I3C addresses only after
+	 * ops->bus_init() returns and fails with -EBUSY if an init_dyn_addr
+	 * slot is already occupied. Prefer the hub's own dynamic address and
+	 * skip any address claimed by downstream I3C boardinfo entries.
+	 */
+	start = preferred_addr;
+	while (start < I3C_MAX_ADDR) {
+		addr = i3c_master_get_free_addr(controller, start);
+		if (addr < 0)
+			break;
+		if (!i3c_hub_addr_reserved_by_boardinfo(controller, addr))
+			return addr;
+		start = addr + 1;
+	}
+
+	start = 0;
+	while (start < preferred_addr) {
+		addr = i3c_master_get_free_addr(controller, start);
+		if (addr < 0 || addr >= preferred_addr)
+			break;
+		if (!i3c_hub_addr_reserved_by_boardinfo(controller, addr))
+			return addr;
+		start = addr + 1;
+	}
+
+	return -ENOMEM;
+}
+
 /**
- * i3c_hub_master_bus_init() - Bind controller to hub device
+ * i3c_hub_master_bus_init() - Initialize the virtual controller info
  * @controller: Virtual controller for a hub port
  *
- * Associates the virtual controller with the hub device descriptor so that
- * transfers are executed through the hub on the parent bus.
+ * Sets up the lockdep class for the virtual bus lock and registers the
+ * virtual controller's own device descriptor with the I3C core via
+ * i3c_master_set_info().
+ *
+ * Return: 0 on success, or a negative error code.
  */
 static int i3c_hub_master_bus_init(struct i3c_master_controller *controller)
 {
 	struct i3c_hub_controller *hub_controller;
+	struct i3c_device_info hub_info, info = { };
 	struct i3c_hub *hub;
 	unsigned int depth;
+	int ret;
 
 	hub_controller = dev_get_drvdata(&controller->dev);
 	if (!hub_controller || !hub_controller->hub)
@@ -123,13 +178,21 @@ static int i3c_hub_master_bus_init(struct i3c_master_controller *controller)
 		WARN_ONCE(1, "i3c-hub: nesting depth %u exceeds lockdep support\n",
 			  depth);
 
-	controller->this = hub->hub_dev->desc;
-	return 0;
-}
+	i3c_device_get_info(hub->hub_dev, &hub_info);
+	if (!hub_info.dyn_addr)
+		return -ENODEV;
 
-static void i3c_hub_master_bus_cleanup(struct i3c_master_controller *controller)
-{
-	controller->this = NULL;
+	ret = i3c_hub_alloc_controller_addr(controller, hub_info.dyn_addr);
+	if (ret < 0)
+		return ret;
+
+	info.dyn_addr = ret;
+	info.pid = hub_info.pid;
+	info.bcr = hub_info.bcr;
+	info.dcr = hub_info.dcr;
+	info.hdr_cap = hub_info.hdr_cap;
+
+	return i3c_master_set_info(controller, &info);
 }
 
 static int i3c_hub_attach_i3c_dev(struct i3c_dev_desc *dev)
@@ -682,7 +745,6 @@ static void i3c_hub_recycle_ibi_slot(struct i3c_dev_desc *desc,
 
 const struct i3c_master_controller_ops i3c_hub_master_ops = {
 	.bus_init = i3c_hub_master_bus_init,
-	.bus_cleanup = i3c_hub_master_bus_cleanup,
 	.attach_i3c_dev = i3c_hub_attach_i3c_dev,
 	.reattach_i3c_dev = i3c_hub_reattach_i3c_dev,
 	.detach_i3c_dev = i3c_hub_detach_i3c_dev,

base-commit: 8704e453a7451fd290345f9f3e0f53cfbf638718
-- 
2.98.0.rc2.307.g244b56dba8-goog

