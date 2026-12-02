Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181360;
	b=cQOBLZ9E1GOkh+vne6ckWa/xJRkIoKDxIvataSfYXWthS+ztulyU/c69WL2Q/e4EZNt5
	 tQ5JAw2mKAxvKpHmM0Dk2c5mcIA0yJpp5ebUyOow8FBAv/EaS85cbxtnzSgJzOqdpK1wR
	 hn9aWotM2kVa4Wiu6PB3EZ4IUq8NNUFgv7n2t9ZtMIAA16M6Qesxo49U+SEpFahQfIGTr
	 ENSNd7aLJ0KyNmi5p80rXh8rl3bL0SN1OuLL4aCZ9B1GGea9gSideaRlRBtXU6KcNRL9t
	 eWmOyhlDUP4OTuAIATgBb82Co7in+z/clumq7mY9CI4WTno2ssGcqPaqvF1pBi6XD/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
	b=yIS5oKA5key8gMZ4iOIGYnk5YkRPg2YDucyjU+xyLzp0vMKMqzGr7GuTMKRKFg7P0Ds9
	 UcGCXStMQ2XL+eRWgMBy1ZZmL0uIZNhDmQLVLzD3JBV/IY4MtY7NHepeEuYKxfWeOVbZ8
	 skovEMnRD1LCJjlWiCTejMW9nvyrPSL9vkeWMqfxpuwLU8i90oZsapMN0x/T23IppQ6xm
	 BUce6UTr/w9Sr00OsTnKWeX+zxXDZ9oA0ybDzirAAo2g0Zyv4N7qdFw5Gi7teyvTx6Tw9
	 ESiL5FhUno89y3GV3mifCj+3b0AzTn9HMgd8Q5+MeFzGf0NN/zKRjc6NLXuFtqnUllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDq91vvY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40999606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40999606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDq91vvY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8025910f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181359; x=1796786159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
        b=wDq91vvY22rTL035xEDfjnMPc/qwSj18WtILmfq1rv/N/4fO8UFDmXjlxVWIYt0vMU
         4c6WFHuTew/33VsKYutRwWezGfxT/gAy3QjZ7ZtHeFVps/310PBB5Ums6npYqHgX1bJp
         2jOMhbbrA/IV2CoJsJB1B8Zn4ymgVzXUb1PncD0gw608YbLfMfh+xLPf/ObKqaZzJPic
         TUG3GTnnWzGK81MglXhJrrOZ7W9jFSHsZbXEhGVxgTuZcMuheuVtaZ5t9v8224nNy+/c
         +a32ZyTMW2z1R+yyi7fwtzP64HpsFlow6k7zs7wV8QXGEy3rJpy2NrkeROcTTJJrkB5z
         V3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181359; x=1796786159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
        b=BojxK/5y+ZXr+3fTg1g3Q0e0DqAQDFzzUN204QGsCinH+boTFe52gjysqqjJcgofE1
         TOcnM772Y3JaAITaZuT4lJzaAnl2Rc1Ex/I7sM2etC7zb2cTuYh2Oof/6O24nQ3yBDX+
         mrLGQDyM+80HBJQtGVvtwacj7VyAoCQO9fGGDWgyj6kxZ0bbLIcX6BCsbfVkB9Zqd0c+
         By5P391nIO65JaC6L5gZWVfXPQ4dZoF4a/4pkdM2I7q4Q0mJbDxVt7aJZfX6KWyVOFIg
         MWMUFrw88wCTp5KXnDDIbHIrnbrJ2EXinCbVWj7pLx9m8RS8h4946YsHjsSnU5MVh500
         VF5w==
X-Gm-Message-State: APuU4Z9E0uzrRxy200Sa674oU2PcyW5+k2D5pg4TVDDJVFPw6w0uF+OT
	OvO1ccxnxRGJGGwbH4Wwhy2bBy+K/GQyI0RSAbMQXZL94wOCaTCVnq/UzdlrqoHgnRd6oxBl
X-Gm-Gg: AZFdTZeSbf+Nv9VhYxWPQxeMShB62kdwGtQouu8NB961XSETFBfnqILEWjjGGXo6NzZ
	+gWIGeqf9qr54rkfa1XfNwFY2v8wBWMId2QAqDzBayoDA1qeg0b08pJVDJsME4g3ar9LElZdSAd
	HbE7cncGOnP3an6W/ie1esPskwptLOBehGxAzfzMkCAx8DJgD6ODupPA/DLc/NNTgo4nEzNJkCI
	PxTuT2b87G78/12/u3qjxDv8le1m/OZ8OY+sTc4odBoUt/E9qxYhqpb7UJDz0Jh7riNCVg5I5CS
	f03rXf7oUqrqUdQGzDhbZSVKdri9Mk8jLmzp13VSzNB5PA8d5l9x0stNBh00nJ+2XIRRM3A1WWV
	EQngSAHBXcCehJkYcF2JaGXDaJx0GeCaCRBB3rKZXWBo5nTDthZNoVqrgMmBs9ovuNkR7ukfUOI
	JLccjty6bigkJa4VQjZ2ecMkKblxczxS0QT21gef739mniHDJ27BDOY4Z40e/cnBxzi9HomYtH/
	L5JOc9WZFvA957AGzKSDoi1/EVG0rT6WwLkWRGKRQg560utipCwN2KaLW+ZHBhAiE3ozdSm+nmT
	7XjeG0IVnoFFet5vBcqxBw5aF5G17O/lQuXvmg==
X-Received: by 2002:a05:6000:2602:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4abb3b42d6amr75325007f8f.13.1796181358586;
        Tue, 01 Dec 2026 19:15:58 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [RFC PATCH v2 08/22] isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
Date: Wed,  2 Dec 2026 03:15:11 +0000
Message-ID: <20261202031533.1665444-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the static zisofs_sink_page[] array.

Size the array with PAGE_SIZE_MAX so that it can absorb a full page for
any supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/isofs/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/isofs/compress.c b/fs/isofs/compress.c
index 2d23abaeb874..66cc6e36526c 100644
--- a/fs/isofs/compress.c
+++ b/fs/isofs/compress.c
@@ -23,7 +23,7 @@
 #include "zisofs.h"
 
 /* This should probably be global. */
-static char zisofs_sink_page[PAGE_SIZE];
+static char zisofs_sink_page[PAGE_SIZE_MAX];
 
 /*
  * This contains the zlib memory allocation and the mutex for the
