Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659172;
	b=1wq41YOk5HAuLpR9bs7k4sPIHH+7h7fTtQtiyxLiDpVFJwHWsOw5awVwLhwH+p24Vn/q
	 v9pO4UQIwhrkaxVFfyhMdqXpdoKqPqMHL8TmsmaOMUT6ce7dAAd1wwTnr9s/TVa4oOhdz
	 3JccisZgZqmP52ZFKbXj4E6bMzRMYANEDGyFJpdWAiA/LgFp+myF7x1bfL/JeY7oBhca1
	 iDQIe0NDurVaXUMo3AYMZt8d09e1Cj38JyPiPL4dbmd0HSmFeb9NBU31OR3HJ/tgl6Qun
	 2ian4oS/zEMmHhZ7Fk8jmsN2LNDjDygFZ49Uiq4Z1TVS01CUCUXWzN8Lusrc4G3tbQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
	b=IgclUnHW+3ahjwmDB57dM3eJmR6ESeKdDj/qmAGZWqO5bh3MOnjczIilNQvVtxC185xb
	 hGGWTxrek2JnO9WCxNHQdE2QYVROQU86af8Wqlnmkdf8z1DmELHbVdNFKZFOy/tzOIJyz
	 iPqHzO2b0R/uA5Aou6kxzDo2yY60F5Eoyzq1z6HafK3pVnbxotbKa6rA16R3DuHp1DbZI
	 55kbJ6x1vpJ3Xptz8SyvuvQGhogVXQg2b0vxFthqYcT+rXxuiVzfvOndFLmj7YtgJ+1/c
	 0wl9AnQ9VrapI4JKea1uLwEmppI8NkmCZ8OK7kKm/sCloaxBZnBXRdvt3MReREZZl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8A2VpN7;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF10606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF10606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8A2VpN7
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f720af013eso48806025ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659172; x=1799263972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
        b=g8A2VpN7gOlQVRbsffF7InGuSWVQrLnZAoUbtFYERv31ZYVGR7b2zNIvhLHC3qEuql
         +j4MFHaw5MyGkcIju6wbPB6mQ6PwCHB0XKPtx9X3Bh1a7Urg3bbzNj0TEb5gq0My02uc
         lNPQS5fPPdXbrxsZffBXWoi4XgddKd+YqgJ1gNiSQlq47UVUokJvf8HZYxd9yI671qzf
         iu3Gjg4BYcgDKz8RG34WCCXRuoF0hIsCQ818MVdRncBgAgCOjFE92NYs5KSryImzNmrA
         G4Yx5u1kkB2jIrbL0zdVHRRHzQ7T/CQ0JX8u+20+xX0CGuByKIaS4q8jSGdXa9VAlp5n
         m//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659172; x=1799263972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9xsQKF1ZQk6Seke1Wtf4mBkX5lRzNbd/0LokfFzfP4=;
        b=nGG4SMwsHzLovodp1s6vsz4EyTyALx9ALf9TFFlVv2nFh9nhFvPMo1ibUE2fvcpAjl
         S0m4xxAaF9No1JyNN2RCBl37RgyJ8wyHDew5QYLtKGLQspbYASmMDsYQ6+gbJ/qrm+Ao
         /Nwx60Id8YrdQA5SGaojtlDkeJA7BU7zywLHyNSq15GnrC8pRd/M8t2S/yNulv4MLqHn
         aW+4avk1Y2rbWfhK2QHldQMt4SLqLD6LX5NbeJGkzwNsCCr+KKCWaXnbOelKkNdTSgDS
         BcPyyqQEMy8o9fHUBCuxDOHG6+F7Tdfn3sLRp7IzQip3RSkN2kD+fv9kh1zKBs0dzPCI
         5ixQ==
