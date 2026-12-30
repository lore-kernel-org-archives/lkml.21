Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672796;
	b=jejuMjuXWAxdEOKV1VYgBxwUR9sd9a5p3HJmZDPwuNTq37n/w4+HR5/AVM6mlRBUGeGC
	 Nr6MdUPpLdeGHsm/lEsjeAGxKD2P0QWZMGphdudb5JinQAdM9Qkc+Ha4YeqMGL2pOya1P
	 6Ud/Hb60SehUpxut1q5SGoFoZQPYyXtXGxMt5RGlGkJg42AdgFApXz/dUyzzzx9DKHJzg
	 0l/Kxw/ykOqjCNi+v3s+Y2jLdrqJXoMJVgmN/+qD7ZBZehwTE/IppnHXt8AO5KRhjJvo6
	 2SOJO52BbA7tiw2CbDa/LnZqaA7lzFepccKsEdk4cylOeLgP/foWwyKP2pNgHE4qySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:Cc;
	bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
	b=tWo7oPIYnLZMv3dzDZFmzZ8BtVtvz5xeu+H1f0mTw/X7It490gjwwFKpwIITvj4PAtng
	 YCQHiJTE8+r25/x4NlvK5f0dKeCv6BrsJQh+EdyJEychk08upURfHtJRtFCZxM1xTPCU+
	 gl/yn/jwSTJNdacX4v8Xy4r3b5FBRMQlR3vRpnCef5aWgT3xu1DllfiU3FUw+8EIyflZZ
	 eZDIkO3EC1UvFcxd2XSn2JZQw5FNFaQbg2G0Ms8b5aMCNtTb8ozs/7ywrOaAPUdJ9urDc
	 Kqa0UJXNJ2ZgMCiBFApkluG0oMu5cwg7wLhBCBGmLhWHAPxIMocjfqE8WgWmZhl4CIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7hCWkt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4762B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4762B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7hCWkt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso49897845e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672794; x=1799277594; darn=vger.kernel.org;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
        b=FW7hCWktyc/fLhQokcV/W79mPcyU6ChTbmj9Uj6PAlwq1q81Zrg3T9UCOYl0eJ14Yj
         jW9Et/y3v7oIvr3qVmkO02uxVNvLaIumAAZXNxrWQUFvmikz0Po7LXWC+JVdZHEnk7Fx
         I/0qxD33s+igtJsVuse+jBd5zuVQQX8wQ3F9W2vLI9TREcwyy5+8ExwZdth44WHwmDIk
         ivquTZXdYTRcF/jz2Q0/eRuPp99vRgbTsWy9AzqClIWRCxYkpNlMo8+bZ0h2L1QkT3lk
         CY7bZ1ulybbS1/L+G0WsOdII5HU8WcPXVwtMsuupbCN4sVfAn9fqAhjNpIfXkR3Iz312
         9xsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672794; x=1799277594;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
        b=h72Uj1bsafpwdJgdr+h3AlhcCVbTgoztF+7O/VgAP/pSNgG6iC/kW7OE32b7j1BSp8
         0sL6nKZ8n5I/3YJgbY/en9rOLa0MxPPLG/RAhPYC8153cw51klH2pSMtMK5k/W4CrfmK
         79bGsNMmTJ3n7dAOxcOhN3tA6wKp5vVl20TAI7bU8Pw2VHcmJ8mu2mS1upHqy0I/z9ll
         4XxrZSSLhnGryngYBcgen8sz9jBKJf0h86BRwEQ/ah1QYPqh79wtx2WOgCbrROBGPEPv
         GSvEDBJj8STlzkWP8ga7HEdYEWcPuab7Yn0fMmdnhBBO83q4dkyskXJLu2oHU/kfSLLL
         KPmQ==
