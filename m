Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108197;
	b=BbUfdAErycp3nXafOp++2+N9aOO2BIXk7Pc4SbNe3IH/qGOdg43+RRmuj1WVrIZlM0AS
	 /WeqSiAQS6Xyvx5ecQ2/JPsjqq4h337zrTi1CrSnY+IAGPyL3i5DZondEpIr0D0oApcc/
	 BNM25QxQkci/4HspO8HPDiklB3UJSvspva1NUxZKsUhN0YGLCezj/wSD2cksz5mAcSUBa
	 8nGW8cZt7l3P/Stp5bXjWRPDt9SiLGkONfiSieeYbbtvbrQZUotIv7vSQi6rJ4wJXfQJh
	 iOpJ9To7V7qv+YvzcFjU8EWDGPoqkqBA5HAmN8TA+mhYTnyY05Ks7jzcenX+ru7jkzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
	b=X1pjX1IK0XN+pDXFdmZ6r5DinB1gv7CwdilV6doo2/u3VuYHuDrNU6onivObZgEftIqM
	 AWCRrVOEIWRlZ5e0Ou+GPTDo1uxu6d98hkLE2pUKsY47S7ZSSI8abVz3QN9CSOtf8Tt5w
	 7LViy3JVqFXIapWocGSK6l27stJqUHyXBybrZyWycBKqjVDH+YgWoTjK9VfRWE0MVYuEq
	 g/J+o8mrDO5FeQM69quaedAiGrVZ0IuhuDWM771ZfyVA5A6xhZcG/4Qufcz45Ms9dqMy0
	 zN2tXcyh3p1Vm//ye/2nz4WbUK+9VKuz9+9LjBxedXwumIXBcv2tyI+R1A75JKNLVFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCIr2x59;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51E4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--khtsai.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCIr2x59
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f58b5fe292so29109965ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798108196; x=1798712996; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
        b=ZCIr2x59u6hP+mmD9APCyojD6Oq+JNRv06U0m3hgVqWh45QPgB6JxqFqB0KIeMQlrp
         08YlSUV48b5Akop+R0qE+eekIz6Dw6aVD3cwyVNdK5auaElx3bL1nfLiCPFViDC+Hsuv
         qd4M5XPtNVhMzTsfUdXD2keCmbxSNcpeyi71iQCOPLwnDZHIUqk3CSC04wa7dNhRsEcg
         ylZOU8XoFiOqQVyVpkUGDURsV6BqhIBcn2l8Af5xYmeE3KkxQphwk9eAtn4as1TKnR07
         md0M8yjxWOLi/uiFg6xLjucTz1A5CMmhl3OP8Jks51M/yIM3hxdkucCQYJkrR4LGbsko
         iQfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108196; x=1798712996;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XQwLXSqa1C4cyKiRPxIXTsk7h0Hsa0tNeKomzUteHr4=;
        b=Y8iu7d2hp8YtIs+PWMABL/NA9uP3Zv0bHEJeAkNMFC/bfQxVtYS6gVYTvBlsARvemz
         yRqw/GmPH6qjsQcQyDqM4gpiUbImA2qngpSV1JpkAzJzmzpGPN4o1c9SYRurvoOrv/wp
         Ib69wZPdxS0Lleu1htVvWMp5wiWXPsmscDNEOxdNu2a3MK/cAgWJzoHvBWdHioxODus/
         V+4t9CpuycvxjOCkTEQ8k3Z1OK7lXr1C3cTfng9j6BSeeRqQtUq7eu4TkwLkG/hhfjJR
         dPjGv88ndjld0raEJ43CnM44kwGjsq7ErNHrb0lJNmqlhiiFxLjyM4Qh/0tXP95/4E+J
         u12A==
X-Forwarded-Encrypted: i=1; AL+hErGTMM5BB4O55ktWl3X4nvj2iJxREl6gzdDuyQAqmvDnECxKcF/RBeLrRotZvBItDJVih58WoX8k2NAewXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjtPY+O5CTbLWa+OGZbPeFheENEHKunQE5c9ttVl3YVLetc9iW
	fRGFaE15budpLf5eSzIroJS0mmvhdXoNJxy6bG+0soz1U7iu7lcCneuDDG5Tfb+ILw97CL3fNXO
	lltlOew==
