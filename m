Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997272;
	b=zCneFbs2CPXFlMir3n5v7bpbch0aTn36qMDpeaD4SNkq/BK7Eb4nsiGhJE7qDOgj6Kuc
	 9flc9sWINUMIRYZeI5cyhXFAmIoJGBd1vz02Spe2QkQhyHCFZ4EWeTo5kDj2Gv1JP89ZX
	 64gNi7Dpf8t1q1fJcZFiYDIRImVWHd1dRCh+cjiKAM3czzRDOeEXBOcnBBucIpAeMbys2
	 kTj/FD/ZWPpvR0mHmSxT8RcSI1RC/atxLUAPF7KBJMIIEE30TZv8I8HuB/AXX7mkU0BOh
	 M178PkcKLl7uoIVu7hKNyahxhAVObIf9kdVjqiSmySyWPyitaOv0dXAEf8UPV9/5tsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
	b=5pRmYaevlxjF0iMnVl6Xd209qJhxgTaECtBwrMSnHFcNSgjsrgXoU89+hS7n44IRXxkc
	 b/vvVOhfXN70nm/6FAEsc7OIa7Bwhd8t7vs5UQuEet0zb+4NsSOOefKF5ry86FCYT39Tv
	 DsC5wD/6AJbRB0uQqQKoG2J74GLfnhjeyqDwkKbRcbDVRavRHBBVLybT36eBV6O9WMTf9
	 Fyoo9DcsQARG9Me68X0y+7PX8YryLNuK1UaWddqQYkBfyKDFhaZ6raZfT4ljez3e1F8XS
	 4HF9z7JSAzvunZqcIlOBmxaBcVTcOpZprwW1TtGan1gK+qyuYtARZ8tp7UzRw2cbtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA8E606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA8E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f24950ad78so746151b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997271; x=1798602071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=hmJk4cRJ3h76AUxgsqZwO9xPos/t9/kO7dbdDinTAtnLlkstt/g0rQ5VZcRJ10tBoY
         HFVhpBFxJSBlNpVchZ4DnlzOkrLJcTgt9ljIMdffMGXu0of4YAhK77mlBPo2l3j1vnAR
         Jpo9uE2kXgY1rk0IfNbYMLuajNe/topttsoAZl+WYUJrF0UpBRed6fUBaCCM1yFaPFP5
         0Z8+j92D6YW1QBxTwQaLYGknyCCVCL/ntPna55k+knPw0ZyMoUpezNqA6mbwuDavJTs0
         87uxa9iKuYPggpSwNglEk2a74UfZUmqfYqB37JJszbJ3j/wY8ICXJSvFjNCghHrYovJg
         q/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997271; x=1798602071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=e+Q1RMnb3/amSikOPyJ2OX+I6oB89RcAXi+cwtNy7Opvr1HfDLUO+FflU2UuGXtQWI
         6Ct5FpcoclG5hygB87w1pUQappgUBeiDenGWR3R2guRhYP03V8FlaUX/67RAd/lCyUla
         dunVnIZC6bit0WsPUA0KolXEQCmdL0hk/AA0bmv3nYXe3p4KUwhMReRT0YiOiItZbycH
         k646HHINjvH8dmf/CcX3ELd7/kpC+ByulpIQMzKb8Vl56BCrrp3J0IbcAG+irPTD4fF0
         DxNy0SK+o7yovSyzq+I2UKNfbw84HA/HlcPDoW5pkdanbwXKp6K+w5iYp12Kj6A+50ft
         mLRA==
X-Forwarded-Encrypted: i=1; AL+hErFtIvUTgSrbq7MQX+v/NMONcLFuRhWoVD32l8l/x/wIEoxZKUU8sgZYtmYpcg3YaCRv8loDJpqQfzQTTHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmCsOOBM4MF+hFG7/t+7q04CZKkClDvlnaYHz74LydWKuuUBjO
	oJS2RKPehKZkn9fJBm1Kf3lELdFuTjL4S50EfdPg9k8UixjTWb7zgavbUEdbiVVR/cQ=
