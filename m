Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343992;
	b=JJml0xLrX/VSYh+kBbMUdqfkTIiyualJeuYA+G+Y4vpzIK/L6febQmg0M22KMyvkBWxM
	 MUypq2Sx7CMQ1KdJ58qSarg5rnS/44f1EtLq+JQ8zna0vY04saqkEBx3kDoNhJc9/xHhW
	 78H1lS2GQzxTA2dZi8Z7qEAe2cakTgKTDqShzlmZ5dq3nqefZcd4ZxfTXOTw++b3TNJHM
	 jOoXmWx2+w0685BeBkCxL0wI66ZDw2YxKjRewwAWzPxfsKbBqWHcrExXvkDyJKk55nZFU
	 5iPfN/29BrLAhaGiNbEizuZzRqa8p7CWrbqPvtzqTKalsKIJ1i1Lu+Dtk3DH2fzJnyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
	b=sKCqoQjeclx+b7wpHmRj8BDSNbsr5eqRCxYXCkLriajwDsfkDjqDpIHwWQbRBFyfj5gv
	 8surVThpP2FP7q3kKUwAFysLvrPUssIAFlLEKuSYD/bketGKpjv4S6bUuZgzOIKo/4oUw
	 +NOn+recsf3HgLylyeoURKlj6qvoG8K2FJdDGVKW493zAQCjv6+OByRavUYJLSn8aUbHJ
	 17NF+XuLJmkW873ns64TcUVkfWZ+elEDnZ9baTv5fF3jakCa9glvdObNngSVzTfcE3PQA
	 52NVouY+Bn20U8K6EmHCR7pZBhcORF8CKpoY9F/bH4/ADWBA/RZUgBW5zKVId1G4UyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07ED606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07ED606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so394596a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343991; x=1797948791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=oettCebm7l6rgWJeMdTulWuk0FEFrmz3WdNxodE9y2at2S2z8+FAYX0ybRQaByvJRH
         See+brFsfkHcrUrYiaJZn9il6kNawiPdVKXFBKb1XJx6xM6xxkDhzmT9yRifBHemq6q9
         JEjB9LfGKF9OKkt1IELMPExZaLGGiKfYu+Mm2EtKi94hL7I9XFn5TTAfl84eOI/pG24o
         4ap1VgsPu7g6uf5KcBFkNWVwhNQeu+Y7GTMh2IoCw6uGQOZyE3fZGYwsqCK9CGvGX9fm
         pyxGKKTROuukEzD9l0Rc0DCZjNPEy53ZOCsqK8MhpHPzuyRvyErqIQM7ztlBNBEoHhYy
         tmuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343991; x=1797948791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=uIAQ54BXyXnl/aAtjMcxJbUYlokgKWsLN+pY9rvzoLiBKT26vpquaQ+6exTEgit85p
         EN2q1PZnGLlWOOk457Wqc9iU76MHpRTd6BCbtzFj4Qdu1EAQjP59cO6fdz75S2Uz+XFL
         2GK/FB1CBJLACvHLvz3kQOvL7exSjrEW0gEOvsEk5XaCLNZWO4k2nO2I5JF2R8pb13hU
         PEk38Cez4BWGyjWvHqe8Xd2tydCzFwLt4UWIqS7nll1qP3g0Y5l3vZ8ezAkC+Dky/mFW
         LWpNkRw9aNrZsDfiYUeSbl37z/ayI5hQ7VEOMtMSoG2o1JI4urkdqXTMMxPd3i1rPJkR
         GUAA==
X-Forwarded-Encrypted: i=1; AL+hErFubxvNlbihImbtUDcn51o+IKFyf0u/VJsvGeL/ZMbNyhgVtWop8cc20SNqVF6sRjnR5q2ZjdvldKyvOBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUo7RS5TdKi3NoRSrVgFlmstEckNg3RIPBa6lNft1U6v2oEdhu
	H+ANWTQ4okbyDqwlv6kz2mG6ypK7iSNC64Rw7ImUyF6mn0B15xz9AIUu
X-Gm-Gg: AZFdTZesbSmjmWQJmo80fFVdGXxqqJBzK2FWwU5cJ0JeNF9T+WcuUZYHjSGycWY0NNS
	sRS9zDJIs5CXKJi3nI/dMtR2ly6KsrQ4pHBxd3wwDRoQIUgO+bONc2nhxXwUpExLZRZJa+PSr5k
	kJvYt2WSzizKVvj3VnXWNbuDPbW4I/YY164wfw0Mee/PVa0R8sTR8AvfdyzhZ3cLfUsuQBlJrol
	jHjGsUAWQbxnB1i+HNRZxgqZa3cVVCseovIwn/8zml4EUYKxp//6dsEgcaYa1luuJtjGnhmxAmM
	EyXQOlFnvP+XQOzl5iVOXrM4phS2G+QJDmVT+VjZoRP56t88tFTmRj2H6a2JwwwAcR7vtUQgsHO
	UTbRaf/81OhgfGIU77hf6Ujm/y/Y5DzHit5DwntBayFBXGs1+m8QDs+Zqa+Vh/hktWHDG4JGsPJ
	X2DAeQKPR6GDhP2VItJaeLEBeLv4C9RMZWwTIJJ5FDzQrR2Grv5Fn9/WbekjJGHLQFpienqYShY
	mqpMZc2DbqARNUfI9VLgDxKW/GahFBpzNN0hC/2b2453sOV62RsGvc4sgWGvtRdqTTQ9sGV4xhB
	q3uw8NqDahgtCpxDc8kpvOOLATjNCIxDk1z5BrAK6tVZs3zrkt4bn0+dxa2JSNPUAH32pPYQswE
	Ykw==
X-Received: by 2002:a17:90b:1c12:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ea01a38fmr8525893a91.50.1797343991039;
        Tue, 15 Dec 2026 06:13:11 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:10 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:09 +0800
Message-ID: <20261215141210.617139-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index f45c14970332..8a0477244789 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -372,11 +372,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
