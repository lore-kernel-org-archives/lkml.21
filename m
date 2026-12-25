Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194530;
	b=V7V0kxa1YjQAWMLfWbz+mIiCb8FwYSZ0vhy7f2F98gASVCvC7lpKznUc5aiYHXbradpr
	 S86d6R30fCibCLBhYzIJbfY2FynpGX9gVdV5/OWz0JsZLP3V307nfP08hM3bjwW/con1+
	 IrNRZyQvyYDWERC4l4fl6XFlIqSzBQfutwKQojHhZIq0LPoIEhjw3/f22twmUs4iCeghB
	 gGNSkfBR02IqivSgBwKCpVLUG3hJDA4j62dTiNtdBk/zMMO5vdeNClTJKUqBMIi4btECP
	 MBf6zOiEqBPIJrfU+V0xsZl6hGD1QOYpAWcqsKZeCfUyrUzD1mlrbsNc6k1IzYAm2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194530;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
	b=Gsbqj0Caxlx/M5yAIGO+pw8Bcp3HDYOnep8tz0iOgUgQwQwhTRPdZ9pVlR9L9isEyRUr
	 0MYSgNh5kSxOQ/f75JXm9WSGhJqyAUAGIDUjUeKazTYjokqx0ktdHSnSA8AvNS5TBTDW/
	 yV0VolAZUD3GdRfG16qPrMv4I3IClU1PwUFC5hkWRtP6b9XHtP+5PfGuV15e2PAs3owKW
	 k1P1TrQOEz8wLtqQKmU9M782PTJkj3xuYDJban7MvGKaGbFSuDTgwC44H0wxUeFx7r6VM
	 4QJ5sBqVYmc4JrWrpAspf8lhyS+Ym7AEBVRTjBH1AKLe7MepWRKfgUWVc6xul5m2IkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AXZtekaM;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C005606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C005606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AXZtekaM
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f721f49a7eso19658935ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194528; x=1798799328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
        b=Sez920YHZvQYmQAIRNUGw5jlXPzk6Oawfm1hnaew7cn6kT6ffv6XhSI4B9Y3po6fED
         Yi1BATqActz/hYR/sOM84qqodiUrvFk3wFE9cVCoNAFMQ+5IAbDAgYsZOjIuOdOXVmed
         patOp4nGhSmz+yR65XmadgLOHAo+G/tB5bP2lc/r6mSMW3WV3BU7VJiI18YXGOPyyb5b
         fQwJS/Ivr/yJJdHnXbOy2xwvsStOf9jPxBU3nBADI3dOL5txbqiWb96t1thVbD5GR8X1
         Yp4t2iYNVYQq01zUbTIyFkHq2+Ap2W1jTXWqXRfQ+k6IHpLSNP4LDwnNkzMRvye/Cu2J
         Wyqw==
X-Forwarded-Encrypted: i=1; AL+hErGLqaiVM6yA3QRB6J7hb21V9ycGPptDPE2FrulDWTBuSEHCQ+T3H3ZA/ylgr8SHByy2BN5ePxXROSOsj8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdm3gf3cc0ioxgd4r20ehkv72GGY8NYlKcosvDnhBsCMHQFmlr
	cj3jzM/4iol7n9oCagN3qRg13paCY53i3JzG/zUHQgxEn8OBO7drQ5xfO4AEisc+WFmnSu2eIp8
	bFrnD/+aWKgPuOR01BHvqfCk0pKb5tx5aq8dmn9rJyd5g0g+YkUYA/uge4xok3gN8QoPrW2Jti0
	0Tv+t4pM2jnlBXyjbjJ1v7KCuWVIptNx7e4eOd+VMa2Me85GtlNWX084zTKjlENW07AdxOLQiPF
	AVf1PfIbQAU8xhA+g==
