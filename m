Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232883;
	b=h+jLLX5+2EzezkyqVFJw5g3XKTXZeh2oQfh6URVHVqgJi/ro9wE1Rska41PJPdwlFCoq
	 VGPi9JR/KYIjZ8B0J0mRVurApLXQRM6O03xjLz5CyOPGtEy8N3gyv6eJ+0+attVbCx5DY
	 Ee2xHavglVEVyyb2gLPNGNahO69v5UIO0muCiK6f57Jc/uv27qwe5oZK8zffvY+AF5SWx
	 44afCk4Wmg50jPx7Xw17ls/UfMd2pLU/Dq/Dh5oiSyxl93IJmjJKW5P8T+Q4lUi1UDYAK
	 mzntOxnbCC9f4ikilTB6XkzRmhsADCifdcRU9mrrvKup9nr8GpjWdm4Beq8hKK45ADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
	b=nYTYz6FHZJSnqt9ycxxvvT3GBAR+GLqQgw8lkUDrp/9PD5Zyc6uCTvfeS63gStLEsGno
	 8VrSXZrG2m3rYED7M7wlzNEC8ltyaDb+849aFOjd0D8tMKS7PgoOW4zxMg4lCrLGZeOfL
	 ZpvV7iCCr5rj87bWVm8pDw9m60LKs2y0kGtm+tnj1w8WM4L7NDmJJt3LzrCf989Y7v/DH
	 ogbXcjLAHokXWqwfLlfvZiucLHSBjuIF7AbYcICl/3IPzSzTMRgPL38q2SHbNH3q1gwIk
	 mJfKd6Wb1lVAcYaLeMOYjJ6Z4P9pz1XQEbj2O+UDEkI/nxSWd2D2fy29sXnpATjubZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkms8ytH;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3552A606A690
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3552A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkms8ytH
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5b910c838so3833264c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232882; x=1796837682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
        b=rkms8ytHZM2xITmQXOX+KvJ6VI9puLlSCj5QTxIjSZntIIjQfUN09avIHZ8dyHJKTk
         lRffwTAWyGwzsiPPrLQRGFTPVxRK7BOltrfP04jHfo9Dgxrg3N/SQ8nAnfRH2TVLemn+
         F6n86VKkdMS3SlZCW16x9pphmFohcDO0UD2AaGixvy/nPAZdMzK7mhb5l0EoEZ7ZJIfH
         TAR359i9kJZ5+RSbP2V0/KTu+D6xaIrSrF/qYc/MF7Dp8iSnX9pCP1BCvy6IaBKwuqJ8
         Pd3VZ6slIox8VabPvlEa10h0RgW27tNy/PBFby/ffFCVKZhb9MRbLCeumYIFKZRHXAho
         +DPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232882; x=1796837682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnJjrRkQ/fgS2vNzpqJfXnoWRPEhhXSZvuS9RfBv2I=;
        b=AR4JTgd8ew+Gj9DZEBh4+6tLAffXHwMxhmKU03LOTGH3yGAEyudHK684/XZxMg7/va
         SWORoKblz8JnGbYcc/mS5X3ccQZ/Hn8/+EqycyStvXpfkdBgFi/FpvUuxaZ5CKNuuSCp
         t/L9Lo65Pvn2ohw32nR+pYNYDC0YmGSxYbEDOlZcncy342PtUIl71OCJm8ZyExFaIj62
         aPY7l19a3YYto8eS0THLqiEfM2XE0vGnDksEpkPZP15eICUlgRvPJV938WQv7g5P2Q0Q
         mNbdOs99XSXzpASXEfY+TRrpHTM6emOuIlZdXOiVRpkg3TZ27jIyXhiKnn7Ekm5RkKKF
         Zuag==
X-Forwarded-Encrypted: i=1; AL+hErG0i/ZODTX5RCKbsxK6k/DCIff/C2NzFtOX/515qoFjfyBx2nk1JmY/4Pgf5YKqzh/euCxXwch0HCzO6fA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xJma8jmcQFDe71JBPacaTs2kmNenV5cW0BLI5zyMXibILuKUP
	jcHAYrsvmtH9UQ3AOQ0FXXungP6a8kJDh2ttKiNh7f8xMs97jTna5//+
X-Gm-Gg: AZFdTZco3uqWMLVJUqdcbCa1AN/BVuFBW/3ilFMVfwWhHxH92Lddubd9hEVvt4t3hpc
	TbZuGKugZA3d3yor1g0cgCNPosezFc/n1121lvb9ISBZjXsCK4RIw3FFkA3injdBM7WwdZXJ0nc
	am9/pSPn42zhXbvxfYozAKF+djD9Us0SvCwpo/Empd/4ipewqJkPtG9H9ZEsgwNX0RVUONw7juS
	0fh/SQ28vOV5N523+fvukUUX5FUSarZVkna5kn6j40EzU3Gyklu1xmc1438ITl6iIeY+Io9Xydl
	KNJnFK6+niB4wYtfOGMfzqHPl7xAKLI+bYnlTLX8oevOCOmmEd1R3A3qWZzafxulkDCipM/BbJN
	OFcafXnE06i6FXN6ZZY0uhiqqI6u4VCw3lDbzBTyZYgwxf2GG0WC4/ggeK2LbMMIuvSk8wRH5JB
	Z/D3tHNUbllXuBHgVyFASPH+bE9/L90bfZouyNWeXyhKDbFI9EuomSRnpJVN7gvcqXXPsOSJVQN
	ahAiz9ruoT3ZuJ0un6fz/AHyiUiQD/7VUz6sH0UuBli6KtPkWKtHJhNlIZhXxf89g6jG9YcQEjR
	2irK9Qrrw3CnA6J1FQCpOGSgrOxSyxRxUX7ONWYMuleTvCs=
X-Received: by 2002:a05:7022:f902:10b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1b5c4727eadmr3756667c88.11.1796232881914;
        Wed, 02 Dec 2026 09:34:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm86452005c88.11.2026.12.02.09.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:34:41 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: rt1719: unregister the partner on remove
Date: Thu,  3 Dec 2026 00:34:36 +0700
Message-Id: <20261202173436.3634770-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

typec_unregister_port() does not unregister a partner registered by the
driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
live after remove() returns, and its handler can register a new partner
on the unregistered port.

Disable the IRQ and unregister the partner in remove().

Cc: stable@vger.kernel.org
Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Add Cc: stable (Heikki Krogerus).

 drivers/usb/typec/rt1719.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..18693cdc55d3 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -929,6 +929,10 @@ static void rt1719_remove(struct i2c_client *i2c)
 {
 	struct rt1719_data *data = i2c_get_clientdata(i2c);
 
+	/* The devm-managed IRQ is only freed after remove() returns */
+	disable_irq(i2c->irq);
+
+	typec_unregister_partner(data->partner);
 	typec_unregister_port(data->port);
 	usb_role_switch_put(data->role_sw);
 }
-- 
2.25.1

