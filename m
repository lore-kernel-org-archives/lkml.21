Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891725;
	b=vIBThC2bgHNSMuYPP8beL6leR5aw9dNPIUHfuMZrYMkfT5Z0Wq/+2usRlsgdgRVxcJGw
	 Z2KKHVCV1RFsh6hQUpMBVzjLkIf3waBjVtRaUmQMg5c9tW01RpluMiVrqZsn//DC4iezi
	 xWJigcgw5khum4U8/uIO43m2/4htWZW4BTAh0Z+O0dbV/FeIxmh15CK7D6FBuVvY5Plqo
	 x9deOxyKMKsD66rfZFlYvsxesJo1U0qpr9H4rVY8rZDtCb3X6lG0QoO4rR3nMlG28ce4M
	 sgVZCPt7BZhGy83ZOCS/oxZdHTJQBDJWQaCHNrClfxfRRR9RqxRmVMLYwc1V8lyVqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
	b=AwqULZP4rfKfZJtr2ttUalb+/E7o10qrWy72vAx70+tY4UgpKm7vp6dg2kbXMhd03S8Y
	 9GsS5LcoBM4/d5lWz6W1kF/TqT5T29dUNcbgqroSMeSaIFN9DX6El/TuvG2++SVw+g6Hi
	 w7olUAk/QV+7kIaG5k9RztoqsaWThF+zfnxrD6qmdwAQv2IpbMJElaEyNyOB1bQkn43Fg
	 L4xxUcCJwrBEZmUoCID6TFGCa9x4f7264fDFHRT+jRTUoxWFYGawDdz6PqJNVVXUUVI+S
	 4iurwgL/OQVedY4bMGonZlm/XJuOYIicoMAGYZc0/LAu8oEvebqAliRLHiKK97r/2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctHZxvZL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19270606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19270606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctHZxvZL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso35842825e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891723; x=1796496523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=ctHZxvZLGzDBBPiQdLNhiryYkBVagdjrAVP5HEylZjMuqprew8r0Fm5VtE+AXeLFPo
         eDfJcDARK/oAXT08Ris9p1vYcd3uUBDW9jIYzhEzMfaHQGkgyj2nnSVjbuzCyvvt9NjQ
         b3jLJ//T31wkkuY6sqwsEUYtZFi6bQtZZk5YKCzJeixLMZzjL6R6dONHk6R7m89+iEEF
         N/CFTKViUEtddGxRruJNZKuuQIShWY/7iIgh/DsKYs2AehbFIjVp9FLFliptG9DD+j75
         Qg5Lu1z3PRWnf7Spi6EfvF57NL5gxGAElLfdFq4BGwZIQ+xtX62gvzzJcenFhHSddhvM
         LyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891723; x=1796496523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=J18wyEVO7YnEx9qqIU25ur7WSo25Nxl+gJ+e4R77ZPtPaWSYlRA9V5Sm2UCQxZyq8o
         su5BSvH0NX9plTnBA6I9Kr/Npu2DYxKmZuBfMOScav/Xg8tV/fC40ynxHk0uVlilYSVO
         y5Bx6uOVhz6NN9ZK/hjryDKj/YuXgpoJSXSL0EH801Ra3UsES4mltpMvNSlDdT3b/k9B
         k+MW0byQu8rJF1FHsk+90ILy+Zd5sTmV8qQcsQV0t5ENGXHDojyTdDPUOkcNiYXY/cKy
         LpnL14TgpK02fQZ0iTLv0WjIwaMGQQAecD+FLZ0mqZh2v3GDeW7ibYwJyq4YlFsobcQe
         1Cww==
X-Forwarded-Encrypted: i=1; AL+hErFJ6mk2iFgGCMHekyxKfZlvc4pZBA8+DGQSlnuxtMzyhVmxquJbjKL8VIjOJns6Yni+wpusCeWZjQuYSX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sMDXIOeeKaDVMEqkKlSSLr91feM/TRD99jrnMZZJtTjp4SQBf
	dou2HGXD54K8MJk9xpGhfN2uSiPKbfp2FJviWTgj+X9xGT/0tilInb5B
X-Gm-Gg: AZFdTZfLa/xiebieCXAVVnOQqyMLBpy+2goWntGAVGxK+i7B61YiW2555bdHO69R+CJ
	45jVYmFsX7of6KpQEgGVKw1qtiNJyzVN/uwoDUSRmvQrEgmSpcqm7yGOPgEyBNgEvuE/cuwwMm5
	WqXS6QeipZ2Zi8ztxq/UE1C0DEo2uHqRFnS622YaWi2feKOu2TkqvAKjjUkb/ocZdcWAI2MKuHO
	gU76mpwMw5kMcbAzY8NQkLuJ0uvATqQ1L3SrQEA1dpyIS5pNzzUlcdmd90CWEPPiU6dDCkm4xBn
	KpM6ReBHzfmuOU98R+INo2Z3XsCp7wkcOF6LVUiHbAflXpA6w728dk7bTK3g2l7XIRVVbmOgI1s
	2956wT8iWmCGMZ8J4NGjzBQcJxo3sSRJ55R59dGJwncdt8OhJIiGe3ofzGcLS/8PatFl03S/8nz
	+Na6+bQ58LrHgO3ucUa4ZFmi1aW2iPlnVDp3VaCmXjAFXUrjwIwz+ldKhqWGKKQ3oLOQUN5gydK
	QpU7f531PWSEI4omQjCkzLGK6nvtAzuhofe1yW4lnwsz+7MkfhGYAZigdMg/V9Ekdxb/vWbkJhM
	vQm+Gj3ZKoDzLBr6vx95zOwN/ambKfV24RcJpZvxIt9xI0f05x2BNxtSHzOqj9vQhoSqHd1L9TE
	nu5ylXIQex85FRE1koU+2KKzTynNtttchOYX42FE5WKcOr4g=
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr611845555e9.27.1795891723301;
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.97.33.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm725115145e9.1.2026.11.28.10.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Sat, 28 Nov 2026 19:48:40 +0100
Message-ID: <20261128184841.4728-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
References: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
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

Hello everyone, I’d like to take this one unless one of you is already working
on it.
Cordially,