X-Gm-Gg: AZFdTZdaWx/ewauCto4oy5RLh9g2nZJ2N7ThDkhmZFVs80la32nlrnnyu5kYWX8wJMb
	/fY7IKxvJS7vIoFf0s0UbXSO6iDVasmg0ehp9Wsmns620OBq5izi/7Z1cBvywPAo0r7AxsqCwrs
	avDrHbQoHJ5dwzURJi3yAdsYRgLEolaBkSXhxp5u5QIU5HDfaVy06RJHfdZq//sEjuMx6/sgn9i
	RYpMLouHuCnGfKY/8pIWhhlkfu0AY+2UWDXDds8cEFc4Vr4vqDIEvhE/go2E7hBqQEtG3MGoqKv
	9R0ftXIJrlRiuihOInwuPgWzNGbjznOCYzuI9HJqsZdvfBHTlCw+zireYMwzAPtYiXza2oQiY8z
	6hLqBbKmkUXgnWDVccZ7mSZiZHRTx3X2GFjnLKajdCZ5nfEXJyAICX+qfDETiI0a1HRUEz9Vuzu
	PqeeYQJBSCIwqnypORCNcwp7wDtEG6N7wfEfFYEpjyOA==
X-Received: by 2002:a17:902:ce90:b0:2f7:22e3:cdf6 with SMTP id d9443c01a7336-2f772395bd7mr98633775ad.35.1798194528263;
        Fri, 25 Dec 2026 02:28:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f2462987b9sm526789b3a.13.2026.12.25.02.28.47
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso8810143c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194527; x=1798799327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Znp3wKRp8E6fw91fqn3tLR2o5a6+4mpNP+6RwHxc9kE=;
        b=AXZtekaMCZ8MKgbKBgv7pjTLmGYa+eSk8p6fjwz90xA93YWXfLRCWDF/zorXy1zDro
         qUzPKQCx1HeplXKl44SABB8++4EJGOXP+oZGqtZUj/xO+rvImanw7Q7u0XvST341rIjj
         7YjtupJJ55HTLUdZpHHcLPb4R4rL1EKzrFqHc=
X-Forwarded-Encrypted: i=1; AL+hErGPE2p8hPGGa2ajv5PM1wg0Qb/VArJZGoFDJgNILx/qbl86msEjH2wPp9AgRSKpE18fuF4sqdvs7zCwncQ=@vger.kernel.org
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr17007642eec.3.1798194526674;
        Fri, 25 Dec 2026 02:28:46 -0800 (PST)
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr17007602eec.3.1798194526061;
        Fri, 25 Dec 2026 02:28:46 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:45 -0800 (PST)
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
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [PATCH net 1/2] bnge: Set the RoCE netdev before adding the auxiliary device
Date: Fri, 25 Dec 2026 15:58:29 +0530
Message-ID: <20261225102830.1689017-2-vikas.gupta@broadcom.com>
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

bnge_rdma_aux_device_add() stored the netdev in auxr_dev->net only after
auxiliary_device_add() returned. If bng_re is already loaded, adding the
device probes it at once, and bng_re_dev_add() reads auxr_dev->net while
bnge may still be writing it: a data race that can leave the RoCE device
without a netdev.

bnge_netdev_alloc() has already created the netdev at this point, so
store it before the auxiliary device is added.

This issue was found during Sashiko review.

The fix has been tested on the Thor Ultra platform.

Fixes: 8ac050ec3b1c ("bng_en: Add RoCE aux device support")
Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
index d1cc2e8b6e9b..135ecde9b4f4 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
@@ -192,6 +192,9 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 	if (!bd->auxr_dev)
 		return;
 
+	/* The RDMA driver can probe as soon as the device is added */
+	bd->auxr_dev->net = bd->netdev;
+
 	aux_dev = &bd->aux_priv->aux_dev;
 	rc = auxiliary_device_add(aux_dev);
 	if (rc) {
@@ -201,7 +204,6 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 		return;
 	}
 
-	bd->auxr_dev->net = bd->netdev;
 }
 
 void bnge_rdma_aux_device_init(struct bnge_dev *bd)
-- 
2.52.0

