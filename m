Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067911;
	b=XXb8OCfJjrPW+fVXeOS2zjhtYVydRFrai3aAhazKH3BkJcLA32FEbQJmb4TrMluhuIfg
	 Lu1FX5n2HepSpW4ebFnmI68Qltlp3oHK9PO3bXUSRw3PAJSUBSibSBKU2OISsL1xOG889
	 iicKcmCne1nQ4QEbWYcMv0dI2GWGLSrwV79vX8sx5EXkRVKV1gYYsrzP5t0L8TycGxM8N
	 4FehuFwpR6uLEpNnsGQabz1o66Re9lhEDox37+qAJfZpHh+Lk0g+EZQUF5xefIxMu3V4H
	 clk+bbOQJrIRrqt3YyDctI6YU9SDQqkK/D2wZejGVlXb2sZmnFJyZi3GTehJxLmzcwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YkYoHL4Xt3Ir/Qc0NlQgxgNZVcadp4e/FDjqTi/XV8w=;
	b=lopiUGgOe8bNPLaYtMClY/jVeol/D6Y7w2H4i+/f0pkSHpfCUCYwFABZNFZTw1HGH875
	 0LdbTjPeqYOLveKppd23H1kG6CJO26w6mIxsV1PiA2ogSZ+KzQFuQuFlTN21DiaAPwCGA
	 +cQZVAcbZ6Gv3ETmDDueK8eAdkSdyzFzGuspzzeB5rw6Irhcbd93eINlj4DVQpL+6IB5+
	 ZejMeqZsiI1zb8n5kY4Ph1JzOKf+zQxIxE2jS/zBtSOEni673pWSL9JShB0SuiqHB0+wB
	 Di+cqdjIgGfxSlt8Z4tvp/qkma+JlMr8hi5bxKp7EBeiqVopeFxE/AvP9HzqCrRD+Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbdeYLub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB710606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbdeYLub
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067910;
	b=MmOBPelwruL/SaD/4SvYh2t8iRQERaNIbvlQr7BfW6bhio1Hl72Pkas0xs0QzMn5G6bW
	 I2tfEaECzNIfp3IOPP9oPwzZ8Sg4eCVdeeCJg479i6o0RK++Ua1fo3uSfyzsxKPslYJ7Y
	 9x502MxrR6hTd9SXkMNseBXroCKYOlsDTzTkutJQ2RKBRCGnFbwUk6w3z3m1slsBAccOE
	 XxllGdPkiadVwzLTW1Xx+wTy/zUfYqL4HQTzZ1Ocvi7OwBP8nz5WvyQ8wiCUJrNAwhv+1
	 uwQpEHE1oVZuBrHvDXGojflJZmT94a6BHVT9a/97OHonTHFlD7H+qgnH5MiVt4GbXUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YkYoHL4Xt3Ir/Qc0NlQgxgNZVcadp4e/FDjqTi/XV8w=;
	b=h+EQWwbUEZKLn553V3h/umeq+I680DNrngPOTU0KX4kivBmK+65kJYUTK1owwEB6DIPu
	 BtK8+5RtAnEUzx8NWJFYppZMyyhCUXEbNjXD2DsSiEytnnXjeA/3kkUhQ5xdpi0cQzcEy
	 z02ifKSFRn1Am6gWpqzg6fsG0eVKhTSKt/YtiNY4GWRYoJeu1zWgVu+wIg8ENruWuE0zd
	 1zvNG/inMbdh2McCmKhxFmc+Uz+XgJyK3u8Pcnq/2q67/D265j0DbEyy4QnePmtycd/bj
	 Ik0S1u7/8yx2Yyga81iwaImgsV5AWynmzMbbluHkM9An663Nuoz4GGyiqW+Lgyr4kyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F32A71F01567;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067910;
	bh=YkYoHL4Xt3Ir/Qc0NlQgxgNZVcadp4e/FDjqTi/XV8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EbdeYLubQGOMMqlRYMiwyzzCDs+mwGZ06Xg8CebTdqXE7U6Xl2H03JxCuOChqoGim
	 u0mgPZKh9VXZxhuyJLrkvGjGC3VtKa6s9s9dmGxPvu1Wydo3BtKobXKmNxoYRaqD5f
	 Mhohw7Dy+GbGHaPCVowdmrVJLy1ZXVZFr5+dTqI5IvT2LX6NlINRtvWLA0tbA3aYbB
	 zvOzL52j9THrasI5O5/d8mCCOEYX6eTq8HNBgSW4dl3NOVf1mJx+r0i05+S8oyrRH8
	 gbyOKXJ5gGAnlp9trzCJDjpQwNvTG82LETlTfE6WtXLrDIRgBsaeBVgrXDxZH3bXYJ
	 YzDQMDu642P5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7500F52D7D;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:31:46 +0100
