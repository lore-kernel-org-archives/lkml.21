Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393131;
	b=QHow9App4mwvnyiAuvjtZrGFjGUj6uZfyCGlA3QFjiu9AEXXzM9FUshKePLp93dp1i9e
	 KrcXjPTfyuynoOoh3aWu8U/SxIfyfe9nK9HbX0SfUfc8ZSKXGmKlScztOyPTibs7XRplM
	 gsld5yxRbI4ui0s4Uaam31yBYfOV/0iZpcAyH87BBnS/Nz3+IpQwATNjpKC7YNlnsU6kC
	 pFMBqoRcOrULdgMdhquJOB6PcXK8urPvxrmaPOJcdE9s0cIxSflokMcjJTi0EdeQxJuXQ
	 FSqjlZ9z51cwhsZiFVbnudh9KWbTNfMS1bQU+SZIspJ54qMnQihoHAhp8aNPmaAlqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=trmzF8gCovFW0OAn0J5HsnmIUpkRm/+xo6ehpLwYVVw=;
	b=lRS96fCBA5HcaKJCZIjhsGuQO5srvug86l80TphlSNPkb1O0X/We6ELNBDVpJSu3fKBj
	 yKM6J5lFDHzwOHP60JNAEE8KQADCZ9/ubUv+vTI3JrXWNvaAUF3oaAh5IGVs/iYPH2ezM
	 pG4xfeWn+iE6tlFqfNoATQiVXz7tjWCmSjjCA0YSJqVz/FU1BLBPQb/j+PE+D1Eo0M23Q
	 ixHiGqQBZea1pfPBuqgPUh8PuTlAluFosVmSv+EsPTBltIkQExmO3bFjXhaTD38uXWCtR
	 RBL8MQ5LVNOEwW73IyapYzOOE2pdntyNNrOY8jQMw0T8vwe/rgQ/KF8NyO/x5oURzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9qipeF+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA37606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA37606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9qipeF+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso998682a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393130; x=1797997930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trmzF8gCovFW0OAn0J5HsnmIUpkRm/+xo6ehpLwYVVw=;
        b=u9qipeF+tULJtr1yE5sXCzm1hwJJVJerQ27OV3fOECECYrPbjVbdBYtXZdZPqTw8Do
         emrSC7rC87jJzk642tL4K83Z9KWBYW4GcUtigoNTxRNM8rogkQZ0USqD4dDkgjhNp9Ue
         lflYkV55D3slV7qe1CymHJ7t3peXcPa3mCAxcb53XQn2Zx27JElRmCYgr2rQ0S9rqgrB
         CiPTL3NNy/OqeUsWrpg9CMm8Hg8updfNtJtt4dgLJ6BYqHh/xfXHimp3OWHRcaFopMEz
         2PCf8hWrpoAhGexhj7gSULqpO+ackNUOJgknhFM/up7KK99tDf1cq0C8h+DrqShMqDjC
         Wx4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393130; x=1797997930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=trmzF8gCovFW0OAn0J5HsnmIUpkRm/+xo6ehpLwYVVw=;
        b=owxe3HgT47NtX+HS2L4/FhF6AOoGWB1V8KuTPVuVSIT5gg35k9u4HgTVKo1o9DJuQk
         YpiCRDLLScY8L9Lo385rWXH9CSbEdRlsaeQvZsvCwuKgVUQD6I4cRIdV5rveNragY/PK
         tH0fVE9xezOOurM59aRHwtK6AqlEqkT+8hzWH5svOke61G5JVO54w631XkbGraQSlmiB
         F9uZa5MQ9m5/2+jTseM9ITtFlDaC8tAqGo+40SJVGgDZbkEx1mrXRwexdjP16fm/Byt7
         PbmuJQjCaCOLYjO7ii1lDB60D53udlKwWZZsTWE+5jaJ8gnXTBI2NwDuzn/qAlvpAZwh
         EnHA==
X-Forwarded-Encrypted: i=1; AL+hErF7Dl976YdXhCjTe3BOL7Ac/hv5m6BgvGvjg+PvSnc02FNhW0TIIzmHECqVoiSjYQ1Py1+AWDuOiANAN8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRTFQKXt0R6VVyRLFiTe871sZB/kH485vXpj6Z2+2QbkgHv3h
	3Rh2l6WoqFGSHyAvDjF9GSG3ly33kDWdLzXZnbZCn8YtA/m2CuypVRC+
