Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996335;
	b=yk+hjhNP2rglnJYJKGhi0V7FWh2ZJbLRaNTfEKidEHa3qd1/96GNOzya2T/q27yn9n4+
	 igPfqNoejp2gRLj1gxHx4GFfRcp7OerdGKmGRRAIfC0cirjh4p9KdAMVhCdoqt2afJ9ME
	 2W9AxClRBBxq8DR/kpoxvpvoxh8DklT1Sw1wL9rT4yQ3MUJTazbM1aCZa80FHYknmf3tv
	 mBy3r4v0MwpdQDA6QmPFELuRdH4iLtd0Wr1jGOYmClQrn4+YDzhOzk8TnrGVGfvc/STD9
	 ClMmEpkMUnnxSrniozt+9ihSLdM0SGd/xsT5XrXCuf6DmUzXpUSCATtE5mk40psJusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
	b=2wUq1/KQa5cK2fUcPdMCVWyZU8r7usQNeX5EwqzZX9i5JC2sPDMfTu928EOkAR2yeJc/
	 V7yw+RvP/09msS0nSm4VMi2fP/WYeiuiN+tMZWgLyThbTmSCzB5u1clnFInRPk646TAUA
	 ptbUdNQVpF63dqN2p1XKSxRifOBmFs7DCZ4mBNZbi8jJnHh/E0Gijjnqbqw6CJMEdulG7
	 XQ9omkB+4XXf38Dq3U0o9fhkswnnjTJ6YPpJ96URuyKlwxMD6HJMaiclNwI8hAaawa3jh
	 rWl4ed1XAksZXTXkTEUAHzW/nWoXIsm/ni5yJcnuDuGLzmkZvXnVJf6jLz/wA/Q8HoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJv3qHYT;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B2C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJv3qHYT
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso242710a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996335; x=1797601135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=gJv3qHYTrGvhUjaGrDSNArAll2QUYU4gpbF5uedtt63yqhE2sM+w1/jTkDddzuxAym
         39lUECyI9AMvieMB6vqc6ZpY3+mUZMuSDw6TtjwhY8oH/WvYo7Er9xFJqtQBTY2vzfID
         L8juHKYt3rGGV5ShhBJ3ckCxJ9Hb+mAOGrkAkBf048Sq00O2VG+Lo38R3hWmWxAAFfYE
         nlnOv06S41fW573UdsHGlqqf9CdqlOOkJ4P3QyilYDdbFxnjixGVXPn4ryff4fKFiaXz
         4uxYrdincOupKNOwYKFf/UtItXyuvx97GjQIez/Iz/S1CnU7wz/GQPwy1f6oB0IMr3i3
         g9wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996335; x=1797601135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=BTEFUmvP1kyBn5BxU2MuqUAcVV3Jt/axq57hUcLnz9QSdrxIBsj7iv3AmERcO8XzPH
         PXcr2sNZFeG9lWSENYxiFtoAHqzcnl7ZmZKytYFjUkYtL2T/eItCEBOR4YVHLEiDncU3
         MqUvPqiTqG5sNm82We4Os7QQDjKRErzCYsvaLxUkdbrReXyryG+69nDJ1wXHjvnevXSs
         /3RgwNz8RKOW+KTGLiD32E3Xm/OuhKlFAJZr3BB/GsK+mW2F5aKq/6HkxibSehahyKkl
         X/rvdmkGrrcqoGu/Tik75ZixUw61ewooBeSFQsf4TnCUW8MXpbVhi7dtAieQor/QWwJe
         OP7w==
X-Forwarded-Encrypted: i=1; AL+hErH7Rt2TV9Yk4C+WmYu2x3Q2NzYOOFlp9vU1q88cuflsPpCWmYu1j+h4rOgfDhrnD7nHP6768BmvRG5GjLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QJ8scTUd5I3YQkvTobMEUSz2b52q6llCmYuxV7+sSPf/+T37l
	Bl7EDkRkyw39yT1DKm5015w8h2cWKsuGtL597u1PBlx8a0D8jE80d0Dv
X-Gm-Gg: AZFdTZdAnmeEYis9lZcA7LL7Bb48GQh2ORnJquwgdPgC23S1IkALu6SNgHiKXCyUoGp
	Pti+M+xXEXLFznDmm2vduQQMk1Vmp9iiEiR4ISY8jfwio6YAtm4M1X2zacMKVyBNPAx92XdvCvN
	3SzO7HHf4XY5VOqlz5tGiBXdI8f5fv5sk5QeU+bzQCVychjizrbTT1P5BgBYGa9hR5TusPh5BH+
	Y2+uGf6gVPk5cSwWICc5HUsmV0Th28cbAadNjbFBoeO7YTMsqlZ2gMh7CzAFMpIdliCIwcKV7iu
	Sw2puvcPaa6SjRrvDMQ5ojeNedFVWzv3NWRGgeFYs6lyfJ/B31gz4Q1J8/Dij2taYAk9oZa8m0L
	UubgHrsTwQ2giuarJGyr5gWKUJ3JwoSywuk4tV603ZWqA7wd5d4+dlW2yP68dWER0YomSJqabqe
	F2RNAzxPfVpW2IC1ONjGF4EXJh6XKml8pXdCHgcpUKcsIO0Bhr4beWMLo/CoUTKTVG+pJGFLwji
	T8bEGwITmMYQn9dHKdLr/Da2l4WVPXaUURqqbFD2IpO2/9krKS/IpWxIdE+OhqARG0dhiBO50uQ
	MoiYxd1cKVejfC0FKwo/lIAtEnNOdEHKKslHx+l/JmqUBFC4GP8ILbIqlKTLZGni5TTGBmRtDwm
	53HC59Fg2Z7VlutQ0EDGDu5Otnq5+CBAbCzgBP3sT8cUlFK6oww==
X-Received: by 2002:a05:6a20:7d9f:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-41f31272710mr2946246637.22.1796996334663;
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Fri, 11 Dec 2026 19:07:43 +0530
Message-ID: <20261211133756.18950-4-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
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

Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
Both are always powered and expose no reset or enable line, so the dumb
prober can pick whichever one answers, as it does on the Corsola boards.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/chrome/chromeos_of_hw_prober.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/chromeos_of_hw_prober.c b/drivers/platform/chrome/chromeos_of_hw_prober.c
index 54d894161..215fa9adc 100644
--- a/drivers/platform/chrome/chromeos_of_hw_prober.c
+++ b/drivers/platform/chrome/chromeos_of_hw_prober.c
@@ -111,6 +111,10 @@ static const struct hw_prober_entry hw_prober_platforms[] = {
 		.compatible = "google,steelix",
 		.prober = chromeos_i2c_component_prober,
 		.data = &chromeos_i2c_probe_dumb_trackpad,
+	}, {
+		.compatible = "google,tarkin",
+		.prober = chromeos_i2c_component_prober,
+		.data = &chromeos_i2c_probe_dumb_trackpad,
 	}, {
 		.compatible = "google,voltorb",
 		.prober = chromeos_i2c_component_prober,
-- 
2.46.0

