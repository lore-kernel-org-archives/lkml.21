Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778995;
	b=ldA0MDXXOqIMGiwu4p38efwoFtAiFHaajmN/FvNBWrA8QYvyKfRUL4J/6qJEq9YQIK9s
	 Ho0DhdhtesaST0hsLb41+Kg+uVW7tcnTmyVeixp3UgOdRRFtZY43Py/hKzv64p9tuMxLt
	 i4BlvxqJt1YV9CT4B7aXnUIfv6tj6QYoN74PLFubWSKsQPZe4gua3RgUwhxx4OdtyGVo0
	 lo2LFaGoa+F+R4W7BykvOesFW58ICkVV/UU5DOw2h14JvmGtOC7/cajdCLetk/7d3Ba/G
	 bHyYBV1c0ePsCZXMq9xYCz6O+iyDM3/Xu5u3SThNF+K7bT1f0CQphGKXRi7EvNjhfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
	b=LLhJ8djs11DtInhQ4Drapls+oPFuOHAqRQkOOF5RkHdueEzV/xnYYeAw+P6sll45UbFB
	 KefLYdPP4sCkl4VPstw+gvLbNLmRQmLh5ye2jgaCEJ4YEE5bpv16r9SdmQl/msOb5YTql
	 JG7yTUCahQ5CWgEs6RWBWpmXuAcIwuGACBoCmwT4AjcpjCJQzJdr3QLFaLdN1AccKOhZU
	 Htpl0Su0TNIubre/RXU5w3BuXLlBJsQEesBhbrSHJQ+JUlkbDRyTonN48i9v/rG8uCeeI
	 yYv95sb5RiI1C3pPurKOxPK8ebjPtlH4HDwksMbOVyxp2MedXalcJtdSo19tpC9NZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQFVoBH;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51085606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51085606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQFVoBH
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so1718784e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778994; x=1798383794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=lHQFVoBHQe4mUAZttUubicsnSwwvC+9rVF3jHo0w6MUlZNswVHfbSfuf/pwTYaYNGo
         iRoUXRUsTg/KrODbOiH+0G+Sq/odfP/X98qDITku+ZFwJOB+mIBZUrMp8+FKh2mz9dou
         bnC7HPUM8vr2/NMuON96xd9V5vHYLInN7xDwjLvjdVvEnFQsJZmJci69BR/zMhv+nBOW
         GPS6M5i6+YUXkfCQ05JkAG9OBnWkhho41xJk4PO+RDFyQPX+LpFC8nrHKcBjNFHNcAfv
         z64NAIVp1+NBjYN5GwuoM0+oPpu9jxfiEnGwUu74+bYzarOlgAvMr3ydTmHpwqHfx+ax
         /XRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778994; x=1798383794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=Er0AkeIIbId6mtnHOaF8oUw2WOl92rgRF6WMCH1YOa2NoRi9EQoRdS9Rp8jYo1CFFM
         k+39RlnE3W3kKfn79mVmrcCmuaAE6IepTTH1FH8coyZJxg87fZ2ymyzkUiYDQrYDNm6d
         f5l5tsopjD21yKVcWMa9kd7QHGYzT0bDE+7k8u6KrhuAU4LGAPSLHq7626VDmq0/etbq
         tbJ2fZartShIyZzyBFAUyXiwheYfb0I3rG/xgMRIMqnRY3DDJSS8rx2UmKWMMBfalweA
         42cBUM+JStx03+MtHbhk5GJil8gqILfLpCXMZz4+8EzDNrkE0bcUhpVs9HcaeyP+Z0SA
         PnRA==
X-Forwarded-Encrypted: i=1; AL+hErEEbOHleJHqWIYlDdOMYrgf/zuPshOJC7vjDOt+KzCEESpqRbqWI/z0YZtnkNpxuKGTbdTCd87gzZf/DJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKfC2mea0SywcZDvVjHztDGZ3oNB3M7h3WXNh3t8YXMTzhQs0o
	GJN7uJitM1KlQEMzVjuC5kNgF1q3rtPjINa9rBEtQpfYvmVzUhipzBel
X-Gm-Gg: AZFdTZeYdyzKYbEPR1COVSrQKFgVuwS9KnxwM4TEQGCTNaSj6RIksXYNQG5EcCUz9SL
	elmL9LFLYtE7306741o8eRc5fVB2r/qoEYooMWTT3VJgfBpVAvK5PgKbm95SmXz5R9v/BxMD9OD
	4caS3zXAdAhtVKE8H2iaJz9L1RFCRIEFrCsgGyTv7ac68y5lFcqzK+MiIg9/TDOBa0tCEGunpGq
	mCTumxz5tFcvH+CqBxURfVAKpOLj4SHYcU64aW2tP/dFanrxI1C32W2OhuW+OyWnAx7v167jCP8
	kN3KTe+bzt/y/XpY9+1QuQTO/6SFXkkbQEBMtarW03Iemk65LqfJC/x7aLNfBFNw1u/T2HViveO
	TX9YQqffbEdxid99EbFtq4bf71U/v+YZXK9Rlavy9QbYXD52/pxQ3OjHyKaTgqdA9XErAG7q9j/
	mJ6shLC9q5u5hfumOsGtFa1jk+qfPq5/zxPY+Dx70xyIHq1W29/9whqgFo/1I4gYS8uB8/I/cGt
	Ua9fSoAKbcpuVucuzW0nQ6nmjRon8j02sPfHGSpHgykA8RsxGNAHWES7V/MpM9fil29t528/O+F
	QFXhdldq98srAdlVD6bs/6xuHwmEd0tXqA4bjcjYJ77zrEfKC0GsEQqICemDWfyJ0YozMLyIh3j
	Z+cRf97IflBjxi9MO7W9DvWfDpUvMjbz3474K3Pz/Ktpvz7fetlXnTqD98rw6b2TJ9+LnCWIbMg
	QnZNTbRpa+B3pEFjx3l1FpYg==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1481087e0c.23.1797778994213;
        Sun, 20 Dec 2026 07:03:14 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:13 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:08 +0000
Message-ID: <20261220150110.17055-5-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Fixes: ee18a7154ee0 ("ARM: imx5: retrieve iim base from device tree")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0