X-Gm-Gg: AZFdTZcHaK4+vABXU7ZcBYcNRaMzSnxcb8GQkoucnk7ciOEC6b0b0TLbVuK3xUwougS
	apNojFAfC/hYzUs+goXnvLIRqcyX/b1teoB6GHUNPrgNMFSOwnthtpERCM3WWPT8izT/zgZOASS
	nTw5iZ+NcA2OkczXIPsZhnoMrKmBEv6UjCxQHwc0167o0QKxVJyW/ZzVepNpGvXaJLEMmO3UIMe
	u8owinI3ly9JDmTSaw1TBtxsaONAqniFi1o6wt9cyqyvRrH8TKgGyWIIqi/I4HY06KQQgKdWz7B
	O7bzcIU5YX6k/Jkv5VyuVbcD4GMHe8xFhrTqcAPOHt1m7DWoI6qtpqTaovw9FOEeGTcmbFrHFGq
	d7hVwreVJijlQ6SmaZl3cIfPBzyOFzAlE9nGGn9iKLxw3icDwWyNuBjUwT5YunsloyNyEx9PwyM
	yTSs7y3EbdFOESd/oOUycowQJoqo4OyolTVEkMVUW/GQc7qKzqrNUFUw0DppI8hJLcUvyuACMlz
	USCzNu0don0MbHD2NJtzABVG+wMY5+Qi/fxGjhpELo4wPsYXUQO1hxmbvmc8kgPKuSHcmNTGSd0
	ijGQQ75wGU1M4EmWOhSyws/HE9gr5aSamWAmP7t1w+d+/i584y+zTiQ=
X-Received: by 2002:a17:90a:e7c1:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3b94c9477d3mr662567a91.28.1797393130371;
        Tue, 15 Dec 2026 19:52:10 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94add6d0asm842352a91.2.2026.12.15.19.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:52:10 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: james.morse@arm.com,
	ben.horgan@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH 1/2] arm_mpam: register native MB_L3_MAX control for the MB resource
Date: Wed, 16 Dec 2026 11:52:00 +0800
Message-Id: <20261216035201.2924164-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216035201.2924164-1-leeonion.muyu@gmail.com>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <20261216035201.2924164-1-leeonion.muyu@gmail.com>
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

From: Ping Li <leeonion.muyu@gmail.com>

The generic control framework only offers 'native' control mode when a
legacy control has backing controls in its emulated_by list. The MPAM
driver registers only the default percent control, so this list stays
empty and MPAM systems boot with control_mode [legacy] and no native
option.

Register the missing backing control of the legacy percent 'MB'
control: MBW_MAX itself. MPAMCFG_MBW_MAX is a fraction of the
theoretical peak bandwidth (fract16), so the control is declared
proportional with resolution 65536 - a native schemata value is the
raw MBW_MAX threshold the hardware takes, with no percent conversion
and no platform calibration needed to use it.

- mpam_resctrl_control_init(): register the MAX control in the legacy
  MB control's emulated_by, so it is only exposed in native mode.
- resctrl_arch_update_one()/resctrl_arch_get_config(): dispatch by
  control name; the native control stores and returns the raw value.
- add/remove_cpu_ctrl_domain(): create and offline domains for backing
  controls. They are not in r->controls, so for_each_resource_ctrl()
  skips them; the domains share the component with the backed control.

PoC-quality: values of the legacy and native control share one
mpam_config (one hardware register, two views).

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_resctrl.c | 71 +++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 6da8eed215c7..7717e597b975 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1290,6 +1290,37 @@ static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
 		r->name = "MB";
 		r->alloc_scope = RESCTRL_L3_CACHE;
 		r->alloc_capable = true;
