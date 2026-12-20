Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769258;
	b=dtT/Z/R1jm5osfoN6E816M+4D1fAMpzM3Za1lhd9hwbKRKoDtyQBjQ0r+53wKC8aXf5V
	 sBjCuIGoi97pi20io2K8atAN9IEB9tjCQpMG98aDh9v7YeZbrTtBVH6ZLZzUnU+9Z87qq
	 Ur49k33LNIBOe9Qhm+lrUIi5R7Iab1Nks1Ws7se6MmMHPiIu33OEM6vF4zCisPGqVYn9J
	 VIRVDH2W2pGFn2lc1qG+cxmOjlVikAoEoDXb8kVAC2T+seEy0A7YUIJTGKVkQHEpn4G6W
	 AlNlXnJBe/UGXP7r+TLGwSaQQgtQpWVcT7c79j4iw2bO+XvnWu+k06/8O4zAVYsN5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
	b=U5VPsghZl7Yy6HP9u0DoG656+TGqkPROlkTdZH/oT1rVcaw4Y9PfZG86xNdHj08jJ/Dz
	 cLt/LqHLD/KXvyikWxmr2xY65JJl3+lQiHqDUnRzSJwZI0EOMaRIPguLVrXWKpgkl2H+6
	 ZLm6bJFPB61Ytp9Y2KuDWX8VoKTksnCpVzt+LOT72iNu+FFdbkg8awV5TLxp9DFvATfpA
	 e1BHTBe2Xz5rI5tiNL4ikKUzmDyH8sNEGyM/R9lGq4vFd/W4l8SN1h+FPUTsg0DMb2sMw
	 mYkoekYcONkq9b9i7loTUCCxv3wtd4gP9wO15k7DjiLu442kea/WkbX9wk90tTfAbJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnUOeMfR;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19559606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19559606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnUOeMfR
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so1098770e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769257; x=1798374057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
        b=SnUOeMfRK48qaITMqtJHacQuSdBk1LYBl80C4oltl2oV1KD3qleym4QFwU91W0Ry5m
         aPkc2Xo9Rp6LxkRv3sE8hkdPclSluU1Q6x8HlV7nUhN+V+atnlI/9s3w2gQnR5Ep9x00
         ntZkwjMdRT04HwYU0WJXdfSshGrhg5FdmJZHOcn6nz0bhrpUl/KjefhOU/uNBkRCAqYh
         uSeKHh5NPLXQ3Ax/jqx5NnB253Rxu3TJK4yvmoUnowhfF0mzgoLdKZ2eI+9lCpZlV8UX
         sHXOFUGyiBeS1SNZDLgpWfa150JpmhbBb5lW94OINdE5dL7WV7w+ZrgZ8JhLK8SxWsji
         P3HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769257; x=1798374057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
        b=tO2gIl+Qq4aMYJCq0Z/4F70SryTFgcVNqpAFL9AQd7iXYt9GAVinxpyxdzg0FPIY1K
         Rlsk5/vgCehJNfmEmLplw8LlbuC+Ip/5WTKYb+NI+WHt3y3AUY0m1+J0Uwk1g68y8/2q
         5iPHp3C0qNi7THGsnwq/ox8SkkXdMkrhF4aZ1gbpj2hCRrNdbYX0zg5rbNdcHUENkVZZ
         MbIkq1qBhcBwJWRXSd3izvrVJzx6dmdrsNcUiHx6C4yli8iSgvgZ47yOuTWm+4MQzBy+
         oq8EgP9Ci8NlGp2KCdlT2iFPfOVbBPNWy8RPCBhgLcfxpn8eTF2YoHJNaoTL6pIAKt+f
         mbGQ==
X-Forwarded-Encrypted: i=1; AL+hErF5aXN17UqNgikXG175LJBFp5FGzoC0Fz/1ZKK60rsAb8qauWXfbW7wD0CGZ1BpsovJYYEohe5IP3LYPno=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgOOZDOzguE3Mg8LaMIMQbbvDHqh72hbfn4Yfhs0nXcHaKmO9k
	enBlNrYTpDSnCHfKPUy4Ys70NeErHQb/cwO/cehDDtinA5TVl5p18MGy