X-Gm-Gg: AZFdTZdgq6yEYSyYlLczc/i8/RxYwzvrvb7M4oi72dUDLhoD8hxUxnFJLtexDlsfJCQ
	vocUJ/IN+G4XbbY1t869Mz9pCQsMpz+qeHx2kWnW9dHF4kuNGX3kpUKTuQrph0kE18JUYquyoVj
	KSKudbYUy8cjH11pZbVmW4GbUMe9MjRDBFePnuIGg4zJbMZo0Z6dGDDXarAXbtbTFB9ghtc9J41
	c+WvwMD8uBGf7Vqhm9QicIXibTniTrD3CrjlSrdXaOiXqrN69oEQPHsGnxaoPbvUs2HlQgkv7tf
	0Pd5KsIrXr9XVA9rDuLC5aONmxuyZqp2QZnz/JWCN7CXp8NqmjguxPRRn9UVntcDKsJXFyVflKb
	zzwv5tMH4FpT5j9pAca66dzIL4n+Ds99JSL5HrOjkgjR9tu+p+AuL/TBTjureYbQ8Hq/bP6KVSR
	1hFsn3m8R0z9wvXMa8+rPgZ7szy6X6RlXHsU3GVAjNDDwsF9LMFxeyqz1mQd3RqtvtvOMIL+min
	uQkJr7F1Ocwztc+Sd7db+tiKRMU0SPeapKn6/uxfZU+4KaJNT9oP6xuIljDB+ZeYynfeMST2xdW
	EQeiXEYqU5RkcDqQUO+eJK5rbLAI6M2gbYhb6kE00BeFloSKhPBU2YsFMHY50d1WjlJE2koyEmc
	+8y/u18JZyHk2
X-Received: by 2002:a05:6a00:22c5:b0:8f2:3b60:ff71 with SMTP id d2e1a72fcca58-8f274d80b04mr3933177b3a.19.1797997270976;
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 10/25] arm_mpam: Use the smallest internal PARTID count in each scope
Date: Wed, 23 Dec 2026 11:39:05 +0800
Message-Id: <20261223033920.69380-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

MSCs in a scope can have different internal PARTID capacities. An entry
must exist on every member that uses it, so the smallest table sets the
usable range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 35 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 ++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index c94dfcc98..bf62b5cb2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2881,6 +2881,24 @@ static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp
 	return comp;
 }
 
+static void mpam_limit_partid_scope(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+
+	/*
+	 * The driver assigns one internal PARTID (physical) index across
+	 * all MSCs in the scope. Each member needs to support that index.
+	 * A direct-index or unprobed RIS in any member rules out policies
+	 * on this scope.
+	 */
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		list_for_each_entry(ris, &vmsc->ris, vmsc_list)
+			scope->scope_nr_intpartids =
+				min(scope->scope_nr_intpartids, ris->nr_intpartids);
+}
+
 /*
  * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
  * component uses more than one MSC, its mapping must agree in all of them.
@@ -2895,9 +2913,12 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	list_for_each_entry(class, classes, classes_list)
-		list_for_each_entry(comp, &class->components, class_list)
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->partid_scope = comp;
+			comp->scope_nr_intpartids = U32_MAX;
+		}
+	}
 
 	list_for_each_entry(msc, mscs, all_msc_list) {
 		struct mpam_component *scope = NULL;
@@ -2915,9 +2936,17 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		}
 	}
 
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			comp->partid_scope = mpam_partid_scope_root(comp);
+			mpam_limit_partid_scope(comp);
+		}
+	}
+
 	list_for_each_entry(class, classes, classes_list)
 		list_for_each_entry(comp, &class->components, class_list)
-			comp->partid_scope = mpam_partid_scope_root(comp);
+			if (comp->scope_nr_intpartids == U32_MAX)
+				comp->scope_nr_intpartids = 0;
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 53de5d3ba..8bfc67997 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,8 @@ struct mpam_component {
 
 	/* Representative of components coupled by PARTID narrowing. */
 	struct mpam_component	*partid_scope;
+	/* Valid on the scope representative. Zero if narrowing is unusable. */
+	u32			scope_nr_intpartids;
 
 	cpumask_t		affinity;
 
-- 
2.39.2 (Apple Git-143)

