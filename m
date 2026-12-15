Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374359;
	b=GtGg5pMKIXj8Sk5QPaFGqcyyEGa/rXSVEGOhWNyaMidAyiDX8wGkpXo1rjaRSZACUSMT
	 u4aDKQtVftEKZeIp/qA/mmyUdgD3uzBG968rF4tKBrZF59IFXM+aZi711L7FCtAW/wCsH
	 lwec/Y/zUUaM6pnqInPl7EAatsNYHDkMj3F1t2aKq1ceEwIipuqpdabhkaalRf0vQcSK4
	 QivjyrVAlrFWgxt+jr/ubEDkhNHhBJ1QOZ0nAegr5csBk62CjDclAOyZwiw3rY7UYBnp8
	 gajlZNzRaU8qd1VLTX0UCQPPWc+tKPCN9NLi63r4vI9y3Tab34dxG8dtP6s7lRRcA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
	b=XfW8mZ+fTY5B1koPZuhe340PhT1URofRsnIJGUALv1ZQmkIb1qIp8Cxqpm2s27GfOFpI
	 UpHAy6gnn19wRaVaGSqZyyxg7lcASfYqYa7Z9CaSme7SG6Xq+mgw7CXDo+UmkGma7bzTM
	 WAuGb1BzCFoIeIIfiIv7czu4l5nu0ZpT2wSJv/LLvhThMgD+LwW4C1gWb46a78LHUPIrf
	 avHis1Bokq9O9DwiOUIuOmFVEJjbNi+xIVflWzdWWGOOl6nuohfCmqXXrmq3ltzGiW/PZ
	 hHZqtAhFb3r1y/XpWP5MmHJU6H+NKy+kAkR07Pbr3UuF6MoVm9GegcWBBKm3K22r8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46883606A6B6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46883606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAic6oPN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so857494f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374357; x=1797979157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=iAic6oPNgRBUvgNtpM0NJ2sZU8CsgXcIne95hXYa0z7zWpOG5zuYeLIEDHCjGDPrBN
         BkYWL/iN7zhxY1xi+32NIec7r0+CmJJ+CM9ubdzvJ7YWtXM3nbIadrzosqVP/PiBqN3n
         ZS6/7c3hGwDfN6TNG5zW3ewp1ThBBSTed144zZTFtuCPTg2I4M8ErQWU7TmdA8UH1fPs
         +Xz1dD4wP3Nk9EDYYttaMFAGd4taOhd7mQvHs+dByeGwQjZajPEavlguaRw+B3/RKNyk
         pUmzSHWZfHJyn7VOXozSiBHQsmsjSuopOiWgW5fFx3Bo2r6IORcTHzQAxSYq6v9uFISf
         flog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374357; x=1797979157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRzLJoMkaMUGm740uCdhEgX7Zocxib5HWKLYIgOnnhk=;
        b=sChC1MMGmEyMxoXiGMxXgIXDbRGs/laIbHHx0lECSbsZmlVIqIVL9Pam3aXJ0frf7S
         HEh5aMQ0ZwLDPRaPn4gLML6XABuG0b7DtEDeRcizbwamXVFHt1ofEZnxiJgnWke4tuvw
         KiXng8UNFvmqjb4CgDc1VaWw26A3O96N0Xk+BhUGwSbslR4rnuusQz0NHcwstOec2asO
         Sl4wvpb6OgXoxykn2rxnV9y3Z9qaUgfrr5AxMcscJNP6Tdj3pjxUsU2DWotGCjf81Zbm
         JV+ocUAed7H3EzGGSN1iE8FO0Fk0t+Ntc3XjJ1J1bYlYnHOHOGiuecOLQ1o4HSjbJb6U
         IwGA==
X-Forwarded-Encrypted: i=1; AL+hErHWv8eio1lkESrWm1npUGvjg+cBOMpYz5ECgN0nr1ZstAnhhhcqeiFhWTCgjqSS3NZ+G+GjYcLsRP5+hag=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZcdS3nMkuYVDQN6OUJTOkMCt4exf4nc+e7OM103ta9mJuQMGG
	F4DnMKaKPh1Xca0WxdqeJMY4S235dTWum5wLNahMZ5hkG//v5GYicoYM
X-Gm-Gg: AZFdTZesJwZvfsMj0v7xXEH9QyjiJMBQPhhCzzLDaiwInezAPHuUwNfp7eecwBY08Xx
	SifQJs/B3EqImA71G2o6jn9EkcIePzDXZvqQ9+qluE3VFf1imkEodYm2Sbl7S14WMU6nDXyAbL/
	Ep21+D0G1GX2r2R4Am9jfX/vLZFVm5PAmUiMfb3R9Yniyq9aomyyXT6Wl7LXEZzBa6HnzD3O2bs
	cbBsrreQdo3o4fWse9M1tOJdahosXtP7oup8Q2seFS3thoNx2KEQIS+CeQd+yp85uvHKgU0+tw/
	NLdPXsATYTMIW/q8AFva+VQUvJ4bmTx70GnYQUA12VLrSRcY08cDHGcuSgvdxTQj6rn9veWpfe1
	4aBcUldVYdqnJD0rkPNYedtKirEQCiyJju7ZxK4L+cvahOUeJ0A2OcupKJcnetxc9kiozbtNEa1
	3VIl/RhBXAo8ytQmpwduMUmWYtQJRQXJclj6hGQf77/k0xM6E3en4VVYxvanmIsU5HCUfYZ7TyH
	lOX0NfysdAi03gjcPz0Lj0ZuYtkUie9iGDQIBVuLHnyy8lkxh6U5ih5R4ECPU2TjyYu95kCYJ6d
	eRH+SljHg1uZ1dFwSGoaqaJSbkMrhSRG1L/Z4/+FjBYt/gqm
X-Received: by 2002:a05:6000:e51:b0:4cb:7c18:892f with SMTP id ffacd0b85a97d-4ea7c851508mr426176f8f.15.1797374357253;
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm1327116f8f.33.2026.12.15.14.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 05/10] bcma: scan: Fix core revisions of 128 and above
Date: Tue, 15 Dec 2026 23:39:02 +0100
Message-ID: <20261215223908.177979-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 5bbc70dbdc47..8b00b0d142cf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -316,14 +316,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

