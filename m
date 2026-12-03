Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320513;
	b=4LmC39gMuIudgmv6qnN6JKDKC+nbQAhmVxsTOtEQBdp7Wx8MVCZpcMatTqGOcdAIXAJZ
	 llAWnNniE4/TVC15WQwF19CRTTsKMapB+jPxWCadnixO8BbYa57wXxJC4YWwlVVR+ziCR
	 E+JwuEEajDJk+Yz/AeWs35ctiYgN5riSPVOWQnvd9eI+g8Ta8raJqMqLPXseKbtlY8WFE
	 HswzP7o7R5Lt04i4nhWM1yPNne4zCdX6Vz+3qN8p/QVMSf9GyE2kddIfq0iJC7lgYCJiS
	 266INgaa2PUlbLfXREFhfXhjQ0mm8KL6f9D79ELfdsEjjal7SmNrbosPfQTpwzQRsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
	b=lx5j/S/0H3btGytCro1M8VTn5jPo7V5DHOhbauF/Imb4c1uvLrmxMzbDA7LhYvPAKvsG
	 pQOdzwh3NFCpc5rf2wix1gSdxRNCZMQEcUEaodGVCesT59+oY8MDpmqNIM186QjQTU2ef
	 Z2WVI3F4uJTOO8KV2eqMsTw+sV3KcDFpE8s8CpE+GWra228vfN9chx3LvLskpX35lGqay
	 ZHm1lnBh4TMlSMjHcFTSKgATEP7TtdIKLsdt6FN7HTgcKLUiJYNqCzmBS+3W8JXWKsLAZ
	 thuN0Ws1Uu2IaNEAPhHSNZnYwYZzh1eMLCpmPUMjJYOIvVFQDggr3Q2out/M2OkZa/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s71P9/o/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFF8606A68F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFF8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s71P9/o/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so96289f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320511; x=1796925311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
        b=s71P9/o/qJ6fZO0aOjDumUDlnXlZkekhDplwRRex2ScDFDmbxe6INbkyu6/FwiOogu
         AmprndLTAA9N1hkoeiFH0eYMINasbxjtpmaiDgLWf0It6Cut9fhfQWRMTTOlELMVmEXl
         cRJuGtdwyVacu/5Olnv3qHQI6dsyzPRJZJUe/W23G0twiIE4a0KSIJAp7vG4NSPg5WzF
         qs4bu9x2aqtcxDIWwKMp4y+4PEHhjsSjss7D51p94/eFt+9OJACKbKEfmaMt28tzhuRO
         AKSfn1kikmiLL28YbI5KbYXxsdFytxevhDYTrzKJn37yBOnucGqWz5PNeVbVb49kMiFn
         RjiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320511; x=1796925311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MknDB+FPR+oSUNLEGJRMr4r5Db/DsNwbiO4iAXm52U=;
        b=wJUSulosb2LjK96mLEoUPWL1Zm4t2pNX382rXNy9zTaTGPq501LtnMrWi+eM6S7Hdi
         220TLCoi/6Gi42GnIkO0Jj70xCUCEv9XkS9OSrAqz6NrLuDm+xnGohfm54XL28S45/4V
         t6AtQCEdXG901UNVplqALERxAWeO5HmQYFN28zIaFJCAbu+5TZewaE1nGkswDwXWtACQ
         d4v4HaHfO+FjFziLTNXa7B6/VoDK4GZfn3FYKsiT396Q2y+rUeqy1VT7ea2VPLZGhlR9
         fHUBPsUyeyNDK5jPz9x0is/Jg/C+aw2PPi1kSENPNkpU7jId5wixSrx2Phj4pJY0WZ8W
         JLQg==
X-Forwarded-Encrypted: i=1; AL+hErGsaGg13hzvJOYC17dzY5zl0CHyhUpesABChrmZT3f5YukjNmqDIPcYYxv/AS4mryO4rwkWRzHYJpwngEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NaSMi8ZKM1Xqf4ctsNL0RUUMLV6ja6ZmT0gVs11b0P6Pa0COl
	7rO28uFPlNtNytTJfdbyow7Oedu0AT+zZ7aHdjA8hfFxn2prBSxTWlwz
