Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393134;
	b=x3uCrihZ31YTwAT6G2wK3fBMhr9q3hQrJRKbS5LDDI96G3FZlaSiT60+pUFLp+bMZPTu
	 nBoqHbF07Ae+x1UWWCiUxqI84Qklp9Nqj3vE2zbuj5MGV1lqQdgrIMQeP+TvN5I5F4NR3
	 giDrMxoqiSC9J2laCYB0tGeDjdq226uG9EbsPRqNwva8n0DF5qwBwnMkmiozEoK0jkJ2P
	 hqloGtAkNGO4jLg8nYkjc7Qt0QFEIWcGCWl4KMc6MkWmEgbpAFoxsMh+wbfsN6zMkSEpp
	 1ZS58O6QENh4G23gZ6XMvxUIJrpY1Mqcs5fdrM9qkl4eFOnKOa3qrwLj3B337oEteDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oAbZiBbs1qgJ1T58hR4tlnrfI4fTteYD+7GyJvzE+0k=;
	b=Cz8q6Z2KUXujCOfXCF+W+WImvXo6+hMqmcWjLB3GXgqPqE+FAfybiBBqN0LSbiq5+Vyn
	 6IDu5Z3HrfJE8FID0q0bqW5jH70Y33xVkK1EpBHo9lCz4FF6Klot4JKg0x90+hJ6V1z3i
	 bqIZNrfNm1+vcjcfCuJpWLiqHkBcQErxMymyCI3y8Vc9FtDUB2DXD+QOQkE+zzuOq6yS5
	 j4o2hbPPAhXgItHrMYad5SbGNhMftSgScMcZNoncgO4/hf0+n4GodFlwMs89GQM3RIkN0
	 HidzFWkApl6WIzgAOSIH3ughrHZOVe2P0RDSjjJ38OXy4wEST6wumJwi2yus+zX+W0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loZpvZIn;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92889606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92889606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loZpvZIn
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso698276a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393133; x=1797997933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAbZiBbs1qgJ1T58hR4tlnrfI4fTteYD+7GyJvzE+0k=;
        b=loZpvZInB0shH6io3FMyQDYOAMxCCHek3u/PfldfeYy08YWXZUkiup5LakxbtGicld
         Lh7/pls+e8WetB/Xkh5jZkICwRNPkb0NKyhidZEvgOTZ4tjCOGbKrppY2eg9OhkALM8b
         uku9/kporPJbKzbxbmQJmDMWSus2W9GagZ3IN320UD7UZO9RIhAlpi5LeCUh6lH86x4o
         H+aBukztjZ1xwTz2G8P1YxZs4LT0BgLu19V9YaIDPQ0n43qjkODqq2+pdsesDGHjopnw
         qS0gFWfhPps57RCwFIyTz0zMPJgATxvIO99Tf/ycCFe3VUMC2jpZvuA+cP+GjiCj65ym
         g2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393133; x=1797997933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oAbZiBbs1qgJ1T58hR4tlnrfI4fTteYD+7GyJvzE+0k=;
        b=LV7Jc5no6MkjOBX18tzhleU/IqiqND+PJDlA7/SMUhvns2GKN3oEwVaLohhgsoFEcJ
         YIJ9jJhR+xADd31RWCMEnhBZ7ef1HuOfN05Vh9Ky5Zxdo3t7t3g29/2nVQdl0WcRi9Vg
         y1/WTkTh6A8VJhGr5Q9bb95qoijWmd6IXtNVw13O64O2Ter8IGEoprKp+o5MDyHksJYv
         EC6sHLdbTAXTbnstZrXM46gRFkcLR+6wVXm28rZNabreXLNV0qcbIbUBgKuySbgapfPw
         86lcxGYH3JxfyINh027pe1XfgZzCjRHv26FmXWvxnfcsoqSUsmjq5l8M+yxV6sVnCbxj
         +z0A==
