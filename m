Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116037;
	b=lt6ye9sPhNZWMo+f+6mRtf+IVKeAQMfU1ynLAmM5bvdj7D/e6cNZgEoInMSuV4BRf328
	 pRQ6HsgacrNTovFygKag+q7j9zAdIb8J+TSImQsnwGjQNCS0JA3qSluKcQks4zZ80P6u9
	 nMzSMjJBaGUK1uLiFuiBGZvWNR8kRKeZEtdS9oWytDCz1GpLtbhDwE8Est5Ye70eOlBh2
	 a8SMvMMcwah2P1ycxWZs3krIEaTOcGOpVNSdmCVPFaJoJL+96Pgc9EUwE5AXb6gC3mToH
	 AmbAYGPqJLECH97DvN6ElFVbV8lZm5iVw50zUu48aL4bXvfFiprgzM36ZILpRzcrDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
	b=Pt5XCKhMsOV3cVluwTkI/V4REpUtgQHnz7eCgSnfwzhCU8KCDgQitYYAD6f27+KcX0cr
	 4y38z/HHcSiU44cZONAHnapx+egDTJgH9EI6GsVAz2h57oHhP79tgs8znkMJ5Owac0N80
	 Qk/d68CY0lW9x8iYyrl5HDtRRITvhAtpZ4Spn0VkJR3c6hxNe0TnCgY2qe4VXHsaPqZWZ
	 r2HHSwbQID8vHD8Cd/UTcAKF5xkcy0Bbby2814QqpB5D47NRLsqi2L5jR97+jVw0e59A7
	 zbmjiJCwqIMm4Rx1MTChK6LAW8+A2kgjyt+cl2zTGMh19NnVbVieDiVd/GoNzzORkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fH7xZean;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA26606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA26606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fH7xZean
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso5791885a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116036; x=1796720836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=fH7xZeanfk+yptz0IhWktt7Jy6qADN+ngRT9+uORx8j6SQl72IbkftJun0okobcVXy
         QKg3p5ISlZAJjtf7O1ad/Zl4vCe5oPCPDukfkAjgeCDLcrYgw0/k/4dy/W9pntnKyqZ4
         RM+f1jVreLkGBH7bXMlQWaFs285Qp1K6ijTvY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116036; x=1796720836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=GJrhN+37X94q5K1TEIou0w9purBbAPCpeMCeqa65OX4kMlGlYXHI+ZHfKc81fm6Pg+
         Gb0MDppJNMSC3Y0PiB48O8wWpCXwqLh2lLYWYlP2+x/UfvEcstHxBNgVFsft3gseq9us
         S3owW8nDMDCW5y0KG8EUAh+9n5g3ND7Cz+7LoJc/mDwO6z4KbfVSl4grMd+CiEjflL3S
         2FltIUXbru1aLeUbJMLVPeSP2R6s7kXY/pAS/GwtWbvqKW7gf5gcxY1EK7RKrCzpdBs1
         KArtRFqzIzFIcZ04zupkSIwPiH/KnvkBbwBAuHNhKJ9OzTa5rz2c3dep85dkmGqx0dgx
         wE+w==
X-Forwarded-Encrypted: i=1; AL+hErGRNU6YMfxiYicpV6sDYz9i8ni2Kd2686JLX7loiCuTU4BHfXP67R2Mf362TWRqEJvspAMETorl2X1pKhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1RfC5pao/GIDsGUHihz6NzQTEW+ebMMi4IwN6C4dCX2M5mHPq
	31pY2wLEGz40zv410QxxLKzQr9b3qy5s9SyUKJpbsvNUmayVW2I1kIXmVbt/iHFHxw==
X-Gm-Gg: AZFdTZc61IOEkyHII6wdnqYQezMcgBMG9w11C0sovzGrvulQg3Q4/fMjyC72paVQ6y/
	fcvw2kUhxpYEll6Rc5ZYslC4FszzwvaO3cAbboYjmUenDQB04/f3OciHByEo/s2sjmM2CBZEW4a
	zhgtfOUiThYrQ5eD5OFJBH2jQplwc+QlXA50D1cX/GnYlikV6tdpbyt4FLqten3BCRe/mig95LF
	Vy5NSCT4qedyxThawbMz2RT6lZrBslFvIg0KlZitEdNv2M3bZO2n5njw8I7tor7d/bIvus2GM16
	8ncNm/9wvC5BJU8gzY1vO+L7p0V9AsS1AaTgjwzVrCzoSd3iCAW5Qx0/3nTDrvy7kY6wMnJf3hn
	32yMsUxrCaU4YwmdqHij2icwXVO3xDadjY+B/J6XGU7nRBINrJc7a1W8S/MIfLZq8SCHUVyy0In
	KgElbBr+ClpoX4KQgfquXrjbW1BAr6NbWPEGKCKSX1FU7iZBVS/slPQ+kmCGp8EiFMHfmz4s8pS
	eL7BkTN5eBlILtz0larIY3z/0XT4eivvJN2/8o/fLMCaPSLuTpSNrvllwJJmKSjSq868nzME04d
	9k+FTE0uxooCH19DMLZ+d2nxzJcTWArSAcBsxVS5Abz6CyMALR/wxXl3nD7kaR41onz1dNEtkrT
	f58xkPFfN2b8MFEr5Cg==
X-Received: by 2002:a17:90b:288e:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b41c907e21mr35693646a91.26.1796116035829;
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 1/7] zram: allocate comp only if it is supported
Date: Tue,  1 Dec 2026 18:06:34 +0900
Message-ID: <20261201090703.1040645-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

Currently comp allocation happens before zram checks if
requested algorithm is even supported.  Defer comp
allocation.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index d05f3cbe6d9d..adf6d368ae6c 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -506,6 +506,7 @@ void zcomp_destroy(struct zcomp *comp)
 struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 			   bool recomp)
 {
+	const struct zcomp_ops *ops;
 	struct zcomp *comp;
 	int error;
 
@@ -517,16 +518,15 @@ struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 	 */
 	BUILD_BUG_ON(ARRAY_SIZE(backends) <= 1);
 
+	ops = lookup_backend_ops(alg);
+	if (!ops)
+		return ERR_PTR(-EINVAL);
+
 	comp = kzalloc_obj(struct zcomp);
 	if (!comp)
 		return ERR_PTR(-ENOMEM);
 
-	comp->ops = lookup_backend_ops(alg);
-	if (!comp->ops) {
-		kfree(comp);
-		return ERR_PTR(-EINVAL);
-	}
-
+	comp->ops = ops;
 	error = zcomp_init(comp, params, recomp);
 	if (error) {
 		kfree(comp);
-- 
2.56.1.839.g22a8290db9-goog

