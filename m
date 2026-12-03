Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281131;
	b=4s+xEvl3wMyym7Gj5OYoD4WQ9Vi37JMR9u4ElY8BLPsW7X8b9l9kOuJv/aH2JU5Shb/3
	 SC31pUgBOvwXkX+8MPJzM/RskUf9cG6LFSYvKHXaKtdvhrf4SBZBn8pi72KvmZzkExliR
	 Usy14jg+KUiZsX6mV5l7LustCXHQPcKebVDSohCPrmLsj2RrbH9ASjX4I2ArKRwXCtZsu
	 BMvs9XLNxdKQXiioiCE2+GRQuNuan+xsE/Aa1WM8gFlUAkrdRXwmK+cU0ywIm40JTQy61
	 eVRy40ZxqsIg2jZg0txP0aNRcFJib1Q5UDMvipIFYyAkNid45ioHtx8u2qZzgk0FD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
	b=O01fVPUVNdCPDQbj4OTQxd6j8PfEKUvpTRSWsuDqxx+wz26hjixbX4X9Y8SoPmscLQ0A
	 +IuiW8/9klRSyRFmKuaYd98opn1fn45nSPXpyVIF3aii2gPdPs23EcM4bfLvj/yApmuvH
	 0u5cY3w/PoHP9PZ+f4V2HYqs71TGl10gL2r72urZUs6GPxNH1TgGqWf7GMFJjxK5YUc3L
	 11pTuLlnYyN04Dy83IgU1tXUfHe46iJUiNc7jFdCET5rxt6LiUgC82V5YrvIgeZeVWyUV
	 H5/QKADeH4g5v7Qx9ZO9tbo1pmvP8rSGy+ZxEGGwJtPhKJjZcnu3azUPAL/nPZKUrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RBEEi/OJ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13556606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13556606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBEEi/OJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso98187565e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796281129; x=1796885929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=RBEEi/OJCnXfHdJDNMU67e7uIyurmOzzOx2X8UOevsxnlYaIlKso7t0QgLIHLawvKP
         nGe9UvzV5ATLS2UFiqoG+mc1cz8jxxhU8+5eqJOkwZDC4BYki5KaMlGwwh2tWvEFswzE
         DfPj8j9eWF8boFcMzZT6Xv9AJ3lLTVh4HLCswXa75Sa7dFuWsU0ilR9nhtHC/4WizGvl
         2BZSu1X1lcoKHt2nhz2Vr0f+gcwc1N8xLThoB5BMsR1ITpjm+MvqLolcRP12AcPpfc4l
         T/0l/s0NSaX3jmUJpwCxqhzigB574IBGD6KX1naXNnt0X4sNWbSjmiv0dV1q9NHaV5JQ
         VsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281129; x=1796885929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=YSMmWqsjaGAhN45DaFwz+nx8M00UGeooo7opCHOVXmYlH+dYH0f+rpGuZl7rXtyBCi
         wtGXH3iDtCd8IyzVyQZwo37Gk9eOfXTenYekA9NAlnVflVq6U/QZkXxoRXV2vWmxhQHW
         fGWGycD6TkNP5rJMImHYpnZZy2+cfNU+TpZ4NHBaTBgZDy17Vl0fhmB0E2LmTh70fhaw
         RHnoMBdQZQFHR/OjbLQdV22T9awbYBhq3JpIFOZ3KXo7LUW8n3TYsMchYsGIFLGpDRjc
         Swjitw0R2OAjT4Ko9nlLSdTgj+Bgn1NCsUMS2TBBIeRl/t9t8yfg+orr6Q8+U0dFwybB
         mxKQ==
X-Forwarded-Encrypted: i=1; AL+hErFwG8dOhYk8YpslDbQE9PPyQeQAi/DPTVn9H5EPk9fKVjCYJuWHu0dJ6FA5HUCEhpQDMDJ7yBHuCUfDS/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jXPueeYuSRWvRlta9KYlj2MXMGGhcZeWVCdzaNcw2wV1zCBkR
	ZKhyGLdJUerH7f2CcDUOdfGToFTyKUZsnXgaCzvUjjybHQieelGu5TFS
X-Gm-Gg: AZFdTZfg+5IoW9rYIYBpk9aZDy4gKFzJnW4WTmW9F7m5mAavEZYhENRk2FjQViYExtA
	T+5aZ4dv5UawVzZpVPEG0vqgpsMgyD5bZrq+J6GQISchSv4w/+9hCWETj7tDf/PxDjQzZqtq/r7
	hE9MWMVHAJBoCkttFLgdRtakEB3syCRv6fm4J9DQKxdqG4bhXlq2vCqjr0tLGuaKapbtq3jSGM4
	ves1+whlNfEWEsNHH8iSzzw4ca2H+wyr59JIT7UP1pJtsJUgTtBTfbEE3beqOQvQhyG06y+azSs
	Pdn+MOToBi8JJqd+R09pthv77uPbs1iWkSC5zOxwOxFAg7DWjiemudqVLBw5k1tVnuATwEHjvmJ
	hjwYJIb4VJOxFwGJ5p4u1a9OaLMYQNEp3oa3AD8/2rwaGjQLaU7AZfuGF8Zrlv9t7nfD28mhXnk
	TvhkJaNC1+QpYrbT6J69uEBZ+2IV9XX0JP2R/hj6vmxr+Q/pIoOr2RvbFYZk2rnsAd6ClDpEkOV
	QfQ2svkEO70mbL6XUJ/ffJI/X+ResoBQRyzgrnyIborHf1qrLuboZNqfYi5JN1v0MCWIwoJDB4J
	rXPInKuJkD+iHtuy0Utv6DhE2dm4Z7Jn26H0dCrcVT8aABoUt+tNq21agtYzPRBioAM=
X-Received: by 2002:a05:600c:1389:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bb88924f66mr837662355e9.35.1796281129322;
        Wed, 02 Dec 2026 22:58:49 -0800 (PST)
Received: from archlinux (46-133-72-180.mobile.vf-ua.net. [46.133.72.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm805868585e9.0.2026.12.02.22.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:58:48 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	mchehab@kernel.org
Cc: linux-staging@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: media: av7110: replace msleep(10) with usleep_range()
Date: Thu,  3 Dec 2026 08:58:24 +0200
Message-ID: <20261203065824.10020-1-andrii2014hatsuk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

msleep() for values under 20ms can sleep for up to 20ms.
Replace msleep(10) with usleep_range(10000, 11000) in the PLL lock
polling loop to ensure a more accurate delay, as suggested by
checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/media/av7110/av7110.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/media/av7110/av7110.c b/drivers/staging/media/av7110/av7110.c
index 432404ece..8679d5cd7 100644
--- a/drivers/staging/media/av7110/av7110.c
+++ b/drivers/staging/media/av7110/av7110.c
@@ -1818,7 +1818,7 @@ static int nexusca_stv0297_tuner_set_params(struct dvb_frontend *fe)
 		if (i2c_transfer(&av7110->i2c_adap, &readmsg, 1) == 1)
 			if (data[0] & 0x40)
 				break;
-		msleep(10);
+		usleep_range(10000, 11000);
 	}
 
 	return 0;
-- 
2.56.1