X-Forwarded-Encrypted: i=1; AL+hErEcRQqb9LVzFdLjBDfVyd0jlmR1zGLEH1ZfWTaJGbXSrFThqb8twqq1oZlfu4yhD4yr9/DMZyAQUT/Da9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgHYwr6GQK+eEy08xQcj9Zu++lo+4I6EJZgj1f1HktRxjgOdVi
	V+TdVrZFgED47E5iy0O+diIICXTk1ObO3ci9B1C7cKaz8Z6Hzevg5IxQ
X-Gm-Gg: AZFdTZdNnUgtL1dxdrLzklDQ0Lkkz1tMvFZKbPrW2u3BVQ1+dc4nLHIIbPjMDAmh91o
	HOb9ZXoYNE2LZtEnksGPrwA8TcaJmM1qieHmQqIpL1urIH34jyVS8ckcl29Bb7RCV5WwbC+ZxaG
	arRU1L1fHg5L3xQIDFj6hpPqOxvNAzIop9TWmdIg2YMzdPxIiD7eXQhvGMVDo0Bs2bJDeSQXFCA
	9iriv+pzLQsSVu1mi7DpN64C/U3VE0P6mS/ACvvf8wSgLIiO44dQv0bHQNsE9MpA3F7U0NhHm5k
	YDKhNhh2VQnei6/Uj9XhemJF2LBvCknfTI3UZpmmiYoeA2QgsPWfX0h26rk3+51g0Ig0a4xyxlD
	ODMh+SvjvJD2LhRyEHkTb9WY6B7R/2RGj/evZoFbd6hgA3pjf0kcxLnQ6te8zlt1mY0o6guDQwa
	+ynK3TeklfBLQOBTvwH6LQ+JFKg4UL8m0DvD9kM+67oIsFpapSLgxzelv3b9MEC1q2hvF55Park
	eBe6V4eoZMHhbXS6aZFr/1Er8/h4MLPS27Jwfksg773gjbWFB1c9Obt8hNRM0aH/cxgWJbMR4aJ
	YxpIpIw146vHDkPxbILLaCpJ2u7dI7Dm0xF2fJ8sWR+KADud
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdcf8c0d86mr459690775e9.12.1798672793527;
        Wed, 30 Dec 2026 15:19:53 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm879548985e9.14.2026.12.30.15.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:19:53 -0800 (PST)
Message-ID: <6b359199.0aa58186.37a650.f65d@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: linux-bluetooth@vger.kernel.org
Date: Thu, 31 Dec 2026 01:19:52 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH] Bluetooth: btusb: Don't ask an AR3012's second interface for its version
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org

If the firmware of an AR3012 isn't loaded yet, ath3k takes its first
interface, loads the firmware and switches the device over. The device
then answers nothing until it reconnects. The second interface is probed
next, still with the old descriptor, and btusb_qca_need_patch() asks the
device for its version. The request times out after 5 seconds:

	Bluetooth: hci0: Failed to access otp area (-110)

With both drivers built in, the boot waits for this before it mounts the
root.

btusb claims the other interfaces together with the first one, so only
the first one has to be asked.

Tested on a Lenovo B50-70, whose AR3012 is 0cf3:3004: the timeout is
gone, and Bluetooth works as before.

Fixes: 803cdb8ce584 ("Bluetooth: btusb: Apply QCA Rome patches for some ATH3012 models")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio Abaco <caffeinelobby@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca..faa169178 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4417,10 +4417,13 @@ static int btusb_probe(struct usb_interface *intf,
 		struct usb_device *udev = interface_to_usbdev(intf);
 
 		/* Old firmware would otherwise let ath3k driver load
-		 * patch and sysconfig files
+		 * patch and sysconfig files. The other interfaces are
+		 * claimed with the first, and are not asked: ath3k may
+		 * have just loaded the firmware, and the device then
+		 * answers nothing until it reconnects.
 		 */
 		if (le16_to_cpu(udev->descriptor.bcdDevice) <= 0x0001 &&
-		    !btusb_qca_need_patch(udev))
+		    (ifnum_base || !btusb_qca_need_patch(udev)))
 			return -ENODEV;
 	}
 
