Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477267;
	b=QOEQcINPpMYrqG9yjTMFaBZAac0+Jsv+vOcbQJQJc+SDJgKX8t1THuTo1BlfxJtUJ+E/
	 Zx5gToyNe0YTBTPQVAzLKCi3GBFQz6CxcpK1h4lOGaBunry/evIkkT/0dUgKck9an6yGf
	 XEIysLzGKE03NOKLE2cX5BLVxz1RM7mTSmHrgNj5hUKeropkpjc57n0uJle4Jul79Ttbm
	 +tzjNpHiYDfWPh6cFELOGMiOlYH+aF2v5OrQl/u+M+HF4n0qH820DwK/3/0Ngjh7qmrXl
	 hL/8Q7PQzOQhT7o4mAK9G6xFw2dTZy5I0pywtBrybI+VrvV02aqzgedEHmOkn7GoJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
	b=RKDyx/J3Bohq/pZdmNKlBteOgncGXW7mWSjCqT0sShB0n3cp5mbEtu7tBVuO0r/UxgCj
	 kaigEErFRUpIKc8ZDHp5CLtCHdTxrHrbBdgHjobPWlFFF+WZLT1LQBnobwnXy/Sm7T4VC
	 lfLplAxIidcBJzhi0VeC5/2gxgccpSDdO9Nnr80eEfpJe+dsjb/mpVik1mMvLx3R9wJ11
	 hVO+I8xSkUcJjuh+R84StMbtnAkcPRzFL1T7g6cLV+4t53prjWKFHTdh+SE0XPqzEr0Fm
	 JiR/v1KfZozohEKk10kWGvE6qLvxhcUpsTL9lMX1pxw2FArlUXhVMKs2PsUNwEGYGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjY3CHle;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32404606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32404606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjY3CHle
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso317703eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477266; x=1798082066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=wjY3CHlexOcojoBvxks+St+rtyv0isS48zipLfQghbJYB6GDZhD2IfmlTdesUHqjMM
         kNMhTOlOpuZ2eWJ5H5iJ3Uk5Sb/t2/iL+yr7oFjA4pitSRMCUKZINAF4kVKKRA+bX/Xv
         Hwzvqc9JO7klZ9s5+ZjljuzejQ+Hcl/e7/HyYeSSX1X/Q9G3tALGQSCK7XuD6yYARBDd
         DRNCXmYgxclGl2sSZ5WnJ7zXmjorwr5oH+sphltFn7QcHf9PJP1rfvKUU3YYdNKLxBwW
         ituE/4af7ZCRRD128klH/9vNw3PCw/2bue0w56JwDnhVVnRjyDyXnI0LI4CrQ5uerpYH
         /hcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477266; x=1798082066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=wPYepVrQYG4L83EQxP0DuhGdynsU/MHVLnGLRTPcElBeeDaxku0Db5Q8j0jepNn3WW
         fNCIYv/SyBlDiS7kTlXeSnEIIKeJPDPx2cnWQdBMR+zSBsXXXx6Q+mQ58dQa0HXMqVGQ
         VxDDJjU2VcXVtLAqPl1gxBtfZOF0Tz95F2XlsZhnU90fRW6Y+UIZTMTxAnIY3ywQI1EA
         Qt8GdzdCVaiCWeuDNSCcZpowFR1renNRythohFyZ8mtBPHZ0HoynkBp/AF2WvhxE8PL8
         6VncGk7wdajM2gLKvCnpLSDUtmhropN/hx0mvIUtPxym6/CB40mUmVbdTe0h1mSGdqsM
         DtwA==
X-Forwarded-Encrypted: i=1; AL+hErFY2xGkXH6VivFNlvdwNRiON29+lbpPobXLgNU0adJbLyEIBZuukVp1EJBaFxnVpKmCkT8seuOC95cr2u0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLAMFrKOv1U3Q0ha7UnXAMHsRyrWVck0z3cjN53EDKDBPR4MK0
	hn0oc32RF3cAPM7lwoK6Lx4xYzFdAvnMyVcX1dwUjTN5qTFY3AThRrtT
X-Gm-Gg: AZFdTZfcu46OCFJ8108Voup4hJMMxhvDnt4xuyxTx0900rYWF+noCU08VhhKqc+jhQE
	OX12iYW+1Qm79EQ2TYJjkxvel+eYvLW0ykcujpqj4KSSgWJpNytWSGyUDooAG7OV+VCjZPhbp3h
	gF098IgJFgz7RPNfYA+yGm2jVCSgsIUYBUGezchrnAJ6gSkO+fha36c4bJTySOgwqJiYHnlW36q
	8psYV2v/ePMV9jWm/TI5qNl9diZtVxCFBFnD+ZkbaXTfydGl7n60LUetSwZnT9JiJU8yN5CA0ks
	7nfTJ+YhFdBWbRzo5FqidSHmKufjDbHibOWD7/i1wfgNF1adoAhlx1CDbTKx9FHqq2hT43APFid
	sUSgaq9jVJJ3FegguWf34aGJuDvLfLVnqOYxp+HGlqeuY+4nKkJIZxuJoxCskzO0OtRdaeelyNr
	LfdGOB1MqJzjSwLNvXP58gnzzls+Ffg9AZBjOpaAv7x/o5FLkqZmF3WnWh5mjkk8PhFK8uw0ZHx
	xRFJqBwN0HgRjuTxPr1zQlsVIZ1g8jH+UoXRdX0qBDTFgYUnM39s5fviqSprO81zvk/qDEpY4jE
	ya4v4BKdDHN9ERqpl6BLFtEBjhzpy3XEDgxnZI7kkjK6wfn1IpCJb/9yRvbhfGjZ7I2KLeIc
X-Received: by 2002:a05:7301:5803:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38a725c32ebmr473089eec.15.1797477266241;
        Wed, 16 Dec 2026 19:14:26 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm4350378eec.23.2026.12.16.19.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:14:26 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH 3/3] docs: translations: pt_BR: fix missing negations in backporting.rst
Date: Thu, 17 Dec 2026 00:14:05 -0300
Message-ID: <20261217031405.39730-4-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217031405.39730-1-lucasadramalho@gmail.com>
References: <20261217031405.39730-1-lucasadramalho@gmail.com>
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