X-Forwarded-Encrypted: i=1; AL+hErE9freCCY8axsoyNQ8ThSoKcUGdLBkZDro6Ch5uJO8kVFtM3XjiVAofgvfx9wld01fc9TUcY5trfabbEJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtt102YedI94nFoOoPtLPKOyHglHU8ZKiccTyQPS/Y+bioyBPm
	eGvdgR/JOdzKVhidhLA4yHgFyElUWYIxUlArtF+pK2PtSxyd7W30+4pxwadhB1Wv
X-Gm-Gg: AZFdTZdwhg9hm7l3ckrN+BUfHkPgIXOnCmQBhLdeJ5xJIHeUpt+kPdHYKXkL+/khBMt
	DsOPhgckzAyPnpelJWA5Elliq8ewgq7zwjSb7vXxO3AjtYPyASHIxk1/n2OSY6MmedBPQA3l5Q4
	qBylERMB/KdMtYIUn9NtmqF7FSLeLs4g1Y1iU63TdauUvqrTbEKSKooXhSnZ+pACVXfhIY/IGx5
	qZoK4XbiRsg4f5LSCbCwuvebr3bQBjl57l80bydpYIF8ky+AmoxTEU/eSE4nsuEm11bfEPY16zy
	OhInumb56Nrt0fNckw3axt6W0vcICaQbArGGquJUnrQkcwadzRzLnVe760QUleMp3vmkywRguHA
	+NlQVsJtVfB/a7wtgPi5TF+4rgNcmjlILohz/+g7BOTTeH6hp6wTjD98nJoN7Uvj6Oy8Jbv3RxM
	xg4Xzlo5T8uiJP189GdJUbtj3SKnnfsck89YrF17gqRi/mNPkiT/Tp8fVUFuDVPlTlFllecHxkQ
	OgOWlXYTUpiNjH9nhgG0H3yLrEEV10Jd8gZgbJIyA4HLlRq3ra918kNaJOh4IPb7j4amjqRJm0g
	GbfV9/XyCv7O5uR498IxtNy7941CFyWi2XZvKw8GHopulTPcZQ+8d3qdpg==
X-Received: by 2002:a17:903:2284:b0:2f0:53cd:8789 with SMTP id d9443c01a7336-2f7721104d4mr195388575ad.21.1798659171809;
        Wed, 30 Dec 2026 11:32:51 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:51 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/4] media: cx25840: Preserve CX23888 luma detail at native width
Date: Wed, 30 Dec 2026 13:32:20 -0600
Message-ID: <20261230193221.23758-4-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

At 720x480 on NTSC-M S-Video, vertical bars have soft edges even
without horizontal scaling. Clearing bit 24 of register 0x434 alone
sharpened the edges without increasing overshoot.

Keep the existing bit setting for horizontal downscaling.

ChatGPT and Codex helped analyze the edges and draft the code,
tests and changelog.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
At 720x480 on NTSC-M S-Video the mean 10-90% luma edge width fell
from 1.843 to 1.422 samples and mean overshoot from 8.12% to 6.14%.

At widths 720, 640, 360 and 720 the observed writes to 0x434 were
0, 0x01020000, 0x01100000 and 0. The isolated edge comparison was
at 720 on NTSC-M S-Video. I have no matched aliasing or ringing
comparison for reduced widths, composite or PAL-B.

 drivers/media/i2c/cx25840/cx25840-core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 8010235f3083..86c4d5cabb01 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -1956,7 +1956,10 @@ static int cx25840_set_fmt(struct v4l2_subdev *sd,
 
 	/* HSCALE=hsc */
 	if (is_cx23888(state)) {
-		cx25840_write4(client, 0x434, hsc | (1 << 24));
+		/* Bit 24 attenuates fine luma detail at unity scale. */
+		if (hsc)
+			hsc |= BIT(24);
+		cx25840_write4(client, 0x434, hsc);
 		/* VSCALE=vsc VS_INTRLACE=1 VFILT=filter */
 		cx25840_write4(client, 0x438, vsc | (1 << 19) | (filter << 16));
 	} else {
