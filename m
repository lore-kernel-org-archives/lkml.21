Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525121;
	b=MJxF7U1XcmrccTkr/W76eHPikNWwyDfDCB4KDWbinH//IX/1ShVoUundGme7Q21+X84v
	 aPPlAc2IrR6vicwVvf0eE4AaLgtfPt9ZbNFbY5K9pStgeF0g29ght4pDRcHCPwf1hdNOS
	 YUI+egQe00bPU3z0ta2t3/Glo0hqANpnyH7pSgpdaoFxlpMCAmI+sG8M2ep+ETb28vz3A
	 DtpeCrfgo009UclC0yo7mZHhGCPtarwwDrxL5QYJkJo6y9ow3bJvZe+E7UDvPMZ4xAC+N
	 oaJ2b7vunOYV/JtNNMnmyh4OvePll+kYNiKpw5t3gn9FDJqsqorxsoW25+ElLxSt87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
	b=GSXeB5s+FcDyXoQ/sUxPv7g4JhEavYCQujHtKZmkrjb5NScdWB04AlE6YXkKRh46fg7H
	 schp1HFR2h5bxmZ70Pb+m26Gc9J60ECXdpt2sIdtHqumUNheEcJtPa6lmFAOpndhTzXQH
	 z/bsgS08KQ1JMHbngcshNLSiIfAqODBKH9JvjCPh0MYAHEFiFKakrZEhN9Z0lZt4wzGHf
	 8aAz3PAybROO5tNO582Rd9MfxWBwt5HTovwJtN2+gIpS0WGKA9HqXEyz5SfAFKyNkv6CY
	 +4iV3Uqz+zItJyQoT/bofR4AtutiH846GoLARrHclDLyAJES2+4TGZNQwoE1Rw17IxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0azxdMMy;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782C2606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782C2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0azxdMMy
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so3095853eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525121; x=1797129921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
        b=0azxdMMyMx5U5tyitKRdFRDqVNG3wOTQ0YnNVq7RcxNMJR+Rx4SRQ5Z4SApPytHjkm
         5U+6ePFz6S74r9A+G/Kjs52wONlxZVr6awqWaJBJwaKKC6PJaLBFzUg7EyNa+BkJ8Q62
         Z5xpQQOJ+cWelRaCEtgs7CsSNCQviy8mSJKW/qISsGiaDK+Kg3GCefNbPzVrOl+V2Nl9
         1AThxwpQxTcoTX9qCQD+M21i/WJ67pFP1WIqqDNNNHoJ2h5QwLXKNPK6+0JKiin8gK6K
         WdpVA62CkNDVg5L/kX4Sublhrc6UcZiyqvhmWn/8UBlfwZzcCpgN9jRHgX5TlZseBlR8
         CwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525121; x=1797129921;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X2dzzzoD+NBuGl2nOWNwv+j3jERTsd1W1uPaOEw9BIo=;
        b=pISSBYj7ga4d7CIfElWHF9U0XkCUjaNERVqFqa04T+enoAYH5ffuE45/y3wnpsDrZ5
         DG8aFhDotPLaPgftGbr8152g4ym/D+9hXGlKwOyV6Ml3bnK2aIO4yzo32i/gYDMxXm9y
         5WKs1TrHeUV8dwchrkkukLzEFTkgAzgVC9Rgs/iCG3uUpw4g9ZdXKMke9DEwU5Ij7Sr4
         Fk08wWVUnOIR8ELXTLx7GUZzbHswSL8Xwyr6P2cR+i4egfeDGcqCoGruKeKZNr+FXf8u
         0NwN61WO2yyUb158aCGl7tdTpBxR86axgxVcovN22dPyTeaZpLYTvCR6xNX+wTKM9J5D
         g7Uw==
