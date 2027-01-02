Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895890;
	b=1mQgXdg5gKym/3fuIv+p4rJztd7+o5LyKBSuvY6QveFDoGsO/uWMf1YxDrHalvCi2nAX
	 MR0Xfr1WkFXQl+S/dCa45AxzS6MVgN6ZVmekzhl5wTVMbzIVRfk3KWS2FUsYle27sICK0
	 heo01m9WrTq3Ogn8PhN8/0B1KP7+ttu4UBjYAiEjQmPK4Ultao3CYPaHGgLOgqP5QzWR+
	 74pwhvC+gZ56XvAKtJKMftj55VKF99f0uOdJbuMXjKsqcjTbdfUaUP9R6lSeDilJS2l75
	 VuQ4eJn8pgtjxPdm7u10tdhtnELsZNGCRoIo7dijACCk6ISHawDuc1XmOeMnAiZ24Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
	b=1a3H1m2ZkTLtVZzC9hO512f1r6ejoXJg7WDWvUYVDK7aZ9nOZJedXRAHohFjDNZcLDfM
	 PsNkwKBiMu8tUNkvKhg2plKASBGbjEsgzj6FmTkvo3fiLO6q9YxV03ZTauVGCliT4DRsd
	 K2pOm92308NgcBDFx2Sm/HcvmQQ5NEE8RL7XJbNsbHHWle30bcTqy1oC5QRvHZZ3IVH8D
	 T+bNRSTtB7BPl6NuuW8ouagjhCbWu1wamw726IXKaXiy1KHxu41LSgh7OgHqfLC5wpom2
	 ONDolxG2upvpeH43bH2j+Al2bgQqhuYkpI8PMdpWVGQ/kfKNu8aZ2CoD0w4OiipzRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D93606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D93606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12481698c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895889; x=1799500689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=HXfUIg0o+nTLKy3XOjIkXY67hLiOVqjxZkrn4YJj73TIN6ofKhgQMs68RxJKl+Ck/k
         i3zdXksPyikP6WChZAFyxF3GqRHc8tIn4tDVoqhi8PFwn0g9NGAf0YKzgsBIR4c8R+m2
         620hBmZYLFqw5nikXmjUqZXtAyWhvY7BZkGGrrF9NrG0iWclFMy/bKt9sifT+wQ+ASMB
         pHKGg+kNZHJC3BSovIf/0keG8ZWATU3Tpv1iRjBxsujil8m5fYJkLFW7guzyOOJPU8nU
         A7laf8OFUcCAAGzFeGRmE8TVOWNPB0bvFWCfsAewRaeoKnxzxEohXVqT5IUlv4IIKhpc
         yVKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895889; x=1799500689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=cdUyyKRTC1qKaSARMU5rwA1HY92WTrc/HW2k1O5YqeGtHvsopX4retCAlU+vCAmyQK
         hqmhDFP2/tcKhyMmUOOKhgfrZQDg3793brLT4fBkiZo1qslocepvaARRq7xuGAen+dNQ
         thbx889MrPyxDey9DD1HJovjlZb479rFu1qNFyp8T4sqR78GUkfXX1xpu1u48QCjndAB
         rqZlAgz5EGk6DisCVxz8e6Dgyb6L5yxELJlLsrDOrpRfJ5e/gbxZvrh89yES055XGXwD
         Jh5UKUyp7HG6iBb7vWt6cLKmpESMT2C29PGV/CJNbqVd+NoAlNWG7I6HZ4Hb4qHlHiEk
         IQ8Q==
X-Forwarded-Encrypted: i=1; AL+hErEz99NqlVVvwDIOlD7jl10IgiZcQvGaqmW5sWF25basyVBKsSpJJUENKaTbJpwsVap9UG6MVl9Xh4Acf8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd0/71lW/+ErcPh6mgeLW1mCP02M0XDy8zzJvGAKiWy+Wa1vtf
	kw3RXi9ABcHNdNi5Nqo7DStTqHJUrd7kcX3KVJeGGA0cF/ndaKsEzxuE
X-Gm-Gg: AZFdTZcTB9xtvdQCd+BBTCGjda+PVkYODv/+p2afn4tPY0VSoJMgXjihOsQjIW836xZ
	x6RbBVOXFiZ++h42llqW1KMdOyIpmr6IZ9hOhCIYi9O6mw+GPY1M5isRkUKtLoUjd5HlfsvJnZA
	JfI630vIAchhmT0q4cS5E9A1YW5YIIxoSBHvSnQeFr2ySpjI2qXVHdCGepS0n5HEKO7RR6hF0Tq
	l9uHv1jJzVyyhBL9X0HbD7qx7VGcA5oxd98ExQ5oJa8NnDskJhSu05avxhJbtM/Xwg/qm++elvY
	RSa9lrz2sGcmTf5My/wjGt4N6/PAavCXERXKV3Efu5UBNeBZ63VoE+3w5ew5PmfKauZMOS0iuIe
	pUEZ3OpM0jim92jgTuezi4D40Dp5PHqoYIVkDbKn6DZOh+Lo9ROmlZ4MxPLcs7pvSPMMwthuPoM
	h560ysUwK8saYHbv4i7/hzyVzA3JmkUglAqubybP3FceEX54kaB6sh+8tf9TRKNGyY5aZsazB+0
	I1NHjQJSA10BvJ3y6R3/vkF5aEkY+up49F/aqkTmGchE1Zw3au5QV2IaXSUjblLM/fqTIGaWixb
	cycD7r3Y9VEc/vhBwE7kNCdfAXtnoD1k/N8nQmn82yO7h6UHmzDaz8zKsFhs22Px14nQKvxgqX8
	goc0ThfqMg89xtqDO
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr34185379c88.0.1798895888544;
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: power: supply: bq25890: Add Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:56 +0530
Message-ID: <20270102131748.84a0a227c820fb94@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The Silergy SY6975 is a single-cell charger with the register map of the
TI BQ25890. It reports a part number of its own, so add a compatible for it
with ti,bq25890 as the fallback.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/power/supply/bq25890.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/bq25890.yaml b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
index 0ad302ab2bcc..46ce05d17dc2 100644
--- a/Documentation/devicetree/bindings/power/supply/bq25890.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
@@ -20,6 +20,7 @@ properties:
           - ti,bq25890
       - items:
           - enum:
+              - silergy,sy6975
               - ti,bq25892
               - ti,bq25895
               - ti,bq25896
-- 
2.98.0

