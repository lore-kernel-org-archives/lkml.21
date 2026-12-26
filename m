Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304339;
	b=K8BpvitlNEX7okh1hEDRZ1i9z4AbXS7NKdrbkU4+mS3uxTHkqJabUSYU9PnTzDKcd+p1
	 yfTftHQ3TItRizPxoO8RErhLADQxUu24FySMFl0bsrkhQgYLgExbSazO9HOxjseb2YVjl
	 /6o27gwcp0fkevZ77hsMu0teZUlACF4Dawn//UEI9o4CO1Qvimtis9HmlEyJfdK7Ytfes
	 jBtjnkhyQrvVonYQmPVcRxDhp16VwC6K6tCZKwx2iwlt7N+sKAMzm08LjCS3xqShf4EV7
	 NnWelT0B/2OlfDCoD5iR6uT1/b0HeRLTmsbZPBRY30XH+1MLZyxNVuYmaXj+yvF0aBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
	b=CesKQPund9mQh5FEG7GOQ+D/q96MVbdDcbW0+c4YfdL0Jag16cXI0KXlM31NyfDVt1oU
	 UL1ODK48DmJSeAA9jU1u0ysSOKuk7TPCY1r/jtZF7s8mxz5+1F+mTh8JZDcfX/aq+h2B0
	 J82j38XdlcjH340yx/9ChLjdicaaZxbcxAZs4Zz3Rs5AfwVRG9h6UAvoap6QYxg3CSV/M
	 67PUQ9PqMA7dzR0nW9OTYP8yPvu3ixkXD7L84XWJHFWIKx2pkGHmbt6NRy5ivMdAuKg2W
	 ghLzgKXTFjM0XgMS3Pvi2YQjjMtpInx2HTwddkSj1R+CVm6c6xB14NOtai/TEn9N+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7537606A681
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7537606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9264e81898bso46163906d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304338; x=1798909138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=DXoLeNgVhE4zrMdWzlr5DERvhIjpNgfXbDW5G3AHm5Vas8ZAwczMBbcK+xw5slCS+n
         ckeyfOLwb4VcIqIqigVrOvbLOnfRHjGCYIuZMbb+WI+aV9111kddZMJts4sAFPLpIUEj
         S/ONYf2+oTUc45TKfk9+U/OjKLkiN62c3EXrCkXWfzOrv0VJNcvSR6L3gWvcxHamkTt2
         6HRaCjeKKwZB3Eypqnhlieji7KS2GDKffRgmZa4UpJrEZ7ZMcUUdfN4HdQGCYo897qpA
         oL2iiQRj+z/CYPjvNWPYQsiJ21AFHxchQF/s28zajNavKMlF7j0IPUqilKmOq6YaJz+3
         yJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304338; x=1798909138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=WM3mgxjB/QRQsVfXA/s+IVqXt32DRv8zG9On1k3pbC39KWfCBby2VwiaMndjFDJHg0
         4Rnw9yNQ0HbafgeUU53pAWfdKh24twZ0zHeQ8ngL6ffT7ob6zZIJTdZLjf5nM96PSOsn
         aQiPOsqIW0yTycq09kVVlSZRdb4MDghReJJwFBDwnrO/o/+vQuRe3PFQQ7qWCN5k956Q
         Xqt3xCGkMqbF5lwgfVqXOcxN4b7LCbPdWZbGFZYevKf1WZFxrWTsExjwKCwk/KYK+8H6
         ZScqPl9py++Eae6d7qRYePbvUM12ZaQQ+husO7w8SxVkA7na4fhuKj7jDQzSAU562N9O
         f5ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFuJmrKkPXFIdQNsLhmvpyVuEXhUj4rFmpRgNrbrpJz0NwAaVlTUDQgXlcJqbDfmxjuB9J6yaw8T4DlsKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFodoZQF6QgYGMIh2iFUvCuNDw03SxmR+KsxehawweXPgVsrpYW
	3pqGR+wHKR72aDOF9eUrCs+rNS42IFVB9IoYnGff189bQhB5U5VAsfx8
X-Gm-Gg: AZFdTZdABYB8BZ58qXnSWGIPbqW/5VFZp4kmAQar1uZOREW7mcw2ReOiRI3aR7btAjZ
	bXSwe1OWbft3lkwZXOMxX/MAYHcspk1RAp+KhELKoyDcCcXiaoamRg6Ma9JR1k8afMYEPIY5d5Z
	knGkKnxK2of4dnz2qFBVpBlYVdTmcdSzX8T7I1s0gyDWrgHp2VYLcGubRMO3dLZGDHVy82+r+G2
	Er8TbxOwgm9/qgOpfeMYtCsoFuHbxifv2KkxjJ2Tq/+z4/gkFMhOHgn162Vr6dytrijS2W8lWSj
	cNEhbadVjaSxev72PIliEHPdUhl5x9ieETfbPb9gsILWQiJpsi7DHxex44n/HVN8iE33qJB4Oeq
	AUAqJdCx1gLkAtm71ceN/b+VeLCniIvvDqX1DklzSIx45Qv2qB7fV3xQpRoUwR2KDQOc8wpLWoe
	u4sBcE25sGm/RoUJvjUNumvqF4l8qUDtnwCE63hbrz45qsiaRTPoNSxlpZpkDCIblmRdHdNs6+5
	AMkBSWAgcHMCGzzsHUMND7urqhbUv2Pyq+ZYnkcWFIeDKCo/hmILsmLUm1afdkKZzGsr0edBVem
	pmN1gARlAnx78Aj/NyKyJAKWpzbaVvYOQetRj/h8bY3YiMFxyTtRB0CastxJOYS1yIcR0z7sbH6
	i7X4qBUkABqWduIreuxH38WBXeDPCfA6RYMLWTvv9UY9sqIWSTAQEo9j5bFb/aXUyV+jEooNpbh
	Gns84PorgagDtE/dXIFOfYCIs4sXBBjUY7F/y3Zlb/v8y0X7JDIiEuTQ==
X-Received: by 2002:a05:6214:29c6:b0:926:4dda:417e with SMTP id 6a1803df08f44-9264dda5030mr238211286d6.30.1798304337695;
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 4/5] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Sat, 26 Dec 2026 11:58:40 -0500
Message-ID: <20261226165841.95848-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of zumapro are numbered from EINT 192, so enable_irq_wake() on
one of them would read and write past the end of the array. No driver does
this today.

Check the index before using it. Return success for an EINT without a mask
bit, because the missing bit does not stop it from waking the system.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 5e75564861f4..b403b5b598a3 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -423,6 +423,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers cannot be gated, but still wake */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0

