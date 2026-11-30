Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005886;
	b=ZOLTVAlTJV+SUzpepIKs60raM+Yw9yhHz71cylVyJC7px+gLglGO5Xl6yISNyrodDbfb
	 cu35pcFIyd4sNsWWZHY3hjQt323jmolHmHQI5/2W4Ydh62uhLuejxsftFaEZaanVld63L
	 zfEswQwaQJrWEyhyAQGzoTbWTWDGIegn1TCvjXghghzozSkKs+PTnE6JWlDp5sR0GMLKQ
	 IiV9Lxuyi9wNzgdtNGlcMvijieUnvTCnGN3DaX/UQVcpJ+iR6xZWzRvYA9oGqhLbgm3aQ
	 qosK8D4ksWapgkxjZrWKflf7+RPg/pVg2EBvhO1TEWxFPENWX64dlYUX+N+GUQxol8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
	b=ipfjBc8Ddq+wjk9tTLVkTO72IElAgHrQssuP4xKEVYTxUUUEt73y0N4hpMsjMEsbmzGX
	 OYoJqhS/rSk8nsvy9P1mOkcBpWcXN5zJ1Tb+IkhrfM5rR/5VhRaR/84I5wqjmG4TsxN/Y
	 RsmW3ZxbAo/mLOU+/jZkxI2ioglDSzdwYBK9Ih8GWGclliE6r9fl2NioI4/sH/ruTP6hC
	 g5ghC4T2R00nESuHbhFgwPYwLb83Fai3dXevw9WrBoL9oIVrMRb8NQHiwP3nuUDSm7pgg
	 dL5Q5a7/HXsujOQ4OOGhPnVNsCZ3GYzau01WJF1DsdfgUWnyDHELNu2artuX+X9sTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A07B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A07B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cddc250d815so3719644a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005886; x=1796610686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=VdJg36QlMNXVS6CanSGwdiXIavc1gTv/sKUEPIqpWNulvL4EYwO8pqkLyI5Y9k34ca
         6qBoovbjTpxo/EJ2Lbri3gAiFjIl6LYY+oCRbD/C7h+rEYmW0i3hQP3iDmQKpHcpkbfD
         qpKBg3s36GSmJOXcKlLo1rewHQOnNVDAkbx/5Xxcoh74hf1cEZ8pUykLfVtxwyFj2eGZ
         iLvtpEN6Ic+7+E6q6gjQVgGjAdNc9yzp64K8DZIcutEl6E0da42wEW3RfslEQU3gwVM2
         7aOPU8k2rRmzEBsPOGFWZA/YUtmT3u/IrKDNqgWGHasldb8LeVIFK5nEeYzrgVnHlpOp
         IWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005886; x=1796610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=F3/dg9CSAu0tx/bZzeUmP07S0UJ311+/t0bjMcx3mFozsSb2SYE5VsSsW640n1nxfx
         hfzzmFF66OxKKYfV3vBim0cNsOfTFCZqL5wMJENu6w/Lii2afT5tj5hZ1HmyzVymD6yU
         dr2lmQrM2ogwb8Tvin8ezSf0x10yfeQE755rDOgAssNCtZh4Szbb7ea8Z00IDto9Iufw
         cUUpnsg8bVif+Lq9SVoVcBffCLFJLdczeMOWnBwusbKQ5B7DimwGn9PAoCFp8UVGnjfW
         MLCFyLlJDxW4Y4piJMcU6CQEEivICCPqi452bV51fb2ws9ojJfM6yfdtwhmnCHv3hkpi
         /mGw==
X-Forwarded-Encrypted: i=1; AL+hErF1zhp9k9GxyC1CvfMw+8TZEIwB/7ZbUZgLrYepcn3yrf9ZiqSAOY/5qCLWWGdxB+dKwybbPf/IkTpRw2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QMctufjgH7UPGAAMgyqkGt4MCjJm927CcKgVeYZVJuxnpar7W
	T+OTQiSmoRUQrSLqPwEGv6I1XJR1LeCsgWbDbsSEH+fbbt+oMClqjA9p2FXI/z6bgVc=
