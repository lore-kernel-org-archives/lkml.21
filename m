Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260884;
	b=XfD45KPgMB8GXau1bpmkAwwJhiiqrqjpjH82xaifXUlzxNxbcm9CHEyobdp0blSZI6jd
	 llxR21Tb+Wo4vbvTGiWV7AwkBLUnsg1BoX7aiwdaiDhNDe2vXg0pga+xAGHrfojMrslTc
	 MK0XiI0s/HNZqpU+ZHIUcu87hkmGn0sTJMeD8PqzEidl4sUKP7WwnpjSYRCHSKVeATcZq
	 vX0UeOyhQSeGdE/dCAGG1/ezjk/xbbohYAyGG4Y2uX3sLWC5o3W2Xm2FtQ+FweVTpA9My
	 t6A+8FshMRnRcEchrNNNO32ApFjK/+lBWD5pnawqLCIEUvW6Bjxm3/o2nuIN40sKm5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260884;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=19xlacg+zMzs/edEP/gCuejgLNbDvlP9RtsYd5wLvsE=;
	b=EzdJvvY7mBHr75J5+0Ui0q2KG6tPANwK0i9Gjmf3rqgEQV8TE9fEaTRPGK70mD2laAdu
	 0j/W72MgjVSfUjn1mpHoLTFj0Otb7/2/GZBXrfLJ95R/W16MhGura3elDFunmrj+YT4Cg
	 YQTCv+65+a9nRNc4BS8qnLf/sfKJjImKLvOQykK6BQ/ftipiRIaa9LCTrnSW69FTl13rR
	 NbbWjjhKBmKawGfJ4g/uU48Vzm82aoYimfwEYMyQwAtZkeAtICkioIHd+IpjVwmaefSey
	 V7O2aCKVy9hk3WD3a1W/3BZh5WP4zPPKv8dWmRag/PKcWWiyCEUXdDD68IPWG/o8K9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dFaqFvZl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39B70606A329;
	Mon, 14 Dec 2026 15:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B70606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dFaqFvZl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E07F6143D;
	Mon, 14 Dec 2026 07:08:00 -0800 (PST)
Received: from e142021.fritz.box (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B57D3F632;
	Mon, 14 Dec 2026 07:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797260883; bh=pgSSbr538H8Lr6bqsDvWMkbmvWxyI69aGRaVioSEvO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dFaqFvZlJZM4hjw70EeEOTVFalk//5kMuEu+cStH6CDUliIj9pURcSGzzVzd3m0SM
	 C7wzZYhSCqFCxDto+cWfeZR7PhL57rTVWh9T575wSqYpGrJzAQQ6M2N+MPPmBhF+fk
	 +E7HND0EkgDJxay81hh4W77Ybw/VPT3ltzw05J5w=
From: Andre Przywara <andre.przywara@arm.com>
To: Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Salman Nabi <salman.nabi@arm.com>,
	Vedashree Vidwans <vvidwans@nvidia.com>,
	Trilok Soni <trilokkumar.soni@oss.qualcomm.com>,
	Nirmoy Das <nirmoyd@nvidia.com>,
	vsethi@nvidia.com,
	Varun Wadekar <vwadekar@nvidia.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v6 4/6] firmware: smccc: lfa: Add auto_activate sysfs file
Date: Mon, 14 Dec 2026 16:07:31 +0100
Message-ID: <20261214150734.984329-5-andre.przywara@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214150734.984329-1-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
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

The Arm LFA spec places control over the actual activation process in
the hands of the non-secure host OS. An platform initiated interrupt or
notification signals the availability of an updateable firmware image,
but does not necessarily need to trigger it automatically.

Add a sysfs control file that guards such automatic activation. If an
administrator wants to allow automatic platform initiated updates, they
can activate that by echoing a "1" into the auto_activate file in the
respective sysfs directory. Any incoming notification would then result
in the activation triggered.

Signed-off-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/firmware/smccc/lfa_fw.c | 53 ++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 49a380fdf7111..067747c3a320c 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -150,6 +150,7 @@ enum component_attr_names {
 	LFA_ATTR_FORCE_CPU_RENDEZVOUS,
 	LFA_ATTR_ACTIVATE,
 	LFA_ATTR_CANCEL,
+	LFA_ATTR_AUTO_ACTIVATE,
 	LFA_ATTR_NR_ATTRS
 };
 
