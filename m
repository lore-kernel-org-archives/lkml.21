Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011528;
	b=fTNXqeV5FWEiUot7to1XuXCryh42HRwlKZbLJR4ki5HqmqJpsdpn+XQkBW8Nyt+Cr6yc
	 qoesLPDtR/73DDjun7JoXPc/N/PknYG5bbvFpnn7x4+dwXzSzXltDuGhBZmZwAhmtiOKv
	 mybcwmjK9PJPHfs5kWuqgfOkXnJ4qJrAjzLUgjj0XffnA8dbvQbHVJLn8nrD4Io2kMRIz
	 3/NbuFaXCViMukNA9+iwTXl9tya3mheWR7xujqONnifyapZUpLIp68uryZfixWBugDt4j
	 /z9xH3GGsm7iyWjsrL69nRsLer7KZmy+BVw+yUIAYDb8ILFlJKw8/Qy2uxC6RrF9UNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
	b=mWNo2aqDQEEwfVM3lG93oDc8UxfBpK6vHc3rWQpPtigIhDKdfY7cxbHKexFDU3bv0eGg
	 alDOyeRaCSlRdWH+LDpizeeA99BUAXzqCx9bKltvN2IOWGPgwT81vDqLt6sW49bPC/G9n
	 O4CXg1Ex0iXzPVvDhfN7k+PU/XyAdnFV5mFAC57wrAx32wt3aW2atbiSG5eDLZWllkCE1
	 OTbdTOxHrZoptdiPDUBHBl3mbhaZCe8D/Sc+Mho7RAkHrZXDc5vEDrFRJSbPwA9arFwlf
	 GbnVAugfPCAtAbrKABm2Agsqvbrtb1GBJ65o39N0WSDYKehbheTWCDkq0SY+dDRIqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE0360A2623
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE0360A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso5928185e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011526; x=1797616326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=y0kimCzuioMdvQ46utAwzAhqG17ozp3ID9e0TxsOZeh3A4mAvAg6BhcWFsxgRnKP3y
         LpTpl0SIUmyQ6g6JpJ3U8+Ol3WDofla8nkmEJQhzt5DCGqL6KepOJx1SWD8T91eHb70M
         7n+1VRzkWd3CDYrAGy+UagHfwVG32xJVwxJMUxYYQ6DtxzthTbQX343dJlel5kDeOvm4
         fUqRZQrBpMRo9cSmAMvlwwGGu4jcBHUcrqMLXogIM63XMh+bZEDpn+jKcA7Yyf1y+BCU
         BRVHMPkpRkwOdTdFTCdds+4YGPgMVW8KnZ9HpmzKi4c6V//tiPXXHk1k6fx25D5PX9Qo
         BOmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011526; x=1797616326;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=wYCWq8UzR1k/siQT6Xm0ottiK9xfsL7kwrwMTBpecTXil8u+iUuMYHEIEVB8hQb8Fa
         Ao0WW8dcBe09c5ae7LWgo0uBcb4LGA/6tbMgfiR+Ck3+B/TvQkUt+mQv+DvFt3cgOiK7
         CQPiIIq5Zv7qDP4Js3aKdn6/i3mX48i73k2ECPHqllDWMd9weHAoDHKu5G+qCgyXVIc8
         HvmuyQgh2PudbnvuxhveulJyXGkGkrenABpSgBNVEo82jAvf8JYOaj1lL9sqHmTcOa2K
         wolJqKrA/L2mY7THLRKGrVESD0f3D8dfC/KuLWhE3D+lFs/kBVQNmAmPKtmoENAqDrk9
         ZgEQ==
X-Forwarded-Encrypted: i=1; AL+hErFHFYKce6OBK1ZNwgXWadPMNlak6fJKNBMKcuKhgwXtdpLGPU40S96Z80zb2rLtcR5ovIoaWsg0eXzdYXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MMqQgumex+4gzbNrPx9yduC5BoGu2SM16gEb2Z44kJpP3Zhq2
	tSgnYEoOrRnbrnclG8J9W5T1CswHI+wJ4dCNGmAvpVxK40mw8NJ9ChFA6dqlaSLdOXY=
X-Gm-Gg: AZFdTZcMGdsr+ad7FXZ14051uH5HX8Ewn/JENn8G/yDFR7DsnHJx+VePulW/CTPsTFR
	6v1MhhaIYip9wzUCMJc+AxUJp3iPsAd8B/e0cyunVG/nCz/JmPTrEM8uGbiMK0RY1X7Sv9vF9Vi
	X+14lIkZq1UaWhqL3zLps16jGLi5JTgrKaAquHctUykrfeUib08ai9sp2wrZf4KIPINZ9Q/ZBbt
	ayVIYna24LwTXeJeeKQEKS6E/FWZe8j2UQdm37ItvFN8jWeubKgimkwCuh8L8nGvIOWo7Kmfxks
	um3w/VaxIvDhxzzU2Cyrv9B9wfwWh+eNgnZJG7AhSEIkUyrng13iEZWD5HP7EMfayKARJugRTgF
	R8OIeLrF70m9PwXBVRQwpBGZ9VtOyDcVJZwTkjyEhUC1KYHIIy0e80UcPOXgVY120AwlA9tU8qP
	KMtmsqx5gccDL3sJ/W5dXwdU1IjTrC1K6QD/42OzlOkRwO4/flVZw3XKI4Jthv7jthCEhMiIR98
	GyXTv4g+Y8rVCliGZq7+qCxcAOdnubhbTqnX/fmTD7TaOVhdkll8453eAI/u4QEkIeNDT/wEw1a
	4Nv6Zl42vKbk1WEgo9kq6rYdCC/IkTd5+ApsqfyFOPhm+NTuSiZ0bOVhrsv6aSBNBT4o42EgcA=
	=
X-Received: by 2002:a05:600c:34c3:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc27b82c12mr63695795e9.23.1797011526178;
        Fri, 11 Dec 2026 09:52:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v6 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Fri, 11 Dec 2026 18:51:31 +0100
Message-ID: <20261211175147.688458-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-7-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

