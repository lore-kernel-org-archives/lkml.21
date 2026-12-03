Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279722;
	b=I0VN4KXfdnYgdTowNwhLLFHiVt+7GGu6WXVONhEWizrGpsc0PUuHazSrfnljUF5SckkC
	 vW19akKpWJ/fcmNPOucfBXsY1MVsD9vF1ymM+ftA6hvoZh0qQLy5jP5bjiutoRFI4619m
	 DWCxfzPZCmOh/MWPX9ogWEMqaKqOGmm211vdHuIHfCzb8K2JRpXJtLmWPqp2XOCnKzTiw
	 bdIsqJqF8AkCPX4ntT9fRHVdRnT2hlU0g6za8APDzWPMjBK3dJAm3oglaiYUsAxXZ2cV8
	 mnKEMen7suffaxqLlE9vrw5RS9ENmsqSHbCH91L97k3FVv5Q786vHgrunrEjLUSyb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
	b=BM7H0gGjSRLBPEXAyVTBsxAXL5J0RbP1H6IPq8kN4tVP8THgZOb4C6OnuFlIl7eNTs7x
	 +M8HBAidw/i88EoNyYbfc4C2vKl7dY9O7k5Ar2eSNaJ8XR7EmKccZRqWBFgO3wpasN0MA
	 AEBqBVRcm/xf3wDIuh0X1GZlzLFZmTE4DpXONIg8eF7dZuhMWiVKbrlteVG1iX/B07ihn
	 GQLCUY1mkyeb62XdLAqY+XzEDdeMNST3uUFl4slVSiasPG1hn+kPfEP8fH+LwGwrVc6t3
	 HjzWrQfphdo+SxOOuUcKNd/DEui35+tQ+xgAxzmu9lG6v6hFkQfwFsb2pycHlfzsGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3MurfwF;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949F6606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3MurfwF
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0464dd6b6so85877675ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279721; x=1796884521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
        b=t3MurfwFrn0z/VJtd+T+JgcWRhhGscNcZSdggCOifZoMrXcDOylNU/KnxmO+6i+U2O
         2/R5lAkQuiV1+6JuwqwkCvtV/XD7j0xfXBOUuXeLKtP6ZVYF4nVmSzeZuwDEMU5BEi/b
         CkPt+Cv7ALbftaqfF4O+kBwQCRl8gsOB324wjhklfIeMTrX3xgXENRAuBRuTUMOYI2jo
         rtVkiugoxzgs3B/eYlfujhMO5dxS2f7s6/KBOdW7aClzhI4dwlPqOWsRnLW3Tv8Yey9g
         4gJaPKpgGjy1a8KvGs0UjU6uAhUZI1/T5rrU5IKDOX92Ub2x+wZ2INqAlMt1MKFzCBng
         djew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279721; x=1796884521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
        b=2zLc1CPLHOmlWqCPTQN3sf8YVUvzD/3V8gtXM2W0z8gc1O33SgClU9/dej2XZ4r3v6
         hzE4Pnxg50CvEH8iMG3Kwi8cqBKiForqZ7P5Be/BwftaFuCDgyAf0Zysre6CjOlhN2mC
         N3bd+DBFARrT/gE5Xn/5fBGhq7vl9/Nh/bmTF7hYLQjb+Kd38N7zklwrFXd5WgRQyL50
         Sk+/jPa997GQSXkjS85lGNOaW9YK1kzpXzFgmSB6Bch6VxpuJXwHJoabgNPK66z2G3tH
         U30nsdXzG6ksPeBOizki7/JV39+Lzg5FPOrTtGkIKFnzMzDFO0L27TcGYyDMnGMfCEOZ
         5Ixg==
X-Forwarded-Encrypted: i=1; AL+hErHasGHavRSyrDiR+thcFW31hH73ElJs5ZuvDcLychyR/au9ztYyRUADviEYO4uOfeguBbdmkzw3IUz6oz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w3ZJ1OSMwdoe/ePr0RZToHK71dK8/1vchJ/gD7v1djWqe/rwW
	7tT1BYnB4r1gg+qq8s6Us4HrqFQoLE3qoqQv3AbRDGBSi3yel256XOc/
