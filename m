Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993762;
	b=Vz/rL+OO39I2zDXUo4BG3PIgFHm7M2cagHhKtpgD0ncqsAj/H4IBeB+M2BN7Nkx7zM8C
	 zHzP3aCcLZNdkV6H6Ib43PBw3KhLz+u+6RqQUvYE6AXarQFhLZvOYDR+pKV/0VqswBvY1
	 PX9boEU4wLf/AndBO3gekP70LCyB7BHQhBYxsqYj8dRtWgJwtuAIiF4AMSCZsTk172YVR
	 akcDQpSHECfcaqJQ2CDVlpfEqYCwfCMXgWCEmm0o3RsPocFoNWL9yiHcC83VEeaXd7EFS
	 A9yp8AZHJo8bwiVPkpZh17fV3j2zJWiX8+YD78XLfQOo+muiwY0LsMYgorIB5TeDb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
	b=A6FoNzLFr+P9SJ/V6Tinp0oysBhed19V8WuaxA4MHDf+F/N63mX1nfTuXGFeI6YJz+B4
	 ujqVI1AKv17HiJ/4LfiiCg10nWQ2dHJQZQxghujSmrYFjPO5VvyqZkb9CS+WWAzkPyU8J
	 4+jMwHwTk3KXYpED4/zEHbDLOu5427a+jPCDsprH6i4PQm0TKAL2PURjPsVAHa8+qanen
	 CW+ofKuTnKovw91ZuPncjEm9UIy93FSLw0NnfbS+nvVgwIUBwvDojLgeXJSztKqV2NCbz
	 CoBeujfrTPNZT496wExHdtCQh2f6g+9sy2XrK3UuJmTpfQMpLi39C86aVD4Xp5AV9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu0FFKzW;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B12606A6BF
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B12606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu0FFKzW
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0213202fdso5135395ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993760; x=1797598560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
        b=Gu0FFKzW9X+hVybjqjbxG3otSF0UVbxM2t0FWufmMhBzU+xOFKprk9l9TWwDfi0f5C
         zPNVygQYsiSf9Nfs8xvT//Mv2Pv6KOtFGZMXZ27pkWF2c0IrsNra/Va3quNH7DIqhMhg
         z2MsxT55NSCaSzGJi3GTIAJGPt8FqDxzivW2BhUQCNrkWXwLxd6+88hIiN5mBZwOm2IE
         rdR9BHFxF4aJwtnw/6l67J57bvkvKb6X+d9h1SFRnft5pXwIHbKrehH2NuB3o4oW4883
         FmbqwjVaRy//EN77mWDIaENP0603CQSDH9aae2BkHBGwMh0nSXwf7Vv2w+OQiWmMGV2l
         Absw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993760; x=1797598560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnTYX9MqcvjJahlWQpfujDq0lOx3xGHqWSMPf7vs2Lw=;
        b=Hxdz2UmtmENW1Kw4lHWoDIKoj2wpmCctUHXW6Tz0hkqO5qRgfYFT/bKrKJp1qEtkHU
         gmK1Tkls1MAJdA1+fhd9PKDoJJ4prU42LOfuYEB+IjXc/hrP9e6WmqPA3TZf/n8BAF+L
         QhJi1leipTzInnjJnVBPtYmdII9vJWQz66HMY2GCw6LFkv1DSZr1NQb+SJdr2RkB3RJy
         80z+u6Cb3dGMyexuTk/1D1uzlSWxP0VM69u3veld2DdSQZXU+7xVZDYdK8qTMBT/CcfB
         7eKWqk0rPbO0gu0rYrI7YlYINu3l+nakTdie/i5J9HTb87HaA2aA0IkNPe1859PVALKY
         mgVw==
X-Forwarded-Encrypted: i=1; AL+hErFbBA5sFJt7l6xnRdN95ual+lkZbVF/XS7EY+BYeTAaPW0XtxMhO0DDM0G41mixiLzQ+EZ31TTTmMgRxQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk4qtVB0D1DsFGgCskoh3CXGz7K090LWh+R7tGHrdx/NsydIc2
	uqoStEfPqsV7or3PjPYX89poX9FZYzWUAc69kgZ3WpU/1+cgjk2Ep3vdrbEXsVUG
X-Gm-Gg: AZFdTZeNO/2/H6Ad/W3bYSxs2DCeFiLQMb1uh32m1Fg29zdH2AQwHgq4fUjnWl8Sy7f
	+GQwolBj77rGB7P9vOpsoetT1XbqdLfrdHKtvw2MLDypdinOthUS0JPXKZq3HNULvG5EBhjsIiJ
	10FL9t7ZF587/0oA2q/vUMG7y6kfwpejs9STgE87REbmkufPrJsOqp5YIzgY0RTWIKNRM2mQUre
	dElrb5JX//31RyXt5GbE4pd9C3A6E5zBR9zRxldCPjCKybej6cLU6dCaGHI27ev25Drc4XGrocK
	cw1bDr1tJ3GD798nYxezCnyMZ8hjA99rEsb6zed2WwOb4YGPPstpbqj6UsStqjfYRmkvWwILLwD
	ifiZActZqBVjhYEph0X9kmVDd96ECFk9CDzDJWpY3gD+AmWouuZtEkx7bjYD4E/60Grb52CY6/o
	Gr6KyMAVRYEANn5sIJGmYtSESobjEzsfFHIMGdDtPMwdsDNgv8Spbwv94ozUZN0Se5I2FhF8p4d
	7//0Yxi2i3CdjpS8PY90N0LHKMVfah6RbHQGnIILwUNpEAoyWj9UpnJU2cJsbj9PP4zkD1FVJ8o
	OjdA8Bpg3XGs6kj6RdFEjwEDGlA3u2KnBvkAzIs8n9lbh81g2yc=
X-Received: by 2002:a17:902:ebc3:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f47bc65057mr27314435ad.45.1796993759446;
        Fri, 11 Dec 2026 04:55:59 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:59 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:31 +0800
Subject: [PATCH v6 2/3] pinctrl: upboard: rename a struct variable name
 adl-->upxadlp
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
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-2-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Refactor board-specific mapping names to facilitate the addition of
support for future boards.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index bb0fd404f2b2..4df4a9e20e5d 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -915,7 +915,7 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_apl01 = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_apl01),
 };
 
-static const struct pinctrl_map pinctrl_map_adl[] = {
+static const struct pinctrl_map pinctrl_map_upxadlp[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
@@ -923,9 +923,9 @@ static const struct pinctrl_map pinctrl_map_adl[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
 };
 
-static const struct upboard_pinctrl_map upboard_pinctrl_map_adl = {
-	.maps = &pinctrl_map_adl[0],
-	.nmaps = ARRAY_SIZE(pinctrl_map_adl),
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
+	.maps = &pinctrl_map_upxadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
 };
 
 static const struct dmi_system_id dmi_platform_info[] = {
@@ -943,7 +943,7 @@ static const struct dmi_system_id dmi_platform_info[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
 			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ADLP01"),
 		},
-		.driver_data = (void *)&upboard_pinctrl_map_adl,
+		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
 	},
 	{ }
 };

-- 
2.43.0

