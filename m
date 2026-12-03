Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302060;
	b=FAe+lql1p+zWqxwMS5185fS2c7aIw/PPo8U8OcfXNvm4tx2AI8OXZHpsP/Cll7iqcWq+
	 MuOeGb1Kl3+Ikv+Tqw3NAAhVtv3EWetBcOHyYh/L2Mr5KYN9Tr7/A6vN6GdK/tGJNiMSH
	 M0I0luoENpsQ3f+Wfbc2mj+BgeZHz1wNdhamZO77BURLvMzP1BHP5vTt/iN6ELPoppmU5
	 i/Kt9+7t8KSjCd9IS2r/D/ctcgo6b/BDL19uhwnCBVAqg8zDYtpXYaH+taYaWoi0tFEFd
	 ne7UwcNRstCS1O1LdFCwDNy9NsWkmKGOwEFwVliJAPdGOBfwtrwfWGs1KcZ1ox0bNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
	b=yNA5QSYD8rJ4/NYqujRwc1T0W2FhRt0Cw9FJ2bxKyhfq5B8GnlFscBrEcotGPvmld/TR
	 dNjfLbp5sOKYxokhy8lfNk3d5qyhgXUxdGeWrA+oGI7Q3n9omZtSOdVoiZIVAdx849xcp
	 h+Kwk3pod92PKPVRqCaf2l8wKezfTK6+i8WoreVdYYNbc3efAdGHvBy3NacK+fMA22x5+
	 BoBscJwC5+O7zacEODpw9ALjxGqCTrWGqs4TSdTPSN3uaNqUiUOHT/DzyTBIXsbLCOZC2
	 OPlvCa9gan3YuIO3LtCr3f00f1ywBcJMVYhc0omWbHhSwCRDHIbV+B7jDjEj5OLgMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6768A606A699
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6768A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso502936f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302059; x=1796906859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=hnV6ZrOIRKsQfNkDev4Ub2Mj6FbKVRhCsCOjuD+DuF4gJONfkvy6XvMUzHMjsrmX7a
         txCBG5kcWQohWE17iW3qL4u+4T5V6MkpX2ZCm9G9Le+2DWrINTxstqUwDv15g4JRrwtv
         bFYzkY+IBvupjZb+qjv8+QS4UDi7c/9q/esJoojK68rDqFcTRfEbfD/RdtQuDqVSsiCL
         uae82oOfOBnqNlQtCrzX9iz09X9mX2N7divvfUNhRXZBxI2x/Vsrw3Jy5o0bALjuX0Zh
         bKGMsqy1f1wQR3xMGNRyLaM+tue7u4I98AOlktct7gKssb/M/ZTVz/Nefp0J+qjcHKxN
         JpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302059; x=1796906859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=1WiTOFTiRWCx8ZaXgHRN5SI07yysKBfyPW8o1EbIok2ZcqEC8ga5S0zpFIUPG/RUte
         2ydsn0JNDpqKO15GJLHa+/8kKa5KCau0ZSR6m+04ssbo1EfaQ7TF0DB3kx5msNa0PB9G
         8zBdekGx4MhWalE4UCVjqGZMB6J1ivu6Fn5Ud92c2Lyo+5Lh9afkbEH1Oc9/TE4jBjlA
         DR6PobyrrUPeb24zwqMW2Kp34eIU3VkEgNz3XCu8azVHbmVnfvLoBSQHElRUyEbMQ/aQ
         1UTGBzTs9OyEA13UIKs/n/Uc8XeMmHb0++M1gIiZkx+8s7WJEnc4tr0WCfHbuThF+uR/
         JCtw==
X-Forwarded-Encrypted: i=1; AL+hErHJvT0GKVmdQs19RE7wCUSWVSsgoaRJifyxcfuo6cPz5xNP5XMOYEYbWw7I1oRoyMU4xKfh5ovKHKh27ZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V9fWmF6m1iMcCBn8sCTQPZdtBc6wAo8nlMNhk6joQrIH+Wipd
	MXaaCmXmIw4n9RN7RqRtLKzGtcf9bwePQa3dJu3t1wYuZTHfvV8ZfSwn
X-Gm-Gg: AZFdTZdco7amSXRizsR9ZjCoTVUTR5VodCzGUszcztlmVj36LwkL+oF6dnnR4O3M4go
	iDNcO8eXa2wlrzlB169eDHiVjXdaxWsFH5g2blZKoy48V2TCOQ6kiSI3igTL/ZlaYtqb5Zu5jPW
	v1pIdhx/XV8v3ml2G6hVZoxPOreQv0o2JTcmugF7XeKCKSa0p6W0nrjnOP0ZAYZ0huWBgHEE/qy
	9i45uqD62hGOAxTSrEgaCJuAjKbBjaM5GbWdmcUl0WVpbn2YryYqCwtIO27XXe/rR16bXyxobeW
	TTwM76W69Xk+yD7o/WM+mxTgg2ryMV8YkRK7K8tZN7XjVPHewfXLonFOerZYjRLTb7gOExMW5JM
	+yhbo14exbDppzAhSXaldLYhAPtuugrMZs/07G+siSn6VeeIzsy/jOrpFFLlsgasb13ATCWCoBJ
	qYQZ6+p2/O+ywuDUmidI0W6BMgYLWB0pY4X5lfBhYMjR1l6z2PM4yamc8BGMbLUdQ3k2NOeBNYA
	Jat8863qUzNlnTEbsoNKK4aTktRgyBOTPuxwxkUHwT7hvqI3bZdXz3GUSnGRYPVsF/4iPvm9acK
	r6DDUKrtO4w9CVcMeSAQ0xkDxp5cWIYHDQM=
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr81554593f8f.57.1796302058831;
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 3/7] ASoC: nau8810: set NAU8810_REFIMP_80K only once
Date: Thu,  3 Dec 2026 13:47:29 +0100
Message-ID: <20261203124733.2101884-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The bias level goes from STANDBY to PREPARE and then to ON before a
stream, and both PREPARE and ON set NAU8810_REFIMP_80K. Set it only in
PREPARE.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 3ebef741f07a..de268eb68e53 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -781,6 +781,8 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
+		break;
+
 	case SND_SOC_BIAS_PREPARE:
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
-- 
2.56.0

