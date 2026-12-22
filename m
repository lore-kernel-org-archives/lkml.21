Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958333;
	b=p+6FXGQV/bbsgDym3Wndcrt8sCPY47R9u/xY85XvBoRXuqSzp8u+mX9wSJTkK6CKKZjs
	 GuV8qrEMIlGfom08f5mARF+ouyqpBTiw/y1+803S2L9qVARnl62Ozy/8NrG7OewHHTFn1
	 RnTeUPNUda2/AbeksRDJAcWhzkd8pZ5vZRC+b/AWfOGczTRoIbseFhEoJXmQTlm6SGbeG
	 q0khZQRzi9lGQp8gJ1zkyQ/PJWTKxuCZQuwq6nbkcqFjci3eFJcQM/BTZMF9l8wchuCI8
	 GPPmB3XaJknP1/KP+/lHMVN1TdwmJ2RavsrjauD3sBeCljG/9V0NBDt1HSoIgWS3sFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
	b=YS9414Qj39CYEV3wCO8InzThI5oACNqoHIvyF2EZbriIf6Cyk52u2hXKPIi6aI7n2UC0
	 lfIlb5oNJjLwN0Yt1hHyWP+XejfTN5I+1XvSGosDT4ydN01xUmIxccztKkXVpXFcJQptz
	 50F5xCLqqVVi9eclRiReEL/uB+5Y5uBrpUuZzpV+7em9pjLw8+ZTPx8UvgnsGclnUAZgJ
	 xw3ccWVBKizkt+ZG6nQCvxPdKkvXRUvgKLbKr1sYLDdbBcnhxZEVcd6lW66cpkxbHoOKN
	 DqeLHXjfuL4zeFTCWfxplRgPEx5WvD+dipK3KhpIzQ2oT9j4qvsdxRxO6AI8tEpzXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLeGMfKL;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A2F606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A2F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLeGMfKL
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso779501a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958332; x=1798563132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
        b=FLeGMfKLufmFUOpwQ0AquEgaOF6NGS+llnbsWLEG0S4KfL5ivEe8AZ1OIDYOrHtyjn
         IpjQUPAmL4tNd/yySL+9j/kxaZES5L6wD/EB7XnQ99VmN7CSZBu5aG7f4Hzd3T0JRq27
         1OUGjxD1RUYFCrHbXjLS+PdaCTVFCkcQM1u2Aiez0M5FXL/1PtPW8rxNyVWLAMtisqZH
         QMtaz+Ydkh1uWjD7T6zz7nNCT2Qczz+c/2beBYAc61jlVQIAD88aNqw8WuetbyOnmDAU
         DFPZgb9+P4HLtRlhqOv5qbI3BQ6l/UfYcZRyOgnteU7/U1eHEZL/HiBPk2vcBLRPVTr6
         4rrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958332; x=1798563132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=08N/wQL15zu4Fyc0NLdXeQZ2lgFCA/5NZqPt2iwGZAE=;
        b=BRas0LLvJKczQwLU2kKPwzqZOJuGALnmcZvoPAPF9MNgS/hGktPIVysGPOLWPvKEk6
         mQPBMXtPAiKh+1GEYyWNFsLIubS0Wk+XQrPAE7cPAHJdiy3JfLfdStAs1YInxuQTBuVe
         fGb25zgZlbZSia7XPsWZW0i5PNViTwOdg986k18+buTtmXca1vx3Z5dGhRSDwEiRAgH3
         vfncLB7cNAy02N8rJCg0F1lirsbPRBUfoP4L1k2WgpKvh8Ep97UtHMGbqUwTUzKIpdwI
         +VLG1kQVmTqVFhTQ3IEeR9l+MUtPJ185Pnt4Le8vDkF/uCuyL0V/PNdjzxoOhGXyND2a
         kkaw==
X-Forwarded-Encrypted: i=1; AL+hErErjXs2yVrZc6P5wXOdoCIQO2z19JWYo+qbXCcOnDfW2jNotxlV/HYFUJg5A4tz/lr0XIWclSBWuaY51oM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGseFVeX1YrgAsZMf8+c2iz+vtjyjZofgJiJORVfkBz46UU5GWa
	g5hm7CElWkOyxZ3F+O6PNfW+FriDFD1fHQzYtOE7Vl9lJjkZpH7MTnpm
