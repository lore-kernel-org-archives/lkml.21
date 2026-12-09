Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835933;
	b=034PlepWFiurZvh6rlHsb3kfGmmUHtmgdhnW9UIak92VaZCKueptGaow/n59MbaBtGmu
	 eFFHMaHyxKoqrURKsgSYz8SQbPL79mKuO048rVfrXsYvu8SNps4VqxNRIWffD5hJT4HSt
	 4bUwLZvXiLnuR87xIVbDal1Dh3zeNbOaFRDkuRv32KSNKk5on+6yft69zm/hD6uW5HH3c
	 nq+Jx19GSXkOJUMqJOwGBV1Rgp7a6NMhYjIFIb1+Lm/6uJRVQcZRKavyR+4k0+SI/WW05
	 xKK1MKKz5XPYiXzWbCbfvYUln8pUuiOyzQPqnTcc+iTO8nmDNV7jZgfwu7IjWojGKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
	b=Jd0yO6JCsoadtxlxXmnTQuevR6EsLJMGR+hHWjZJ49yHofBiVMjtBfekk8KL3b6sSSgf
	 v/vDpxl9SiE4aKkW92XrGicz9ak/7RmRIY1VIbgv/OkVB9S3BIIxwze6QMjKxFQZs0fZk
	 nReOVCLGzebNYGezZucCk3qM5Mlih57T4lyAsl+r7VyNiL9ce9ecgQHUj4gw+VoBUJ8o1
	 VuDFsGH5/+ADoOWH0VfIWVrRVTjyMRv+XtikbbezO8PDQ0gXjXwwGINK25x3h3/Ux6e6Q
	 h7DUWkxefMgayOPAUwEQt46Qc+ZCgnET6XcosVGPCVvTZtSS1L4ViM9VEETfmcCV4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D4C606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D4C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so869143f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835932; x=1797440732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=OR7jL8skO9ngZDYyzksmhIYVqR5q98jrg4eJzTnF6PEWNj0bvOTWS5Ard/364EzkfW
         4MwNzwspxMfg4Pn79Cnm+6sJK6hETji63FDv/tPLhXaQ+65FOjO6D/cLGIJaV2DOZtrN
         VWz3g/Ok/cOdCRWzpQp3HuoEiCW90fX0BInB1x9d6ISggK5nwQ4nE6gOCfhUyvji+8W0
         E2hfEwXnG6WiXVgTYjDBPJ9HtULwvBUdD9maDEEA1g5QrmVkATpalGti4/aIySK1uXME
         cV2AFBwVuvwXqtSOw6gEsAcw+n9jUF38wdloVFDD08MXO+mpGI32xEujPZwkSEjzM3zu
         +O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835932; x=1797440732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=j7I8NWMyAiob7z01uc1cne0uQ3uZixX+ybTSU2H22VjlRyXI3fvmtbPgsF6e+GHALc
         Sw04rnc60aS+dgOVj3tkeLGQ0GgeCWdFcbtPEsTJN3femYvBjiPnv7qyBGIh/ZtdBize
         uymDlvD1kf1A/5YbLhjYW68bTey/JeCP5dPRdVESywkgj5d/g7NGO4yPCZMuUoHQl+8b
         xREzSHgYoJOuqJQRNvLF157E+/hWx3JJMBgi8GZ/0SZSMRIMiz6STnWc5FyKplnIXZxd
         hGoMQTeonoUBGWdr1MY/dHrgFt9WUmhHp1D14ok9VcEd2+t5DicS9ltTYmJe85i8w72e
         McPg==
X-Forwarded-Encrypted: i=1; AL+hErGqCUYaRPtW3RWhqRru7yib5pgPClOBrXVGUasNOB31IQfbi/ai1JDJBB5qLPx3Wx6Vg0AarILgxD4tQpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhv3q6TjzdwunAVemeSH1alLYjCmLVIMewkleMEOyUgMUH+bWa
	i8TqAlM7vuo6zBex0aQUWlVf//TKeMBHlGsmD/ZP4HzqjT4YsFtVrySK
X-Gm-Gg: AZFdTZf1Tpyuo9EJ2beGKDGRoY2J0Z7M3uiByQ8Ae2WM0TzfoGhfXIdZcOjGm7rMkzM
	zLoHyfSXVVOdv2SB+kRz9nDqCe9Fp/6WztjkWeGqUCAVV2GHBv82ba3plWa6YyIvdsRol66FsLe
	UqXlWN985awJkATnvMSf5N5W+CvpmHNY16fvJP8yX0pBnySXlObvBCF6hJDvRmIM9HGVTj6J5lF
	S+tvsVUkTvAa1zCV41ZsMTTSMdjJ35X9KgiAGL4bCNihlgw+ykqhhhjbt/5YyAlUBq1TCXBsIbB
	UV0mmkHX30jKXmljhwq8OihjGrQmpXg0LhWlC196GMCuxROKHXQjFM55j2TeuMIRQ/UeQmUWHLK
	GdCOA8YWUmN5wMShqCF+cXy8CRZhy4+JVseLbBYsVamOzA6S8yx1e+bVVvaeurwV+hWJiTg0DWs
	xGQEf4EekKDPe0F4YQVQnISApg3FE4dOxNlA5VxD87mCcflwDRl3LgM4X3DCPo7mvi26MKA/Fef
	JrCrNvlTP8tT0LveYZLUNBogThwYt0mgN8gjN6CuTJmJ457Tjyuh8qJ+e+uU3oGBXxFxFSUEVsP
	f0x3t8ryUtKNPMcqB/PG7ErUITnOjk4S872kp+T6W7Y30VKmm2LW69L1lLQt5Yc90zLfgPGmiRe
	2SshxQWTfUiNJdojbjO2P8DrPw4HXn2a2fNaKM8JsWNwLQAaci3y/Ex5tM7Ms
X-Received: by 2002:a05:6000:2b93:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4e03fd8e801mr5217447f8f.7.1796835931554;
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:26 +0100
Subject: [PATCH 2/2] MAINTAINERS: update my email address for touch-overlay
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-update_email-v1-2-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=651;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=bJlKhuHruRcQyBlA9b2/tnnamseQ18FNhcVTihry24I=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrvDPWX9f/8zoZGuuuZL4qHgW18R90Vzxqwy+2N1a8
 kubw7ioo5SFQYyLQVZMkaX+rtSDyGPnnn7zOboQZg4rE8gQBi5OAZiIKivDP8OeW4bzJ6XPv6NZ
 fb558U13zkcZR+KXJb7Ney43adtuBwVGhivOHlPDDS03/5XJuG38c646g2PHtKYPt1caPKi74vc
 3kBMA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still
maintain the code.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..ee361c370283 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28385,7 +28385,7 @@ S:	Maintained
 F:	drivers/platform/x86/toshiba-wmi.c
 
 TOUCH OVERLAY
-M:	Javier Carrasco <javier.carrasco@wolfvision.net>
+M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
 L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/input/touch-overlay.c

-- 
2.53.0