X-Gm-Gg: AZFdTZchIsDMVtugAW8Q8M1YrAu8XwBqDerXAezoY2kcVbZqIR/BmN/Upv8qNNRLguH
	P5PJG7G3RX7p98XU6fY5SNt6IMgB8lATdeCwI2Kgojg6a5F125qjPSwmxZDsKhUUxlmUkoN0tSo
	tzl38I9d00Jfw7106c1gQl4UZRMYTL6l+D1YAYSGU/ZjTbNsRRQXNLAvFoQSvv7I2IDZkRtMigN
	aksSYPohwzbhBN89Fq091HiYTOb0Y78b+3JIj6NkowQE4j+bdxyLTAuQVYsEmlRlUePAss97plL
	F6wJ+c49d+c0t5UD0pDj+yX7pcdAOAdkQ937eb0U4hJXZ/fQWlpP1Ji9yHYOZFwwBl9YOL9cH2c
	AsxDYaJjW+HdVD0Vr2s3D1TZU7D46D3TIpcfamRyBG1FzTwn2dItNn5KCWJcS2jCMEg1m4U8j9B
	MwN+I4u3w2v77ce9quE0ZsNHQXTQQJp7yjHLpJYRnfr3WuK6K7EOTddMd9tW3OMNAkdjyJWE3jH
	eMLaOyByv2t4piTb/PX6SIqWL1r6RGzXXwn11+XT/ZAC3WjMawVolW2GL36LNDZ7qzgOf23m8J4
	Tf5dwhjtL66c0rmows9aCD2eFB+8EZYwzisdvH+JivyFQa5OOTU0UUlQ57aFy9IhKR+/GWgBwo5
	RcNFRO/MvytBIiHAkZVr+t4hEdS8dlFic7k5uxUYQ/GQ8vRJ9Y/b07ih7ezP0vjqRnI+a
X-Received: by 2002:a05:6000:2881:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4b80908279fmr50772763f8f.50.1796320511327;
        Thu, 03 Dec 2026 09:55:11 -0800 (PST)
Received: from PC-Marco.local ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm486985f8f.53.2026.12.03.09.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:10 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Thu, 03 Dec 2026 18:55:01 +0100
Subject: [PATCH 3/3] media: i2c: ov8865: Allow fine analogue gain steps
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
Message-Id: <20261203-ov8865-fixes-v1-3-2bedf7e05579@gmail.com>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320506; l=1643;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=ZaPZG8/6XXl2w3LjFnO4UasGDKRmZpjHIfs5QfXhHZ0=;
 b=XYgTtQ0LjhmoYacvbBbsddwv8ClNGISJkGOftFvuE8FR0x5IGh/h2oucHDlU197SJltVEZHQ0
 Fzj7EeVWyyqC2Iyj78u8mJVVdfUmBs4bBAw3f2EPgUWdrMfRpaILPFw
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The analogue gain register (0x3508/0x3509) holds the gain with 7
fractional bits, 128 being 1x, but the control has a step of 128, which
limits the gain to the integer values 1x to 16x. An AGC can then only
move in steps of a whole stop or more at low gain, and it oscillates
between adjacent steps: on a Surface Book 2 at about 2.5x-2.9x gain,
libcamera's AGC gave a luma standard deviation of 1.4-1.7 with a step
of 16, 0.5-0.8 with a step of 8 and 0.03-0.10 with a step of 1. On a
Surface Pro 7+ the software ISP stayed at a low gain in a dark room
with a step of 128, and ramped up to the maximum with a step of 1.

Set the step to 1. The sensor resolves about 1/128 of the current gain
(1/64x at 2x, 1/32x at 4x, 1/16x at 8x) and ignores finer codes, so the
finer steps stay monotonic.

Tested-by: irishchug <75328733+irishchug@users.noreply.github.com>
Tested-by: Firas Sharary <29305778+T-Caster@users.noreply.github.com>
Link: https://github.com/linux-surface/kernel/pull/181#issuecomment-7225079329
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov8865.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index e85e4c974..0977f2b3b 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -2528,7 +2528,7 @@ static int ov8865_ctrls_init(struct ov8865_sensor *sensor)
 
 	/* Gain */
 
-	v4l2_ctrl_new_std(handler, ops, V4L2_CID_ANALOGUE_GAIN, 128, 2048, 128,
+	v4l2_ctrl_new_std(handler, ops, V4L2_CID_ANALOGUE_GAIN, 128, 2048, 1,
 			  128);
 
 	/* White Balance */

-- 
2.56.1

