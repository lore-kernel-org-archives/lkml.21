Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655616;
	b=F9rRRYyYfJuHDr1GArCLkSsUSrqYWKKnkgw88I4ZAuho93JtpT1w1YLq0K7OgR5FEFzX
	 J05PzMzx7VNpyOgH4YwRevfsiQJbyHoAaIovjBYal+Z8+Jv6NcAitM1L/VX7VdlICbxd0
	 iQ8alZ1pj3s+jlWl+0Wa/qfuyQi8qwcttA6MTTy8Ikhwd4bLkCbe3Vp6DJrWmFGaA5yNr
	 O9xea6IGjwVLmTD0p9L4q+Ak8GgfB/hYNMMkcbD8VfO7Q4qM5VVbh0lhzAMyFElQn6HB3
	 /UHHRT0DMbReCOrqt9oLCTtjmBQaOnxiO4TVR4s7Jt5kTVpyAAFt1mTL5uhRI5XytWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
	b=YUXA0p89e24Cc1GjPLTjMHBHOBz6sqI6NWrEYRnSViJJPcCMuFGm99BgeOHsHN1ICYFM
	 fOKgBrdHO4j5YMOrkRJzRBQIea17B+uPI5Td/fBgh0wdMxdPg8gFgnFfNteRozwMFasmb
	 KdfFUAxLTppMOylkqQ8lLoPUcaG9XaV50K0Pr92oerx5nnmjfnQdHGM3d8Jh/Wh8cS1GQ
	 G7F7PuntbyRPfWNmviLoJFsKOToG9uAQ58MeAcTDhHBaAPEARI5g1UzlL7M9ZrJmweobJ
	 D2lVk2XqHasHifyhP4WTBXLtgB5Uxtu/066HFFVsJABTNzY7sVaAcD5c6WcqfZGLXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0CF606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0CF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so770568a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655615; x=1798260415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=SYAZl0CJEV/T9K+8+6FUiL40n4RzZduHR/qAvQq3DVn7kl0lrocA65F0oNvSmHb9j9
         YuytvSSW7ln2znWtKiw60KFYDMXeV9hjWFFDnFaPyhbNbXAUQkIRE8c7hwDRV8XsKlod
         /NyD3WSVPcbkjVXPDQWAm7eInH28Lhm/29bvXyo3i7YOfVZmYnyOLgE8alM66wgrka0l
         LESHI3l34GbeJV8vJRlsbOLddqfR8huLd5HK+k9SKZ0kI3Pz4OlhrUSOezYbDvS/MinV
         0MF/uWGFcbLdX5CDs8h3acdOVt7Dr6jy0nES0W6nISFTqQA1ub86D77VM64Uh8K5owgx
         M2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655615; x=1798260415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=wkdwGqZNpuuMJ5xnkJ716uezOWHnBY8DUNN1UsJUH8FrlmZmGoA1zwwrUOKNPZcp9c
         /nV7akKCHc1uFJBpduFRbQIYz93FdQbHVpKFXd4SrwmhfpHIW7V9E+gZbQhXqMSdfu4r
         zwHAIyOoOQ2VjqaNMhhhUf8l8TKoQclPZL+nzsYkR/ANK9y2vJzgXRfA02e0F0vGCODN
         YqovUWLq0lIhF9QF0JQLXio3+UYig+HAx0PVBHEErRVFgzQ0EEMAhL1U1sxV4126R/4F
         ZxxrqiBQt3ViQFkrm8aMX0VaTynNXdpb7rmorA0ajwCbGUDodxPH6gUB0BUeQNjsMuj6
         70kg==
X-Forwarded-Encrypted: i=1; AL+hErHpoz8GZLazrXObp8gR0n+nZXxLZKX7Nczz0npsOSr9IHeMl+QEE3wfS4yzSLqCaAMbFFNnaoETQQFVHO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9026M26mEeBMJTTACCtXHmjOILe9/K6y9mIY6hYrSrQGHfd1m
	a1Zk9XViEDDXmAa8iWd/HG2vBs8ASm62owYGSoNYh2Sc3o4ZSlEEBnA+
X-Gm-Gg: AZFdTZf6npE7GbnA3Ifpm3sXKMQcXCdC/skMXUsF9IEjl2VooWXtZ4I/+K1+q+R7vqP
	nomYQVlfIETPzXtEkg89/TDX9eZ3bekgWjULKVdCLDcqHMwdOvF904y4YkgwsffbR6L1QqZ4o2Z
	7yErTIqjAD+oCdE/yEO4caxmv8q+unlPNqqq8/jNpjIt05cRxM2H3AgL49ljpZnXmh0FqkkuJpy
	D0LamsR9Im6VAHSIU2WwqKHSYaOPrFO5bKrHOowbp5AMC4nXTwpZt++698gujtdUT6N2BY+JsPE
	qap1lUXviNh6aHzyWBzU8w64AAwNSri5VH1AHyiWpiXUGKZYRNg//4+D6g6UOJr+kqd/sKFcJOn
	LonbD2/I4gRGNpww5wlO9z9HmXoTKOdP5cenPSgLnturEs//oPCuIWqDyJy3Jmc4CTt4uWlY4kw
	ZwAc+PaDehYftCJXkoDuq69xP9CVItH4AQcg7KuJaRnEw1DGnT9nvfHAbHjDUIgTEy5oVJ8dvAY
	YYXQICJ/67V3F/lEuwt/2XuW//qb0ADYa0WIGVknqRdGSZqTAgpoFNk2OXUaqrPXf01jysYYPSb
	QU1MowXSwPxPj8Rb7NTxYlZU+CSjF1Lt1f/1ZtY4AdBz6lZE2aEDf28IfF0WqUrT1C69w9syNkQ
	ATeXVuA==
X-Received: by 2002:a17:90b:1c0a:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b9b35f1895mr635071a91.4.1797655615480;
        Fri, 18 Dec 2026 20:46:55 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm3518435a91.4.2026.12.18.20.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:46:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	noodles@meta.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: flush space only for resource-managed commands
Date: Sat, 19 Dec 2026 12:46:43 +0800
Message-Id: <20261219044643.3921444-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A failed command sent through /dev/tpm0 has no resource-managed space.
Flushing the chip work space in that case can invalidate sessions left
there by a previous /dev/tpmrm0 command.

Only flush the work space for a command that used a resource-managed
space.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/char/tpm/tpm-dev-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev-common.c
index ee91f45..5c12a11 100644
--- a/drivers/char/tpm/tpm-dev-common.c
+++ b/drivers/char/tpm/tpm-dev-common.c
@@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, struct tpm_space *space,
 
 	if (!ret)
 		ret = tpm2_commit_space(chip, space, buf, &len);
-	else
+	else if (space)
 		tpm2_flush_space(chip);
 
 out_rc:
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