@@ -164,6 +165,7 @@ struct fw_component {
 	bool cpu_rendezvous;
 	bool cpu_rendezvous_forced;
 	bool use_cpu_rendezvous;
+	bool auto_activate;
 };
 
 static struct fw_component *kobj_to_fw_component(struct kobject *kobj)
@@ -313,6 +315,7 @@ static int enum_fw_components(int num_of_components, struct list_head *new_list,
 				break;
 
 			comp->cpu_rendezvous_forced = true;
+			comp->auto_activate = false;
 			set_component_flags(comp, i, res.a3, res.a4, res.a5);
 			list_add_tail(&comp->kobj.entry, new_list);
 
@@ -858,6 +861,28 @@ static ssize_t cancel_store(struct kobject *kobj, struct kobj_attribute *attr,
 	return count;
 }
 
+static ssize_t auto_activate_store(struct kobject *kobj,
+				   struct kobj_attribute *attr,
+				   const char *buf, size_t count)
+{
+	struct fw_component *comp = kobj_to_fw_component(kobj);
+	int ret;
+
+	ret = kstrtobool(buf, &comp->auto_activate);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static ssize_t auto_activate_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	struct fw_component *comp = kobj_to_fw_component(kobj);
+
+	return sysfs_emit(buf, "%d\n", comp->auto_activate);
+}
+
 static struct kobj_attribute comp_attrs_group[LFA_ATTR_NR_ATTRS] = {
 	[LFA_ATTR_CURRENT_VERSION]	= __ATTR_RO(current_version),
 	[LFA_ATTR_PENDING_VERSION]	= __ATTR_RO(pending_version),
@@ -867,7 +892,8 @@ static struct kobj_attribute comp_attrs_group[LFA_ATTR_NR_ATTRS] = {
 	[LFA_ATTR_CPU_RENDEZVOUS]	= __ATTR_RO(cpu_rendezvous),
 	[LFA_ATTR_FORCE_CPU_RENDEZVOUS]	= __ATTR_RW(force_cpu_rendezvous),
 	[LFA_ATTR_ACTIVATE]		= __ATTR_WO(activate),
-	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel)
+	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel),
+	[LFA_ATTR_AUTO_ACTIVATE]	= __ATTR_RW(auto_activate),
 };
 
 static void init_component_default_attrs(void)
@@ -901,11 +927,11 @@ static void clean_fw_components_tree(void)
 
 /*
  * Iterate over all FW components and trigger activation of all activatible and
- * pending components.
- * Since we would need to re-enumerate the list of all components after a
- * successful activation, and this could trigger infinite loops if a firmware
- * component still appears as pending, we create an array of update candidates
- * first, then activate each one of them.
+ * pending components, but only if automatic activation for that component is
+ * allowed. Since we would need to re-enumerate the list of all components
+ * after a successful activation, and this could trigger infinite loops if a
+ * firmware component still appears as pending, we create an array of update
+ * candidates first, then activate each one of them.
  */
 static void activate_pending_components(void)
 {
@@ -941,10 +967,12 @@ static void activate_pending_components(void)
 		ret = _update_fw_component_pending(comp);
 		if (!ret && comp->activation_capable &&
 		    comp->activation_pending) {
-			kobject_get(&comp->kobj);
-			all_comps[nr_comps] = comp;
-			need_uevent[nr_comps] = !before;
-			nr_comps++;
+			if (!before || comp->auto_activate) {
+				kobject_get(&comp->kobj);
+				all_comps[nr_comps] = comp;
+				need_uevent[nr_comps] = !before;
+				nr_comps++;
+			}
 		}
 	}
 	spin_unlock(&lfa_kset->list_lock);
@@ -956,6 +984,11 @@ static void activate_pending_components(void)
 		if (need_uevent[i])
 			kobject_uevent(&comp->kobj, KOBJ_CHANGE);
 
+		if (!comp->auto_activate) {
+			kobject_put(&comp->kobj);
+			continue;
+		}
+
 		ret = prime_fw_component(comp);
 		if (ret) {
 			pr_warn("LFA: LFA_PRIME failed for component %s\n",
-- 
2.43.0

