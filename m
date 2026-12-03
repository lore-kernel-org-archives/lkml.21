Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293786;
	b=TONbxOXLdx1mDuNGF700Zs1q0opHyOU4VZHv4xGzUwDWjJNbxJTFYq2IwP1TbzFE48Xq
	 j0eQ7btTBLFufUvTZmzJy7AlxfpfMNzcsaymgyMElT9zR+XpSe2xemG6GK1KFb7wXXLz+
	 IqnjSJxE0+AGXjXg5g4opKE1XpLrZXXhB3VGXhva4dmEFMVIXOm/W3l9nMuumpZ2RrYNg
	 180Y8GHHKCco5RTNfldnWpjKcHbVII8fGwrpvTo5/egsCNd3DRjg9+NFyxwPX30riiKNY
	 qF8Kfq2AVQr1OoV5vW2fR+qpxXo6kmnadgAASqQDKcx8J1ToUjWiCxTQNHUFA9unBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WJyxjM4zK5vuVSNX8cidmCfOjMx4V+ct0bA7MQMF0y8=;
	b=My93P8gzu3kEt0sR5U6C8blZu49nXk3nCJIdMZq2Hbx4ihbrwIHxQoEbKRtPvPa5X0hj
	 rqcnuLck9W7eU7BU1RWqpf36z2fj+EPUfEBhDgCbEC/K3T7oyHs3I/1LuwV/4qlcHcb4l
	 CzDk6VY8a83RwGoHz3l7oO3o+VcaOpJtTCqmQniPhCyrVQTHRxi/HIeWPiTLWpu2Ymbo6
	 qAFeFmLG8Io46tKTR6dLtdfxzWYhs8teNpPrGYE+zU5HE1WBJNxCBwYWk0IVC1vby9/rM
	 qSRiYlJm+xEFO9sAMbbK1hroKflybB4rnSTikC24YpCrOaxsSotlejTioI8n9uUg9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlelzSsP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69FD606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C69FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlelzSsP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so12067675e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293784; x=1796898584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJyxjM4zK5vuVSNX8cidmCfOjMx4V+ct0bA7MQMF0y8=;
        b=mlelzSsPqC/Ch3rgW2Sidcr8huDRzn3ilnB6nziCDo2UwJqyFch7XXr6ZZNRhbSxqd
         q3/xQHyy+trfdjI35ODpKae4D661xLSmZwYGcCkgLbyUbmRDy0v+4GuiQmEDcc5gR63X
         iI6Zjf/6u025sb1r5PaKIdxFgBVGTTpHgWUWEaeW1hlzhCg5UhG9flK8/+wKygIFEVj+
         n38KoDrJSM4nPjrrR5kEAx+0and00UJ0oq65cBHBHBa7cVCSaPjae8sVKQVPVupoEvia
         doEJRD55Bp2cbMi4PvskmF9n5q1OLfYCo/2lc5Up+2GrDgQmqRau4SzVaZ5k2XOJ/Bi2
         M1CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293784; x=1796898584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJyxjM4zK5vuVSNX8cidmCfOjMx4V+ct0bA7MQMF0y8=;
        b=FpQQUmmYP47VD+rb6Cq4ceac1c/WvtsROdjN5CI7mhMRm4KeNQUYov8WN8vZ7wg+4B
         UHyuQ2LAhwn+vy1FxuaZlMu8/brWHVpPWDEXlScGeul7gVfb0ZsEyv1yhIPL303+dq0e
         N493PSA0ZgPHoEENojQd+Vb8vTgHVkctTDOIPXGPnvEMP0O53aTIf862PtXtlXLkgHLA
         qsvnUhtzl7vBDtDX68jFqoZc5rfGIyWtIKNztMz7xYOu+ASzqN+2B1gc3WXDdcufDY/1
         JBrwiMZkDCITzuZ2jUSAr86+Xl9PEPyGGgDrpZ5XcMAFwXTpdim8gfAhvRXRfwGyX8v0
         peaw==
X-Forwarded-Encrypted: i=1; AL+hErElBOEOKpaW+S1wEpK0U4u2ZA/bgjAuzjANcxUQFRq/F2g2uf3sNhF1I376HyT/o709fdD8gRjKt+PY+70=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h5T01++Oy2ohycfzboP36tW0crLFy8z/YH9zSnwnI/SUophfL
	T4I2noYdWMnks/MeSoeKWDET8ac4HAwklBOK9KpNb57k7y+Pa+Zr7nXM