X-Gm-Gg: AZFdTZedIew9XNcsrhwt6vkZh53gNYNoe0CYTX4KF14bc+BSe0UnWx/nfxFzVSvnv2b
	26+DTCh6XGTCRl3PYQM4x80CDb2gqF21A3o5AykXgOYJO4DQshW3CwHkz39VM6OwMqVizcJ77Yo
	z9yoK0HEpN3F5evf4alQNogBevJefiTMRy7d6OQRHxxXLMoJYaENnhrQ2nCpDITdbw7kneMzBmU
	rSU+XxOLiU70TGFj41qUGZf4yRmUnxdZFYZRiaBuvi+VmHZaMAxxTJKqrtv+DsuFsYp9gpcg0Hg
	K0VKI1CxQThhpxZVFwjL5TnPMq/1lZsTxGMyJlOAYR1h5i/Of/iI4FFno1h7mD1MAFLJ3RNPS1+
	x13ShYgh9v5orV8+hhm6/VYhro/hWR14fnYmNWM1kvDQlRjnJYG8/YLb5eRrpM5GGBt7KNwGv/Q
	xyZPrO26e5IkZA7f7ba2P9xOd09LD4C7+2GkvAr94PPk7BviPfVwI6reHnThV/LTleXqVk66/tS
	O31ra27M69UWIzrB/20ggcVxSD8Ux3CLd/eh+iIYA1cox0lDs5wC8ODqp8rNxm7gRl6hJOwpO1v
	DEp4xatmuWkwpolElR3GBlTGd6subTbNwS6l5BcFDKdSbtD9gNdf2XjXLoSWakEzXEWdNrsi8OY
	1NSiTHmXWOFUmAlaVrPz6fjPzKDou3bDUsb7azqotz8Wts3umfe4PIWqtFs2Ov0/fvbiDQ6Fdsu
	tz2vLrg9b1JHHPYNYF8s4RMA==
X-Received: by 2002:a05:6122:4013:b0:5f0:4690:dcd7 with SMTP id 71dfb90a1353d-5f1d9b1663cmr920159e0c.3.1797769255959;
        Sun, 20 Dec 2026 04:20:55 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9052a10sm1038840e0c.16.2026.12.20.04.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:20:55 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com,
	ranjan.kumar@broadcom.com,
	James.Bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] scsi: mpt3sas: handle non-EAGAIN errors in mpt3sas_base_attach()
Date: Sun, 20 Dec 2026 12:20:40 +0000
Message-ID: <20261220122040.3989-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In mpt3sas_base_attach(), the error check 'if (r) goto out_free_resources;'
is nested inside 'if (r == -EAGAIN)'. If the first call to
_base_make_ioc_operational() fails with any error other than -EAGAIN
(such as -EIO from _base_send_ioc_init() or -EFAULT from
_base_event_notification()), the error is silently ignored and
mpt3sas_base_attach() returns 0 with a non-operational controller.

Move 'if (r) goto out_free_resources;' outside the -EAGAIN retry block so
all failure return codes from _base_make_ioc_operational() are handled.

Fixes: 19a622c39a9d ("scsi: mpt3sas: Handle firmware faults during first half of IOC init")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/scsi/mpt3sas/mpt3sas_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -8666,11 +8666,10 @@
 		}
 	}
 	r = _base_make_ioc_operational(ioc);
-	if (r == -EAGAIN) {
+	if (r == -EAGAIN)
 		r = _base_make_ioc_operational(ioc);
-		if (r)
-			goto out_free_resources;
-	}
+	if (r)
+		goto out_free_resources;
 
 	/*
 	 * Copy current copy of IOCFacts in prev_fw_facts
-- 
2.43.0
