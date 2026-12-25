Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194534;
	b=jk6X6DFmJwK+WT2qcEsiZ5l+GITlg4Da9NoChCIyrqeHMOhLTAU4XiVcvbcvlhLT81bg
	 6Qgzi07uQK3z/PMhWXGudJ6AclbrjNI1Mqh9qkFyZlaXduxlFqtOV36M/F6q8brN+Sc/L
	 VfrKuBehYcAMVDxBt9W/qzFAZ+UGH4q2t4G7X/W3OTXWYweUsEUlBEWHHM+V8HZgr6QKi
	 oqLDhN48gDTDaKIW4ZdCGyAcuH2Lv6mq4SQRWVENXdjCm2rLuVyB4f4dfl6Yy/ylFs9dI
	 tZYAP5v+G8dNtkbtGRJKFCBIrlvmh7MP8+hbgKnQvf/T9GgUzuPgwEYfvm4V7VQambA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
	b=R8l5UTQjT9I4zchdaRmdOX4FcRKnfxUKipO1QAFoiuZbzFADE2JNOazcDTpJX+Ufc2Ff
	 gdJOvmRFZwU1rfbaFabr7qk5M/kt0ElkVEHI+YbKvZc26oRXssCKJEYUE2b+yX9dIerwP
	 Qy2TVX294pqC0eBBsZBr0mrGF10GYLZtD0EsI+rHwGclp7gO3jrbppuuVUW6EuD5UN5oN
	 aFUW8kef04xAeuXZb1rz3/g6BBy1DHcB46DkThswvXZIjgHEi5ztdOqsPA2hobInlKtmM
	 3tl8eTrl7tsPgXfrKBaNLSqb4zFgHufyMTRsT9L+sykqj2eyxP+K62j9lreoEwrz9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=amoVExJF;
	arc=none smtp.remote-ip=74.125.224.97
