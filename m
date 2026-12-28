Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798426239;
	b=V96we0lfbYAhZpgBhbwegziePjF0LvLb/L2UHna/z0BigPgnhoCBVAzzz1YPVpMWSTtW
	 D7y/uhqb+7sCzW02bCU5q+p/egZ1K9hS2c3ERwVfGd2sw39bvap5+SJQ86Dydl4LdLIss
	 l+Rb6r8SVQX3XM0gWI8NoSGkx+oH0ygy1uGO8sENM8z9YCCLf6n/IEPmS/FA3hiuV/f4z
	 hQZluo1i7BAl7d6h0qLXD3jH+lDbXMclR5NMlRUQ0fSX80OhB3umRBAJNsHmwWrxffGuN
	 6mQu1GQNPWR+qYWix6zKb9ibT/d8RFVZdz32ZPzgqlmHuczgqefzRMRieQQ0wisbp8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
	b=kuTXLQJ5zCPE9TbSejdInlyLUmwCVDh8a1t0ewv84nbNGmYAZjpbQh6Dq35cZxt5+8Yp
	 FQoyWl5KNNa9DfpQAgu/PvU3H6Y34SuNYFBDtH7zwv87CKZTDmP6VTILP45UN1Pf+rHAa
	 H093uU9k8zwzCz+rNhGvlP5DSE1tJ/neKyWCad/i8tE/71uUrXzmnQYIxPHJcz0l2GK4/
	 Kfb/PxfdHwnySxIVuzMNKSx8nx+Lzrm5zjh1BriF5uyQqwG1j+YRVbvEARj/Qxufs8H3X
	 A54BNT6fXs14V0AS6tzQqFcUx7YWVP3B6aMpTQQf4GKzpTNdJKdqqq2Im5GaHTYmdnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yE3QrSUE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D435606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D435606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yE3QrSUE
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68081eb31cfso3634535d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798426237; cv=none;
        d=google.com; s=arc-20260327;
        b=cnBnP5C560p4qqexsv65xXhiP1ZnnWD1inVxVHkZ9t5rdu+aapv8TD1TwpA+POwQLR
         aWH7wJh0rvpzxUpLpYsGbjs0024YZXJmbyrw2fYycN5s2TqWkcoiVNcY6HsOm+xdRHBE
         Hwt6lQsMdWIB37pQj0HkpOAIe0NWqZKIs4cYzyImWhL1GCSGqGc2ZQynjsk54xPKTEiy
         MWSuyMtgdMC/phkcGHlXp2PATmnPDsgNCoVROmxyKgE3rDQm9tS6kyygbVmF0bRJJ3Pw
         NBGVATWnnODMsNqBBxzE5VQWzad3eAbkCTX4rSO1GvZWHhLfisfPJFHYaxFfrwN/ltRo
         /WgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        fh=TqJYZf6A2f91fI3MszrRIW5vmzrbY4yJjfcGyNWM3XE=;
        b=cLz1eIUJ+9teL7F77c8JrusGVPv6cLeop7exT3S2fT3jJRCJRSWpRcVl5qkGteEBf2
         UB+cDZVaWuqZzhLpRPhUxlR3SQXf3rUWeI4Dij2FuSZli93ZctV/AFzDbG9YY372djCh
         Cg9SB/ToqzAyspfn3IZYQtOmEj9crcW3kIspGRMDjYgKCGqlreFq0101Heyjq5TMRCDP
         5M/hXnllsvDI5x/22yiNXCfk4S34f/OCrw/CyzGkvZa8ZV2a7tckFYijyfBiqsoNBbJj
         lcAS1rjVfDEXxoUWUUP/D3KJVSd1vn5o3kGoIZr/jNJbpQD4b2MGh4l65vUvljowa435
         tYkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798426237; x=1799031037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=yE3QrSUEsSoWl0uqNxZM80NQheAj/PIXlKgWUDxEf4/Wih0ck4uvT7GRc4IZJWvEvg
         ucfK1x+DXsYeome313Sjua1r/+gQhEx+JQZd4OOBmRDuHO9LhGTDNAtIkv2VE9hz5Jd5
         juOCLApZUsi1U45bF2ibdYKWDSj8yNmDTLXTRT+KuwnRLdyNU4ES71yQlNP8Uc6n5kPY
         pSbThAl+NYmZ9gJHVrZwnE+Vxsue2KpKwdMs40N8GPWV3o/5s2QgWL7KzMmP6D3xm2QH
         Ont1ip9a0xnKxELwYow3omtxH1pT8FLgGI1K/4JGHtWWHqRLNJXAZp3BDoCChehgriXg
         Da9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426237; x=1799031037;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=TYaTuyndFpNcx5DAhcBTJ8V3G5NlapnvMKXosiDlkiT/f5ANjgpHBFxLDDUplWgptd
         tXaU3G4Vg262JMQ7LPb3YBd7DBghXezNQ9S8tbovDBq2iB9X6PrsrfbwKPIYoOta8C4o
         /GiN843ZSIBJBTmbInAcAWh4bhR4W2K0wTk4tkilBqGbdaTJDn0kTWAkrZu3gM3cKIw5
         pOVt9FPImLQ2J2JE1Zbwe9Sqij0623dDnLPW+9cY3sFJKrXSwAwBy3CdrKuBTVmGtbk5
         ffRGfXV4akKbaebfBnRIZCTEj+j9yeKc6a1zzkA2sq/+Aw3anWcQqX/O05o9IV37f8yz
         u5Ig==
