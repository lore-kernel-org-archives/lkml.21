Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217826;
	b=chlOjAJJL5R/J0uvhBRhEqFNxQxTiRV6M44Ia8KwGmadNuTqhipdqy6+XERsJ7MkYUaJ
	 r9GagfV5KiiAv0YgthjufGkDC1KogiNTxjQGfTQlvTKYtLChdmNT8XBGTBleFJ73a5chO
	 6VD2jF8+rn90ivDHtKVVJZrHXC+S/Eay8o97PCMz7hblzWvWIYLpD4sOQlaTYdGBjhCZa
	 zOv4TXfNFZ+4/NnpCPiDUWzvuxdLv1tRAS9srZqbEeB6B8iIJ/SyLDMx8sqfB+nFtHxwX
	 DpfmeuXiKp9WLfOiQCfEaBTT2CRmSUHzNv1lAHeRJzhMm+StjQDlP1DjqMYuJP1EQcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
	b=ozlIA92PJBMlsa+2Yc/NkzKSGocbOwNSnvuz1JsuW8y3aj7zwktB2MZHqgh/Z1pt8jUN
	 hyVlNMhDEvnQTpnmTtER+KhQaKh0EbR04grM6SDh5eLTG8Tu6EFv+EFsZbhLa9kn0bXWv
	 L3LHV2UWBs/AwMP2hxoaspSm4y4625Mr0h3RhDRFlep61kqahpuxtmgbBEjGhrmBcGglE
	 DLPTDyyO+WilAtWKMZIn0/VsZCK3qDkua5Yux1gkEArvDhbQHbt1lFYVQ/lHIrJPCYDbS
	 6tWsBlX6KTJKJb+A4odYMMlvGMk7O4OMtScb+jrH0y5Sz3sTZFvRkGxIVSg6KfS5q/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2f44UKh;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF08606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF08606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2f44UKh
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b59dfe466bso6485008c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217825; x=1796822625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=Q2f44UKhIkPSRyap+CFrMH9WO2Ouq9NUNSq8m2olwzj5Alssa8zPKel2m5FCs+lDEh
         oYq5zS0N69LNKY8OOKnU+OzTRXPx6uPFvg0m4+Wsl5YvXlaLpBdCOhiyCm8Fz3zcAh6M
         53FEWj66mBlA+y63XZVPzUPrXO92rT0EDSr3SIMENMlKvWYwEpUd9mxEdn8iXiUw1G69
         QnnKqbRBPcc1g19Um95j/yQlHamz9XlvxsxIUzupWg/L9CEuj5yq20mc5p7aHEAc3B4o
         oFSLmbuLSAVFNtn5b/NwJ61umvvBHGeiZEaXxbog5TUHd1yqEvX+oMxCkBpnHwF0Yjz7
         UtKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217825; x=1796822625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=kO6n/SEsNxD0k+ElzNt+fJM52cbL91TUNG7ELVGrM5FpDOmu6WRT5uLXn8360qprhI
         h9gsbU9YkZJZaUmvmsJVe968aKqomVzHYwib/gi8azPJZFeX/NpFS3UhcXFL/m9gzROO
         U71M+f8DQgSXlIUpNDFYMM4nt6j4T9CbkdbHf5cQKbtCr/IkDzUn4to4cYSpgWAmxXT+
         Qmw4JVshAF72jc5BkB7BmVD8k7h/6HHaidgHG9FhnGG9kRTdo/dbrLEq//4dpMfjmynU
         0PY2EcLTLb9gzMXSh/ppp317u6aHi7AMiA+OkayqyBEQ+cesAZXq/jrc1NXHvmQztf14
         zAfg==
X-Forwarded-Encrypted: i=1; AL+hErGfNiLwXCQWHuNXC4Mv6lemon8352VF1BvVsRqQ8lknQaEyABYT0xNTTPkce0siD7BhfAJn1hk3O1kknbw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hV4hbs/9wkD51hgCDG77g3pr+G5QPc3gSFmbvaobD+PT4kuqq
	3ooU2wJYnEePK6ol3ue1cNCgxfGVqKoe7g6ve5g/Oy2NlPt1xd+YLRng
X-Gm-Gg: AZFdTZc6m3EkPXwGp5zDsqih98ap2+L/Nr3Db9UDndqsDw+WeLEy49de3xKggzCDPmC
	A7ZV8OplG/YeIOuO3tPx7NClgQodaDkTGlHSP6GaAi0sRv0+D06swlvvYYdEBeNeOAvJL3/TJMY
	RafycS/EVUGDphJ4fPaMCCbIB3hGmSXPnK4WgJeXOyOI74D9vq6vtTCmxPY0tYEac6byINpSBkO
	d1xnEX05YkmIRjteRalENDd2uVTVE+viSR47Rn0fDmiUZpgFnOmj6a3GL8OrdLFiAPF6agrv8Nm
	IrZJn69//QBSqIanVqrN+ZVqaGRcjgJGWRIDz+8cgdI4j56pi7uFgExWVuVePAAttfL5f2gziag
	Mu8XbVwM1B5mUQYokr9yUm6eV1mu3dJwzxZBhWfd3dJ3psSBLYYtBe5uMdyN+zMugicxxFW5h5+
	aj6Il1SPM+VEdcElAFCcFqNE/Q4IpXCIX65jFm5JwuUvfTZq1mSAqhHjSQFcO4As1JSLkAiRQer
	nQgUikHT9A+t9K3oiVrT5M0SzcXN9GwnQqPbZYVJALWgHFiCVf95D977poWT3zxh/byywJL0Sh7
	KoKgGXdsmLMS4hQihlHB5yfoc14ETWrDSVN5NmuKOVqUZDt/TDg+
X-Received: by 2002:a05:701b:2091:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b556912a4bmr43745538c88.32.1796217824984;
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm93292870c88.12.2026.12.02.05.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:22:27 +0000
Message-ID: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..2deaba95591f 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -163,7 +163,7 @@ static int cix_ipbloq_hda_init(struct cix_ipbloq_hda *hda,
 	sname = of_get_property(pdev->dev.of_node, "model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_dbg(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname, sizeof(card->shortname));
 
-- 
2.55.0

