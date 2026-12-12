Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090086;
	b=QgPW2gxhHF61UJlO7c8B+ldL75nF7BbWmFkd5xkVs9w/6JvhNxWNBSn/WXTZwIbwzd+C
	 1rOpdCTun+mASTwA2gZTU+Zj6+8vutPSFMFvyQkCntFB0zPbZ3p/1xnNS0+s1MddnJD2r
	 Q9yI6fn8Eb2vJyRglYudb4UYOur/T3YOADlNyIz/PMDghFBueoiVDByLOgj1ldn5wU3ND
	 AY+glDiQTadd1+ZqlIJzPXp4amh3iuYSPpLLucCtxFtr5bBxkjSnQztBK5/b6h0zMJh2J
	 psK1pIOGeGxw+q8xdJ4rkxdNzy3kzk5zpF5uZMBz03eUvpcnYtpkb7SGLNyFLyVOoxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
	b=f5RIl16W/XcrgV8IGdcJNJXD6DnY/VVwbHsPRb1/vzXWVrhWD1j+0czoPbFMkVTf5mM/
	 mMdgjmyf/lBld9LoVBWyfGUR71x3m+t/l1sp0wYlXnMJCx1miYwq9w1sG2qQ61Rfkqakp
	 eXGSmCz1aEl8/ZEsCEGfC3rlpOWcGGfN9XRke36eNAnevJXnbIBQCgdYqIh6nYLbsLD4z
	 t/4RG1tK/C/DiApSlLyx9f4vh04ugo5QJtM721/QeY13g3n2uwsDUeQFSh4rvz0K211XK
	 VUdUgPzP3hnWzsSWCl+Bq9jroOyJ18uyGWBvMnGD0o41dbhZ8qHXqXzQsNj9hmbd3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E924E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E924E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso15904175e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090084; x=1797694884; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=vDs+bLYWc5dUvJ6bki2APunlkyCDQy0XAH0BKQ6lBG1DdVYRtYPBg/yF6sHF//t/q9
         DI23LdVND2uJR5AeBxPwsp1jPH8HGFt40wWz4Ml64oXeorWpu7+OfRgwaSpV2PKCRFAX
         cbSEowOgW6g9yq++fMTWjiOMCfgtkNpBsc5mCdKxOKcpUciFjUhOQZRZLf3tSfVve5Hh
         jpKCBwMykVe2JFQWG0v3oKS2+0oYhbudoD1H/BBO3aNOouE6Fai0eQgyoMR4pz4V8Hl2
         0S8dSFwj/FKg5MJlM2b/ebF1qhzJxN/CKdt91T+lFQhvXKtlAkjwggKwD3WxLItHTkX4
         4DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090084; x=1797694884;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=ayqR8VcFq08TUFx18b1QfjZgMx8M3CMJlfXHBBx/X4Cea5wV2pI3gqoZIKv9y7QFrg
         IdfcSpp1r9tDETgKLpQaaIoNLnOVaOyjGt99P5VP0K3aQQgis569LFw6IopV+214RHYj
         3TTAahVZ3v6/MZpWFCpNwK1VokMA8mAEr2OWG7pgwEOHqibMKO6LcMrqEE9sFrzPdlFt
         xeUkwQCAgtBtRPP6fPd9RIHRmgMwwFtgwpMtr4a8U5IfPL74HlohMGX6pNNrIc53mOxB
         +U003S+JTgRQfbWfyV38EMO7QhEWPC24YAO7x2wBWa6aGX7HJ0A1DU6R20k6ISpL4YmK
         wCkQ==
X-Forwarded-Encrypted: i=1; AL+hErFPKrK31G6J9pqXoCKtU2Ro4DddqOaraKj3x/TOJFaaldwXxa1qG77GTF6zZUP3URrNYxdeJMqifwgRlqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IsfAYNd67EqeaEOVi6nlVmeo1AEi4G27FTUAE9HgvJ8rZSuba
	G1UnA5X7k6orgdZps3oSXvhSulFm6J0Fk7RqUGET+Kq88qfAVjLhf2XNnvm2R0m7LNo=