X-Gm-Gg: AZFdTZd2Qf8TdZMxpsRDyg6Jh02WwqQGNbLSQReT0TU2cSV9enN6axxvBVDW7j1dZnJ
	hbmqFLZ7DSXoWKzf8kmPKhNYWDqH8WnnyY2/qZ8w4o8NNsnn873aLD9eUIH/cKw2a1CpUIfNsir
	o7SBaH+xpW2TzFoTto6i9gSOq+w3286WFS+RMjkd6+jSqSoiTGW+Nrr3Xt6MDSQW7k9u+xg9Rwu
	N2LG0GqFOgm/rUtcQMJ9Z+pJx8HHc9lzGn+tvg5jpVsZP4QQ6akENdNUhkXaw35W1XjI6D/wnDO
	c6lUKSAlscxorXtOeZIYMS/u+moIQk7VC0q+G+Dn1S8k0bmXtPnY1Yb+BOaNB0FfLBZ7XBb0xpw
	9R8dyTrUMiu+vGdVviEovfjKLWDpJVPNg8L2JdpJstL8yT5zpEJooQ+mwovcjElU0CxEDl1bk8z
	rQb/Ybl6IZV45tgVhrzfjnGVi1MAelqUqZEhd3mYx9pPeXSr2OBxsTzjt8yH1IXtJQz6AHLaQ66
	Tc3VD63c9srBiKG3lTvp9aXBe1Rg48NGcDb0gef6gI0m23Pkj+hH/aZhuayFtwnKvISdNo7YQNt
	LUT99NfYU3ND+iq89DyfKpP5tRYXineVijK+F1jVF5scl7kqmmeV7EDr4F8ASyrI96j7qaUZk+7
	4PF+Ct1GLOgenNA==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31686562a91.32.1796005885831;
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 09/13] arm_mpam: Separate request and internal PARTID limits
Date: Mon, 30 Nov 2026 10:29:25 +0800
Message-Id: <20261130022929.71748-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

PARTID narrowing allows an MSC to accept more request PARTIDs than it
has internal configuration entries. Treat the request and internal
PARTID limits separately: use the full request PARTID range for
components using narrowing, while direct-index components remain limited
by their internal entry count because the request PARTID directly
selects the configuration entry.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 46 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index d0b8f4c3f0c2c..4925b61be162c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1149,8 +1149,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 					  nrwidr) + 1;
 		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min_t(u32, msc->partid_max,
-					msc->nr_intpartids - 1);
 	}
 
 	return 0;
@@ -2952,6 +2950,24 @@ static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
 	return found;
 }
 
+static u16 mpam_component_safe_partid_max(struct mpam_component *comp,
+					  u16 partid_max)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (comp->uses_partid_narrowing)
+		return partid_max;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (msc->nr_intpartids)
+			partid_max = min_t(u32, partid_max, msc->nr_intpartids - 1);
+	}
+
+	return partid_max;
+}
+
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 {
 	return comp->uses_partid_narrowing;
@@ -3300,9 +3316,12 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 {
 	struct mpam_component *comp;
 	struct mpam_class *class;
+	u16 partid_max;
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	guard(spinlock)(&partid_max_lock);
+	partid_max = mpam_partid_max;
 	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
@@ -3334,6 +3353,16 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 		list_for_each_entry(comp, &class->components, class_list)
 			partid_narrowing_enabled |= comp->uses_partid_narrowing;
 	}
+
+	list_for_each_entry(class, classes, classes_list) {
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_max = mpam_component_safe_partid_max(comp,
+								    partid_max);
+	}
+
+	mpam_partid_max = partid_max;
 }
 
 static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
@@ -3783,14 +3812,6 @@ static void mpam_enable_once(void)
 {
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3802,6 +3823,11 @@ static void mpam_enable_once(void)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_enable_set_partid_narrowing(&mpam_classes);
 
+		/* All request and internal PARTID limits are now known. */
+		spin_lock(&partid_max_lock);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
-- 
2.39.2 (Apple Git-143)

