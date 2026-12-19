Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715850;
	b=Bgiw8kAk4Iga7lmIrcvZz4Dd3NLi/PHyow5hytXBHdRhT5XwYR0f8PvFb42tgltAwdvJ
	 eVlHZC+VYQJxMkEK9DLygEdmFKbDQ87ADos2KXP4f6tYz3E8vWGi3q80dWCfWKh92lOyG
	 WyfoX0SP30Z8VUd3YO+AJgwrAQ5r1cmn4TC95ejmk65STSP4FZIta3MmzIT0XrCR1SE/c
	 tASAnY93lUjrX5HY6Mp+cgepReWzvMbTVPhA/mA4roORE+RBrhuQM64NUiMD/bFSDViSm
	 SP+eCi6821/WOFPbBooRlhoH/o1WPj4HTAXMcxuczd4+aS0j6YMKAGQkBj9uSb83HeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
	b=wH1pJ0n/mBqUy2ExA56EEhT1kKWvcyO5OAtL1WerkFUbdHUmBDI7kfSyS89lX6byIJHJ
	 8oVdLYMXQdgmi1Kj++eHx3tXiK5yUsLrfOdipNFN0gF3BLjI3TTo6MXGEPUqmiRXuK+fZ
	 ljN5ODs0Otwvobkpq0FYeNFlP5H67FVUkYg3x9CvGAkZVRXsrusfDkSqibZw3ucwgU/h9
	 faw9wavdyr7Ndd3KMsxx1OyrPNFwqt7Ptr+HyAMT1voyJ14CGPMKTSBjtRohMc/m2pLcR
	 Q2rRR37EJEvS5/rWIO+V0oQrG7su4kkbbDP83uViJGLhgX0GSiBLUmnZ/yW86tJq7Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmBFB7w5;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47FF606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmBFB7w5
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so1413049e0c.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715849; x=1798320649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
        b=lmBFB7w5ziufMfdnyyWx+UClYrdHjzy6J7h5I6UokR+hEZmnrR3TUcBVzF5HeyFT51
         oAtf0hZpTrf8M2WvP8trEei/FPObb/G6xPrWFuCJoGIJO4GmdKrZ+Jn9tPHYlbaUeEsd
         usgzMG0uBZmMTCmPuLy5y3Z50oBOa4D3tOxyiJKgYzwUt7ZgMZAxizeUchc8ti0FGCPc
         gIDQg+P1lgPccgXOEMIttEK+gd5uDMSh73n3jpTZWYUBjw1Ipo20fpVGVY16DFY1VRct
         AQrcAcxdw9n76Hxjvy9dgSnvN6W4NV5bn2X83dz85rtoRdmjg0X8SMCcQh7PhjI+6qwV
         lvPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715849; x=1798320649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
        b=L9bKZd2fYsoz5RmZU1P/1CLkpdT0tkkjOCOq8IWYcUAehfay12GEVmhRbBpWa5RJVg
         8d4q0TItegXnBAAG4+X/b50h/BYjouIV5+QoIFVXZbcdu44pPIJWeMZbZwy3+m8CSL0d
         wf7w3S6V0no1mpRCLO/i9DQ1gNkJshlDf78ZWiRGYiaZG1g1nMDbDhSQ1NsbdTCiMpyE
         N7r27Bh1UF9tFOOX+1YibHrr/SybLHT/wp03r7EtbHc95kBuzPWj9DA8Hc+e14nxsVoD
         qkSVIU/HUMvgSN2iT2C46HA0KHmxevDCRe9pu/apuEuHUsET00tLfWsmkolmpUPBenhc
         9EYw==
X-Forwarded-Encrypted: i=1; AL+hErFqeJ2xaA8FS4VGLUa1cAWnVg+Uf+1g1HLpwV4rmallPHbjZwrvheaUBRlWafc39u8tPaduUote70FQfnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcSiLRYTrpDbh2xv9BhURTPJ9yEYNFWlBI41VAue1g4QpZIldf
	2Al2EdNFb8dfPZNVOk06usKkeXrugyw856F+z560kG09+y2wFGV9Iz6R
