Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958337;
	b=1gjt4Mc9dEqKGaShC7XLiwwfB4LMy8PfDxCh3q403v8cl8jOdMEu4zioIjWC1U7Yr8F+
	 foWE7czc2ic2AltLtB3ZX9vfXhct43iIq4RC++SwP6IhS+zpI4QijYYMgCX01Qy/wDLL5
	 iAB6M/QDB/Mg9D3p3qBPHyT5QpjBSR6umT6Si6ublzwuivWv77zaHllkr9StfdMA+JnCS
	 E68XGUzsOwhtW70i6a3Ex6q71Xq9n9ZaQ/tsQQhMcUfLIkdZ4/TYpzR9HfCu9iM/zGM+H
	 1egLug2zzOYBAEv1avpzhj63zsQic/xRNoJVoKWaVaQhK4Z02dsjOflLPl8Gr3YI09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
	b=uML/3hAQibZ2T3XE+B/r567L1sFyx7QHakETVnuV9CNbhBxS+a5XWA22kkvzzj625NcW
	 I7CC9DyqJPQNvg/9e3SNMrsDxQSo826hjvidWrEujrGFF6U1iJzoz73UCWH43CFJgcwzk
	 2g6nZnwa8BjvQOj16lysR0zD5+/B53fycg/Cm8Qp2Z4IIi+T58+1U53+WPa6SA19mooLm
	 HrT/cfA7oFGKJHJKoPosxE1PtHSsGRqryoDNY8/OJbvOQekVByraMuRoWAa1s2tj2/8X8
	 DDhtoVJnPGD5y/CSQl659zk2hoH/T/+mFRJZe6UDcqDd03hvI4sqXLVKxfnEoQccmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8451D606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8451D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ccca948203aso433138a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958337; x=1798563137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=vz+P6x3yUYo+Tc07vwFWJrYobfNtIY4JOwmbnXnjM/arjBy3m5/e6pMoRYpDghx+0u
         LFQ1t0lbDzmyi5iD9j0dQrNcq2AdYadMh24OxHOHVFCf2BKvp/BpxAjPkXqj8lzUqZzw
         cFarHJ+N2Q71kKVrbc/QmtqhNdrhx69NAtEZ2cw0VOhFtICtHwvWCHnf74PFIHoAgURI
         P1zC8uPmYXNsOc19ED3tdLDraq2KIpArwVqePEz54eHuYdy9iVGs8tUG+BgqpFR4WisG
         1MwXCnEjOud2fFCIx5p5ciLxy1B5FdpD6p0j5wnR7sHoWFX73v1PshorxDpPhUWophkc
         stMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958337; x=1798563137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=r4c7pgOinihUj1kxE0LucSsnJ3zuAoQDU1KndVwrqFGSSsDLsjtUpZX3PCkBNKtMic
         RDGySMkzeOfbN89zTy4102WN9E6R+3AncUoU2e89VX6T9KR0QCvB5OR9QvSQ8HbMeiu8
         xsa1Jb8nhVH90lf6AKfSVnd609V+I4NSPXXrnCINuiPaKXhq8z35iGLzYes27S6PMlqs
         VnnSCkkkXz7ZOtTZZ4UCm/eruLVZlUEJeKLdebNtgx656Sq4gpojNfsaDMGsJQX07Z6s
         Y2EhcxpIMetizRqqb61uvjckPqbBe1ag19rp8S4qvtP6h9HcXRxDUOZuX7glAuamTWig
         1rTA==
X-Forwarded-Encrypted: i=1; AL+hErEoeLnEn3ERCPk1Yz/Y69xrvDSlvln1cPWC5ksFiPsBljsrU9Phrm62R35pYk4MU1EDvFJ8NXAIMmtqFF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrzlmjVJgwgoNOVcX5g3FOA1jJNzg2V3c1CzqZfLRD/6kaSPMx
	WdyYPt82iRESbjNOJN6WXMmKyO+iwqirF2HN8KcS9mvfxWCtLkfeIxqg
