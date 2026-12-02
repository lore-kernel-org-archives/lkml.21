Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=ystUpBc/Y8pLJkl8sbARniKRFH/59nC/VlTnOCeRI/vArzUFeJeZCuL9eGjnLoW2t36g
	 9kjjT4iGvi8v182NAlN4hrETGGNuAP05aadV2x5xExMVwuCUsCPkOwkSFPFkpdnOvNr+n
	 8kz5TAVtn/rJebRSOPJIIY8zQR1t6n7BgzgIpwo8w667592pNCprMq0n90SP8paOhBIXE
	 de2d7wcAvtDNq2QmJT/l2EQH98pQEYCMyErg4KlRkmeo6RKo2zhdWD3fcDeLci1Y8XLr0
	 rdWkr7mSX9/flw9mxli8WgV4C/0YdOg/XjDQvxacM9BOryV4lc0rORkHhB2DSNOkCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
	b=nDnUVH38AFZmxQWagxdlMxgnH3jFHly+iG8wEdH8Xy6HOnjYdd81iRmpvP8VfqW296Hv
	 3vkiemeJ7n7agB5pfVG6/Q8+Pg8Dm0ujqH1Cjbe0dIZbmc1kDsUJv4yOTZBGCvcSgNaCZ
	 cG0MDTnVaPxH9FSkRdgADOEgzy4nqgtAsZvKaEMy715gejdJoo0Y12QPb3FqcdWlhA8wT
	 UcZZXE2peNWmSG6SZH7CDxfOnGpSvqa3SjBmYpOWKytotd12Ma/ZWAphDesQJsSD6Vdqx
	 24FdnV6w8EB26vQ6cdObtCRWRm9Pk/szJRfe5qhI9sMWH9LqCFKHx6OeCRv7APjLrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CA4606A691
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CA4606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117820015e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=frQ6rybJMPHDoaay0CTL3Fcysi7l9J/chTddTAWpwHG6my/uc1p6Q0YVsyafGKMJl7
         mfVa6IJiH81bnD6f/06UmtatIBx+WhgK0BOR7rNk6L9XJFW8/AUlVRMc6WKj8PuhGXxF
         dtL0po+mWHj6m+XxNYK1x6zbN7iZJxm6+/9z0FzHzjzx+glHHorNQfed0sHDVoHBGb9n
         X/GHNW8LPqjEmFn+DvgJzS+BlDdmrasWVlmES+l2T94Dalsdcp4w54ZHtgCbb16wIJwt
         9MHRH3fJgkt75rHejWZ70NNlOdarTGDbOSdHPHvx4LdMj/a36zocZQWlcNqZxCftO5SN
         XLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=zW/Ip9ZiBvC/8aogZ6Nhh2Ry/3rWcXyDRSe9tnEvt2c4oyTLcGNWhKc0l8uzhVlpEi
         9jI3nP7khe2/5uH1jSs/qLL/UfU3SSwgMTeAfDgI3UQp0a8D8u20Qfd6Ah9wRqy3RFOM
         Nzzm38Ndmb8ew21NC1NfJ1Fy2Gk4x/J/l/BBSxSQcCRlxtj+s0DspOpOiGbJ7O/SQd68
         qFH1lYCqCgywISDTLZeK1YUYTe5X2XvHi+RqoffGNKdOE7wZtgHoiU32vizC5+5+lgJn
         QZOMX+/3frOCunH0IXSZalNXpPpfIXr1zdjiQpJ06kBBrTndUCYagOh2VgFrh6MDsHVV
         9jxA==
X-Forwarded-Encrypted: i=1; AL+hErFFx0eRpK49UvYMxyUYx2faT1GRADcYCw8rEVSotDUDUbEYja4aPVOdjskW4MGBwHmQ2ICTXQmfCYE2kmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AWev/umTHuA5vCLIp3xzDSjsQKxTQojmu+dVGGgLgGgUOSWzB
	QFPRXoG0pW+SR4unHyQ8bfugtpRo0G6zfO8vDRhkspi1Q+xkLq07tH+MjmF3/7cnXiY=
X-Gm-Gg: AZFdTZdh5YWiPWrzb1Vfvv3K3W5MY5psZ2PAc5cyEun9WYvbXmqkmuXilA7qzlO7L99
	DVpAHR0tQa5PkLCPb6l8omoZOHSSk7o2QSuUVauONRHTLJuAZWGGhXXlW6pSOm/Ap1mKulFvQjv
	wHpvIpkmnkh8Z7UGM6CW+sMCRbufoJKeFC51Pjk3IrJ90BxkelSo+PFY43SVaa6KGdWShmx5jOd
	+5gn2zfCHUe90Vy+erzVYHWStFCuSunFAJ4OuJmrBnBPTGUtWRY211JhI4hoK2J4Xlg6rf6eSfw
	SHCZGnkUrZEJ9jihR/czMMuRsmBC6A20cLENKNrnOMgpfNKsWXqADikdzAz1WuE4ydiNS7/s/7u
	lXft+wtlfEury4lT/wetAAV58Pcoy2FQvzcFInur8aGrgoEHH4WnDkJ3puxt3XY7JsqJD3GAlCs
	5tQjDWr7zcHRcqvFU1PGJw9V+dMDlvPiLQ4j30FrYwOl5puARtCEPp9JqyNJlTCSc9EIEYS5oJI
	d2jeycMY3W5YOq4Y4ygxfxBPvU2TKgyuIEK19OV6Ku4H37IT3jZISsqMWNOG8rFAwuIRckRngvU
	jlSE8yoJiUBFpYyCAwxrXu2Iu8PkfKkGWHdq/vCGssVqz3vhhx9vomUAw43BFgNpwjDlJotTuRB
	dzLAiOV9uE8ZJk1rnP+amfIGYs/duSi8BleS8Y6ufnq06NWlK8tdY4VmqHcaC488FWvUTv+kj+d
	1ZLs+GoL2tMwm4asU6SEqFx99oBVvRiR+Gg7HLC9o0PJy0CQN7ClaseusEv/lEXqSCIg==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr738466395e9.27.1796207673688;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm73265733f8f.56.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Wed,  2 Dec 2026 11:34:21 +0100
Message-ID: <20261202103431.3727508-3-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.1

