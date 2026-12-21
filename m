Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893147;
	b=S7xk6sfzcPoE9sBT/5QxqE5NytjXkDKYgxFqyntfQm/AdU60Gkq3bGEENnl+TiJZXajC
	 SEoGv18b2MOA7uX5kw5E/yrBXdbbu5FNhafRAIM469txffc6KzTcqcRvtcBa1dGR3tXoD
	 /rjrMIlF9bQ4Qjq4Cpywc6NAouosh5u3pObXmCq7xhTbFvEzxCfe96RefFcggO2sn195F
	 hRIM14+/EW1rK2V9j1YTWN9v2AHvkVRPMI25yFLnK4Tttsg9dxLzDoVwkf0/MxyIdt3Ms
	 4qwI5xK0BhVMrclc9UeQTkHXnD225tgLr+Bx8m5yFh6P7sWgyuhiS+o/KOhttkWtSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
	b=qUi+YuyeHElbVTvhRpUmu/nVcDMJ0FZRNjjOsDZdQUMDnhHdcQSgHD9WQ5qLyQ1fbB0s
	 Hy8i6Ce+z9GSqGa554slhS7Bm1S+m+Dwt9FgKUG675nevJSWltROg9vgcXCzqRBPWDfJ7
	 7Zy8zi1iE5F00RXx/z8GN69UAjyguDNDtT7OWJtt4g8HgJtUroFOTKt74lpJj9VW52CoI
	 VNYFya2Biej/e7LRJacSnwUPXqSjDiKozE4PXdrZtOvVQfCADHC3BeXFRaUBkdzMDVIgZ
	 mc+nNHoz5s/1xwnd+w+ZSv2cf2TFHEoqwq5e4IKvyJKCoMDMbLt0pI2/mD4eNREK2zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BgwOm/ak";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D99E606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D99E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgwOm/ak
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so550192eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893146; x=1798497946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=BgwOm/akYx7/NhcXQHJNg7DaG4/4q0dxI11e7xw9cTx2x7hXOLVNDjDUFBirPIh5NK
         fEvtQntYeGbmIxlhFXCTK0mudfaz3M3exchRGN53wrR95cWuUGkqKB+UjlgcpAFU4QiC
         If5VKpFU8RbNTzuF7HJL/wujoZP6ByQndDAsePJ1SD/SzI2VpK/WkKgY7jB1aPSddo16
         HtME9GvrBX/i/vutTh4d0WBLoXPeM3oLjyv7YJq3AKCJaOgq3hD0d3yYVWv4UBahGZo6
         lNk2wT/niRHlnUGDzY1MYLpXRrn7alNT7No6nZuxua7x2w+fUsnE7CnIc14qsB24DFK9
         nyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893146; x=1798497946;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=RkObwnVtkRTXbrN2H+qg3GTmC07Zb+v66ruBw/bqAg34uV4N98YPC9QE/ODhZj4GZF
         B/iT9Xwrx985bZxZqqY4BaWLC2yicWXnekz/BW3BUeMgT5PS9s7Diw7+M5Y2fMpY7E0l
         Ks8zU6jGuRb9DThC0o0WpW69cYWamiYuyAwA4ykkUFca7rphzuK9uB7SumzC5JeVn2Jl
         3bAK2uxJto6sY5nYrPbYvwUEbrWgVw3Dq07t/RZ3Il6RBP1Cu0QiIlJQ+4iDLfsT7xwL
         tA92Dn3tqew6G/bCsx1Ty7YIedB874rj9Z6R6MbRAdUH/Y551ymdgCguZ5fJsTrq51Yn
         X6gQ==
X-Forwarded-Encrypted: i=1; AL+hErGa2eO/eXwocXosj3QCB9Qc3Tq0Eq8zbQ3TH3mHd4r4MNY5Oz++zjjpZKwZJIc8Fp5iIEq7SrcF/lL5OqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkE/7aYOxfIeQTI72mt/AUeY3ep/QOedkVZPfMbQ5wN4UNnhH2
	FA3HXI722HXKcBlVcpi2vaMdNO85M4jrrLe7cjIYuCtq570YcpKKFXT4
