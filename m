Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844497;
	b=ungF55tlMpI7sip7if6bz/0VKLANNe8WOn6CelVPccJzRpIqK051rQ9tFW8MhylT9a5d
	 ZEoVWM5vNjWn5Tm0cEeEq7kgPjy5TzX9GBBjp57LCjA5WckxTfR5Kre2EqnY3ctwUVjw3
	 uezOn2BevQ7XZ4BeU0vuafhQUbxa2HAuwMw9NkyLiKqzank+FSnSanBRCmjNrHLJ7Z52c
	 wwS4PvgKb1cmybkvb6pwxSmVAW6tYZwQmo5gt4WlR7+1f/S/O9yYNK2YN3v3Pw8+BTJ5g
	 s6XOt9N9ajQ/6QpaVLPSPlFEe2C9tLHZeAYHvxb59ZCU9dkGZzWaOtXOP2hgRkGB6fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
	b=M97lgZEhwsn5TA8O7a964IQKD2n1Q8FIlUpXYPm2hzYD2vlVo1BnEioAvsmbGP9wvJDZ
	 JG8XtIzTUKFQ8K/YE7LTB5qoxxrakqps4ZQbRRm4fA+aN0Z0NMIr2WKd8h7ZeQz80iVuA
	 Zr8Pswt6urZrSCz8a7Dh0VhIsleNiwtf/BYlJPMYHIyCUIbkjcbslXcn7mE0NaoxJEVaC
	 vTklRwisNqR3MteW3K6jz6ZnwXoIyl1YbWhqeow3mqNF+ZrJgKdIfoA3QxTLeA3iIcK6L
	 gYwo27A/67xvge+mEVPs3qghhVJl6cNir5/4tXmC/wwKgxDbMSsrwOzFNx56rLiXoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C60606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9859128eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=KS7yK9oClkDCi+42NMD1++7BQeoJmqyHzh4hAjQ+ADWwrUAbfpAxv4n5zNy3c/uepX
         BznOtB00n0lvibpGu9PpnRaxD/Tx3/gE/JjQQrb+gTCmTxqyPrWSvJGzjYQnWlBd4+8J
         0ULmkAX8zEv8KhzNa6oYjSWBSgr6VLblb9AbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=aMshKo0hoNobvpFu6knoo0Od+EMjxxARq0Z8TtWfMgQ7VTz2kLW+FScVN1IP16Whym
         LPzjemEMEP2Y4PfeDR4WVNPeDSNhl2VGekv+nBXQV/oefgGBXZafIjNOJzdGAkVzerVU
         w5jCCvq4oQISY6a3JD5cY/B72XtSRnFPp/w8v+LuxxZc2m2AHZJyHokRwPLh+5HaOEvJ
         CLCh2vBL6/wPsGTblHGDOt1EdcdiyYEFIMe9qwc8RePjREU04tnGzYnHJMOAzNhoclx3
         Vw4am+K7K3cxJCCDvVVCyQ3vrKzB4HZzYBdG0BN2wGRN8xWJGWO5mcJ0wcM13aWnzu2q
         /iKg==
X-Forwarded-Encrypted: i=1; AL+hErEU0NDMyWXjM1ytQdaCxmftGoHq8BHyiDbaLEIzIw3G+Cp2ENAQ6LNiJn1kW+5LECRu0bdImP8bSqr3PR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpPdCTH6q6vgnNyhzdtTlOHmy7W9lBMsBu4Jr/RAtTH1D70Dl8
	+LBrcqs17Zv3mimg8TM8v0czXb11nVqTAnvjfSr1sfwDOL7RZyPyq+MLl+ivDmkllw==
X-Gm-Gg: AZFdTZcJi/BDGW36o6fw7gwRJYkutfTIyJkUg5ndam0FevVGL7z9FQeMdA+Eda0T1Vw
	7rKDIz0c6rGE0cPAhxsRg8aMCZECucCDBhjCp7J/42OleanINyCJbcSUz26qG/5OCqJ/QM4PM99
	4uiBzqj0sKr5e3DbN2szO9G0de2WCunwmBjgL0wJNe5eqd/MiYXSwb6eLsa6GcHq71au1jJJk94
	z+hP47L/a0Xdg65hd0RdAnGHKssQdqNv18R+BPK2fImpujxdcMfv5pKKRmhNmrKPmcodoHJCcfc
	UOs4woeW8tTWy5e0JytvfKEtj/8a7IOUd/kh2ydyrZp9fuVA6Z47zOcUiFCTp+F9CsXS31gSDVs
	EilTmlYH3L6OHXZzNR0lb1Vf7tM/QFnWwLvIlET15JmpeUoYLEd7DmdSsreMrNSapcRyWtoGmue
	FriPpemf88IEThtpASBroWeWgJqHVdVDTmxyObQdFmhGVZEdIwVsQpPrSafGPKvxWPUGSLV2JK4
	xLwkVa0E58tggOswrAPoZyaFOZgKio/rXkY+PkKwxlZU6dTc9xY+Mc16zr09Dl0fR+joBPoylGk
	GX7eVc+SMqeiA3GNEgfjZWIWNs6zkaS2zlBGLITDVWbd5ojUIeBmh6s5S9ugI30fqs0W/FC6zWI
	W8hs2rZfQBVk+hIosm9/xqUw9
X-Received: by 2002:a05:7300:5415:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38a9cfa8874mr9712777eec.23.1797844495537;
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a392856sm22009766eec.23.2026.12.21.01.14.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Mon, 21 Dec 2026 09:14:49 +0000
Message-ID: <20261221091449.3574914-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Writing to the "remove" sysfs attribute on a root hub is supposed to be
rejected by usb_remove_device() with -EINVAL because root hubs cannot be
removed. However, remove_store() calls usb_set_configuration(udev, -1)
before calling usb_remove_device(udev).

As a result, writing to a root hub's "remove" attribute (for example,
when userspace such as usbguard rejects a root hub after an -EINTR read
error during suspend/resume) unconfigures the root hub, unbinds the hub
driver, sets maxchild to 0, and disconnects all downstream devices on
that bus before usb_remove_device() finally returns -EINVAL. Because the
root hub remains authorized, subsequent re-authorization attempts are
no-ops and the bus stays unusable until reboot.

Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
so root-hub removal fails immediately with -EINVAL without altering its
configuration.

Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
v1 -> v2:
- Removed blank line between Cc: and Signed-off-by. 
 drivers/usb/core/sysfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index d22dc78457d79..ebd9521794b78 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -763,8 +763,10 @@ static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
 	int rc = 0;
 
 	usb_lock_device(udev);
-	if (udev->state != USB_STATE_NOTATTACHED) {
-
+	if (is_root_hub(udev)) {
+		/* Can't remove a root hub */
+		rc = -EINVAL;
+	} else if (udev->state != USB_STATE_NOTATTACHED) {
 		/* To avoid races, first unconfigure and then remove */
 		usb_set_configuration(udev, -1);
 		rc = usb_remove_device(udev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

