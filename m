Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682921;
	b=1/rfcJKcmiW2+WlsuEfsKfAW33G4wSGRx0TXsTbAhgS1xRDcZEJ6QCSJVQa7f9fuO4p3
	 WU5quqi/Hm9hisAlyEwC9Hcnfv3ZP1XFUFR1ugY8JotveF9CNy5ns6dXtKCTmKeQI9jlp
	 L/3gF4d4Y2GsNm9JZLgwgYLlzzsiUnJOMogcPh61Izjmpo/jkS92dHnRaD0ur+iwt/pPr
	 eQD9e8U7sR3w7pgTjXClsG1Sib6sJ9K+pnBEalaRbB8yqs9Y0pLyLr8Dw1kwspgYnUl6N
	 DmVy8IXE3m4fyEjGbCMdNw+Vb3aRVGylMP7nJkTl9B65qBewj5l6tl1CNDJ7BmrfT1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
	b=q2Y8iO5hJ1L5JxEnrxDBe7KrJyOjln5Y7dmYGmqtkTnkXanlLoVOme7o+QDeZI9QYXnd
	 U0vxec61zgQGCtxiyNAIqyBJ0QZuUhJB6GlYbVH4QNjRY2EfzCd5V7KjmcgGAfdrWQaCM
	 l43Mfhgqe1wLQ4erJ43PtZfKJHBouC7tn76BW23d7WO6amLbvEr/5Zo6sntC7Bx4/0gev
	 QXPtk/SPeqBPyHXhtqL2bmPHHjhjjLYKEpGlSiDWtxjzEfaP0Gto5uiBuPHGuAk1EUoIQ
	 44ceNcOtgnJLbLvWna+KCIrhxwC2uXNMFdLlUqTuxL3B8BRkU046XA9gblMYmdvs0Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C99606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so19907455e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682919; x=1798287719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=KjIiPwvUgqdU2YhtXpl06uRwhAK6LGNoaxUCGQVVNs1943yuZg6odXaXty2H2y+ssG
         cWN8KxqDFLYbthKgaf4yJUrB8mkztxfUOU7E3uUXe15HnKzRmuNpCenhYvLkOT4iTeVP
         wK/RF+4BOds1ynKkpra8a0yO3AE85ZWat8gKMHVlMZ4arHoLmtvGFsoJpdS0bUA27KKZ
         zP+x4W8QmaVC/pcpV9nGcYBJdYa8f1PXglKdbEo4pSO0gLvzepuGiH1oop3SsuX2mkFv
         rcInW2FocjhKH9yQI/xiQg2sboOQHzM0NjP7uaWbrSojG+ZVTL/NIiHtyBw1kXdQmEj5
         TYSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682919; x=1798287719;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=VKNUt3VQ4F7L418RqJhl1G8RNst3OZjIAcFUcSOPbIM7UQD/+oWJFceHSgcv5w5zgD
         hAmHAnKNJfkXcYHlmhTf8vaAxOoOEw2+5VDHWXQ3n5rYGLqTT0bcMDlw+5zkPh/mY+ET
         lMuSGRYFS8gA+K1rdgtuMPrV9AEy4AUprjY7LcJpC3g6pQsNsU6x4aP8ZLnA9fbJ/uoT
         BHkFTVnplus+5hZzuAFX/wbnslrcrmOYyl3rqCDDfUP0cAeyzlnP4O1e9CYP+QFLBBox
         6xNqQ2jsQ7pZeGSlMj+xJK/lBa0haSkkfPkzV6asGsBJfuiaLX7jVeNNjc25YNkvW/s2
         TAHQ==
X-Forwarded-Encrypted: i=1; AL+hErEdrxxGBwkv39YZcKM/B2FbafYJm/UqiAUu2J4n61lipYewFTeAg1msnXkR2R7LihZBZj3uVoNjNeB6uFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrFBXAkt3euu1GDp/ZlgJ8hWvhf2K2WTAuzWRhy+Xg//uuGYvJ
	OUs/LTSL28Xnuszl8rpPTGWX98n5yO+z74TumQA6X9+lzorjemApS10=
