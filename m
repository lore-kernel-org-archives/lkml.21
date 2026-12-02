Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196750;
	b=QyBf/03Pkr2DTMWYTnl3TV9tYSYVshmnlYDd42i8aeZJ3vr7CykkQsqLflS569lTLaYL
	 sq5YSWW6C3cBgs2nwLHQ9G9bRMqA2jkS88GjsrkXhs40AUlwZD24dz4eBIn2t76VSv1D/
	 1b5PU5ljJsPt0MNdkCjdCUxxK35VzrXSjXtfF775XdqccsaovnCLubtsSf98t7ry5XsAh
	 xuQcY7yCfhL+QjVVdlC//4CskWdldWOnjKVAeNj/kuhm6VSrEE2TH3pea3L0e6SeWe1cK
	 hKJ/E2noU0s1wtGZ7vABGwwePZDG6MGWRc+ylU7nFDM2024BzdRKw6Uc0cEjCa1mmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
	b=fazJiYQp3mHWI4BzNUTuCgnY+QobigZ8KRA7ewMIKqZ8sPvGUfj1LQXlPpUTwhZtluYa
	 Q8/vCafTMee6SQUHBPrUDwv3NaOV1oB/TQkIGnHLMVkLRzNTy2a66EWASQbCla7768Yif
	 fhKsd+sz0zv4YcCk1WCbpP+1RTrX0x1xGVo3WaslpPpcEF8L6F/BJ8SZ3T8w8MxlS6wKb
	 qaVLZWvQ4E2gcnApazveeAfTSCM6v4tD8S7PjXLToB6aCHXGMEIlRo3ZZ+UjVX2fukuis
	 aM7UUsW3LjCJN4d2/mvoeLeW0uxFU/7RHz+wqBqRe7GxnJntUPFyC6CpJy6nHUO631g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D707B606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D707B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so6337125b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196749; x=1796801549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=hIoCfgzp9rbN3VsEKs0wpEaIxa/eHWIzjZRieMZI3TCjQlkchjI9ZtShALQh4bjdV9
         wdTk/fQBvZp5rsHbYOYdguM2JFuyunTnw1u0u8oCnyJbE3DAu3KQZUtu+3D6ArkA6VTS
         bRRUSn5iSxXKsen887KbDD0ihWJUvenlRxmTzhzoK4XvkjivTSQpTpp33ngAnKadVTzP
         7kDPz2SxEgCwMi5stVcYpmQE404xHJKcTvUqz69CMpQz2CL/xr4aUL6iaz60pQTdpSHY
         m3gY6DbvDBglfX2cZXQvb3MeKisWO6x9/9qWmh8NxySPkc94auXXycoBYrp5oyUWzR+s
         lmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196749; x=1796801549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=zll+HM2wBst4aXaTEveFOjdVXCAp7/k2qCCQtMDH56Z9bBzr+2SaPt+epsixco/21b
         b0GZ6NX/PKVT1y5IwKnrW0MRGXXV9PqsyL6qUjSZIepP4YrZ+BP+9e8M3YcjetSDIXNn
         d1zTb0Y8m/TQ/a1p1dWKaQISNkrK4YWiGrvgKRPx7prrpvEF8aPKlELeOG0jYV75iX9X
         A8BdEEnDOaVIjTdnn+yldGJCW7n9sE+X7nqPLDSu5sg/atZJYx+9O/7JCCCDrihvlhm2
         xSCokQ3w4Fj32p7cdMe9pOJqZ66KLhCMcauw5rhAbp5ndHF5AfIi1rPVFU6tXJegNCko
         LxjQ==
X-Forwarded-Encrypted: i=1; AL+hErGINjXpPfMVDK74ILQwncQKKsCEUPdXfK5nrS5yfMQSVX4xON1GUNQIEfbJhe6xea3D/bhmS6gOMyK0omo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+PqxTH2Gt8vdtvCsgxuXtxNlD1xRTVXAms0UjiV+EYiYE1fj2
	VXWa6dRBN1YMDGPkJFpCW2tRrEgOtlD780V2OMMHFvbu0D/teaqjqSa+
X-Gm-Gg: AZFdTZcZ9FNzk+CNxSYTZA48CY0ohaLIXsUqqKnb+XdXUFl/aAozkammyInWjvp/5ae
	JhhRrkecePU5t4ewVZGc2+OmLQRopu9vmWq/dI7BM/nRUg8y1gBy4KmNBLPo9+fitPVCujijmYA
	abo/xdEnnBSYMA1BPSXgMesBtibZHrymfHVtrB3WBRjKtVirNxOsa/wosefXRxeTEwUYUVtx7+J
	o6rGq7jTnbJZD54k6vYQ09CaR7SMRFH4jXoqFQfMlA+Orif9OiwfmYFdPxu0guMi0SNfjF8dobV
	/lQ5doJw16ZLog59rtNE7jt8SkPQMOXAUNsSZFmtsNTL3irLE4Aj45we65oIAqwo25UriUqPX1x
	sp9rl2pg4mUd8qYvINLq8ZbKpCUkzNXKz6n9L3xVM0A8kUvKKRAZs5fAITj1Ni3RHm0SiHztTZ+
	jlF0XVnkmyqCcWt8hEJnDzaW9sm/tWTevJf9qJWEmj7xK8SBGLx0l+nVr5klKJBeYvUAHmCiq7o
	CCaY4bX3U3eo0quFcZSeYH0MPHULQmleAiGrdAwUHQ9016j+oMyX5fFkUw0oGje5+ynC0/+UCVs
	ptIcA5zObXQVm61rg6txvyc/tu+bfA9+Dr/ae2dNQhtWeohbPM7+M9uQhKEkFSQIGcPR5nES+ee
	DuK6twfVsWefwenm8oKzt/c+lvbjtKEs7/WMOTY7A
X-Received: by 2002:a05:6a00:2888:b0:89e:89f5:18eb with SMTP id d2e1a72fcca58-8c87baca1a4mr38317118b3a.15.1796196748954;
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/4] ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
Date: Wed,  2 Dec 2026 16:32:12 +0900
Message-ID: <20261202073215.2588603-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

The cvt_ump_midi2_to_midi1() sends a MIDI 2.0 program change with a
valid bank as two bank select CCs and a program change, all built in the
same packet. The CC data byte is the reserved byte of a MIDI 1.0 program
change, so the program change keeps the bank LSB there:

  MIDI 2.0: 0x40c00001 0x05000102 (program 5, bank 1/2)
  MIDI 1.0: 0x20b00001, 0x20b02002, 0x20c00502

A UMP MIDI 1.0 client then gets a program change with a non-zero
reserved byte. Clear it before the program change is sent.

Fixes: 8a42886cae30 ("ALSA: seq: Fix missing bank setup between MIDI1/MIDI2 UMP conversion")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 sound/core/seq/seq_ump_convert.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/core/seq/seq_ump_convert.c b/sound/core/seq/seq_ump_convert.c
index e76fdb54df175..602afb5a0f285 100644
--- a/sound/core/seq/seq_ump_convert.c
+++ b/sound/core/seq/seq_ump_convert.c
@@ -520,6 +520,7 @@ static int cvt_ump_midi2_to_midi1(struct snd_seq_client *dest,
 			if (err < 0)
 				return err;
 			midi1->note.status = midi2->note.status;
+			midi1->cc.data = 0;
 		}
 		midi1->pg.program = midi2->pg.program;
 		break;
-- 
2.43.0