X-Gm-Gg: AZFdTZdVT7Qh9Hby2b4+BdeZ/pLiwXcbqrexhMxNgi6Bak4hZlO6JUP3FF1Xdp6na3S
	c9R1w7Tzwd91RYdgvvvC+sh0zAhlTGr5oWeyN5uxUPtwmqmvuLsItpf4ZlQaYiLbh5tQN8G8jjm
	GFn7slwX0CX/trjDETGOVSP88qNNBfdJxztM8Q+bw5BN1IZgus56Lh+zwN6VK9B3AHcRiJJQlA9
	jqu70I8F/xeiu2Ar8XiokKb3l1M4IVBX4Ea/g6CV21qJfLeDroAzzBqJsqGSMrqAvVb6Ea+G0qD
	GjLMaTzMHXi6afTpQ0+TPyAivYmTE6YINMC87Fv/ffFO5jeKau5UGZat0RPXvbZPaybAvO3wIWL
	O6ecgdVv+3/xz0iQ0ce5aX/wfvFf6+rouMYiOUm8DjYHveHDIuM+NSeKJRH8mRIvm7HdNtXsy2W
	KBzwvTccmeAwLt8+vYscQkMVEkG9ndmU2syxWBjCICy45ylGtsqOBdDm4A9e/acL9nyji/m7TyE
	+eDH+qLz3CUL/jkSFHJ8/a4vMJWvpNrQhCiOlgqmQdD9icLmCxmkepsOobEO/e0xaI0ngeI27tg
	t1gwjOPo3K7p8Dsu4DFFAQfYUqAJtyNJRoH+w2SEgK9jopDEgh8C09hcX+XgpZbUHE8EnUmbj60
	LzKh2Got6XPP3js6w
X-Received: by 2002:a05:6a20:7344:b0:42e:d66b:b1dd with SMTP id adf61e73a8af0-430dce38d75mr2760463637.18.1797958336858;
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and kek_store()
Date: Tue, 22 Dec 2026 22:20:40 +0530
Message-ID: <20261222165040.276740-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

sk_store() and kek_store() keep a temporary copy of the key in a global
pointer, but nothing stops two writes from running at the same time. So
one write can free the key while the other is still reading it, and a key
can also be leaked.

Each copy is only needed during one write, so keep it in a local variable
and drop the global pointers. For a single write, the data sent to the
BIOS is the same.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Reported-by: Zhenwen Liang <zhenwenliang@google.com>
Closes: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 --
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 33 +++++--------------
 2 files changed, 8 insertions(+), 27 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c7d483..d6251bb739bb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -196,8 +196,6 @@ struct password_data {
 struct secure_platform_data {
 	struct kobject *attr_name_kobj;
 	u8 attribute_name[MAX_BUFF_SIZE];
-	u8 *endorsement_key;
-	u8 *signing_key;
 	u8 *auth_token;
 	bool is_enabled;
 	u32 mechanism;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 09d92369a056..7d5274e518e9 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -237,14 +237,14 @@ static ssize_t sk_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.signing_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.signing_key)
+	u8 *signing_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!signing_key)
 		return -ENOMEM;
 
 	/* submit signing key payload */
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_SK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.signing_key,
+				   signing_key,
 				   length, 0);
 
 	if (!ret) {
@@ -252,9 +252,6 @@ static ssize_t sk_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -272,15 +269,13 @@ static ssize_t kek_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.endorsement_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.endorsement_key) {
-		ret = -ENOMEM;
-		goto exit_kek;
-	}
+	u8 *endorsement_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!endorsement_key)
+		return -ENOMEM;
 
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_KEK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.endorsement_key,
+				   endorsement_key,
 				   length, 0);
 
 	if (!ret) {
@@ -288,10 +283,6 @@ static ssize_t kek_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-exit_kek:
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -347,13 +338,7 @@ static const struct attribute_group secure_platform_attr_group = {
 
 void hp_exit_secure_platform_attributes(void)
 {
-	/* remove secure platform sysfs entry and free key data*/
-
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
+	/* remove secure platform sysfs entry */
 
 	if (bioscfg_drv.spm_data.attr_name_kobj)
 		sysfs_remove_group(bioscfg_drv.spm_data.attr_name_kobj,
@@ -376,8 +361,6 @@ int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
 	bioscfg_drv.pending_reboot = false;
 	update_spm_state();
 
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-	bioscfg_drv.spm_data.signing_key = NULL;
 	bioscfg_drv.spm_data.auth_token = NULL;
 
 	ret = sysfs_create_group(attr_name_kobj, &secure_platform_attr_group);
-- 
2.56.1