X-Gm-Gg: AZFdTZd1/9/fe6dxVGDyZhhuMA+2eAmhB+LoA415OEW7+4zYrbpbxV2eqX/XEmkGXFU
	DCV7NxEJFOLM6lDFez2d1ZpAyLClphjgq/gVsQxYQpGRTOH93QPJLZObftl681FDDWB2/KdCWEI
	TufsDZE7fNAp5/6bFxsVJ0RlcOl5MiIYMya3ArtgrT5ZynU3zbSgvRF17cuEH0vgfQ1ezPw7eS1
	6BCfaMpNFR89lUYK0W+450OeBvFrttclOvj5X+Aobo4nqSeNFTUF8e7UC0olOieKpScoVWBoVwZ
	StE14ilB/9+1uCnD5NQtZI6MsRACmVT1KWgVj6G7k+ctFNO84TqmZij/eS0pzIfFj+wIGib8xKZ
	KISplctUyn2Z5d3DCsRm1EEz8vZ9cSW2nU4xfVJZpbO8GVxUCGbex+zxEtCWxtgB6kUHSU01gm9
	c3VrXnryhpPNox5LMAy173XOh2dsH70GFMddbhtWK1NrFEHYiGt96QD0QfRGAcPw1nq8uG8678J
	BNf50iGgsj3g+I7FUD2b0hQ2hG9SGIGX/rTAWuXJYEyOC25cU5vp7H4YBV2PNGUrrNDcLn3dD6P
	Syeq2EP+6mEFhC/6YmZJOhRPzUiLD0plp3Q0Thm7AuEn4j/BTjdDzAvljR2cgAQrUoVC/w==
X-Received: by 2002:a17:903:19cb:b0:2ed:2afa:9221 with SMTP id d9443c01a7336-2f03f1707f5mr452558555ad.27.1796279720717;
        Wed, 02 Dec 2026 22:35:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm210585335ad.26.2026.12.02.22.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:35:20 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ipmb_dev_int: initialise event handler read bytes
Date: Thu,  3 Dec 2026 14:34:40 +0800
Message-ID: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

IPMB does not use i2c reads, but ipmb_slave_cb() still has to set *val
on I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED. It leaves it
untouched, so a master that reads from the slave address gets whatever
the bus driver had there. On aspeed the first byte is the address byte
that was just received and every following byte is an uninitialised
stack variable.

Return 0xff, as ipmi_ipmb does since commit 9f235ccecd03 ("ipmi: ipmb:
initialise event handler read bytes").

Fixes: 51bd6f291583 ("Add support for IPMB driver")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: a KUnit case on UML with KASAN, kept out of this patch and
  available on request, calls ipmb_slave_cb() for both read events with
  *val preset to 0xa5: before, it stays 0xa5; after, 0xff. A write of
  two bytes is stored the same way before and after. Built for ARM
  (aspeed_g5_defconfig plus IPMB_DEVICE_INTERFACE) with W=1, no new
  warnings. Not run on hardware.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/char/ipmi/ipmb_dev_int.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/char/ipmi/ipmb_dev_int.c b/drivers/char/ipmi/ipmb_dev_int.c
index 5edc2be85..4ccc75321 100644
--- a/drivers/char/ipmi/ipmb_dev_int.c
+++ b/drivers/char/ipmi/ipmb_dev_int.c
@@ -292,6 +292,12 @@ static int ipmb_slave_cb(struct i2c_client *client,
 			ipmb_handle_request(ipmb_dev);
 		break;
 
+	case I2C_SLAVE_READ_REQUESTED:
+	case I2C_SLAVE_READ_PROCESSED:
+		/* IPMB does not use reads, but the bus driver sends *val */
+		*val = 0xff;
+		break;
+
 	default:
 		break;
 	}
-- 
2.53.0

