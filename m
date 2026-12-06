Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600464;
	b=EPkIfp/IoYZYDSn3Ko7uMPekjDOG4S2BMTfEo1H1C/1y3aqy5hYD41QAyTlGTwC47JwJ
	 5FieYRwO87or4veQcCqhxAVMrJpzov+O54YgxdLqcJ0jFJLPZq4Bwp6gayKTCkHHgGeon
	 LRWiVfYEsG0fT26knt5gW7l1YPl+/JipF+b29x4L2OuZai2am7+5536x30HzJhVqZsXBy
	 3rYpfoMHsyMdk1Lg3u10HLhxTPsJcOe5JTUYSXCMbqJLn8bvyi6BakRX4UfQkG4gXoGUU
	 6dNb00mWR9NvGUpGT/kYW6Y45CVlSXrC5At9t4JKAh+nQzTLPGrSRTiF8UzSniC5ArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
	b=TI26YG9aV9C0y0LykzSmFW02dEvEHpCwvBdVYGg1HvWVU+zp4QswbnQmf1wz3qlYFxZI
	 4ohAaFavye4osotJQRuRqmnY8UfACEdwXrfCN+m9Bt20m8xEtWbwkVR2HAxG/AshAVKvi
	 Sy4B2iCdKFRnzKXCTaEUOLjsmdJdX1QTz+4niz1+EYoBlyDNggxQR7EIKcCvA5P/7RfAP
	 163QD4VUdMIWy8IafxoGu/ib3KiFoR+rUzPfVs3I86pLOw0YqSJctKgLF0llTIkpoImrE
	 p4XenP4nWVAvV8migNHU2MfnuUPdYJqtXuc4DiGNlCkuw5Z+AYTXzLHRv+e7y3owZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="OfyQl/mb";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077A6606A6A8
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077A6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OfyQl/mb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2830512f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600462; x=1797205262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=OfyQl/mbrOYr5z5zvcSMbKUuJgfs0O3zS96CxAir/X7JWAeMFGxaQntcMhUAuMdxHP
         /ooath12PeDl9u0iRKc20yTbbjLcXavy1Gohgles2LYhSLqkGSKNSq/jDPjolwl3xJqs
         vUpc0nd4SisEaMUPnIjgZZCKb0mLtHc21c49ayczJq+Jdaq3vxYKRugJmiX07tCRmpSv
         XSZNzB//oxBT2bLqDWFzYEEIbDSL429dPYfFNvrfdZB87Tex76ttt3EVkcJMe9TZhRR+
         0tpbJBwmeabHg2osrgea96zO5UL3MUsgt8q549FhVJ34nZUQjPfsi1OINPAKcmgSQlWm
         Krkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600462; x=1797205262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=MKLKJ6encTCziRbxGQXCR4ET5CknQw58WjMMyqItk9Q1JraqFAs2DgnF+Hvqt7ij7T
         hlXh0gW5NmVoidF0G5m+yebw96hExqA6C+eilEeTmdop0gcAMV4iiLtPKT5Rfgy/YKa/
         e3rj5+Lnmds/NKAf9YZrV2ugizboMpwLRwTXlVBBoET4NoIe2cG65BV5rdyhufwuYoxm
         3UK6tH8z+Y4tzyasS+uBwsh5Vs+Tq1qwP4Hvk51mnzoxc31wOhoiJnnRPrY1Y1kn7e05
         V1O3WpyOB9abZJjy165JAqVamldlk+JWSfNcWVxCKonZ90TGm+3oEghRQ16juRmsXZTy
         mBow==
X-Forwarded-Encrypted: i=1; AL+hErG6nvQq3Z5g8mpnynoBK8YDsiMYWf+Wqsk/9jLI+AzzIapbayIqDwewkgTHeIn+7NIcQD3bO2lNpRap4/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdQdct5M9GjO8NL6ppNqwpi+y8S5rZ6qKNVssnQTdXiJwy/mD8
	qBqo4dUp6f5VdIYzvBGtLTNZlXDvKinHbk6nNwP5m0XaFvgykc3s+/0kUwO62dx54yI=
X-Gm-Gg: AZFdTZfhJFD1wElrNTEaiQ42saTP9rEJl6q+t8dK9oFXWZVNrhSLhoa3QfDbr41v52S
	aLwMyQTACK2acnm4d9DQnCcXCwuS3vwzlm5Ey8NTEmTgjQS7O3gieUa0+G9mXXNp79T44EOgpLX
	4vvnoI3IFio47cySdXJ2X9sTh068+EMrSm001aabNhdT1vXopHQ5gjbTjoSSzv2oaVeQA17ljru
	ASjskQBOxLCQyLfLSbWMX8/SwerB9foANuf8enQQv9HQx9f1cKFLJ3u0jtLu+1RfZTzLrbbZPmo
	kvB/qps726MGCpw3Sxcb3nhC4QPSOl2sWnb8nunQp/vdv954nlzBfrMslMEtYKiI6XcAuL/+Dmh
	gsI8dRH/Iq8GOqdn8wBaZb5llFVJsqpdIUHjKR3gku7eVEPu/5d9TfgRvh+xK9JgeNh4Y1lxVB2
	/rxYip0Veh8jcyx0OrVTIZ5ZNS/yHhgdHI6Xijfcbg51qZaibyn4n8qB67+/P0tApoEcPgZuE2K
	/WiGQlRlZSeoA6Qe3A6Q620lDrXEztiw8sx1Ozvp9FUFI7nm+fV0OfTWPg3U2areTYkV9+xqkGy
	nh9IoI2C3oinfZ/5LbXa3PAznK4cRXVwkSgM7vXdHpk7ENGXgE9vysDWgs/NauHE+Y+d0/U2kg=
	=
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr13322089f8f.51.1796600462522;
        Sun, 06 Dec 2026 15:41:02 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:41:01 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 21/21] drbd: remove BROKEN for DRBD
Date: Mon,  7 Dec 2026 00:39:41 +0100
Message-ID: <20261206233942.344522-22-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 713ac6c9f9f1..058a30efd6d0 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,7 +8,6 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
-	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