X-Gm-Gg: AZFdTZdSwyF3bfhGliKMtgzMZA0z5pKGBNsBAli/nsz8/q8pXKwBE5mjCu7pTO/AJ6u
	+3PgwyytmcN3Ws3qSLY4VlyPBW56hAPLkUM+6Ywh5NCezlEOZEDKYpLDJAUZcmZ5jPN686She4O
	OTB8l9yWoSQUoRqTNEoNyBUdKjpUvJda5ktGq5pzFkbp+oeBIrhByYFTgu+4tGTDmma7K3cipb0
	OICLhFqt/8Kgwavw86AR9t+pOhc6f3PssNTKSC3c4QPlfMNkn7pkCSUpcMx4SbUjNBU7f/01yIf
	79VUqVFXImOQQY5wrKxZ/mffd0QRHJY0ABRyJsHaGFA3EpFHuXEy0vJOYLEFUASSSY63KwvvD00
	u56U3ZaDRrwA6Hjzf78OS8fX9ENTh9Dh2Nhi44GfFr8Lo75TtHaMfw5hx6kTpH3kP8LohStOboH
	4urSBYzi33VSypn39jgB3X4WGolHGnzc35iza6XUh2QGZMunUfbWoIiJl8xWffGtbQmbyMw+EjV
	oTLYVKpEp9IsUJWy8I7WMWUViq+bsrBvNGZa5qgxnP52ftB6e96XuCZi//NVObX07vXEpmqsCJD
	f1kamIOADqAyTLz7W7QcHRbrV52Cqqhhx6EHnkguQlXCJJJwfZHjdECa468ZN4m7U+KnO2eVEnB
	AYkjuduhMH5wQPbaZA8U=
X-Received: by 2002:a05:600c:1142:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbe2d4fd81mr14827575e9.1.1796293784010;
        Thu, 03 Dec 2026 02:29:44 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm67961915e9.6.2026.12.03.02.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:29:43 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org (open list:VOLTAGE AND CURRENT REGULATOR FRAMEWORK)
Subject: [PATCH] regulator: dbx500: Prevent double free in ux500_regulator_debug_init()
Date: Thu,  3 Dec 2026 11:05:52 +0100
Message-ID: <20261203100555.384232-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When an allocation fails in ux500_regulator_debug_init(), the error
path frees rdebug.state_before_suspend and removes rdebug.dir but
leaves both pointers set. db8500_regulator_probe() ignores the return
value of ux500_regulator_debug_init(), so the driver still binds. On
remove, ux500_regulator_debug_exit() calls debugfs_remove_recursive()
on the stale dentry and frees state_before_suspend again.

Set the pointers to NULL on the error path, so the exit function
skips them. Test if those pointers are null
inux500_regulator_status_show() before dereference.

Fixes: 8986cf8852f1 ("regulator: db8500-prcmu: Separate regulator registration from probe")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/regulator/dbx500-prcmu.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/regulator/dbx500-prcmu.c b/drivers/regulator/dbx500-prcmu.c
index a45c1e1ac7ef..c97eaf0efe46 100644
--- a/drivers/regulator/dbx500-prcmu.c
+++ b/drivers/regulator/dbx500-prcmu.c
@@ -97,11 +97,12 @@ static int ux500_regulator_status_show(struct seq_file *s, void *p)
 		info = &rdebug.regulator_array[i];
 
 		/* print status */
-		seq_printf(s, "%20s : %8s : %8s : %8s\n",
-			   info->desc.name,
-			   info->is_enabled ? "enabled" : "disabled",
-			   rdebug.state_before_suspend[i] ? "enabled" : "disabled",
-			   rdebug.state_after_suspend[i] ? "enabled" : "disabled");
+		if (rdebug.state_before_suspend && rdebug.state_after_suspend)
+			seq_printf(s, "%20s : %8s : %8s : %8s\n",
+				   info->desc.name,
+				   info->is_enabled ? "enabled" : "disabled",
+				   rdebug.state_before_suspend[i] ? "enabled" : "disabled",
+				   rdebug.state_after_suspend[i] ? "enabled" : "disabled");
 	}
 
 	return 0;
@@ -139,8 +140,10 @@ ux500_regulator_debug_init(struct platform_device *pdev,
 
 exit_free:
 	kfree(rdebug.state_before_suspend);
+	rdebug.state_before_suspend = NULL;
 exit_destroy_power_state:
 	debugfs_remove_recursive(rdebug.dir);
+	rdebug.dir = NULL;
 	return -ENOMEM;
 }
 
-- 
2.53.0