X-Gm-Gg: AZFdTZcb6aWp04JkR88zmsHqjPsnuZR6+JTJaHIlmaE6melYa4g91jU4A2AqWps6RWS
	pJxSAkcM4Xf2a6yApWpxLazdl0U0KR1TBmDW1NZIUHQdhbCEskoVXTNvBCi+0KKRnJjxScK261J
	VpT5tr2jI85iVrHjTl7+y9PlxiKmyTFB5rWyYrc4vHg4uNbuOZ/vkVdNbPv/KRIqWR5AwTqf4V6
	xRBpV+OxNx+164pAm6+zsYKEAD/UlG35PTXQcWrXklZZF2e2pzTh2+etSH97doJsJFyTT8YYfin
	it9NYHRVHVPnhNOfgvE/K2gK+gzXuVyFVDdwguP65yExc33Mob7yjWV10qYGSs2PDdYUxInFDyh
	zvni8fj2Bo50D+0eEkCBXsa/IyKhh0BJqg0oBW0Pzu6a58tHlZjlnSaPY1TmBxmqJV4avTXqvfI
	0hulGtfGt83OnAOyYis7pB4tV+8t7DUxdbAPjqBzrSXptGaY2DDnXnp8qQgzDQkJ3oxNeTksgEk
	bFWCzNBaQHuQ9pgNwtzivVGPIhE0guxaeNxDE4/+TSzmA52c3ROrPhH7rwNQlOey2XW6EWGp7aT
	81g18hrBjv+bgPd7RKATOUSQlFTK5DyYGYGCf8YlmhBRiQmhcvOjHbpSNXVy3uJpUT9z8Ouxphe
	rW0sYAYalG+twhBwk5PM2f5/N3Z4VtyZhFoAP2+4zscUqmhh+fpOnvG7/I5ujl0r/Xg==
X-Received: by 2002:a05:600c:3e8c:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bdb24eda83mr24313515e9.2.1797682919252;
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 4/7] wifi: ath9k: name the register multi-read limit
Date: Sat, 19 Dec 2026 14:21:42 +0200
Message-ID: <20261219122145.2089392-5-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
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

ath9k_multi_regread() converts the addresses and the results through
fixed 8-entry arrays and does not check the count it is given.

Define ATH9K_MULTI_READ_MAX, size the arrays with it and use it in
ath9k_hw_usb_gen_fill_eeprom(). A larger count warns once and fails
the read instead of writing past the arrays.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/eeprom.c       | 6 +++---
 drivers/net/wireless/ath/ath9k/htc_drv_init.c | 7 +++++--
 drivers/net/wireless/ath/ath9k/hw.h           | 2 ++
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/eeprom.c b/drivers/net/wireless/ath/ath9k/eeprom.c
index 6bf86d017c13..35c34605a5e8 100644
--- a/drivers/net/wireless/ath/ath9k/eeprom.c
+++ b/drivers/net/wireless/ath/ath9k/eeprom.c
@@ -80,14 +80,14 @@ bool ath9k_hw_usb_gen_fill_eeprom(struct ath_hw *ah, u16 *eep_data,
 				  int eep_start_loc, int size)
 {
 	int i = 0, j, addr;
-	u32 addrdata[8];
-	u32 data[8];
+	u32 addrdata[ATH9K_MULTI_READ_MAX];
+	u32 data[ATH9K_MULTI_READ_MAX];
 
 	for (addr = 0; addr < size; addr++) {
 		addrdata[i] = AR5416_EEPROM_OFFSET +
 			((addr + eep_start_loc) << AR5416_EEPROM_S);
 		i++;
-		if (i == 8) {
+		if (i == ATH9K_MULTI_READ_MAX) {
 			if (REG_READ_MULTI(ah, addrdata, data, i))
 				return false;
 
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_init.c b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
index 500cdc91ad0e..71458fb56380 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_init.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
@@ -258,10 +258,13 @@ static int ath9k_multi_regread(void *hw_priv, u32 *addr,
 	struct ath_hw *ah = hw_priv;
 	struct ath_common *common = ath9k_hw_common(ah);
 	struct ath9k_htc_priv *priv = common->priv;
-	__be32 tmpaddr[8];
-	__be32 tmpval[8];
+	__be32 tmpaddr[ATH9K_MULTI_READ_MAX];
+	__be32 tmpval[ATH9K_MULTI_READ_MAX];
 	int i, ret;
 
+	if (WARN_ON_ONCE(count > ATH9K_MULTI_READ_MAX))
+		return -EINVAL;
+
 	for (i = 0; i < count; i++) {
 		tmpaddr[i] = cpu_to_be32(addr[i]);
 	}
diff --git a/drivers/net/wireless/ath/ath9k/hw.h b/drivers/net/wireless/ath/ath9k/hw.h
index 983146208f26..e70e66407fc4 100644
--- a/drivers/net/wireless/ath/ath9k/hw.h
+++ b/drivers/net/wireless/ath/ath9k/hw.h
@@ -83,6 +83,8 @@
 #define REG_READ(_ah, _reg) \
 	(_ah)->reg_ops.read((_ah), (_reg))
 
+#define ATH9K_MULTI_READ_MAX	8
+
 #define REG_READ_MULTI(_ah, _addr, _val, _cnt)		\
 	(_ah)->reg_ops.multi_read((_ah), (_addr), (_val), (_cnt))
 
-- 
2.56.1