X-Forwarded-Encrypted: i=1; AL+hErH+yJLlVq555+Iv33wkrJ/0I137eZNSNCTisrUg+479S9ypSQduyKqom/+++rbihWUQ6cVZPiTgcHAv1Qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoZCAy4EE5eZg2ai/zEmnRTpQkjsjCuIRoKBceFTpjpnioQr+U
	bgScpzVLPDEcD1KMwAhJJZ6Xq94EmXhZ5McqCEKiBC+hu+UB8JpwgafLy78haOKpwnb+7qZdeBt
	NcCn8V9RuBWbTvt9Ovsw4y1qEFC/bPGY=
X-Gm-Gg: AZFdTZd1aI/QrabsofWLO3yyLsSsYJx46f6O4+BPxaF4Wxbwd5jlGksaKYgCnywPdy/
	NgM/L8tp/Pmi7UoJXNpJyGlEXcfa3Yw+EwV7pwZaHbdvO4t9/cUFaw/zMThlF4nucFCV05FZl4B
	KKcQMvoDH0aYxy53OqmgLVP4+CWi/3mPdi8gJQzBSYegjIHEH1McukhQjUGGSOEGx5S53l9zRUY
	nQ2v+dfgxuC1MwL5xjOYu5D+z9cbVL+XLcCwb2e+IfA5jdof9IzAiu8Eo16RGGIFtBNixbLuRLU
	A1JqFIpXoXLxpVjveNizwpqSJaEn5JSY3J2gMw//o1+55tPtoJQKsDznMEdv5QjyVfkED9Hjp3M
	9MzARphUnIhrDWobBSyMxX3RBmPhDqEOYOAb++wTWPWjn37MQhVHFFQrn6J4=
X-Received: by 2002:a05:690e:b86:b0:67d:e9c9:8dea with SMTP id
 956f58d0204a3-6820eb59c9emr4435317d50.66.1798426237557; Sun, 27 Dec 2026
 18:50:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6ZmI6ZyH5aWl?= <huocaijiasuo@gmail.com>
Date: Mon, 28 Dec 2026 10:50:26 +0800
X-Gm-Features: Aa3M54ro2eOtKUwW9mUjy2JSXbCpOUjvVADVfE0EF9r7yfP2xVKwBsnglJEnGr4
Message-ID: <CABY3jGbvXqeHiEHMbWnp=qriYuY8iHu0p47Zv4H9=npa9zOJFA@mail.gmail.com>
Subject: [PATCH v2] Input: hideep - fix sysfs attribute permissions
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v2:
- Also change update_fw from 0664 to 0200, as suggested by Dmitry.
- Resend in plain text; v1 was line-wrapped and did not reach
  linux-input@vger.kernel.org.

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c
b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
  return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }

-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);

 static struct attribute *hideep_ts_attrs[] = {
  &dev_attr_version.attr,
-- 
2.43.0
