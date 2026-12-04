Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401720;
	b=TqtLn4BN5tFuoIdDHAL99i9QDa4FODn0hNxTflDXgJrMo4WqKDvrrXQPzARj8ymbM16M
	 tZpT+BuZBOWLyqpFrfDul3KLEAFkdUM44zvJdFqvEOYYO3tzQ8uV+VdeLm0ukOPFPhqBD
	 H6PBSXhcd8Y/fgr+PxV7kzQtrrhrCorVqeMJma1xFegAWboSbyOsvZlcMtAch6mX3hYdT
	 3r+aI+pbDYmfPebPxMswhSo3O4H2659v+JeRKVEjXv9VrXCSilfK3YkgEXnU5n4JCT8XR
	 CDQ5r3+xOFkRDEN9W9d4oCiTk3hJVXxkl6n2ntpTeczaoJEjWlMHBPgFqvGm1DGT1kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
	b=zcrlZa0xjhkAUf71VvUauP/SmFopzYPtrvvmQFLav6rHPQPLD0gl/WqpexjjdJUyfNPX
	 H/Nhyd4ygQLNOEwUcl/+nzZkaLh0+v/GoBTVzqYDrIk93l33UekNOk3GqLDCpzuDXa87K
	 aJmq89QdeFm3VF2WWkumoYDuYR4gqClPdErrZnM/3P1SNdNaV0ulSt2ePFugPm1G0eZGL
	 heP67PIc6wuTFPDglAYtmttVxZPFqZvsbPFdZ9RIsQ/G6Mo5s7Xjl4VKybRbl5BVFrNng
	 /n/C9430chtkgBLeKqizn9OnnWLPJeY71baOdHNF/aeG6TWT2Miftk1G+jINS/BiJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/JWd/BX";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9035606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9035606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/JWd/BX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so74442eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401719; x=1797006519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
        b=L/JWd/BX+9HBeJxrMboEQFlI0XeiaaJBw/yRZM7cAZinQg365eM79iQC1yP4+HbX/+
         38Nc0E427VW7jfLwH3ru6Z+7Nj5315pnTCdGqeOafzIbHPiAM1HAJmAWG4Kb3vvrrAmZ
         fRXA+zUJv/UMBPSEQRg3loIkFx9507VsofXAkxRkq2KyyyFyLWB9YwYpcSEKCPAOF1vm
         izfAYWWzYAdec9Y2FZzEZ44HzMUqOQ1rq2bCzUADPj5fX95YiRMgiwfcykvK4OXEU6ba
         gmDkamRb5Ifto6YjF5u5MXfUOzHLV0+JaVu2mngcCpPh4hDxJZskBa0JN4/N8MSL9urC
         UXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401719; x=1797006519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
        b=xsJdismGfvkO9q6qoIjgeU544e8aWDhTUzzcbTvPr4gvS0xJ7yUnQ/qM4gD4SE7JzB
         sxj0LMYtDpLHXTtB7IF35RJQ8Jy4Jb7SC4P5+ip5ozl7uJJ2oMk+mgFW9RpQLr6Jsvjk
         CgrBJ/c+ntiJbrsEDu28wh/SKJNIbj74GLVoO2/VQC6/bJH14MB4YlwL83GvRi+KYaId
         JARrWmbA7VCxpfeRrxiLsbF6Xe5kcBL4oQk/WFVt7mIah7bgm22Dg6XTasOkY1MzK2LO
         jzDPfBse+fgiuYWRBp36XqgAkwiIxGG+ELMTo4ZCo88RjhnvlCYKd/uxZ+ARXTFrv3dE
         JsrQ==
X-Forwarded-Encrypted: i=1; AL+hErG5UNzzN7mN7cRSDNpumlIYPiLpaHgcLldnNqiC724QU5UsQbkZUXnOrYTL/WYsua1J+9oOm78fbtLh1N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkWFllWaJJChnvhyNIjROSfHua5+IK0bD5Fxae2+9280qucCzj
	vEGBIRyzz16HpShZLEKWOeNeVZMCw2/8jStL8M6hxrtMsdD3NA5O2iCYHAgcuf8+sbwxYw==