X-Gm-Gg: AZFdTZdMXeWJ6OYLckym+6SuRYUSubtrAWe96gwGMnn4aXVMv4KsUDTQoHd3hu1EZad
	d57OHWdnRDFdz8dqjwo9QrHzo/OznsqLcswaMufZUlEveNlSn9i9r68ftNB6f9LYzdSKTP6encf
	4iIw7BQLu4QaJOoXd71gyvxF5YKqNcp0hw5bp96Dqde22TCwUzEtG69WO+cj9GRJs2OEyNld/ib
	qzrC9GQLkgc4/KH4Ff8Dp9UGXD26bmzesCQzoToAwz73UgakhfiksUm7OBpFtig7nuZNz3wd76u
	EObfFn60uA4ehNyZqdE4K8zwbXVbZjNjpSPHLxa+iOy24iIv+6+jzMb/ScLUv+p6+OH95f2YEX5
	jqdiYy/hWnmikT5lO9JTlQ1Pkb1dckC1oM735KYDFGSQ2J51Ey0AByYixUMIusWP7RNKJMyGoeP
	OeyVdV/NMtvhUEQUWli4+aOk0vaqoo49wiDcfBPl/PcnfF8fnVwbqfulYW8BVuQ0rtv8Ac6Bn8r
	Z+WRy6GTyynQUYIYOUV8D81anToryZi+Ob2QIDfJJGs3UKE2K6qeiHknxwEFQvS7F0H3g9XsQrQ
	bv8xzBjYIaJNURf1z3pm9ng8ImHZ+4GLkfV8xHhRPY8F8ovS7th/OHPC2P8UQ/H8YO2NafBW04S
	iI6MDbIX1fjFfP2pV
X-Received: by 2002:a05:6a21:4903:b0:423:810d:dbf9 with SMTP id adf61e73a8af0-4306cd69353mr3014795637.41.1797958332463;
        Tue, 22 Dec 2026 08:52:12 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:12 -0800 (PST)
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
Subject: [PATCH 3/4] platform/x86: hp-bioscfg: Fix auth token leak
Date: Tue, 22 Dec 2026 22:20:39 +0530
Message-ID: <20261222165040.276740-4-punnaysharma805@gmail.com>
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

auth_token_store() saves the new token but never frees the old one, so
writing auth_token twice leaks the first copy. If the allocation fails,
the old token is lost too.

Free the old token before saving the new one. On unload, free the token
after the sysfs files are removed, so a late write cannot leak it or free
it twice.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 80cca4eb3b4e..09d92369a056 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -9,6 +9,7 @@
 #include <linux/array_size.h>
 #include <linux/cleanup.h>
 #include <linux/mutex.h>
+#include <linux/slab.h>
 #include "bioscfg.h"
 
 static const char * const spm_state_types[] = {
@@ -308,19 +309,22 @@ static ssize_t auth_token_store(struct kobject *kobj,
 				struct kobj_attribute *attr,
 				const char *buf, size_t count)
 {
+	char *auth_token;
 	int length;
 
 	length = count;
 	if (buf[length - 1] == '\n')
 		length--;
 
-	guard(mutex)(&bioscfg_drv.mutex);
-
 	/* allocate space and copy current auth token */
-	bioscfg_drv.spm_data.auth_token = kstrndup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.auth_token)
+	auth_token = kstrndup(buf, length, GFP_KERNEL);
+	if (!auth_token)
 		return -ENOMEM;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+	kfree(bioscfg_drv.spm_data.auth_token);
+	bioscfg_drv.spm_data.auth_token = auth_token;
+
 	return count;
 }
 
@@ -351,12 +355,13 @@ void hp_exit_secure_platform_attributes(void)
 	kfree(bioscfg_drv.spm_data.signing_key);
 	bioscfg_drv.spm_data.signing_key = NULL;
 
-	kfree(bioscfg_drv.spm_data.auth_token);
-	bioscfg_drv.spm_data.auth_token = NULL;
-
 	if (bioscfg_drv.spm_data.attr_name_kobj)
 		sysfs_remove_group(bioscfg_drv.spm_data.attr_name_kobj,
 				   &secure_platform_attr_group);
+
+	/* The sysfs files are gone, so nothing else can use the token now */
+	kfree(bioscfg_drv.spm_data.auth_token);
+	bioscfg_drv.spm_data.auth_token = NULL;
 }
 
 int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
-- 
2.56.1

