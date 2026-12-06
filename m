Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525120;
	b=IX/JNI+W+MkVNtAN7Sdcoop1L9L34UEe0meQ2qQD54EmzBChRmsDBL2NgCmFwKhAP6Vy
	 1oBAMNoRmPK/LK4/aTNHqa420+lCbzpHido3tE5JOkPl4k+GkNS70Ii/uXd7fsZ+hnIdI
	 NaYGQrnQjmMix5iTOxL3gTEh4WWPZkbkRKt0RrfH7dLNfzVPiaeDXMu50nELAnIUxuLQj
	 L/MAcEo4BaVTtxlw5jyks95R+dm0iXp3ERLVOTDylYJEqqN2V86cUUjM2wfWhOwQh8+NB
	 eL86Wme+fkKsB6FUu6FgaRQt4A/ar+jciSj+qKGyNVMfVujutR1ZvVDYRgs16GzkWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
	b=3KCWH6dF69QRKW3So4ui4ENbdnVvhNhTw+THCbAqSdA0iqpxzUy8pLyXnagIZq/qLr8w
	 qXonwEh+XdmSf4T4Y2GflcbK5MAodKzM4qg6AUleTP/9+ASIHFL6h8RW6+fE12EgNN7Ba
	 OLRNHiciRMKMEMM93ODUfcCB61UY7BKyUMVzsSXCt1jmj0PmeAyRXqhLxkhHXTvbGIqQQ
	 Y+7RRiT+1bmdzAexmTphFbFoNV2P8jjmtscIDUBcThYJjSWk2mycZg2vPpW2s5bCIfpDi
	 kVeqfVeXqNDZ0E7mpnTP3Cc8xaeMW/zPPm4QsndAlTV18Wf9TutWO/eDf/0jQBjVeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiOiONVg;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225F5606A6B0
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225F5606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiOiONVg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4379033c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525119; x=1797129919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
        b=EiOiONVgje+k15re+Ea9UGGDOF1JBJWo1NHxnhnjof6JZYelNiV0lbvpkChQXVpPRr
         31bezfW0/3KTjNLeNX4nGICJh3KnlWHTXQo/aimloP5dDmen0B99tYPWE1ZC2glV76D6
         AGX/YM8I/PHDZCZz7Y2MHgh47+rlrwr5QR2v7jYGZTugkoYH4hk5mYQci56J+RmFhOPk
         DRKLv7k3wbJoBl8XmRWhgJfwwlLkkQBNIQsrihn8gIzwmeiTp8fA0uFDk/GhQEtuJJKj
         vURewAMkU4OqLNSMAgc+akPZPymLmaDF77/r9ki8ZRzIrzMcTOLMhS/cocOLdVO+VjVA
         5p0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525119; x=1797129919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
        b=1Pagjgj8maIAcbGutbcfi0EI1MhMtRAeqoXkV7sxDiT7TOMlrgdLnCZEaPH0js9DOl
         tby2BN3qqe06ZwlBgQLieL+7W4PZjap8oJnm6ILEGJp82Huir8sYT1PJq4aY1+ZJmsSM
         QlIQR3xOb1ibO3+PmQGm6Obtgyb4TyiHeAvmzBun2bBV1bqKHDytzJ42ftUI9X8CScqM
         qjSRpJiF4TiuABuRlYAEd3pW0eYdwR/H4lwO22kdJnOX8uE8Vj6ERPr/0x8HcqnDLF+6
         slDUxhx1w758F0k21KvUAAxBxfGxLqJw1NBwKvn54ZJeyXFls++fInLETFOaXhKenfp6
         S8rA==
X-Forwarded-Encrypted: i=1; AL+hErFpjYk4ywaNlz/PPnLapC1/CLjaZJ0O/N0nFc+nou0JRvoT2qmlXhLFHs9pzQbiKG5IdQS+FMGcMmYjcDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA/a8vGWIHjgAsKb8N2MJzb5J4dg67jAVYj7oRIIpljHQbTHJf
	DHUusVBo0oMENxb6cm4Odz5MKsgL97XgJr58V8L/Lio1OWVQkJRa5Ro+
X-Gm-Gg: AZFdTZelD6cdgJgVA7yQ9cncPOm46jJbq2OxC/J2igwBjQ9QfhkYDPPKMupL3pzvJt1
	B8vO94f+rSa64tk5EiBmVBvO8V+MecbV3bNgHIiVAn56Acw3z+DVa67vXnJ88qYpRlEnBu14fPS
	2R6TO1DL822lvHgATLZ95ouoH+7biMi74KJKcEPrxzV/3xnBT7QoWm/9By+v8yb0qB9+o8MsC1K
	l9ykxwraZR32DMBrJz3vjJxQZ7Wsu8eR8604zX/m+7psaqtmqPg5kwqTF1IWtVeXsTPcd3UfovF
	cdTehgj10GiDoYtRLIe7DCHtysAd/F5grMGd+5tG7ULX+YVXoF2RtLz6Hkx8gGTP9TwDXctL0Ry
	wJoAg1rZuU9Bcq/hBvRo2glnvWkLx1sTZJ/KKBjB7B+/XuYOJVB1NwU5ug8z8NMzDX0spmVTt03
	+T1sm2tkxG8WNDEUjDToN7KtEHsRquZ33f6c3YtSoBwbdz7XUoX9KSvrouIhB0/Rl0ketnGrZ+p
	ywYlnLF+uPq90V2ghGaBB5ApNI9d6FGtN2+XagqMoezbghBzXdsv2T0GkAvLMrKk3i6Yojh8MV/
	P9hVdLJuOj+rXhodM3iDmpspfu1YZssIsBbqsFQmeKttQmA6z8gGJzjADC7D+l8gPTxG7S2ZYPA
	Q69MbWMTHXb9X25QjdP6cnCCfVIz/gxk4rvgRfMnZIetk5117ocC3Y/vxp6hMZx1jsdYMqey/26
	PBKg==
X-Received: by 2002:a05:7301:6195:20b0:387:40ef:7b4 with SMTP id 5a478bee46e88-3875221241dmr7460435eec.38.1796525119298;
        Sat, 05 Dec 2026 18:45:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] usb: apple-mfi-fastcharge: Configure runtime PM autosuspend
Date: Sat,  5 Dec 2026 18:44:53 -0800
Message-ID: <92dbc6290a8c587e9078da7da146f66044d7d14d.1796524906.git.rosenp@gmail.com>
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
Content-Transfer-Encoding: 8bit

The USB core disables autosuspend for all USB devices by default.
The driver called pm_runtime_put_autosuspend() without ever enabling
autosuspend, making those calls ineffective.

Add supports_autosuspend to the driver struct so the USB core does
not force-resume the device on probe, and call
usb_enable_autosuspend() after probe succeeds to allow the device
to autosuspend when idle.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index fb4b975a62e9..83009b601da1 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -212,6 +212,7 @@ static int mfi_fc_probe(struct usb_device *udev)
 		return PTR_ERR(battery);
 
 	dev_set_drvdata(&udev->dev, mfi);
+	usb_enable_autosuspend(udev);
 
 	return 0;
 }
@@ -241,6 +242,7 @@ static struct usb_device_driver mfi_fc_driver = {
 	.id_table =	mfi_fc_id_table,
 	.match =	mfi_fc_match,
 	.generic_subclass = 1,
+	.supports_autosuspend = 1,
 };
 
 static int __init mfi_fc_driver_init(void)
-- 
2.56.1