+
+		/*
+		 * Backing control of the percent 'MB' control: only
+		 * exposed in 'native' mode, hence emulated_by not r->controls.
+		 */
+		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
+			struct mpam_resctrl_ctrl *nmax;
+
+			nmax = kzalloc_obj(*nmax);
+			if (!nmax)
+				return -ENOMEM;
+
+			nmax->r_ctrl.type = RESCTRL_CTRL_SCALAR;
+			nmax->r_ctrl.name = RESCTRL_CTRL_NAME_MAX;
+			nmax->r_ctrl.scope = RESCTRL_L3_CACHE;
+			INIT_LIST_HEAD_RCU(&nmax->r_ctrl.domains);
+			INIT_LIST_HEAD(&nmax->r_ctrl.emulated_by);
+
+			__set_bit(RESCTRL_SCALAR_FLAG_LINEAR,
+				  nmax->r_ctrl.scalar.flags);
+			nmax->r_ctrl.scalar.min = 0;
+			nmax->r_ctrl.scalar.max = MPAMCFG_MBW_MAX_MAX;
+			nmax->r_ctrl.scalar.gran = 1;
+			nmax->r_ctrl.scalar.resolution = MPAMCFG_MBW_MAX_MAX + 1;
+			nmax->r_ctrl.scalar.scale = 1;
+			nmax->r_ctrl.scalar.unit = RESCTRL_CTRL_UNIT_ALL;
+			nmax->r_ctrl.scalar.reset_val = MPAMCFG_MBW_MAX_MAX;
+
+			list_add_tail(&nmax->r_ctrl.entry,
+				      &mpam_ctrl->r_ctrl.emulated_by);
+		}
 		break;
 	default:
 		return -EINVAL;
@@ -1474,6 +1505,8 @@ u32 resctrl_arch_get_config(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
 	case mpam_feat_cpor_part:
 		return cfg->cpbm;
 	case mpam_feat_mbw_max:
+		if (ctrl->name == RESCTRL_CTRL_NAME_MAX)
+			return cfg->mbw_max;
 		return mbw_max_to_percent(cfg->mbw_max, cprops);
 	default:
 		return resctrl_get_default_ctrlval(ctrl);
@@ -1528,7 +1561,10 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
 		break;
 	case RDT_RESOURCE_MBA:
 		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
-			cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
+			if (ctrl->name == RESCTRL_CTRL_NAME_MAX)
+				cfg.mbw_max = cfg_val;
+			else
+				cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
 			mpam_set_feature(mpam_feat_mbw_max, &cfg);
 			break;
 		}
@@ -1823,6 +1859,8 @@ static void mpam_resctrl_add_cpu_ctrl_domain(unsigned int cpu,
 		return;
 
 	for_each_resource_ctrl(ctrl, r) {
+		struct resctrl_ctrl *em_ctrl;
+
 		dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, ctrl);
 		if (dom) {
 			mpam_resctrl_online_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr);
@@ -1834,6 +1872,22 @@ static void mpam_resctrl_add_cpu_ctrl_domain(unsigned int cpu,
 			if (mpam_resctrl_setup_ctrl_domain(cpu, r, ctrl, comp, dom))
 				kfree(dom);
 		}
+
+		/* backing controls share the component they back */
+		list_for_each_entry(em_ctrl, &ctrl->emulated_by, entry) {
+			dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, em_ctrl);
+			if (dom) {
+				mpam_resctrl_online_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr);
+				continue;
+			}
+
+			dom = kzalloc_node(sizeof(*dom), GFP_KERNEL, cpu_to_node(cpu));
+			if (!dom)
+				continue;
+
+			if (mpam_resctrl_setup_ctrl_domain(cpu, r, em_ctrl, comp, dom))
+				kfree(dom);
+		}
 	}
 }
 
@@ -1869,7 +1923,8 @@ static void mpam_resctrl_remove_cpu_ctrl_domain(unsigned int cpu,
 	lockdep_assert_held(&domain_list_lock);
 
 	for_each_resource_ctrl(ctrl, r) {
-		/* The domain may be missing if its setup failed. */
+		struct resctrl_ctrl *em_ctrl;
+
 		dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, ctrl);
 		if (dom) {
 			if (mpam_resctrl_offline_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr)) {
@@ -1877,6 +1932,18 @@ static void mpam_resctrl_remove_cpu_ctrl_domain(unsigned int cpu,
 				kfree(dom);
 			}
 		}
+
+		/* backing controls have their own domains, see add_cpu_ctrl_domain() */
+		list_for_each_entry(em_ctrl, &ctrl->emulated_by, entry) {
+			dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, em_ctrl);
+			if (!dom)
+				continue;
+
+			if (mpam_resctrl_offline_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr)) {
+				resctrl_offline_ctrl_domain(r, em_ctrl, &dom->resctrl_ctrl_dom);
+				kfree(dom);
+			}
+		}
 	}
 }
 
-- 
2.34.1