Received: from mail-yx1-f97.google.com (mail-yx1-f97.google.com [74.125.224.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BA3606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BA3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=amoVExJF
Received: by mail-yx1-f97.google.com with SMTP id 956f58d0204a3-6820cdfc952so3160989d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194533; x=1798799333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
        b=L/Hch2ocotwBRkBPIzL8ewRQMtXkc30/ieM3AwvI4MbtDUEhul1Jx/HLGrS+MFjtL9
         MYU+iIvz83qRkpREyjH0w+IPmtcZ32Br3EJ3EGJwX1xJPj2UxKCzsuDjUSeKUQmjBtHf
         m2nggSavcAyvkgSw+U+6F0Y9majRIE820mDaoRO8yjMomr5srfQzLnoM3PgJfFJMOwqH
         4XjA+kLglHdpxz0jSi60lf2YMU4fHOFlb1az1K52sK9MHikOA17SdQVugBAPthFLkaxj
         iPtXK+pbiCwEFDIK5MVhENSo5g9vbgp9Zq/+D3fJax4b/IOz7AhQcP0YpsG0Pjd7vntM
         WzUA==
X-Forwarded-Encrypted: i=1; AL+hErHnc7TSfEuQ50Jn0+b1BylZ052isGqxvMh1cBJcboVqztsJo/seFDEgRGWVXUc5VadcK6/6fcqLe9F0Vkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFBPg2mNqpC1jou7v9yk1w9JP7he6z25rJqIBsSsPZoUCFipuP
	txPB91Hchqj6La4l+aKDIzNashoVDd3PXws7ltXPrgLuI50ZnE7p8lA2pcvdWX+gS5Kxe0V7Lra
	xFxcoGLASOu23L+Wl4hbP/5NFwvh+2p9b1/IYc5k53W/H470/a9AUK7/Ktqo8Ae9ACCuF0W0SuH
	kWbKGCpvl9159Xp3WWDhnHNUa/J3clsGDkL1f6O7FpBB+INRGOBtMKUE4aa4b8xi3soOGnZL0uj
	0QhLNEszaqZTf07vQ==
X-Gm-Gg: AZFdTZc8MS5spC0dDA0R3VbucRTjZkfZM0Muww/3eFPtqLalUZNArdafRQQhdoURfG9
	+4kjKvGmCsZFBePwiGaFxwIV5sx+wVZdtkDG3TgxhPNc42LB1OS1fDrtH9ypyLIbyqL7CWCGH4a
	a8mekVLslLRkkqBf+RmGGpLrjEWcfx6JMCN5Xsvuju3uKRQMEgG4e8uW7ktc59JLAnZFK7F7ZjL
	BTF7kacxn+jyg4Ex0PiTHBZ/EsCEXgbdQeQFodkJz5qR8QVfoVci/s4BqFeWD2WhtoXzutPqRA+
	yeBp9YncI2dQcYpPGATfo9hLz58e+UyrhKX0KpTGRTS76YhQJMnNQNRp7ZHV8GGfwwRc3ekiqSy
	eQzN5dm7SYoW+V01geOEASSrAxWlYQckeceBNy59kZ+2T1TqBiWNBoDlCRYvOdeZufSbkdn/Qjs
	66verUGrs8K3S68vKsu+WNAfd6iRC7HxSEFWgKCM0xnznTYq0=
X-Received: by 2002:a05:690e:134e:b0:67d:c29e:9446 with SMTP id 956f58d0204a3-6820eb5d7cbmr3809788d50.47.1798194533433;
        Fri, 25 Dec 2026 02:28:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94a5523sm631067d50.13.2026.12.25.02.28.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aac41160eso8282915eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194532; x=1798799332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
        b=amoVExJF7FWI5ftUuAlWDQV0voiHo3k+SZAbvn9CrPuvJ+1xmo/4mWFm1qQJUIF4fr
         DDFZXgCLCTBApvuxiC5fCIxbQeIdSfyDNx+FRRYA8mo5Y35du9UmgCqOGllkLYlW6wik
         93rhl0m1eY2R/cJiZlmuzlzzsnUsGF/EFTPBM=
X-Forwarded-Encrypted: i=1; AL+hErFbiIr+D+oUfZQSjPZQXJokx/sPqSK58hb3c6krxldjopPOrrd8icpJO4lDwgp16NCIumd2EjA/XBsFFpI=@vger.kernel.org
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr18117228eec.2.1798194532146;
        Fri, 25 Dec 2026 02:28:52 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr18117198eec.2.1798194531509;
        Fri, 25 Dec 2026 02:28:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net 2/2] bnge: detach RoCE auxiliary state before releasing it
Date: Fri, 25 Dec 2026 15:58:30 +0530
Message-ID: <20261225102830.1689017-3-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
References: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Dharmender Garg <dharmender.garg@broadcom.com>

The auxiliary device release callback can run after the Ethernet device
has freed its private state. A delayed release can then write through
the obsolete bnge_dev pointer. The probe error paths can also leave
pointers to an auxiliary device that has already been put.

Clear the Ethernet driver's auxiliary pointers before dropping the
device reference. Route the auxiliary init and add failure paths
through the same helper and leave the release callback to free only
the auxiliary allocations.

The netdev is already registered when the add fails and open reads the
auxiliary device under its ops lock, so clear the pointers under the
same lock.

This issue was found during Sashiko review.

The fix has been tested on the Thor Ultra platform.

Fixes: 8ac050ec3b1c ("bng_en: Add RoCE aux device support")
Signed-off-by: Dharmender Garg <dharmender.garg@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
index 135ecde9b4f4..04a1376e7503 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
@@ -8,6 +8,7 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/netdevice.h>
+#include <net/netdev_lock.h>
 #include <linux/rtnetlink.h>
 #include <linux/bitops.h>
 #include <linux/irq.h>
@@ -134,6 +135,12 @@ void bnge_rdma_aux_device_uninit(struct bnge_dev *bd)
 
 	aux_priv = bd->aux_priv;
 	adev = &aux_priv->aux_dev;
+	/* The release callback may run later, e.g. with
+	 * CONFIG_DEBUG_KOBJECT_RELEASE. Forget the device now so that probe
+	 * does not add it or put it a second time.
+	 */
+	bd->aux_priv = NULL;
+	bd->auxr_dev = NULL;
 	auxiliary_device_uninit(adev);
 }
 
@@ -142,16 +149,13 @@ static void bnge_aux_dev_release(struct device *dev)
 	struct bnge_auxr_priv *aux_priv =
 			container_of(dev, struct bnge_auxr_priv, aux_dev.dev);
 	struct bnge_auxr_dev *auxr_dev = aux_priv->auxr_dev;
-	struct bnge_dev *bd = pci_get_drvdata(to_pci_dev(dev->parent));
 
 	ida_free(&bnge_aux_dev_ids, aux_priv->id);
 	if (auxr_dev) {
 		kfree(auxr_dev->auxr_info);
 		kfree(auxr_dev);
 	}
-	bd->auxr_dev = NULL;
 	kfree(aux_priv);
-	bd->aux_priv = NULL;
 }
 
 void bnge_rdma_aux_device_del(struct bnge_dev *bd)
@@ -199,8 +203,13 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 	rc = auxiliary_device_add(aux_dev);
 	if (rc) {
 		dev_warn(bd->dev, "Failed to add auxiliary device for ROCE\n");
-		auxiliary_device_uninit(aux_dev);
+		/* The netdev is already registered: open reads the auxiliary
+		 * device under its ops lock, so forget it under the same lock.
+		 */
+		netdev_lock_ops(bd->netdev);
+		bnge_rdma_aux_device_uninit(bd);
 		bd->flags &= ~BNGE_EN_ROCE;
+		netdev_unlock_ops(bd->netdev);
 		return;
 	}
 
@@ -259,7 +268,7 @@ void bnge_rdma_aux_device_init(struct bnge_dev *bd)
 	return;
 
 aux_dev_uninit:
-	auxiliary_device_uninit(aux_dev);
+	bnge_rdma_aux_device_uninit(bd);
 exit:
 	bd->flags &= ~BNGE_EN_ROCE;
 }
-- 
2.52.0