X-Forwarded-Encrypted: i=1; AL+hErFWPyJYxGdM7HXuMGmAq4ANWLl71Hpjj54B9+ayVUJTO8DLZriU2mA3zs+5bm+s5nvmhKY+aubjjfgNHMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqd2bM4ti+y1ChkQbuVWiLzNs9VSVzRtZZFI9Bmrw9gLfYAL6z
	mtAY0C54e9ihS4iLohyulZi13BOe6NnaZ84z6S76iJ7mk4R2v95WfzMJ
X-Gm-Gg: AZFdTZdd1pvO3GaJcuYUa3M2lqrCnRyXp52qWYaT5OwFwMWmpyUukEr/ZQ3pG3sZ6YZ
	NbvsQY7hEqHBiE03DT8lL6ECzhxOlK1njfLhK1yqhm5uKcfcyJG+/H/+jd46TTud1bd6vBTR9y6
	9wd1z3peyl2H2HqJBXj9SU/ioQ+96gvGvoqlTehEz0S3fdHKo4tykFcspTPRRVtjsoU0LdXsBFu
	au1f66kC/i3JHZ6iA5Xuo5bVDNFxMNFFUZ0bSO9wiCySQoma6mVYUjX7AkcneKJp6DwvhRFqKAC
	mNvaI2woDnePOC5P/RxBReMDRtRP7WCT0JF+Tl2apOEc0JeQCIvivI33rnM6GHy//qGMw1ez4KQ
	6MQpLazUmpSa5RyK2gPi1DXP0nQjiIKLEXa1cOF8L0O0sKnjoq3ww3b2L7QvrN/QR+VM56WvpZ4
	j9DoFqNHx54xnPmpuaC8sSpsLbFj0XZ8SYh/VEsSo2s80ERzDnxWZvdxpDxWSiiI0jwrsSLpt0s
	bGmZ/70ljW8wXlNzH69JZ24nGXMx9niucqBUPVGA++O02xBC+L5sPg1z3SIqZFXD7co3+K80Qmt
	1UuyRnRcf4/1evUvvLDoBDqiPjJxPxuD2OADmSyR2mVeHdGObIkLg0y7T4M2b1P7VZsEO6GJeFG
	XJHMCZkJQleV/Xo46gH0h4tGy7MjdWiiWl+39uYlHFWecp2xoRBpuBn18HG5C+KUYRi2dNtnhmj
	FWqQ==
X-Received: by 2002:a05:7300:e116:b0:386:b429:fe0 with SMTP id 5a478bee46e88-387521656bcmr7280066eec.16.1796525120684;
        Sat, 05 Dec 2026 18:45:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] usb: apple-mfi-fastcharge: Name the vendor power request
Date: Sat,  5 Dec 2026 18:44:54 -0800
Message-ID: <ec9b7eaea4b9a1e087838900e2428950d09917b2.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Replace the bare 0x40 request code with APPLE_MFI_REQ_SET_CURRENT.
This also removes the inline comment, which used a non-ASCII hyphen
(U+2010).

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 83009b601da1..71dcf5f0bdc4 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -21,6 +21,9 @@ MODULE_LICENSE("GPL");
 
 #define APPLE_VENDOR_ID			0x05ac	/* Apple */
 
+/* Vendor-defined request that sets the current the device may draw */
+#define APPLE_MFI_REQ_SET_CURRENT	0x40
+
 /* The product ID is defined as starting with 0x12nn, as per the
  * "Choosing an Apple Device USB Configuration" section in
  * release R9 (2012) of the "MFi Accessory Hardware Specification"
@@ -54,7 +57,7 @@ static int apple_mfi_fc_send_current(struct mfi_device *mfi, int current_ma)
 	int retval;
 
 	retval = usb_control_msg(mfi->udev, usb_sndctrlpipe(mfi->udev, 0),
-				 0x40, /* Vendor‐defined power request */
+				 APPLE_MFI_REQ_SET_CURRENT,
 				 USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
 				 current_ma, /* wValue, current offset */
 				 current_ma, /* wIndex, current offset */
-- 
2.56.1

