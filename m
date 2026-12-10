Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920789;
	b=GzcimXPV3i3CEtA/G2yoO6Kp9Lx44yut4dRrKb7gaoamfMfUWY1USGSENSXKuihaklTk
	 g72hswX0kVVPojkIbM2nJTAHftLOM9UjDpy9ux9664py43dBc1VtGpzZ5qgQdOdoHjHqU
	 b0W9lNB3UTGmqv5Q4rM1OHsIn/bZ9v08DpYW5UspPftaGgIKEfD6eNUYpv5nsVDzq2SpU
	 5/cjG13wGdWXN0cFjJyUQiP+vsAcVphgZZhNX1q5YJLxayta0Xcoamw8nykXN70zvsR7G
	 B4WYVQtJb/FZcvuhI57nRfhwPBoBYPPH+KEv9gnCmzVcrhz9XuLla89leZpYIOKubcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
	b=2z80mTGKpu4MaeaLX+WCXLwkSK2mgstT8HYh8417ezF0mXh+9qMFq3t/UttWvkHpXfii
	 rDBEUHR/lB9MQw2927kIHosdHr76Tcsry9DWbAdj8aW4tvKE91gIZwne3Aqii16sajNGe
	 cnz1u/cl6pwngPo0XPM9Y99ll5EQY7pYC8/31W5RtGzV8uSFpPpY/s1+Sx5J79z/TgBZg
	 bo1IEi308YYYWlsxrY1hDfj9vniXdRmVk/WEYkNU5Ng7NnBVhquephxhLGDGkLnwxJHAY
	 Ys9LITo5XScC097tLkxyRyvQAfSp/8gAiabdHveQLs6NYmV9+UZADC0gJy7nueW/XkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=ks9XYHAy;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0DD606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0DD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=ks9XYHAy
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso7838925ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920788; x=1797525588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
        b=ks9XYHAybOYZmoPTmO3IkBhsyjpz7DqVmOpL4qBN0Srhw8WJSe6jQl0YDT2ZA60dMj
         nTFbynAcFa1/zXdFHMRtSgLWxB/8A2bZh+AEJYzqi2bLaNyS0Ajf6LuMf5xvH2fZeVli
         0J84zjiujrEZeO0lMEnCZoAgb+2YpXGE6Fr+UY7KT7cz5aTOFtYm8ZkWvKtCF+aZIuX0
         nRBGdRnh7Jds5+vw1kHUZndhsup/DaP6ux0O5R6NOaZc6xGU62dfEcSbfKqthvNMYvbV
         yfHEkH/iNySAII0w1+aJNSjjc1978u1Dkea4xNBNBfyh+bb/ReHWaI8B2yGGFQcFdmNh
         O3PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920788; x=1797525588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
        b=UL6sXmrJ4roPBZIBCJzvhN4ApyyUWwkQz/5em4Z8MqAx/V+b3zWoxLxmEnnpFXL33q
         72YKFh1WNfS3TtTgFuGQuUYvwtjv1T0s0iPIJvkOBHbs5qCkoxaNxD16WjrLfLs0DV4H
         e3kJkA+kfisP3F+01/EbZwFSMdorKO4RJxjP7ywhSnn0y+scqLlhAgC0UFpQyKjmaQkK
         XLr5tRekCD2eh/DV6RFjCVT/cFcLArfHZYOfoX1+QjMcVyJtOQY+cQxFGl47bJj5aSl5
         FALldF65lcZIrqC0O8HGg70i91m4z/+I0AgV8b52PmziSwFAuqdoUJ0E+eEsvZwFVml4
         fAyw==
X-Gm-Message-State: AB4q+uFK7LEzB2ezpe9u2CDFMCc2CTKqMar2ZkZPyCVuXv4E5UhgPD39
	2IQ6zUJbfGnJcQz953+KbCLJVDymS/70eH4KKcMu4GigMnt3bT1aTHUR3fCh8MJoYqCEjQ7E6s7
	hepOugnA=
X-Gm-Gg: AZFdTZdIjO8VlIVY/3pX/4V6XBDtk5TYJ1aBJV5in09HVfbUbwEdYsLO6XfZLy8MbYS
	rAWajO2A1YwYuhu0wbkaGa6H3LbX6M/barr3l6eazENJb0VqdYmFd0kkl4/Hbu8fN6yg192HnpE
	lumkL6/aY7a0VOnvWk/fCIHIFVtsHkSrvWITB7ce3rLDlLeUQAs7+B6X8ez0OXa+rvyX0pe0p2c
	vRTIou9f3AuzLhZDUkTV/S2UnkQo//eBsko2cxTNvX83TQw6FusktBEHuEk08dIgBh2BQvnHn5P
	VEWZmgG73jT1ASVkCUsagUAScDsNTZmKXR0YXz/ZxgXE5WjrhoqhW6v1VtHZ3NhHhY3IUwX98Sc
	poulNGt8suJulCWOfUWpG+kBS+h1v7lUsPQMivnPsolMkwzigH7h+64x7XvZ3eS7e+6UOocq+hk
	t0rgJFE0MxrTCylF0mA+CxC+KtFVJcDF5yUX520Oyq5gOLaJs7KROYgNnAbCwea5342zGOd31Kl
	K/19kT2g8MqQLKwdf8q8BH5uhpVoZv/r+EDlhC9dseFpqGJlJ1MKl6HoHJhcaRR4hpbDgK12JQx
	DcJ7wfWJIYuZYjMEAQ7C+YzsTbP1qfU6DLvCOg==
X-Received: by 2002:a17:902:db09:b0:2f0:4578:138f with SMTP id d9443c01a7336-2f4573bf0f2mr25673635ad.24.1796920788526;
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm43413375ad.15.2026.12.10.08.39.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH v2 2/2] erofs: accept file descriptors for extra devices
Date: Thu, 10 Dec 2026 08:39:44 -0800
Message-ID: <20261210163944.67635-2-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210163944.67635-1-xiang.gao@docker.com>
References: <20261210163858.67419-1-xiang.gao@docker.com>
 <20261210163944.67635-1-xiang.gao@docker.com>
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

From: Chengyu Zhu <hudsonzhu@tencent.com>

Allow passing readable file descriptors for extra devices through
FSCONFIG_SET_FD.

Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
Co-developed-by: Gao Xiang <xiang.gao@docker.com>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
v1: https://lore.kernel.org/r/20261112025439.62511-1-hudson@cyzhu.com
 fs/erofs/super.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 1b02e7c1cc4c..cb8fbdb1dbd1 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -420,7 +420,7 @@ static const struct fs_parameter_spec erofs_fs_parameters[] = {
 		     erofs_param_cache_strategy),
 	fsparam_flag("dax",			Opt_dax),
 	fsparam_enum("dax",			Opt_dax_enum, erofs_dax_param_enums),
-	fsparam_string("device",		Opt_device),
+	fsparam_file_or_string("device",	Opt_device),
 	fsparam_string("domain_id",		Opt_domain_id),
 	fsparam_flag_no("directio",		Opt_directio),
 	fsparam_u64("fsoffset",			Opt_fsoffset),
@@ -532,7 +532,13 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 	case Opt_device:
 		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
 			break;
-		file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		if (param->type == fs_value_is_file) {
+			if (!(param->file->f_mode & FMODE_READ))
+				return -EBADF;
+			file = no_free_ptr(param->file);
+		} else {
+			file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		}
 		if (IS_ERR(file))
 			return PTR_ERR(file);
 		dif = kzalloc_obj(*dif);
-- 
2.54.0 (Apple Git-157)

