Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398708;
	b=posg2DmJlgEp3a+3Unk9rSV2ToDTjXUGZK4PUT0kOC/rRdm5P8DM3EvZMhZjRMaJQxdq
	 0OU7IYbiHITT91CQKpxbE4xcdQYAaJ6OF87/3SUILe54zsuwOum30iCJa72Z9Uf6HpcSg
	 vZmcOvt7N0YCFgpFBl4SAtqign+qE4+USwJ/kup0JkKsI9rLayTwmr2zgslkZzaQHNLNw
	 ro5msQmAc1rWh2SWp2+nuaCdwTVwOKEYt1+sXjKfEE9YhtpCigS1jHPnf75qoYSRX7hbE
	 wZBV0dpywYkwHZ1VaXNnerRsux9UaAWFJxmJeqrMI4GkpZ1JQSjCreokGR3KH0DO5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
	b=FTxq2Q6xXjfjEcCqcoUjomjihCpHrK/0K8hxR2lG+EDXKyawLgi67siwGfjM9c57Uev8
	 6bbZWH/VKJ4N9E/hL31Q7/1dJOKGh8DCez/+UTjdXiao64Dxo4+fkwSpe1ESE9r5IAAGv
	 QScWvbHEKCKqKi1ijDRFv7f1B1lvpBBFOfaHrJlgwDcB+TLRBRYlAFDgKVCZYdV5q7Asn
	 bd0Khf5I5F3xKgzEffDJtKVyo848kojjHFNdQMIo3DQai9bIZJEZQlqBTF3fnXPH00OJi
	 YpzWoR9A4XkQBrvUXFln50n/p3UERrvup0ViTpGRnqFj9KOSABTTeW+kz7dx/mwQB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="PQ/MQ85/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F03E606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F03E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PQ/MQ85/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so2180128eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796398707; x=1797003507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=PQ/MQ85/iV470UwVH896iWrmReWPd57dgJ47QXEju9tPs7N7HoKOeAzo2aeHMcbh7u
         ABQpGc/jKoNetESIYb0zjwJISgr0gWLjwBxhtVk2ucvMGMyJ2DPILC3VO1v+TaEANqBp
         RnK55yyuT5BAhqBPxOuePLuwK1HN0XOXH1+8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398707; x=1797003507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNtsEHPacsFklPubnHlffuFrfpvp/TB9VlxSM9mmR04=;
        b=knCN+GJ3F0fuVPXWJWZwh1CdN4e8pQCyB/ygo7SqEdwuP8FJxf+S3nKmAzvzvOujk6
         tDpZ2ek0f+7eXyNpcvfXL1KZV4iDJ5eP71F7hGi/ojonidDDTZf303xYQro3ivddPC4P
         0oZuj2u1+qRDZwNPb28QXE3IEdvNjuENU7HQGVlUO7CY669vZPUubHB9GTNFHYVOC942
         /lBGM7jHhg965be3zNYdnvlTGhAdWYxlWM1ZoCh7LumtOF9dYuEUnC8lCAiCAlrzHlPB
         80D6hd5j8yhQKeNBJC3naph3mmEMj7OPgnPIjCfYzQwILGw0hqPzL8+HMj9cukTsfIfd
         07tQ==
X-Forwarded-Encrypted: i=1; AL+hErH670lNOh2Bblcgf7/+5IPeeaejxVXn/7oH7Cy6NLbpFNSLKaFZBbIiGLNffLIUxP5X+HW+6OW6Vav/7jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mzLNheXfkZxFjS4br1qu2NwEbo1ziP9Mm5orL3QrfpsH3MJuM
	cAVzwiWha2L26YR8/SULSVHXWU9qaAuVFmpbCpU3ee1yvK0KrP6HlP9mmJMU+3Sbeg==
X-Gm-Gg: AZFdTZdM9Y/hIfueZCueEmBrw6p3AATO2PDGygPtCXfGJaq0M53cgzVgIYnnzQ4p56O
	n/bK9HD6cuiy+9Z8GpPLsbjXF8C1DHc9bvXxWCQVssMNsE6HRM9CiOcubz34HdcUqfx99RZAZQz
	d9y4P4EY8cFa4o+qk5yJ+LPG4dRvE48WzENMBbI8scBqd2u+DiaafyMinKM0q6WD42n4/kfOuRu
	ysLSeVDZzr96+rYGEzNWp0ygFzvMuARPcXOlK7FxD81BhQbNmCgst7qK4fzfnD/ktyRlnMrh0Na
	nFOZ7mmgO5I1lr539Ctykdk1N5aD1dCaZiO+WPm4MRMhM+IgS6vHsJlj99uKp3n1o6k+kFw7c0O
	prfOxKuvvymCZ6lH3rlPEw0c/8ZQo8FGlYFNifyArIROkLBskq+bFDCqJxcRLS26GbMuk9mKipD
	4l3SUK08EmvOxR7crlhiHrtVc49YFjex4o5Zfj15qGWdEOk+Y6+i8MWSZ9V9fXhIpnP2R2sbCFC
	KisJikaTs6r1JjX+ntm8H//9mknF+HC3vJfV4TySLN40pEQmmutDmUGxP883tMzTj/O0vQE7h31
	5asEXHp53RPy5PjtfOAeGNZB6GlHOGzILPLEPbkpZ8oZ8UgKsdSqj0wxIMDtY1oYSBBkrkt7Hx8
	SqGjAAyoQiUtQ
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr2128240eec.14.1796398707274;
        Fri, 04 Dec 2026 07:38:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:fba:375a:d40:ff68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9518875eec.8.2026.12.04.07.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Devicetree-compiler@vger.kernel.org,
	David Gibson <david@gibson.dropbear.id.au>,
	Simon Glass <sjg@chromium.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Devicetree@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	David Laight <david.laight.linux@gmail.com>,
	Julius Werner <jwerner@chromium.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-kernel@vger.kernel.org,
	Douglas Anderson <dianders@chromium.org>
Subject: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
Date: Fri,  4 Dec 2026 07:36:38 -0800
Message-ID: <20261204153756.1926794-2-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261204153756.1926794-1-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org>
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

In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.

Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
DTB `dt_strings` block, this cuts `memcmp()` calls during table
construction from ~187k to ~14k (~20% faster overall at `-O2`).

Suggested-by: David Laight <david.laight.linux@gmail.com>
Assisted-by: Gemini:gemini-pro-prerelease
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---

Changes in v5:
- New follow-up patch checking p[slen] == '\0' before memcmp() in
  fdt_find_string_len_() (David Laight)

 libfdt/fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libfdt/fdt.c b/libfdt/fdt.c
index c7cedfba7815..403063787873 100644
--- a/libfdt/fdt.c
+++ b/libfdt/fdt.c
@@ -358,7 +358,7 @@ const char *fdt_find_string_len_(const char *strtab, int tabsize, const char *s,
 
 	last = strtab + tabsize - (slen + 1);
 	while (p <= last && (p = memchr(p, s[0], last - p + 1)) != NULL) {
-		if (memcmp(p, s, slen) == 0 && p[slen] == '\0')
+		if (p[slen] == '\0' && memcmp(p, s, slen) == 0)
 			return p;
 		p++;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