X-Gm-Gg: AZFdTZceG6NZpOPnWmuiXJupiLriS3MrSkfkj3SyKpoByiVA/3cdxIIRgWsPg/N3IEb
	0Mu5Ke416cvltThOQuVk6PNE/0GkOmWVKNigjLvZYSKu2xbpnaL+HJNHxd6zQwCIN3A6Vn6a6TZ
	cUIBmhCvP2xy7AyxwWJ2pGbNHdTzWrR+DHD0xZ7GPmomWY9u/FocshiMok63mmU6QpnkCP8MWxn
	J182XffWgi6yl1O859/QkzIgKg7SkJx2sh0EjWvDeDkc9tAyvNbzt+Hx50ZynjI6/eXvCdwRbJV
	femf06WvnEDYj2kbWXixnX3P6fPiq/7MYeVmgDsKQP/R+0j5ZZ+0sMLWdCh5HL4DqPl0hXw/WPP
	zQ9YNpaV9t8wjBWI4uRm8n0AcFKdWPgdYU/sETD6+il1HV1DOb12FrhI8Y3pznyNQrzHXDQwMdE
	2sofKgfOJgHZNYaQb6cq+lZj9wWAFNklut9kozyIMbUVvxZaZmBLTzzlt3vOLqsa4CLedCymN3i
	YXSOL8qWcc1Ros14JnYGy/LOC+NzKR/7LvEjdD3x9X2E/WZIPc2ZisDPadaP8E/+HRcSbOnx7bH
	L68x/ltayTfpE4qwe2PMTPUrAgkgM+LgO4VjBoBmgkIyL4SDbnXYyprEk2WrQ4RGZo85f6Nso4E
	mittAl1v7Wa2LJumQuioqkctyZM2/yFi0EQuLw5E8M0aGyj1V8UdrHn58/yj4hq9y5dk+9Qfi/j
	Bv3boyADmxSk5PKr1ITvYyA900m0wQ/hoio996Y3eFvw==
X-Received: by 2002:a05:7301:4603:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-38752130035mr2328033eec.18.1796401718669;
        Fri, 04 Dec 2026 08:28:38 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:38 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 4/6] iio: proximity: hx9023s: reject out-of-range threshold values
Date: Fri,  4 Dec 2026 21:58:01 +0530
Message-ID: <20261204162808.923774-5-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

The proximity thresholds are 10-bit register fields in units of 32.
hx9023s_set_thres_near() and hx9023s_set_thres_far() mask val / 32 with
GENMASK(9, 0) instead of checking it, so a value out of range is
silently written as a different threshold: 32768 becomes 0, the most
sensitive threshold, and -32 becomes 1023 * 32 = 32736, the least
sensitive one.

Return -EINVAL for negative values and values above 32767, the largest
value that still maps to the field. val >= BIT(15) catches both, as
BIT() is an unsigned long. The low 5 bits are still dropped, since the
field is in units of 32; add a comment saying so.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index ad1944bf6f6d..b534d3c9f10b 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -442,10 +442,16 @@ static int hx9023s_get_thres_far(struct hx9023s_data *data, u8 ch, int *val)
 
 static int hx9023s_set_thres_near(struct hx9023s_data *data, u8 ch, int val)
 {
-	__le16 val_le16 = cpu_to_le16((val / 32) & GENMASK(9, 0));
 	unsigned int reg;
+	__le16 val_le16;
 
-	data->ch_data[ch].thres.near = ((val / 32) & GENMASK(9, 0)) * 32;
+	if (val >= BIT(15))
+		return -EINVAL;
+
+	val_le16 = cpu_to_le16(val / 32);
+
+	/* The field is in units of 32, so the low 5 bits are dropped */
+	data->ch_data[ch].thres.near = val & ~GENMASK(4, 0);
 	reg = (ch == 4) ? HX9023S_PROX_HIGH_DIFF_CFG_CH4_0 :
 		HX9023S_PROX_HIGH_DIFF_CFG_CH0_0 + (ch * 2);
 
@@ -454,10 +460,16 @@ static int hx9023s_set_thres_near(struct hx9023s_data *data, u8 ch, int val)
 
 static int hx9023s_set_thres_far(struct hx9023s_data *data, u8 ch, int val)
 {
-	__le16 val_le16 = cpu_to_le16((val / 32) & GENMASK(9, 0));
 	unsigned int reg;
+	__le16 val_le16;
+
+	if (val >= BIT(15))
+		return -EINVAL;
+
+	val_le16 = cpu_to_le16(val / 32);
 
-	data->ch_data[ch].thres.far = ((val / 32) & GENMASK(9, 0)) * 32;
+	/* The field is in units of 32, so the low 5 bits are dropped */
+	data->ch_data[ch].thres.far = val & ~GENMASK(4, 0);
 	reg = (ch == 4) ? HX9023S_PROX_LOW_DIFF_CFG_CH4_0 :
 		HX9023S_PROX_LOW_DIFF_CFG_CH0_0 + (ch * 2);
 
-- 
2.53.0