Subject: [PATCH 2/4] i3c: fix Runtime PM refcount imbalances across IBI
 lifecycle
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-i3c-core-v1-2-3a2b9a91ae74@microsoft.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
In-Reply-To: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>, 
 Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, linux-i3c@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Felix Marti <felixmarti@microsoft.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067906; l=6546;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=XT/FiaOFKtikUXUqpriNUSqnL90W9J6fAFe5N4RoNGo=;
 b=dhBDIH+ICGTV0YjzpXC04dB4In/SMR5Al7VpbRSCxpIr4EhTFzmPuvgMIIIRXydKkO+nVxvcr
 HPm1fo+R+BCA63e4fYWKBx9HyPB4qPJ7ewU6mQqAIXMR/4PzlZFz+hx
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

When !i3c_bus_rpm_ibi_allowed(bus), i3c_device_enable_ibi() holds an
active Runtime PM reference on the controller until IBIs are disabled.
Several paths leak, underflow, or invert locking on Runtime PM:

1. Calling i3c_dev_free_ibi_locked() while dev->ibi->enabled is still
   true (for example after i3c_device_disable_ibi() failed because an
   unplugged target NACKed DISEC) frees dev->ibi without dropping the
   active-IBI Runtime PM reference, keeping the controller permanently
   RPM_ACTIVE. In addition, i3c_device_free_ibi() must acquire any
   rpm_ibi_allowed Runtime PM reference before i3c_bus_normaluse_lock()
   rather than inside bus.lock.
2. During duplicate-PID DAA reattachment in
   __i3c_master_add_i3c_dev_locked(), olddev->ibi->enabled is cleared so
   its active-IBI Runtime PM reference transfers to newdev, but if
   i3c_dev_request_ibi_locked() or i3c_dev_enable_ibi_locked() fails on
   newdev, that reference is leaked.
3. Calling i3c_device_enable_ibi() on an already-enabled IBI leaks an
   extra Runtime PM reference, while calling i3c_device_disable_ibi() on
   an already-disabled IBI drops a reference that is not held.

Pair the active-IBI Runtime PM reference strictly with transitions of
dev->ibi->enabled between false and true, and acquire rpm_ibi_allowed
Runtime PM outside bus.lock in i3c_device_free_ibi().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing I3C IBI teardown and
Runtime PM handling; Runtime PM autosuspend was not active in the mock
QEMU controller, and the patch was compile-tested (W=1) on i3c/next and
regression-tested on an integration kernel under 2-SMP qemu-system-arm
(-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical I3C hardware
attached).

Fixes: 990c149c61ee ("i3c: master: Introduce optional Runtime PM support")
Cc: <stable+noautosel@kernel.org> # depends on core IBI slot refactoring
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i3c/device.c | 30 ++++++++++++++++++++++++++----
 drivers/i3c/master.c | 17 ++++++++++++++++-
 2 files changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/device.c b/drivers/i3c/device.c
