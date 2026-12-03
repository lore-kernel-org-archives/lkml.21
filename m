Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324729;
	b=YW8H+ELyZSrY8zX8VKq8ljqiomM9o0T0vieuLaSipivmLLqdbWyUCtCLUsgF2ZVQzyrY
	 CEF/Ep0TNeOiloHlNYo0EV2Cfj1LD/WBEpLvGsQk8tOL7uC3f0d8/m7Pdac/FQskZfC/f
	 yvD13D19VIYF/2AdrSYtXrLPk+GvGLcCNedaIQiYsF+sqIYgZYjvCsdXA/ULv81/CFTlu
	 1rRc0vp86o4BFG40cIJW4UKFIGmZqvypAXKgjFRj0tpR1oVYsA50YnFXpPtZvOQOxsZGP
	 egdAH2b6Tgu4l5sjcttDFhNMShTamWXyA9MdeZ7bwwCHEDY/wdoMiFWCGr5u15cMYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324729;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EFAlqPd4MqPtbWe6zI7zXBtWP0ry9nGMFlCogK0OLyE=;
	b=IoaAYYMEtuDq1zT9SQKBj61+9bPEoM42jDNOL9bQfgw5eQ8tR2Bjo37u3vIZ3mjWDoVu
	 vJE2fSlvPothOrDRugVfP/EQimmeySna4Xg8VEbcT+UgKBZV4oITciJ7Xxe9qayLCP7ag
	 tmUafC5sV8rQOI5Oe2QM478abQ6f/EarTTI6cXuWg09merxsotUjLuzw4FUjIoaRYf5QR
	 yaVjbtR5+oruZaz+QpRIUlq3w0LHhKHZm9o1kNtxH1Kmq18LI2KXMKbNyi94gubkPxg+M
	 sOjUTWraJYVOxC80UdrHr6WghkqeIu/vZSHAP4dBohJdMeSwATpAXb3sLKl+S3zD4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LhM59tmC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32DF5606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DF5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LhM59tmC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F159014BF;
	Thu,  3 Dec 2026 11:05:25 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1ECC03F632;
	Thu,  3 Dec 2026 11:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796324728; bh=kiTWs4Ww5oSpkzSNvqGwTtpCLdejuQoK7WFic7egFSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LhM59tmCjFePML/sjU3LxqYhZgGba/di0Mnuldk9c3HtoR0QeoIAl207QsDG5ph8j
	 nX/HjNRjcOjIz1gjQFmdKXNCcXYnxq9u/OgvIJN/SiGBpxQXceUf9NmcYomSsraduZ
	 CxZZpwSwsfD1dPwAyuYrg219Q81GksqsZTxVqPxY=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	sudeep.holla@arm.com,
	maz@kernel.org,
	steven.price@arm.com,
	aneesh.kumar@kernel.org,
	gshan@redhat.com,
	jonathan.cameron@oss.qualcomm.com,
	kvmarm@lists.linux.dev,
	oupton@kernel.org,
	linux-coco@lists.linux.dev,
	alpergun@google.com,
	sdonthineni@nvidia.com,
	lpieralisi@kernel.org,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Date: Thu,  3 Dec 2026 19:05:00 +0000
Message-ID: <20261203190500.429721-2-suzuki.poulose@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203190500.429721-1-suzuki.poulose@arm.com>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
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

Right now, we configure and activate the RMM at boot. This is not ideal
if there are no users for it (e.g, KVM is not enabled in CCA mode with
kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
hibernation. Delay the RMM activation and leave it to a user (KVM or
PCI TSM which may use RMM as the TSM for IDE setup). Use an rmm_mutex
to serialize the activation requests.

Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
---
 drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
 include/linux/arm-rmi-cmds.h   |  1 +
 2 files changed, 54 insertions(+), 15 deletions(-)

diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
index 77255a90e0a6..8e53d4ff9ade 100644
--- a/drivers/firmware/arm_rmm/rmi.c
+++ b/drivers/firmware/arm_rmm/rmi.c
@@ -15,9 +15,12 @@
 
 /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
 static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
+static bool rmm_ready_for_activation;
 static bool arm64_rmm_active;
 static bool arm64_rmi_is_available;
 
+static DEFINE_MUTEX(rmm_mutex);
+
 /* is_rmm_active: Returns if the RMM is ACTIVE */
 bool is_rmm_active(void)
 {
@@ -804,7 +807,7 @@ static int rmi_rmm_config_set(unsigned long cfg_ptr)
 	return regs.a0;
 }
 
-static int rmi_configure(void)
+static int __init rmi_configure(void)
 {
 	unsigned long granule_feature;
 	unsigned long granule_size;
@@ -1081,23 +1084,10 @@ static int rmi_init_memory(void)
 	return register_memory_notifier(&rmi_memory_nb);
 }
 
-static int __init arm64_init_rmi(void)
+static int rmm_do_activate(void)
 {
 	int ret;
 
-	/* If we can't agree on the RMI ABI version, don't proceed further */
-	ret = rmi_check_version();
-	if (ret)
-		return ret;
-
-	ret = rmi_read_features();
-	if (ret)
-		return ret;
-
-	ret = rmi_configure();
-	if (ret)
-		return ret;
-
 	/* Activate the RMM */
 	struct rmi_sro_state *sro __free(kfree) = kmalloc_obj(*sro);
 	if (!sro)
@@ -1123,6 +1113,54 @@ static int __init arm64_init_rmi(void)
 	/* Mark the RMM is usable */
 	WRITE_ONCE(arm64_rmi_is_available, true);
 	pr_info("RMI configured\n");
+	return 0;
+}
+
+
+/*
+ * rmm_activate - Activate the RMM if it is usable.
+ *
+ * Returns 0 on success. i.e., when the RMM has been activated (or is already
+ * ACTIVE).
+ */
+int rmm_activate(void)
+{
+	int ret;
+
+	guard(mutex)(&rmm_mutex);
+
+	if (!READ_ONCE(rmm_ready_for_activation))
+		return -ENXIO;
+	if (READ_ONCE(arm64_rmi_is_available))
+		return 0;
+	if (READ_ONCE(arm64_rmm_active))
+		return -ENXIO;
+	ret = rmm_do_activate();
+	if (ret)
+		rmm_ready_for_activation = false;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rmm_activate);
+
+static int __init arm64_init_rmi(void)
+{
+	int ret;
+
+	guard(mutex)(&rmm_mutex);
+	/* If we can't agree on the RMI ABI version, don't proceed further */
+	ret = rmi_check_version();
+	if (ret)
+		return ret;
+
+	ret = rmi_read_features();
+	if (ret)
+		return ret;
+
+	ret = rmi_configure();
+	if (ret)
+		return ret;
+
+	rmm_ready_for_activation = true;
 
 	return 0;
 }
diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
index a84e50ac851c..1aa3a293af11 100644
--- a/include/linux/arm-rmi-cmds.h
+++ b/include/linux/arm-rmi-cmds.h
@@ -65,6 +65,7 @@ static __always_inline void rmi_smccc_invoke_once(struct arm_smccc_1_2_regs *reg
 	arm_smccc_1_2_smc(regs, regs);
 }
 
+int rmm_activate(void);
 unsigned long rmi_feat_reg(unsigned int index);
 
 int rmi_delegate_range(phys_addr_t phys, unsigned long size,
-- 
2.43.0

