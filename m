Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542207;
	b=Vs4OO6IbNh1yqtCLiPbpYVqyDny2Ah35jert2Xkkf20QvolZfJ0XEX4lSZKkZsE+02dF
	 7RMbUziM30pAuTMj8UOG4Hor47GZGJaYotzgndeN2HbaB6nW4n3iGuc8ehBy9LfUP7iLU
	 61EB2D0QPacmaklCAXRxScA6cXrSvVAeL1IeZiye/Cw78oNNUjh8TVdFC2ARn6aKGRUAX
	 b3UYSnw05NP3EYQ3CyS5rVA3ja6jbh+Sbhy77xzQMijW78jSupRXNC8pVAsJM31lfzmXt
	 m59F2J6EE8RQV96X0v8R4qOKxLNoDniirrYVyi1I8OheSI9GARaVZCQvkag3RQpDayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
	b=dVJet/pf4BosGZyjN79rF08xgZmL6jMCo86aNFgZi4OS0lVoDwunnWiK3sLhCpMs1mll
	 WrDdCj15Khtse4r9otkY6W7eWK45iZB/VfH/ijrZ98itSBvXapJ6asQ/wGWhC3UtNjZkZ
	 n3WPApy5nvH++OBwpU1Zn/7EnsiedVXFWb4fcDbNPzeE7TrL9hM3wLvRqqnLWwaRNeddO
	 ZSGXXgAh325Bvicg+FVmFE67oYIe8GZt5p94C9kYr9Mj0/fEynLmHyhiQe79uCr1dATf3
	 0I4A4/jYIw5fs8dT758swOApkUclO4lQuZiFGa2nBrwH5dvl8RJorp1fV8HYfCHklEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxNSddCX;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BFA606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BFA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxNSddCX
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso303932a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542206; x=1798147006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
        b=fxNSddCXRsY+QKn31HA7SY1bI9usI5QoPOLCD2Lrp4RBwpV/4VuDJdfkwEKERpp+mB
         JdASanGWLZpjn2yqQ8ldwU6bwhNtKwPgIKAM8/8Gv5a26u2XBPS9wXXWznL92sJzL8mo
         lL1FyD5t/zwxkcfZ693u7RMIVgBDVCt46ERAEDkLdByCIvgGMIGj+C/lJBQsyYASkYA3
         gpoYnHqKXHUpYY1oTV++MLGnKwq9EI0Y6kQeet4Rfd1ll23vRAKxDoioJXyB+caP5qmd
         UTpzJ+Jd7IuaosDd8U6h/Yo3WJGKu150mHt6tkjCA2gXGWhlXA0x5mQqEfDk7o9VTEoE
         Fjwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542206; x=1798147006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEb3a7QLQpDrZTQ98so4NmXnWamyjwq+fWMACFaS1fE=;
        b=D/AvF7rUQD5LlM/4IZlUtNCkkH/nwj2gv3lIyG5ZZhDqtcvsX/vYyLPH8OWdxLFTqe
         t/ONCA2y+76k54uWXsEg7ny0nlxbat8b9kctVan1jStxFXpzy9SA1Svu5pTF3cHUTtHx
         jMgF+L88Zfo9oLUsbqkfWU6MnjMr7wQLGAqX22tSlvqmxg/lsGwkJDCTfGwnHi5zP9UM
         rEATr/jNrOwMY9Dph28BRItId5OyOCkahNAYUg66NGZN7AQ+48DxOL0RccZqMjvb5FP3
         Jgd7SVZieF8ojAGiUqZ6NMoqwI45p+bhn+B0fWvBidu+tZ1yyNdJfukFgWYKxxZa4gnF
         Y+4A==
X-Gm-Message-State: AB4q+uF8IpTJOPqwLCaz2XW4w5J5FCR2BWoZe///I67pEhVSLI4FNd6W
	AG3Zm+rzWL+T+VMgGmI9sGK7OcpF5WJC3saBmNphh9wHrLcBaFrkWziF
X-Gm-Gg: AZFdTZcRMfiu/I9y6IPSKkmK7xjYQGXR7fddDhCeBBDFlLz84WplVjhxUyg6OllBxiL
	yyAquLDTWALsZtYX7RGWhpVIu0dH83HVzKPLWbRMGFn2c9YDMhzztlW8U+KBYWv33xFPj7hapGh
	n/rQAp19CRK/axQ9JhANy9hg9k8/FukmAyH9/Li4PwsEBSxPH96PnZx5iRUM6szm3sTXnv1G7Z/
	KmBGL3eEqDDYrYSB/5+xTTfn+so2GLKhBKh/cEKp9+3pwBcfMKaoHSYxw/rK7KN2Sn2r+i5o3x6
	8L/MdsyyabZlQ5TheqOyrOE0orsAgZ/Zz0fqGCBFcv+Fk4Q5EYkAJ4BBldU3DHxUnh2GuaGTQD/
	e3znc2XL3px78Vajdoj9cs7GHB7j7yZlcOYkiirz6c5qcPK2iq2uHmOyYZPhjJ+S6AreqecLqnK
	RoM5aycEHbAzdxxtoECmEPL8lXpmCfNItnoxm1cRoKs8GZqf1NPmKBfqxllk7LXww1lnuux3Ao3
	hY0qm/5gMf17ybd64CtxYm7xTIUFuRKsPeF+jTSKsJsUm4GHIIO/q/JGdJaWLEnwv9XRAn9uEgM
	/L8Ag8rnNGQdVOelkX3UHAxblvAnf2R7mnV3ADAluP2/ZLbUrHZpa3FO+s7FGYx/NoU3p2g/
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr2708156a91.35.1797542206395;
        Thu, 17 Dec 2026 13:16:46 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:46 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx (8A3D)
Date: Fri, 18 Dec 2026 02:46:02 +0530
Message-ID: <20261217211602.24441-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
 <20261217211602.24441-1-nonameblank007@gmail.com>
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

Victus 15-fb0xxx (8A3D) does not support 0x29 query,
Casuing severe CPU power limit after disconnect/connect of charger.

On further investigation the firmware is managing power accordingly to
platform profile state. So, fix this by adding 'no_power_limit_reset' to
victus_s_ec_board_quirks.

Error output:
[ +14.861905] hp_wmi: query 0x29 returned error 0x29
[  +0.000036] hp_wmi: Failed to actualize power limits: 41

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 5fc6820c3cab..982cfae7f255 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -189,6 +189,7 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 
 static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
 	.fan_speed_auto_reapply	= true,
+	.no_power_limit_reset	= true,
 	.restore_on_resume	= true,
 };
 
-- 
2.56.1