index 93adf4c74004..ed9c8a05a1a4 100644
--- a/drivers/i3c/device.c
+++ b/drivers/i3c/device.c
@@ -166,9 +166,11 @@ EXPORT_SYMBOL_GPL(i3c_device_get_max_write_xfer_bytes);
  */
 int i3c_device_disable_ibi(struct i3c_device *dev)
 {
+	bool rpm_ibi_allowed = i3c_bus_rpm_ibi_allowed(dev->bus);
+	bool was_enabled = false;
 	int ret;
 
-	if (i3c_bus_rpm_ibi_allowed(dev->bus)) {
+	if (rpm_ibi_allowed) {
 		ret = i3c_bus_rpm_get(dev->bus);
 		if (ret)
 			return ret;
@@ -177,14 +179,23 @@ int i3c_device_disable_ibi(struct i3c_device *dev)
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
-		ret = i3c_dev_disable_ibi_locked(dev->desc);
+		if (!dev->desc->ibi) {
+			ret = -EINVAL;
+		} else if (!dev->desc->ibi->enabled) {
+			ret = 0;
+		} else {
+			was_enabled = true;
+			ret = i3c_dev_disable_ibi_locked(dev->desc);
+		}
 		mutex_unlock(&dev->desc->ibi_lock);
 	} else {
 		ret = -ENOENT;
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
 
-	if (!ret || i3c_bus_rpm_ibi_allowed(dev->bus))
+	if (rpm_ibi_allowed)
+		i3c_bus_rpm_put(dev->bus);
+	else if (!ret && was_enabled)
 		i3c_bus_rpm_put(dev->bus);
 
 	return ret;
@@ -206,6 +217,7 @@ EXPORT_SYMBOL_GPL(i3c_device_disable_ibi);
  */
 int i3c_device_enable_ibi(struct i3c_device *dev)
 {
+	bool was_enabled = false;
 	int ret;
 
 	ret = i3c_bus_rpm_get(dev->bus);
@@ -215,6 +227,7 @@ int i3c_device_enable_ibi(struct i3c_device *dev)
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
+		was_enabled = dev->desc->ibi && dev->desc->ibi->enabled;
 		ret = i3c_dev_enable_ibi_locked(dev->desc);
 		mutex_unlock(&dev->desc->ibi_lock);
 	} else {
@@ -222,7 +235,7 @@ int i3c_device_enable_ibi(struct i3c_device *dev)
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
 
-	if (ret || i3c_bus_rpm_ibi_allowed(dev->bus))
+	if (ret || was_enabled || i3c_bus_rpm_ibi_allowed(dev->bus))
 		i3c_bus_rpm_put(dev->bus);
 
 	return ret;
@@ -280,6 +293,12 @@ EXPORT_SYMBOL_GPL(i3c_device_request_ibi);
  */
 void i3c_device_free_ibi(struct i3c_device *dev)
 {
+	bool rpm_ibi_allowed = i3c_bus_rpm_ibi_allowed(dev->bus);
+	int rpm_ret = 0;
+
+	if (rpm_ibi_allowed)
+		rpm_ret = i3c_bus_rpm_get(dev->bus);
+
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
@@ -287,6 +306,9 @@ void i3c_device_free_ibi(struct i3c_device *dev)
 		mutex_unlock(&dev->desc->ibi_lock);
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
+
+	if (rpm_ibi_allowed && !rpm_ret)
+		i3c_bus_rpm_put(dev->bus);
 }
 EXPORT_SYMBOL_GPL(i3c_device_free_ibi);
 
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index ee4430b6a3fc..5d3bcc36ccd9 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2889,6 +2889,8 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 	 * him.
 	 */
 	if (ibireq.handler) {
+		bool ibi_reenabled = false;
+
 		mutex_lock(&newdev->ibi_lock);
 		ret = i3c_dev_request_ibi_locked(newdev, &ibireq);
 		if (ret) {
@@ -2901,8 +2903,14 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 				dev_err(&master->dev,
 					"Failed to re-enable IBI on device %d-%llx",
 					master->bus.id, newdev->info.pid);
+			else
+				ibi_reenabled = true;
 		}
 		mutex_unlock(&newdev->ibi_lock);
+
+		if (enable_ibi && !ibi_reenabled &&
+		    !i3c_bus_rpm_ibi_allowed(&master->bus))
+			i3c_master_rpm_put(master);
 	}
 
 	return;
@@ -4501,6 +4509,7 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 		return;
 
 	if (dev->ibi->enabled) {
+		unsigned long flags;
 		int ret;
 
 		dev_err(&master->dev, "Freeing IBI that is still enabled\n");
@@ -4509,8 +4518,14 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 			ret = i3c_dev_disable_ibi_locked(dev);
 			i3c_master_rpm_put(master);
 		}
-		if (ret)
+		if (ret) {
 			dev_err(&master->dev, "Failed to disable IBI before freeing\n");
+			spin_lock_irqsave(&dev->ibi->queue_lock, flags);
+			dev->ibi->enabled = false;
+			spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+		}
+		if (!i3c_bus_rpm_ibi_allowed(&master->bus))
+			i3c_master_rpm_put(master);
 	}
 
 	{

-- 
Git-157)