X-Gm-Gg: AZFdTZeV+dsqT+7UbrrjO7B4ygOQhHulwQa3bxPj1B5h0to4d2SaKyvDBfle5P+iUwq
	TiQv5KReI86q3DJouWin9eTAMcjjDKlf6mKhHzsRkhRJudeSc+9KHvnKjqMXZTl2w3zqPDwBv/Q
	yBPIg9GL3Ay0nWDsILk+sztPDM0cG6oBNeI/TM/EtuBraswIH7MFH7t8xreY13l1gTb42UQj/+f
	UJCtbU0qvQZqQaXO/esPxOLeiySUbBK/IJcDblRIZZRmVhPIwRALDVW6SKlJTF0/+hC7EWDD2Z5
	Mxr8eklv46YKBQuMX6sOmbFcXzTMXeY/sHrglx/blLdYI40/G5QL8fxJQJYiq2CyKVx+cEmAwI5
	8/+To+pPhKPiIcPU1yDzI/UhfrqR3US6cXRbhvphxmK/ENW/GawZM7CgQoWBEJiUw0UnIw6JA3X
	bY2RfiNZMpW7iAh9LixHg5gWQ7q3fa7sQfUSzb1S8llX52kf+Srz79aB8UuYPoJ0LAKRZK3p9sP
	FXmKh7YJCBo86X3V+TGTsw6z9mCMP1o/013qbQdtoPFlZV4uj/TGCq5nt1j9xMrMCHF/F8JxgUc
	udr6u7ucQRw4/krFsr70W4FlDLay7bwNYWaubud9LjldMmBjsooGYpqZQLlHe4hg8jpu31VZOuJ
	/3DwgFQPu6U/J0cDS46lnpTOXD0QoXgZaHjRP8d8E0x+G9KBNV5F0fpMj3JHLdcHGXWb4x4pFOZ
	lOKA==
X-Received: by 2002:a05:6122:2891:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1d89947cfmr880752e0c.22.1797715848592;
        Sat, 19 Dec 2026 13:30:48 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d90529c0sm624959e0c.17.2026.12.19.13.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:48 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] media: dvb-core: clear dvb_minors and drop refcount on registration error
Date: Sat, 19 Dec 2026 21:30:41 +0000
Message-ID: <20261219213041.21930-1-davemadmaxxx@gmail.com>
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

In dvb_register_device(), dvb_minors[minor] is published via
dvb_device_get(dvbdev) before dvb_register_media_device() and
device_create() are called. If either call fails, both error paths free
dvbdev directly with kfree() without clearing dvb_minors[minor] under
minor_rwsem or releasing the kref references.

This leaves a dangling pointer in dvb_minors[minor] that dvb_device_open()
can later dereference (use-after-free), and can also free dvbdev while a
concurrent opener holds a reference.

Clear dvb_minors[minor] under minor_rwsem and release both references via
dvb_device_put() instead of calling kfree() directly, matching the
teardown pattern in dvb_remove_device() and dvb_unregister_device().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 drivers/media/dvb-core/dvbdev.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvbdev.c
index d753d329..44a57f85 100644
--- a/drivers/media/dvb-core/dvbdev.c
+++ b/drivers/media/dvb-core/dvbdev.c
@@ -556,9 +556,13 @@ int dvb_register_device(struct dvb_adapter *adap, struct dvb_device **pdvbdev,
 			kfree(dvbdevfops);
 			kfree(new_node);
 		}
+		down_write(&minor_rwsem);
+		dvb_minors[minor] = NULL;
+		dvb_device_put(dvbdev);
+		up_write(&minor_rwsem);
 		dvb_media_device_free(dvbdev);
 		list_del(&dvbdev->list_head);
-		kfree(dvbdev);
+		dvb_device_put(dvbdev);
 		*pdvbdev = NULL;
 		mutex_unlock(&dvbdev_register_lock);
 		return ret;
@@ -575,9 +579,13 @@ int dvb_register_device(struct dvb_adapter *adap, struct dvb_device **pdvbdev,
 			kfree(dvbdevfops);
 			kfree(new_node);
 		}
+		down_write(&minor_rwsem);
+		dvb_minors[minor] = NULL;
+		dvb_device_put(dvbdev);
+		up_write(&minor_rwsem);
 		dvb_media_device_free(dvbdev);
 		list_del(&dvbdev->list_head);
-		kfree(dvbdev);
+		dvb_device_put(dvbdev);
 		*pdvbdev = NULL;
 		mutex_unlock(&dvbdev_register_lock);
 		return PTR_ERR(clsdev);
-- 
2.39.5
