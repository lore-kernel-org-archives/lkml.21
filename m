Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175236;
	b=XKpvvY0OgLc2otIJ/G6GNDFgN+5n4QZ5aly88fePAH+OI4cu3UqOdkJMn2Pa+TTBWXRb
	 UfC0retX5aScSii50UNm/X0m4e4Ff9ZGh+p15foOE8gjIEYlJszFsAB92IJ80WbCYPKm0
	 uC3bajP0d5Q57AztLLo4WDucRdVcmOiIKnt/CPXvyH+as1NWiYjU7AH7/0TqYV3ryRwoy
	 +DiWRKNfwFX4Mq/MTUVfzSWLpYdT7owIk0RyvsjbPiCYBRiCsFeitimtPph97n/1p1OFT
	 diEyVu0jx21QDYqqJEWjWlnStoyKOPeu6YZ2p/yUEAIICDOOZs+BKiixu6UDZfX9nIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
	b=XKv6sU7kTDoZIRcjnnNTtar3pYOpQtBDjDuAZweATYyN3YXnqtadV7+zDW6iBi4TMqpD
	 1E7GTeLE06pVfGdGvA2DHOyietDKiwXlgXm2k72nHoCDbsHZ94ieqwZ1d+vvnoeb0dm21
	 hYfoSFU5cXPNMlhIQYoVKVZyuiq8D3eWeZVAiQg9uNk3pavG4ERD++XXBgP2aQn/zGHTN
	 FH19tx2CjQIwGeuWAiyNBcULRhvtRz5fij/qljUUp4Bf6jbmtFEqK70pASV+QyJI0qfiQ
	 Ril63bs7Q66diTT7O7HH7TIZPgK/ky3pmAU2FqZ9M5PSUbPo0fq7CbQd9kuuYbnuFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0ovj7AhV;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6D2606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0ovj7AhV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c554563b826so419736466b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797175234; x=1797780034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
        b=0ovj7AhVKinUy6Wk+6jSh0LQFIRkDQGlktCRL2tiSde9N4xeqqyT9s50+rYOmft0Ig
         EbWYQEQyku09qvy66Ngycpa8qst1XH0L0mPr0c6NgNzgpzdX9AkZ3wwDsChL5U7PhmUD
         L1dBj2JO27DzRg1ogTXXNXUSF19oUymtqrIZelUeWuBbBg84nTxjfkjqyyYWQVw5z2bs
         jHx5trQvRiuaokdjfNtnV6CJonszRNjT0R0XRT7a5CteIggWNZ0YEfvo7lUj+9aIL0s2
         Wp7aUPAuQPgBevwWtAfHayrJ8v9PGsfJPETPFq+pI1Lqs9Tn0Qa4g1/0rIAjNY3RCmEk
         IRnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175234; x=1797780034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
        b=2hPJxE5gsnkzNeUec46uOoT8wRY2uMqhKolzvxo+s/IinBxQZEK57Eu1n5AhjThmSX
         115NrMcDR708Fgc23kHYZwNsO+1A1R0a14NqnxLzpqBU3Bdnlt4r5GcSgWHeS1GXXwtx
         Dpt6Wg1Zpekiz0FHXrPxBpba9Knq1H3AWqxcbLUSHi8OxnMuQ2O+yZQt1XlwnqvBtkhv
         DcBvKwBGR7Tfx6O24HZubqrafMMaZhBmB+yE7AhmNuX2jfCpTPY/+mInQQaq+m/zLfsg
         tfoQf+qEGMwFvGisiiBnBewAd7FLZOP+nMWyZ5KAizAzIVTcMrKu9GS5JOXTae8xV8eF
         Lrow==
X-Gm-Message-State: AB4q+uGuGkVZt2y1rD1kv2o2UQrgjSfDanlg6YxTeJwrjzsdmh9DOIyu
	jpNmTpBpxPYYmSW5uG48DhVybGU/CNY9iBRrhufAld6Y9nX2tuFZeVjJgt5LVXGpojA=
X-Gm-Gg: AZFdTZcjJpWrk5aDW9vFJCDHC1ldLIWBtyESL32tO29gCll7IM7+bB5/5QQNy29Q85K
	WsHvZrQl7tu9G/s6+3M4+4D1MISdaaGm15dKei/n/Tte15XjnYS/vl3mKthlK5NWbeEGFqoZdab
	tB8Hi/8OsQTEkZW/z3pG2V0Yjrxva9VuLfIYT4iGimQXbcnik7TIVQPjuq1TWwOmJl45ayvb10t
	abv2dn68E8iQ+sv8FrlvyjkmXaU99AXbpi56aAZpg5ViEcjTeBLrVPuIaq7V1X7LaPqlMEtLtJa
	OTAE9nPHcpQ8N2RDSNRunUi1zViALv9GTHKLern2Nl3Ymd2dBfzHbIk8WTHFRCdRYI+/dYq94HW
	+AV+kQbQyX4fBhfx0oXOFN6TjMoVRRUkecrvJCLYCD8J6wvH1R0PU2y+ZxaMi0N984YoBhO4NGO
	9/y9FwMGaMNEPVIRM0EN4KUbgZ5tdRRtuN0py124wB23Qj+ZlFbmQetGaWz2weJRk0gKEv9qT2m
	Mw3QJd7ncuODkeiN3EPJBmbCxeROI1CwD7r97juUru2RRXlzzwy5Yb3f8Sz/t3lyOBwc1CWiqUW
	PINKG80DScakwkClT0n+Km+tRS9tGZ3Nmyk9Jywr
X-Received: by 2002:a17:907:60c9:b0:c2e:62af:b6fe with SMTP id a640c23a62f3a-c55e9da17e9mr353578166b.8.1797175234220;
        Sun, 13 Dec 2026 07:20:34 -0800 (PST)
Received: from F7R9GP321C ([77.241.232.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm73948466b.13.2026.12.13.07.20.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:20:33 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] erofs: update module description and authorship
Date: Sun, 13 Dec 2026 16:20:30 +0100
Message-ID: <20261213152030.11475-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

Use the formal filesystem name in the module description. Credit
the EROFS Development Team to reflect that the global open source
community now leads EROFS development.

Cc: Chao Yu <chao@kernel.org>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 8ab5b6fbe826..b0c2464fdc11 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -1204,6 +1204,6 @@ const struct super_operations erofs_sops = {
 module_init(erofs_module_init);
 module_exit(erofs_module_exit);
 
-MODULE_DESCRIPTION("Enhanced ROM File System");
-MODULE_AUTHOR("Gao Xiang, Chao Yu, Miao Xie, CONSUMER BG, HUAWEI Inc.");
+MODULE_DESCRIPTION("Enhanced Read-Only File System");
+MODULE_AUTHOR("EROFS Development Team");
 MODULE_LICENSE("GPL");
-- 
2.54.0 (Apple Git-157)

