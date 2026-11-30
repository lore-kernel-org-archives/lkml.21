Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043805;
	b=D7prvldj+YvPbL9a/9sztZcjVY3oi1/rrBqmDFpdmNzR7I49VjPZRqeRixK2KQ/w1iFm
	 ZqhGoC+BH5/Vx7DsClVqHesgLVduXWq38CqVHUaPu8boxNMnKSIoO4EPOcY/KyoxTqnul
	 JMtYrvDPPD5vgmEPeOTRY4wNgGwySCFV7j5iLDrxkiWe9Jg5r216ZN9tmUNVVoe9QHqpM
	 CV48O49JjvdZQFFcZzCmA9pD/QFpxFLhvn9Y34yyjGRXHd6Vd0JfKUM/L+fXeo/OLzU/h
	 6LZtuR3y2/trR0CmOy575k18FkKe/enDEJ9ogn89uIGsmieUSQrjoXcH+4k1n1ft2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
	b=vDKoCXVOkyHuBK74pM4OzQ6n1wqyA1mWakgLjvZtu8GEN2kpQ7p25NznMZfGjN1PS6tY
	 xT2IGJz+gpatuqFsVqwy0kDi9dGybhE9jYUA/pYJg2FCfxB9O0/eWMrtFhuZszWfa5L+A
	 C1JBmZrEOlU6yygTEWIXfuH/r1ctMcN250yDNVkMi1DqntOuQPmpz4T2YV6kH58tEtiIg
	 LkV164e3N3n0yLRb3/kK74u6cDLihoWvOiJ2Rctf6AoLh1BP8lqx0V9oT7W5xlB19Z8w8
	 KuqJdHRcM+0zRSfY6sSqt8VAxsm+ZDjo5a9N0EX63qYcUSIEMPzufpoMws1nvcWhUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCJR1fcw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2F6606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2F6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCJR1fcw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso7397520eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043804; x=1796648604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=FCJR1fcwj8XswLFxu00QBYWJzVWaxp0lTLwUA2jTBQ+VxGk0JJ+8x2CEEkZLLE0g5z
         V20hCIru8qbUd+7XMNe04X1mA2RS+D9TbLK8uk5qHDfYPSa9bUKGrtcnNJN/heaQCYwW
         REa5D1iV5AmYcX3f4zGipKKhDsGFhNveB4A8lufImQREARWCmtWGue63RuM/SL9vxlhC
         oajUKGlN3OYdeir8aMGvzlU9D4c/HmZV98mSgC7Wo8G+5CWPU0pJlkHbvBUAiDTTVpWh
         qrDcXStwxR7FWHn9qI1b6K7TBCZScm94vfFWtjgxbe0k+qMRVHJ7ydJkwMfw9f2hDcHG
         mpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043804; x=1796648604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=rlfRd9mf4gKdFbtmK05DCSZ7FTHgXR0/CZtkGYnK9MoQu8fVhlCEo/O2ZVTE06643w
         tEBD8zzNRyTqJ+xZ5kAGUV75REGBiHg+QYDGXchJV6LqrXhWX0DJUKcvMvWbkevt0dHK
         GWw1OktAxiblxDz6/4YHs0y9Tz0n8zhm+uMnu/+EFQEewW5MN3EENZide5BUj68i1KlS
         5qlIWKhWK/tKo+TrlOjmhMn05KwTozE7lMPdewAL3rgP1ANvFw9Fne3vvQZp6LRKR/AD
         Uc19Bjd+km9zChaG0sbBbIXY+ZQNre9JegHgq+tYOfIspMaJjIMf/CqKidZbFp8TTLjB
         x82g==
X-Gm-Message-State: APuU4Z+ltrdNyBpWJ1sCG7l3iUuUeR7jVBhHaDF61yNULXFBqak4WNg/
	Gaw++ZNC6yaBYQFubut+QmmcMYlHnrbrvKOieFL6HftrVMU5x3QKNvit
X-Gm-Gg: AZFdTZdpMVPdgUWdegZg02xWz2vgMacJoGHEwNsiM4WNOl/9Sb7LqZkfQSD+cYBIrNP
	QLvxgJNigrpGplDdPDt5XVRRh4DRw91IbfjmE0rgEtblxs8u6Nn9dNTgcFfd73eL9ToVP0k/WCX
	2NzknlRJj4zYuYe7mJYSAtuzdZD4hsjk9/fsvopyW21XwWHF6WEOjJmUwtz41aERYXK4bAyB5Ul
	LFQyyoVqNxlazu5yxObzL5w6LUUdObPKFT3eiwmQoySKYZnNm4qjNlg8oLY+IiChsfrG+F84oHp
	47qQ69KWN0i8OFLiB1vP0AD0UZ9qFg08W76ttcqhBmsHLcE2lAxLnAId2dVW+rcj7XNWGC80DN7
	4yhO6B93MHQlwdxA+JtKHhfu91VV+otgNxcmUibwsSddi6ycwRsauKgU0fGXizIGY2iXyVPe3kc
	Ova7f3+Belv8Eax44VC+VnB9+S7eQFXZLwT4MaGPr5RKg7+cjkcsap6tfEvKUw589fyrswoLAbd
	wSAklPTmfCGF1IjLeDV1vuCQCuYuYS7WcqfQ92EivSbajaiGUW4Ve7N8cVejHfmjovJXaz4iAJd
	PBYoQP7EiOYOPFYstkjvhB8hYOyE5uiTQRxq+/ul9VWPn1cEv1ssrYdyP3SS6K6t0GVNAIw=
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr26727862eec.15.1796043802805;
        Mon, 30 Nov 2026 05:03:22 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm64236215eec.0.2026.11.30.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:03:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:02:32 +0000
Message-ID: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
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

The feature GPIO implementation checks gpio_private when
cleaning up the line-in and line-out notification IRQs.

However, ftr_set_notify() registers these IRQs using request_irq()
and tracks the registered callbacks through the notify field.

Check notify consistently for all notification IRQs so that
registered line-in and line-out IRQs are released during teardown.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/aoa/core/gpio-feature.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/aoa/core/gpio-feature.c b/sound/aoa/core/gpio-feature.c
index 19ed0e6907da..2549b660caa4 100644
--- a/sound/aoa/core/gpio-feature.c
+++ b/sound/aoa/core/gpio-feature.c
@@ -285,9 +285,9 @@ static void ftr_gpio_exit(struct gpio_runtime *rt)
 	rt->implementation_private = 0;
 	if (rt->headphone_notify.notify)
 		free_irq(headphone_detect_irq, &rt->headphone_notify);
-	if (rt->line_in_notify.gpio_private)
+	if (rt->line_in_notify.notify)
 		free_irq(linein_detect_irq, &rt->line_in_notify);
-	if (rt->line_out_notify.gpio_private)
+	if (rt->line_out_notify.notify)
 		free_irq(lineout_detect_irq, &rt->line_out_notify);
 	cancel_delayed_work_sync(&rt->headphone_notify.work);
 	cancel_delayed_work_sync(&rt->line_in_notify.work);
-- 
2.55.0