X-Forwarded-Encrypted: i=1; AL+hErF2Vu8qDExMvU0lqGu15Ff2wLHTb1xFTZ97GrY2ObeckI2PBAo+/sMjPngNYmHW3e7ewSdf6NgZsIWaMBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFitG9zhphn2X2MlwhBFjjxfp8V6n+IX8PaYejHpFHRfajVnFU6
	SghYerqSN2OTaqqFUNyAmmHLCRflvgzNPRgF/QVQB5mdaO/j8tc7MobV
X-Gm-Gg: AZFdTZfajWt4hlOMRy3atbhB15fDWVCdsrfPO+B2U/08uiFjUP/ly+ECiIGVUw6cFnc
	gCQoIlWduX8v7s/sQinF5DnNeoCsxU8aRBEoQdF2GEl9eOh7D9wliNTNFQib6jayiEpF5tyQ3y+
	3j5pTFdhywous1pp0zOSKOolCDciuZPypOhkwFsBoE8VTeKzHiU+FhFPgwSH207yLDY6EwGxQdR
	h2qX0s3zF6z3gE+OUCrB2OA3gJJ/uty1qpWOSj98npOZj81I+bhrpN9DkQZb+d9hN4P0Q7+1J5P
	dtDH7WeUI7K2RvyFpYdLPM7d2g66JKvuvL3TWJRGhtbsZ/MOKRu5uCpcYHLwtSsScMcS2eynmd6
	7iwB/vCtJQSZpuPOvwOjOZKoqtSsbrcbmN9+Ck/QGYnCRiaToX+qABvcraO5DxMYK34ZY9cFJnT
	jtDNXhigB8APPdCPnRdnbUsjPuNNeWKjNnWlPiYiCGv2oTdCI3KfwvAXi1nNsgKnUyjCvlXim9I
	eTWXMT4B4XICu/e1xDY9R/LVB48pQAlBmrxI9W8sAlP6cqIL0dXABIXVlZqyhUVlaXIg1dKD2Wv
	bUfmqKtOaDDGk5oFBT5cQRaRKhfnq9idkDOjmBSIHzhLosGiB8mRyoo=
X-Received: by 2002:a17:90b:4a05:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b94c9abb2fmr735276a91.34.1797393132957;
        Tue, 15 Dec 2026 19:52:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94add6d0asm842352a91.2.2026.12.15.19.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:52:12 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: james.morse@arm.com,
	ben.horgan@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH 2/2] arm_mpam: apply staged configs of backing controls too
Date: Wed, 16 Dec 2026 11:52:01 +0800
Message-Id: <20261216035201.2924164-3-leeonion.muyu@gmail.com>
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

resctrl_arch_update_domains() iterates for_each_resource_ctrl(), which
walks r->controls only - backing (emulated-by) controls are not in that
list, so a native-mode schemata write was accepted by the fs (staged)
but never applied: update_one() never ran for the native control and
the readback kept returning the reset value. Seen on real hardware as
a native schemata write silently not taking effect.

Also iterate the emulated_by list when applying staged configs; staging
(have_new_ctrl) decides what actually gets applied. Same pattern as the
add/remove_cpu_ctrl_domain() handling of backing-control domains.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_resctrl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 7717e597b975..59d0a1ee7ceb 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1631,9 +1631,18 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	 * controls? How to communicate to user space?
 	 */
 	for_each_resource_ctrl(ctrl, r) {
+		struct resctrl_ctrl *em_ctrl;
+
 		err = _resctrl_arch_update_domains(r, ctrl, closid);
 		if (err)
 			return err;
+
+		/* backing controls are not in r->controls; staging gates what is applied */
+		list_for_each_entry(em_ctrl, &ctrl->emulated_by, entry) {
+			err = _resctrl_arch_update_domains(r, em_ctrl, closid);
+			if (err)
+				return err;
+		}
 	}
 
 	return 0;
-- 
2.34.1

