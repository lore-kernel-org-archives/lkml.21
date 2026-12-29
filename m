Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575998;
	b=VxikwiwnVIZtoKazkO37C+6dLfm2Rb+Fzle9SX0+gLDtJNWDM5NQ335zgOV9afY28ouz
	 f6wuZ82eUOqZYDr4hZtb4MG8XyhA3IVQZtwY3dVgqNa6s2w1G+1zVtUdCGk0CYN+UTyGz
	 3Fv9IfqsxR8Ht3YLnRIjb/CnHymB5cOjlkJi1oTDNVUSgc2JhgyVOTgpHYNEOh8WlRVAT
	 V1oNSs+6DLTgFqgLSmFbeGiAikeorkb0tUFpxpmgjQssYqhS2FMkuYk6UcOxgcSNY0qac
	 gOOGEZnHVrftjS2zbtngLrO5Mzxw4wCzAZfWfxYbvILpxDh0w1i67UJxbj0vESVwehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
	b=xwZ1rwVwnNJsEYaRPt9OJENS/Npv80xfCsgiw/AC3xFCEqhhNOqTSZR7ZLNRL8FMkqlG
	 BAxy7H+3LoYzn3qLpEDyO1kldNmVpK8yIqJVf4/CtpbtVTxUDDlNfCyJHjNvyx8UUB/9y
	 rWAn7iiCZVIenHYIK0tJJ6v/Kg75qXMuJlgNVqHmxrheQJuCsvNoWnjvDbB60g28WiBe8
	 XIwGGuLIMkzLNQu/4Ome+pVg2lFtEdh4wcqqUn3+56BIsUis4qiU8SYDoq7CzNohhmixD
	 vCsDIvD/Nqex+qEgaH8k0WKgkjEcDND7la1uxpMnx3TmsahsubcVqPOnMdE/PLLdbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143FE60A260D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143FE60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5624ef6e300so5982811cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575997; x=1799180797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=P5YrLmj98U7ybp/Jq9cweoRbwPw6jD1AOKDlnQ6VmbYuhyjtsUhP+lW3bZtxcvLrAN
         Om4Vz7vWLtkn7iJSoSPHHNf6HegMf5LZic6aBg3ABICmBHOCmC4ApHiPqKvuCkM1zgz2
         TSDNwQVuutocpCX4rE68HrbGb7coJOnMr0+UKIvtlkb6Wg4iqf34Xv5rKDrL23rpkfb/
         YjIMh+4nR12zzqHhZUqwKjBZvaHXCVRofxe3tLXeYwwhhTs+6gGcmF0M8lNr5vvdjRus
         He3VTR6eSUoTVnAE4uSscMX28lRZpSsPDPapWPuxYCH6V7WjIVp3J58l88YNs3ffxJcU
         tc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575997; x=1799180797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=IDYQqn+8bjOjlp9mnwkBPChBWZmmxtIZfZvKPhSCjG63Ta+rRaD68KA9C9VUUNGGBm
         rphyYUBfRYvZjBGmUOFc+AyJMnCtQCzm+/OB+2OE6ZgnE5IadGPFIHUHnsstg3n9vCOX
         G9UF3NnpR7HGag8zisFwrDw9SYAdrDwMDu6I+qsfIL/XLO6Y2GMkqxXVGY6eEF3oj8HE
         qJOePN5K3G6zJmlLeE53o4UuC7HSRVVM/pWzQGxqm5ouoDSTyNqt3c1oJNrp3gzWVh8d
         YJC3WkGPfYqaejblOYg3Z5aXPat/JvDFBSq80PEYHe51DmwMpGjATYqlP32jfoVfe1Dg
         9o1Q==
X-Forwarded-Encrypted: i=1; AL+hErFF+ybUWF5cP/v89jz0MCtOsCn/IEKEIdobDV1VXIQTCUmfj/USR7Bi0raBVY3poy1vtPju1Xm4u5x2fLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfwAhVtra8UL6kK+7pQBWsfRH+bI6pzZ+iSP7bb4R1WHoq0Y1U
	7tyLQfOKaaT+/M1sZnxi3O19OCHd00N43dFlo70TeRt2qeHZety+513+QFX5pWqCAVM=
X-Gm-Gg: AZFdTZdZiRQGTpRG1flr2hdh1KzSMjUE97GlxNVhO9+hzuMekxaseEGQ2X0zyNB0Tq8
	jFjUONSXOfvSA3aM1A6MNGMXTzanaNjdppTKW385UN5RXIWs4wdscw+RYJ2scaoKANs00Tz3Bde
	VpL2x6X3/eojlMMs0C0FuYLrHxntVRAokd/yuppzSCb+g8KameyI3Lrc3tWXRTdjlzwrr3TYFsY
	dg1JGMarVRgheariV3c0LXqaqmzhToiV2J1uB+UqDInmTYwa4+hHDXRdatKGy+3cSCrTcTnep0U
	3WfTJr5Iw4iCEb71rQgXOBCFOCAh2yZi9+t8wUJB0chzZqAYcaSUnQtR8Xtniqd9aputAAc/DIv
	f+F2pqsQ5bjUwFULhA6R1TbMIooaJjAgzMEblFrnARjfTX0rCI0en6Otooxr3RxNKK7x8CQpGdN
	LutYOlRScoxx6iCI+uyqIXlBzrt6fJCBiHhJJmAN9nzsP1O1g+Isanswai454nT7pJY3oER/vdE
	vt3JG/ZKqo8RtlskYUR5+Th6wkLkBL2rND/Eb8YUf/Kyu7+8PwXifkvU51Zh96kZNoiZ1Ctfiqy
	ztOis2I0OHE5e9QHE96K1BFyhBgu1qjDD6BHLq2AzSXtrNqf1P0cC/N9qEoV+vD/BTvbhnxFQfQ
	QYS7s1sH1Oae/hbVfB47eHb/OVzatn5kz/YOVImuvR7EGQQUCLYrIfuOlekOQ
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id d75a77b69052e-5608f46b2d3mr385996781cf.32.1798575997105;
        Tue, 29 Dec 2026 12:26:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:36 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 4/6] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Tue, 29 Dec 2026 15:26:25 -0500
Message-ID: <20261229202627.735341-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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
gpn banks of gs301 and gs401 are numbered from EINT 192, so
enable_irq_wake() on one of them would read and write past the end of the
array. No driver does this today.

Check the index before using it. Return success for an EINT without a mask
bit, as the vendor driver does, because there is nothing to program.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 03dbce29104f..61ecd2aac25a 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -422,6 +422,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers have no mask bit */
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

