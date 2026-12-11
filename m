Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996409;
	b=LNhtl71jR2iKkdFFYMou1wwZSx/9CPZDCR9njhV8Cr6wVT80BJ60piPotoAqG5mUwAcv
	 HTPiIdohuo4qN6u0eY1iLoyhji2qLNzRsDDeVeLjabObFkEhxkvOwq0tX3AQpwXX8XvWU
	 IdMrwo9MJ5A0TeK4aus+QJYjx96jpGeqlJbTBJBzi+EwZ5Tfmb67MCMtR5K93Bvu1Mxks
	 vltPp9+c/4Om+cvG+uMlpwqlE69HMejo1tuGPZRYmeqQwUcQtCAtLKvabPMvsHLx0uKom
	 bXIo0nBhGteLog69pzsl879Uvtzl04ot0Rg7DW8uku4hogo7RK2DZEHrA53O3UVmk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
	b=RSlNpztYZGUOf/DQiWYHqXit4i9ozFe8jiLkYPqBEUG10VTpHAZHvoITDgALCB/fHt6r
	 oRNIYkWbtt/AE9XJmyy/NoXiWjWo1sk4j9oUFunbmQhNQ3m5uN+BVV/qwRwP9NBoDFaRw
	 SIAtIdWh1tXptpNoBZxDnno34f1bKwSHqrSmkz8H2vZJL38Nc/Kzhs0zW5XJHxIuI9Qwd
	 uVO5wYPOzn8/fJwmB6yhvP4BJX8w9vVn6cddDM2fY5iHWOzFnrXAxT7ETScy0C+7Ga2m6
	 +dVX9gVHGg173MrrVwdhGQG65TFx/P3IeiqYQn9hPMmYS/Sbl1xR6ah2MlGp4+ROKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGLTfSZA;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAA5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGLTfSZA
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1442096a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996407; x=1797601207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
        b=cGLTfSZAQB4nGW7znFblAu5zCn/IOL+8YASAMQiBy5meO2+olkrTVkJ1/wYlAtecGm
         E5+qjIEksLD1TlOxQQCH9+pnwNIybeS5ApHMHs7kVbei5ybCUveMPNQAXx2y1esm9LWt
         pLjczKBavjv2A86HxF15NL8LhhcPg3hTK9HaSCRN3ZIe4d/9q1rgyiWqd8oUQSjppMi6
         +qV2WmBAebPCpHGYCxVtR4RkCn6ehzaB4A11RBSrDMvPki6c6mJbT8Gm1D1XvmgnAIzE
         UdT6wokM/GI1xGadOivZ3/y/HvSMMOyFLtvxSx8xvioFJH7qkHWZpLD9yArjxVODtEE8
         lNWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996407; x=1797601207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaQeSjk9Sbx45aXo0TjHg6DDwFZBLFYkE2gFb53/iBY=;
        b=QyGxl6LHNoktUYmf19eqQnqp+s3uYd84peOHsaS0PIHdfHlyiAwLIp3P7V+abkpgSq
         8urEOv/lrwHvv5BL9HlXAZzvYMgie41j40G15Nmcc2+5ucVOVKFYDJ6Pz+67BbBOiAF/
         aoqnDMPGJ4j5Ho8v+ptCyqBExRSw7cgK5n9bJkMB1RDNZBPwJX7PXz9yQ6i4VZJR4czk
         +7XvSY59IHEYqFhwAqPG6DtL3s/xJy2ASPjRjKN1RqX2ER4WWb9X5Gynig/jsLbq0d6o
         nsorMyVJVPGxgzoZJxBhtzow9qWpxaU7M/giItdOZcMGoa16MrOrtFtbZz+SKucwoajZ
         q9zA==
X-Forwarded-Encrypted: i=1; AL+hErHU+6grzMcBKungx/q95z6AUFDChkp3HFnzHSonD0bzkJCrCF3pKUv8nPx5a2pDUwNjXJremqaEtF1br3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPcqZy7vJOfGiIXmEALYFlGAnlMvruXWt8u4tTlXo7LxC5oMmh
	6W+QCEkRfKTr4mxRgaFiOo7hyzg+u976LPLyDk5Yua0paEjovW4IfsIg
X-Gm-Gg: AZFdTZfY3inYeYf20WxnzJITE7mG/WSNPbx3kAmMqRUxCmq+hTdXs0dp+V79jaxJF0u
	nZAHR3z/Yfpfr5FzDkhZtSB9+oIBwLHR513BR4zAwM/SODeJsMqfk4uT20XuHX5OW1uIp/Wo25E
	0TsWNKSlwl6PWwGRTJPwuWLP+WxxHS8YbI1FOBc6yoYyg6WTae6/BIW45lZvVPaYdzc50xEbFQR
	I8i/2/I8SXp2nzfhqFNkwgQuZapD54Y+Ob1o+sIng+Xp4zlrQfqLfiM2icbzSIFFgNq0S91cVDA
	Mp5jfVhPuOiaEr4pNYLWPxKdjPTNSv+aASLsLc3gndQNkSCsXKTPnKSG5Jqn7P8jXKSoVFHbhId
	Qd17a65fLJkX2tsfYbtSnq2r4VY+yUGMxzHDgIfhaxLDqWMlPkW0UXZuoZuAwI9vPFoG9G5dTt6
	tV2OKQEb0iSWP99X7u7KLliZgpPdJAjqS36vsN6IqAp8IQViLorkCNeKxLGlLNpettr3C2bu4BT
	dbdY685LGMqCttvBWPbubfC/SlrrtOSh+CcloReNCQ6cUvZl8S/GYykKbViZ2BoNA+UaYdnXY8x
	4Od9I5IixLDVMegvQMHNr5wgdt2RDpe1iXJQyg+aJlaH9WbJ4Sfhs21/WU4gJX+BNCHuyP1OQsF
	qVpTm/JQ3NQ==
X-Received: by 2002:a05:6402:c519:10b0:6b4:21f6:ff48 with SMTP id 4fb4d7f45d1cf-6c168d61919mr1249389a12.3.1796996407426;
        Fri, 11 Dec 2026 05:40:07 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm728461a12.1.2026.12.11.05.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:40:06 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1 RESEND] media: i2c: mt9m114: Add get_fwnode_pad operation for IFP
Date: Fri, 11 Dec 2026 15:38:53 +0200
Message-ID: <20261211133854.161899-1-clamor95@gmail.com>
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

Currently, the driver's binding exposes only one endpoint, which maps to
the IFP subdevice's SOURCE pad. This configuration causes failures for
many devices using this camera because both the DT binding and the
one-to-one pad mapping logic map the endpoint to the wrong pad. Fix this
by implementing the get_fwnode_pad operation for the IFP, which correctly
matches the endpoint to the corresponding IFP pad.

---
Changes in v2:
- adjusted coding style as asked by Laurent Pinchart
---

Svyatoslav Ryhel (1):
  media: i2c: mt9m114: Add get_fwnode_pad operation for IFP

 drivers/media/i2c/mt9m114.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

-- 
2.53.0