X-Gm-Gg: AZFdTZf8r1eY+HwmUyOjn8wRRw2K3s59Dk0neFU0+1yG4/0qynNlH9e+TgFpDwcDa7i
	F+Esy+DmMlRikir3gJWJ0FAJ4jO0zg9Q9lkdNqZ+DtLio6uFHYJ9eAniP2HWF3r0g05Vxwmt09H
	U32lwcLucFam2+ZkudPMRT7RSzZ92br13TjQDHJhN6e6ZKg9aIC3rMlclmUxkqqwyZOHFf7vzvN
	D5uCxhxByWn5bR/mXV8oNJlsF6DZ1GD+2UlL7de269IrroMirofdXhfTIg/XE/ceOgnHVs8Y5FH
	59iF2ezT/WMqn+YmdDPUL/fmDBRFx5cfNKCwJ0d5r6eC1aXOpFJyhLCWLCAJPJcqtkSeL7DDxu7
	kd+x3vkmLBRJldIOPFvTQGEq2n38rXKaK8CiLSIEJQjJLVtdN5mcN0NymSqDVDFWJpk1O6miCUv
	nb40f9e6n1EPUtHbeDJnub9HLJtvQY+Wp6R9MtzdcLrHXe0x3o6rA6NKd/ML4ImYOKbYVEeOIZF
	3/fQCN8T3Ab6fiAICVdiuR8kW+j3Mzf5nggjGTalnuxlbUcZVgsC52NTqZvMK0l/q0cxopv8HT+
	H6eF3x+1lKxfZM4nxSSvxeJBFivIwzsnSXvIPtKP9x0/FS+RcI7iOF5z6bGkP6bBoB+oDuS3+uL
	epPs7TNLBcuRQQDO1HOXGnVX+G4sTtdUZYla62mvuX2/hurJYZrvdppCH4KbC5FuTbPqhSa6wMy
	o=
X-Received: by 2002:a05:600c:3e0e:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc3477cb23mr38883725e9.0.1797090084476;
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:23 +0100
Subject: [PATCH v2 1/2] platform/x86: lenovo-wmi-other: Return -EIO on
 invalid fan RPM
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-1-99106e414897@gmail.com>
References: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
In-Reply-To: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=1375;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=PpJ79z3p9msUTrGsJIrxjAh+YYbJBWVrYmmnvyc3Tmc=;
 b=3LUo6PdqH+K7AqFwkmyCSYW8IvZYpVXG/A0ybXkFK57udipM7G/6GHu65EKjx+SDU5c1ngADn
 B14xpMaK6gOBM/pBWY1jpltA/W1i2/Td6rUX5jm7zAyqAoU//BSbBl/
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

Some Lenovo firmware returns U32_MAX (0xffffffff) from GetFeatureValue()
to signal an unavailable or invalid fan RPM reading. Currently
lwmi_om_fan_get_set() passes that value straight through, so fanX_input
reports 4294967295 RPM instead of failing.

Define LWMI_FAN_RPM_INVALID (U32_MAX) and return -EIO from
lwmi_om_fan_get_set() when a fan RPM read returns it. This rejects
invalid readings both at runtime and during probe-time checks.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
 drivers/platform/x86/lenovo/wmi-other.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..612b13e16 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -96,6 +96,7 @@ enum lwmi_feature_id_psu {
 #define LWMI_FAN_ID(x) ((x) + LWMI_FAN_ID_BASE)
 
 #define LWMI_FAN_DIV 100
+#define LWMI_FAN_RPM_INVALID U32_MAX
 
 #define LWMI_CHARGE_BEHAVIOR_DISCHARGE	0x00
 #define LWMI_CHARGE_BEHAVIOR_AUTO	0x01
@@ -279,6 +280,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval == LWMI_FAN_RPM_INVALID)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}

-- 
2.56.1