X-Received: from plog18.prod.google.com ([2002:a17:902:8692:b0:2f5:1b1:9b20])
 (user=khtsai job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c1:b0:2e6:f3ed:a551
 with SMTP id d9443c01a7336-2f77213cc78mr51611425ad.8.1798108195626; Thu, 24
 Dec 2026 02:29:55 -0800 (PST)
Date: Thu, 24 Dec 2026 18:29:40 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABP0LGsC/yXMQQqDMBBG4avIrDugaRTSq5QujPmNI2glo6Ug3
 r2pLr/FezspkkDpUeyU8BGV95xR3QrqhnaOYAnZZErTVMZY9pYD/BZ75YSoWHmZuIRrnLf34Op AOV0Sevme2+frsm5+RLf+X3QcP2m8ueR4AAAA
X-Change-Id: 20261224-b4-debugfs-regset-pm-0e969b43d95d
X-Developer-Key: i=khtsai@google.com; a=ed25519; pk=abA4Pw6dY2ZufSbSXW9mtp7xiv1AVPtgRhCFWJSEqLE=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108193; l=1513;
 i=khtsai@google.com; s=20250916; h=from:subject:message-id;
 bh=T5OCp16qrNxInHoD1vSQ1HE+eZUIPdVcBpzJpcqx8To=; b=0e/oQAhNXLjat0Qptm6vnxe2R2TltWHlEzE5FuA5acSiDEGMqYdpStpQdRRrpKhmnqRsgQCm5
 Ff5/zq/X3T7DSTilTak1HtO1A+EP0xy1CNt5VnvInliGHJpzdJSCexo
X-Mailer: b4 0.15.2
Message-ID: <20261224-b4-debugfs-regset-pm-v1-1-8b6309a87ddc@google.com>
Subject: [PATCH] debugfs: check runtime PM resume error in debugfs_regset32_show()
From: Kuen-Han Tsai <khtsai@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuen-Han Tsai <khtsai@google.com>
Content-Type: text/plain; charset="utf-8"

debugfs_regset32_show() ignores the return value of pm_runtime_get_sync()
and proceeds to readl() even if resuming regset->dev fails, which can
trigger bus errors on suspended hardware.

Use pm_runtime_get_active(regset->dev, RPM_TRANSPARENT) and return on
error before reading registers. Unlike pm_runtime_get_sync(), it leaves
the usage counter unchanged on resume failure, and RPM_TRANSPARENT keeps
callers with runtime PM disabled (disable_depth > 0) working instead of
returning -EACCES.

Signed-off-by: Kuen-Han Tsai <khtsai@google.com>
---
Found by code inspection while fixing a suspended debugfs access in
spi-dw-core.
---
 fs/debugfs/file.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/debugfs/file.c b/fs/debugfs/file.c
index f5d4c918765c..5a4d7a767e8f 100644
--- a/fs/debugfs/file.c
+++ b/fs/debugfs/file.c
@@ -1286,9 +1286,13 @@ EXPORT_SYMBOL_GPL(debugfs_print_regs32);
 static int debugfs_regset32_show(struct seq_file *s, void *data)
 {
 	struct debugfs_regset32 *regset = s->private;
+	int ret;
 
-	if (regset->dev)
-		pm_runtime_get_sync(regset->dev);
+	if (regset->dev) {
+		ret = pm_runtime_get_active(regset->dev, RPM_TRANSPARENT);
+		if (ret < 0)
+			return ret;
+	}
 
 	debugfs_print_regs32(s, regset->regs, regset->nregs, regset->base, "");
 

---
base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
change-id: 20261224-b4-debugfs-regset-pm-0e969b43d95d

Best regards,
--  
Kuen-Han Tsai <khtsai@google.com>

