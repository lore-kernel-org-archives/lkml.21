Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506083;
	b=hfMVXqDugdjeKA/ThKqPRFRQLP1Hc8sf9fEIiVBHtpqjcQAWCem6OIu30R/+cpoYQUoH
	 bYCt32LqenEV+3rQTTkUxVIefIdKE3PCZYfnzo1hIgTMppVcXoFFmEKkdJxu7e45Nd7Js
	 lqXuUYPRH9YlW1HdISzM1VmngBHWSpJHfVwGjYIue/f2LYvUxSR0Ipt3bS5cTV/f0Ao90
	 aENTPYqQv4N53WwfbftIrK12bEN06+1+30mLIvNkKp7V4bM72vHcLpSxgm3Tug9eYlkG+
	 UkYlsOj2drfMlZePfH+hLW2TyUDCMKnkd+uPgIJVUY4TE4v9knn88s2VARSZmoaFyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
	b=5pElRiZi48bezMZX1OxqH+Sp0YKdfjsUMbXa0r5560DjsiIpiStge0gldOQsI3wi6P0z
	 AwPD1lr9GP0oaKz+Nsx5OwRpRI2o184fnWw4HN2JmRuIHisodmaHQ9WrvxDOOcOAxaSZ4
	 22D15sXr9xUtCvSqOVRnkX05FzIZPgHJsUjlB2yNyHSzmR2wOBCaW3rlMa69VaMH1gVH8
	 /Ve4yQrbqf1kaN0lhCo/AA12Bsf6mR/4gI/+jol4CvJnRa7fMkl5eCr44+OqVs4KtthDG
	 DgqJsoOzTtw7xpFMu2v9yHdOSV0J8Vqwjep70Fi06340P5zJ6fQ4zDC+NSladnH5OVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJryYBBD;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A634D606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A634D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJryYBBD
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1326388f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506081; x=1797110881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
        b=AJryYBBD9lZOLHCNsLwDfEl/5wVuM4B63oJ0ztk3cZgv+dq1t/FEpW+UxFx7wR8PXG
         N4wXlv6HO7MxZfYmKd/Cihk1DyjAm2ODtucrNLGSdGefnTwBew1E5gIs0jgPJRHK9M0H
         uOVaQ1ctF8TFaTcP7CRjQn0lo2Pc4KbIJYTU5n7YXIZbNoQ3M0W2TfarlggkrmCY9WuQ
         ubdAfodOSO3nm2ktuvquwG+nHlafLqHjysA+OrNjAufYGjt4EadmvrzOd8pD8g+Phu+r
         YW+xxPJjs/HJ929neLEjQHVhTCkw+M8vpbA5yH8j+VY8x8OVyDzJUZV3PWeLQtT7Z80e
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506081; x=1797110881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJp7U71iUldKU5NelZcyaNxlMfpm0XzUqyHrVwyqmmo=;
        b=NmEltFSqBZS7AXxY8lTZattT0sY77qk65eeJtXerb5jsAF4LFfLARdSSy74LkhEjDw
         twxmE/U6CZOI4tknjno3m8H3DxOjedLeHvawEXDlDiejRbKAgE19oy0pPS1NP0qjr5vL
         90HOWjjkYDfD6OxR4lzX/P8QziUMK7EJwGQa0rMa/P/+32W2mz9qCoSo/Eiw5fJOX1k4
         z3Y10WTIhZLRQHNNlPTrX3UJIKmC2MmEC5DK+t6Czucb0Av6JX26SrFnDgL9oZ1eeoN9
         gV+sX76aKgZJMZovHvrsxf5JCFHUyupbtOUSUdbXkOwOyvVuCTjNkvLK3Ff0INv0iH4Z
         euQw==
X-Forwarded-Encrypted: i=1; AL+hErEcWLhNi0F59Bybj2/yYZKxDqcwjStWLRxw4JO2NdXKx4JDrpgcPGiQA6G7Bx6EQzlO4rYtBZCHjFLqkYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xgf2IIzYecL4iZ2ocdjpUUIJoZsPAg/AOhc8u1W8XCwV8CFCK
	/zGq+bZjQZ5uqgyVTta3m+n1aTdi3ZG8TMnz+PY7CTR8t9vvcjQk9mVT
X-Gm-Gg: AZFdTZcqHCxncZJJx1vzSeBXGO12JWJ9M1U2OPfeXOcKTanbcrxyfGP7RGoLPTYiB2N
	HHFauRa/DeRDxihQ+AHPdQVNku15Ja63j7zU0Z79E9ri2XkSGAFIl7SyiMDMhOcbx+Ckz/hT6Y8
	h6qzrSuuCPRSpfyzCBQHU1P6Cdf3RKWhfxxnomi+0aGhAQN4paYl0aAZ4y6Q3x/wHBV2sJFkDxm
	op+omIQnDPHDd1epAHImKbFFRI2OOPfvvbl5UGKvr/OmBSGPWkgAC6Y4E2r3Gqu4jTl228OWGYI
	g3PnCHcbxHHMsSJg9l2PgJxkyvHaGesJWLZVFfYtJIfC07FDRY8D4agl+hrqc60Pr8uLSC5GrG+
	DYWjssQdSv4j3L6LbDJNYCe/pS4yLfw+VUrqdEQibk3x83VaZDQpQwkTbnyDMEc7cLC0o6NkD0Y
	Ziwma7+oqTO5gb9rytwa3gV83Fou6ZF/XNZotR8aCQp+JgE8uGZo9nEvTwZdAmX2loRBZbZYYAi
	iB6RRqy0KXHIE7i8eXcGxDUAkL9NrXyqdMdPoZxOIFklNPO+3CBa8HDhYDcgwKNu8DTFH3PbkSv
	4fY7Qv7hpdsF6bdKqiZnmwng7g8g8B0rUQuNRghJRClwJoij+r4pJdGnKh4eEQqXcBS2R22kcn5
	t81ZDvvdU2CixVA==
X-Received: by 2002:a05:600c:6287:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bbeb8f8a20mr114998235e9.26.1796506080760;
        Sat, 05 Dec 2026 13:28:00 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm127255985e9.15.2026.12.05.13.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:28:00 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: linux-media@vger.kernel.org
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: mali-c55: Never match an unset media bus code
Date: Sat,  5 Dec 2026 21:27:56 +0000
Message-ID: <20261205212756.16953-2-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205212756.16953-1-devnexen@gmail.com>
References: <20261205212756.16953-1-devnexen@gmail.com>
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

Formats with a single media bus code leave the second mbus_codes[] slot
at zero, so a code of 0 matches all of them. Nothing sets a zero code
anymore, but link validation should not accept one. Reject it up front.

Signed-off-by: David Carlier <devnexen@gmail.com>
---
 drivers/media/platform/arm/mali-c55/mali-c55-capture.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-capture.c b/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
index d6f155dd5255..0bb85f6bda3e 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-capture.c
@@ -233,6 +233,10 @@ mali_c55_mbus_code_can_produce_fmt(const struct mali_c55_format_info *fmt,
 {
 	unsigned int i;
 
+	/* Unused mbus_codes[] slots are zero, never match them. */
+	if (!code)
+		return false;
+
 	for (i = 0; i < ARRAY_SIZE(fmt->mbus_codes); i++) {
 		if (fmt->mbus_codes[i] == code)
 			return true;
-- 
2.55.0