X-Gm-Gg: AZFdTZcNAIQOY6NfZzkmBvb0/dNb2sXLWchLoBIvlJIv0u2DmUupk68f7LCr1TRXWDf
	FIEJMggiygOM/Q0T6BZPyxv0jBzyaztHJJg/jXABG/va2JDkRR+BBeKXPYLLJF8uW/GbDqER9pb
	y7Grcbyl0Myv/G/KF8wCvkPklecECEvFKU5s8xKULyNcBspEcXXpyJcbfJfNYGDPXwsOMWSKr45
	7ZfJ4J5ZHMqhHP//pgcCs4AHNp4OiXkCsipWemNYpyBsmgZhAe9ENV3hvCCg2HSVWBfm8oVJTpB
	aV9seeR1gB838lwxCmP4bMj5xrlTBiFrOtgeDlrJhwY2z4V/h3x7Wl0knj1W3z2ZoPHQDHStazB
	E5yjrFZuXccTEJuvYlTTXFPmLOzGT0Z2NfXOZJeTCRIT9JNcMlsxwdpNG5gFt+Ge0gLrsfZmPRf
	wZd8GCN5rsBE40rMoNDXucFVB3uX3n3SSshDn3maCl+v/Qa65XGch/c7co0nIlhOjgcR7negIre
	JhCo+slnckIfoG3m1tmWFAKr2p/Ixim44oEopC9nfFDV03RwRIXnh+MNilYynTZvelgJhhlsWz1
	gUfs2yCNZ2hyrSSDE+76Pdz18QbgLG6uNNvFsquD0E3q/W/bGZ3V/hX0nMhgWDPdJZx5nIB8
X-Received: by 2002:a05:7300:a14b:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38b27839a19mr11918eec.31.1797893145640;
        Mon, 21 Dec 2026 14:45:45 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29789595eec.12.2026.12.21.14.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:45:45 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: danielmaraboo@gmail.com,
	corbet@lwn.net
Cc: rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH v2 3/3] docs: translations: pt_BR: fix missing negations in backporting.rst
Date: Mon, 21 Dec 2026 19:45:21 -0300
Message-ID: <82cd1949fdfef536d8b0ad7d5f8c5f9d681611a9.1797880598.git.lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797880598.git.lucasadramalho@gmail.com>
References: <cover.1797880598.git.lucasadramalho@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace "sequer" with "nem sequer" in two passages to preserve
the negative meaning of the original English text.

Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
---
 .../translations/pt_BR/process/backporting.rst         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/pt_BR/process/backporting.rst b/Documentation/translations/pt_BR/process/backporting.rst
index ce39b4c89..4c627f6eb 100644
--- a/Documentation/translations/pt_BR/process/backporting.rst
+++ b/Documentation/translations/pt_BR/process/backporting.rst
@@ -229,10 +229,10 @@ código que o patch para o qual você está fazendo o backport, mas não altera
 semântica do código de nenhuma forma relevante. Por exemplo, um patch de limpeza
 de espaços em branco é completamente incidental -- da mesma forma, um patch que
 simplesmente renomeia uma função ou uma variável também seria incidental. Por
-outro lado, se a função que está sendo alterada sequer existe na sua ramificação
-atual, então isso não seria nada incidental e você precisa considerar com
-cuidado se o patch que adiciona a função deve ser aplicado via cherry-pick
-primeiro.
+outro lado, se a função que está sendo alterada nem sequer existe na sua
+ramificação atual, então isso não seria nada incidental e você precisa
+considerar com cuidado se o patch que adiciona a função deve ser aplicado
+via cherry-pick primeiro.
 
 Se você descobrir que há um patch pré-requisito necessário, então você precisa
 parar e fazer o cherry-pick dele em vez disso. Se você já resolveu alguns
@@ -377,7 +377,7 @@ Lidando com arquivos renomeados
 
 Uma das coisas mais irritantes que podem acontecer ao fazer o backport de um
 patch é descobrir que um dos arquivos modificados foi renomeado, pois isso
-geralmente significa que o git sequer colocará marcadores de conflito, mas
+geralmente significa que o Git nem sequer colocará marcadores de conflito, mas
 apenas lavará as mãos e dirá (parafraseando): "Caminho não mesclado! Faça você o
 trabalho..."
 
-- 
2.47.3

