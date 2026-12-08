Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728613;
	b=OABpbZ6XwcMYQn50zGF/sJue754J9lqxGDhJKZO6nsSSM9gEoy5o5yc318AgKjNBTZpZ
	 gzkyUIr4GFLCUPa5ZtfEtYWu7FxanTcNyiS72m+9Vul2y3bPeseNMZYow5rZuQEtlmeZc
	 FDcpOg9JsxZY0h31pr89M9K+xyowo6o5DLHd9ArQpTGUbwZ/3CFe63Yzqg7EIxte8lnVU
	 OEZPEaQ9nrgIPhjAkXtSlgDp9/+SRdG8sVzQ12WnJE7Yl+6G4lTnGlu2C/bpt3nknG0hw
	 y+HfR+zPSsCe7CYpr+fLyz5JbQsrPId/mgWD73MKdCMRfYU7jr7Wadpeoz4EDtUuBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
	b=q9ov8lPEJc44VjCjHOIKJpQ23xmUQoibqvzz+rXWWO8DhLp+vIs8cFiFEMpsN1roWPdr
	 PDXwbKfDyHysz+1RTq/3Ux8HZ7F3WbIlaAUNYXGYpRUPPrArPjcNwzJVCMarwa+E+z3Y4
	 Bgndpne7jMQUHbQyquCbLf8pct6rFWuL36CRQ0gk3Pz/T+E7ykXMsYIZxZL2MX+luljRi
	 I2XhVlbh+L2g/QQPMAA+IPW005EF2qliTcmWMKPI/a6HTjgdoOoVccR/xT2g9n72yF/iM
	 e7IiGfdUmQw0lTi0KbFPlcHp7CMdEalkgpIHlBMzuV404ityvjFItoPmNECO5dCIWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQKx07gZ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D58F606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D58F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQKx07gZ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso21367085ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728613; x=1797333413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
        b=OQKx07gZnYlsjETCGFHwhdeBryKDv7Y4ahkSufrDmrWl/475c2fmWhj8bQiDsTb7/h
         izn4bc12O8FT2zCeG+U4asAWbeq3xF6WhWe8/SGSr/bstkKt6+xufZzqQVFuh4uRWZBs
         fE1L8b8H/C9Xy1krIercNYScVUID4sBp2FE7D+uNkEmfHqjicpuwrKNdq/H9JpCOgGFS
         9Qzcc9JwDqpPX97kvng48x+NJbOg/YrfKsgth96vblQv5f+Ns7YGpYPzZg2+Oo8yhRGv
         D4yiDytWaaxHeLfq7Ughv4U5bbxmKTufMlk9ksv3JV4TcOMTMa3mWllhhCSktrREb3Wm
         l6MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728613; x=1797333413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
        b=shLH8amKKP2MN+osqLP3BJnJH6HdqBfyUmArEwD6egzgBw9N9cjXoPJEs5lRZfodbF
         XZJqcwpWX52hbN3Y+eDQCYhoQkRfvzbmxytJ2vbe0pA9ZTEatqfFCfcIwDfCXR9DEWIC
         9atii8r3GyHoNlqkN8SjNxHEPCpB1hgZGsMixksDk0K3m9SdCneoJFE5M4RkEArpmmw8
         Ch2EybpmJhE0dKtCRfXam5ppI69XSwjS3pWPHFvtqC0Nveo5OJVmpgAlhH8341YZKbUG
         5b882cLSt474TKWCR6Ci8dIHJy48K7x8uQhAB6IKSgzic7pLPNxq3o2zXr0dN6sLbxNd
         a/PQ==
X-Forwarded-Encrypted: i=1; AL+hErH1KOA7wl2g4Wkpd+F35sV6lQtw943rDNdhFTPqp2JTPSZN8cy3rkzU6WNML1c9VKLVCoRvKLm1AyT0WQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXs4077ghWDubLHpQ7feyc7g4bhsjYCjv7Ep8jpI6Ero5h0fT2
	aPwR4HWptSrdoDt0KOWcOdC+rHOJDonecwA4s/0MMc/qgJYk8yy6zis5
X-Gm-Gg: AZFdTZeEIxlLNgH1/x7Xh7I8N1otQ1VxRU9ehpsPILrrFU1dBb6eunqi8gu5ZSdhoQ6
	P1fx9Zfq9RSk6otUnmlslSHKjTh06Apg7If7MJWOMFZZVXYWtWNGu6MYLfXLDCqcVp57j9Td+ug
	vlgmDVDFBJmjje1u/1Swyt7t/cnwDEYkwQELpPG0W4oyFqO+UWuklWaEUMoDXbGYpmPD/72XYSt
	RVpwZ+E83npXIQfxpdqX55XVi20kUFkzNhrK5ww+3bmQAN3L+UKZM4Svd/soIqLDjYjn+159UdA
	BvOX0DJz2mqBAPOBAv3NwadNmmBW2HfZxUaFIn/aXY2qQxw0WUJWGGifdGukobeKzFm37+pNRlQ
	Xgvg8cADlTr+/Oo5EgyAqaVFjNJeXHjtkSieKcvpnZxKw+Grz8LGHBTiQgXAKgPuOAhOSz8Lyn0
	xeaf8xeJ6itFBQ9+E4NgcVR4guJQag+f0uTeNwLMJqjsrygK8p8XWkWBRLsR/6pWhTFRYh/04r4
	+4siGy2vUO0ZLIgxEYZpfkrwEgb2+8OI6PM0e8grP6FhPYMKXfX6oiIZENYNAe33nXobj8ynW4j
	mvR+4McbcFv5nZ3fT8lMDXQQLM46baHPB2nQhAI+vIUeIS4Vhl6jZaCxBPjrRzIYuBZtKeSXYsP
	zk+jE/ZwYmMAzShedXcJvBlZ30q3eWq1wfN4TDLtcAAUzd5OstYpx+sAumf3GZQ==
X-Received: by 2002:a17:903:1a44:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f1ba1a583amr127729665ad.35.1796728612435;
        Tue, 08 Dec 2026 03:16:52 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:52 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD workaround when disabling jack detection
Date: Tue,  8 Dec 2026 19:16:20 +0800
Message-ID: <20261208111622.1453-4-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

On wm5102 rev A, arizona_start_mic() writes 0x0 to the test register
0x294 before enabling MICD, and arizona_stop_mic() writes 0x2 back after
disabling it. arizona_jack_disable_jack_detect() disables MICD directly
and leaves 0x294 at 0x0 if MICD was enabled at that point, for example
with a headset plugged in.

Restore 0x294 when the disable path turns MICD off, the same way
arizona_stop_mic() does.

Sashiko pointed this out while reviewing v2.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 5e888c40c6e4..72eb8b448194 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	if (ret < 0) {
 		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
 	} else if (change) {
+		if (info->micd_reva) {
+			const struct reg_sequence reva[] = {
+				{ 0x80,  0x3 },
+				{ 0x294, 0x2 },
+				{ 0x80,  0x0 },
+			};
+
+			regmap_multi_reg_write(arizona->regmap, reva,
+					       ARRAY_SIZE(reva));
+		}
+
 		regulator_disable(info->micvdd);
 		pm_runtime_put(arizona->dev);
 	}
-- 
2.55.0.windows.5

