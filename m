Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005973;
	b=RR8+Q7WDtZ+AAnW3F63LDOyQ2W57OUCE/GgM7hSwpSmDgsairx8If/NL5s4xr298DOm2
	 YkAbme7qLeZvlNIfAANFu+c8LT3XYJFCryhQMCZXM/5RSiYeqhWe10NJsvdJGShhu+CIU
	 EV2kT5Gb3beOIEWUnBlwddOXpP+F+3UaIoqCILRs2HY9EDT76OOzBVS49U8lfm7hj4Udy
	 JjCDNdJ2T3WRjnv/mC6C2JNjvSAhkl+FiBaDeUdkoP3PYYj/XMPqe7+ZcpZlrISzb6+Ae
	 hVIJk9SJbNhmRktmWzsoPZ2nKRbp4ULX+u/B3/YOeFq7bUOYpdZx8lauBfcDDYNBrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
	b=O2aBwAMm6JC8AuovFLQxCZyMAZvgpA8bbj+BlgDNNbl69Revac2pQ9W1dyUSQGhc+Tg4
	 YuHJVZh/JJrVh/121yDyXQ3lQKIX8M1QFQHhEzC/dbmwm7gfVpOE+8+ApA9njfrxe7Y8i
	 14M+l0jJPp/gA3bv9/Kwc988fO8tzVspDym0tsGlIeSSVbkxhIeFDGoP/o/fBQTHCkrCQ
	 TFotaSxiv3ihS/TgfSldgYtlIz5NX0at4O5JwB2N1DG0i/Bh+UQlSSnaO7bpV13Jg/+X1
	 e4BO4ljtRq6nNicytz4KSeUeXFxpHu2cN+qi/S/yDbvQrvZpUUaA4jLwVzbPD6Iar+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D9roaGg/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94616606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94616606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9roaGg/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so596937f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005972; x=1797610772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=D9roaGg/sPxqsPYImcsQhtguU8+/2PWJPxK3rr0FZSJjsIqhWs7RjSRaSaskurc0c3
         Kd6z/h1bq+NkHamdRTETmZvOrFeYiCilwAazpf1mWxwlYZiZneZmxNirnRI+hhdK3c2+
         TTiKe0MDTp2p9WviB7+UDfvL18JoiJzS/s39HPPZrbTtO4I7zlhX3Nw8BNxSf98GFt/l
         D4hEyad4qGWVb6wAZ+Lxjj2kuMPKlgbilKLqW4wYlLARJWH7sA5D/bd3YmPnW4pTa27u
         hG2kmLd7+K7tq22vFJkknZ1bU/mhN8IXfrrxZB/1ok7Tt19kswXGZo1FFunOW7rZj5pZ
         FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005972; x=1797610772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=KMVkkAxW3OZUNV4Ksc1+wpWhuSsgZH32/bsw4tpkwF8Acq60xnPLzSltIOJL6Z3KHH
         iURPu+RsIWnW3OHHK+ERLU8BC8DmKxaMfFQuP/h9gy8BTMe2UF0J3AsZ0wkijhV6dVcB
         akbrWAFuhy990u84dom3dxYJDIuQvPkdrmAj1jCWsM5sSqvTa6y7nEWtWLx5rm2bkRfu
         kw9oBstv3aNreG8N1Qb0lD+cATTGYPYdXsM+SpMhWBy9oaO64mCyWsyVVuZIT4sV/eU3
         4mTaw++ETYNfXvn5K2fMPtAyP+9bwlWjdbXRl/Z6YFTHKHgmEz+BwSl7BXYfuBoYMuy2
         kJoA==
X-Forwarded-Encrypted: i=1; AL+hErHRXRaCRCM/uHBW598QpeDogxRxKijDdfiI6P2vbpVdrwNZbecwE+bGYWr+vXUh38fX5UVryWP7ya3Ruh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QZJrZ5TCpUIWP6oimP+7mSGsG1XEWlsFQ5xqisNSFUy7xs9Ht
	iE2OSeuYyycDprSeNBGhyw9z20bQblVdwxTS9Ws0c6yEedpw9DnK3DD7
X-Gm-Gg: AZFdTZcFZwFhJYEoYqSZkr/Q9DDXXkRDjcgySHCa4O9pvftbGD5W2HjGLuITV/kVPmp
	yW4ag6FZdjOtRVcd7oM+xfx+FcprzxFSo7674Xowh10u9GntDvfc7urQPEB9Niz6WvM7WiEjMTx
	Q7K3BViZziYtW+3jTueol44wEnSrlj0rHTglB03+Iqie2vHhE343mBgpypjmfbRSbLsiwIPsdLw
	sd3A97mvyzKl3CdP4cKzQlLYd0+gWfRs6Nu9T7cQxAjFuiooNgR7KcuFqR/mk/l1Y79ueRyal5w
	p9CuJJfCB8ho6uy3opKIylIsRxmitcbHzO525Ph0T/sKpzhVrGEn7go702PteumiMMX7BwgXmUp
	Ou76R1nO9WhGL4UkzN+MKcQXt74z87a04YlPc/t91tHyOzsUkffnwYpoKwl0H+wZyH61pmGJIrU
	npd6A66GYiC2rWHoJObgV0cSzGyh4N1QSdx+1WhHePikvZwxMhPOt7nCr3gV1wSMqKP77F+9VO9
	coj3Kb5iJNeYTkF7dVttRp+RPeDpje2H/lqyxEsu179Sp4j7bilwat7k70SeDbSgy7bf7e64vRB
	jutxsi+FDbLoFbBnH6FKqunb4x/n7krnA6BFy5rgFWyOsYv8QBytW50GGdXdCkLwHY4UjmgCDg=
	=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr61709395e9.29.1797005971855;
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm83398405e9.3.2026.12.11.08.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Fri, 11 Dec 2026 18:16:07 +0200
Message-ID: <20261211161608.1773-7-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 74b7babe5d73..3205e5d53c10 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -472,6 +473,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
-- 
2.43.0

