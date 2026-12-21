Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885846;
	b=1DcERPAbbcexMq6hxLY/9moWmd9+1UfmIvKjj73ALnBzTFmorVBZoyFeT6xA241qMnWY
	 ytTLkDBmRkPO+GhIFajJtRBBOPAkSb8xdT+7uRm7seUoGSPt7UT4hxaZkG8sa/h2dY5uT
	 0/PXyfdReX6+pG+rxXOG/I0awFSbJVIgliYRrcEIIomMyAJGbEgIdNVlCqqQAFksmF9uJ
	 soWiCTatwaE8PzITmkaE6b2fRmIpaF/9cD0FCJT+gL2wSZ1JDRx3SmBHkQMakx8rljmUq
	 vynlvDLeZWLCXNuhhEn7m6eUJZ9IXl7QZ3XxWJ1f74Ml2BFBG44QhHn7E8hR2ZZXdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tDyuO68yJV0xdcRCyuFEnvnM1PbiDikPsrRT1XzPrmY=;
	b=wz2/QvAeo7PeyGBoGpPBUec/B47s3Sib0E2WdMVPyNx1wO2uLMtVIblpDp33s3ghWLng
	 LiXVqlB7w1ca7wEAXawQaPFJOMPw6QMD+wZ1NqTN4p+A+VR18xRPd3i3+/5dlSDBMuNuC
	 UTbLHADrSGpRTplgvLqOa+PESNwb0vyRnUSCyIBrHQXm5/gAWb/A1cAyivX/dJxIzJiTe
	 XH4lTm4GlfvbfnpvEceHk1D9nAWvERrCxqEquLjuQ6aG8WxD4kHqh26cfLSvp6PeOQ87b
	 LjLX6NNqyQ4BN4FeVdVSzs87TUT9p7HXi7Bw0LXtt4wGqDWi5yNOD678j0F147ImuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hsFA9UxX;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16BB606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16BB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hsFA9UxX
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so270937eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885845; x=1798490645; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDyuO68yJV0xdcRCyuFEnvnM1PbiDikPsrRT1XzPrmY=;
        b=hsFA9UxXX10+izmI+grF0veT8wUiX1P0uQLALBKSHiptB895lqR8XEmXhmOUiaGOsE
         fssNOW1YYjinml4Smf7RmPkz7l+ggWiUD/ikbKN+Oc3wZ9EsmgrywCDV1E8eWCUzc66o
         zuMUg3fpPSMFUo1oEjpdLjpUx1jbNhQyye4aqBqBjAZYiCYW9Qfm1dmiIZaxIbe1P40Y
         PbmSjv6eSVRrOGDQjxKndgknE2cg5BF9MfqkGfs1mOx3G74Q0a0Cd3tvqon74cDmshvN
         woWo73yOtGu46QjtZlRA11w1cgl5Nbsk5WLFeJsS4kRLM7v34JBPYBjILKYiuSULjUX7
         UcJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885845; x=1798490645;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDyuO68yJV0xdcRCyuFEnvnM1PbiDikPsrRT1XzPrmY=;
        b=tnBJSfottqbmxn9UUICyBqFuiuUNvT7MGteyDEtcC5Ju+PjJs/w2wUHAknmFkej45x
         J6sQs1DcLx4hTcQV1/cEdAi5HV1nxuq0hF/vmdB5V9Zga2Z5VV5C2HD000vHcQplKwGc
         FytV67dkzepR+PmMVpJUK7jm6VmyGi+9t6SL9I+XuODkKkSGkL5Naj4F8+3+q5Bv2qlr
         NiV2isyW1RAPI/dOx2YyTd2Y/huh2J4P13zLVBFGBWF0LsfDRgZv6taholqqbPIMgX7M
         KH+FiywDNdiCTQgzi179QUXmjB9cgsu3P79VjmZDC824Bzu4xBDqYLVM5umhNu90aZ5T
         mSjQ==
X-Forwarded-Encrypted: i=1; AL+hErGDm5Pq1zfTaiGDlFJadKQhrygjPuHT8aG/stXPhUSDYuf0SKeIl8f3Xc4wFSFhFOBNts8Upz8VA9qq3bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmYMHxA806RG+FhP/P18JBA/rchemJDo5nExTqD3p8sdDM5YLF
	KnzkHW3xk0n1+h5BCKVeVOuIv9IYGXe+gdfuZW9Atao7uU3HbAzqCyiexmMKIP90Yi21i2SKXG9
	3wBhYFq83kf4kxKc0Qp0ruHz/29LfRQ==
X-Received: from dybph1.prod.google.com ([2002:a05:7301:4181:b0:385:e49a:dd09])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:30c8:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38a9a0a6880mr11305871eec.25.1797885844383;
 Mon, 21 Dec 2026 12:44:04 -0800 (PST)
Date: Mon, 21 Dec 2026 20:43:59 +0000
In-Reply-To: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-2-samagazaryan@google.com>
Subject: [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in bus_init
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
Register a dedicated descriptor with the core via i3c_master_set_info().

Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this
before i3c_master_detach_free_devs() would make the master->this != dev
checks succeed for the virtual controller's own descriptor, calling
i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
master->this before i3c_masterdev_release().

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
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
-- 
2.98.0.rc2.307.g244b56dba8-goog

