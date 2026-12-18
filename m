Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589026;
	b=2vZG9iLgsZVgxGH24PLwGO+qXukEsFvasw7LPAOInshCJWsym7kpN+IoE+8lUsvY6Qw1
	 LZjTKJdg+K2W9FpAeP8pZEV8fWTjnnJzjnAFBOPV+xepDXQ5jJEAwQRT2bxHZDGwMsndA
	 St2W/DbLwyNjWfSe4RCtdKqRxzxkLJ+p3Xgd+jGbkgZExDnvEhhEwotjRRuUDX1QWLq2p
	 PSi1k2kzK0p7KUWzn+v/86LS8ClE0zRx7dUoOcxtLqHYvo23DChjFjhC5djBaKIrOGrCK
	 tea/N66/a9VBX3ZJ+FRerd1hEJRvTjCi32ycG6is3KRhF7BXayXQ28yuebeFjSmdlig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
	b=PpIu08ns3L5yjzEp4VzABILVVfi0GubJmc0oM5M40PdgdfIVHlV+kK0vubO1sm6acKZ4
	 kWn8/t3Hr4sb1XvNPIuKDM54bp8GdvjVqAT1nvQZRI1Zpnc5/gRGAcx5xJ+gUGREfX/uq
	 GgwQqV9KHadWZNhBpWbMydtCzdy9UBXtlGLdW9HwVOSUbwft4RD4bKxHH6wInouyz5DgF
	 b2Mq1N6TmjECXNmO3qnUBik7i4Knk14vXr3PvkcEgi7L66SmpeMh8W6RZJnebmLYgh72a
	 JEnbHm6k6WhCIQlC2kI/GNenWWzvIYvSFI7sdUkTSFNuYMs2CPSt6xZ3EtCaKqAEIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E08A606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E08A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso2527409eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797589025; x=1798193825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=hKXHrVAfxh9Rwb3Jm1jlE5mHTDc613KXfxcqdDZFJLUVTD3N0x38HgBKfLa5FJ+7Cp
         qE6GW+OzalQZACqFMeMJzpi2Cq6tWGLTp67Wd/pHToxeAU5/VRHAj6N9/tf3h271JKaY
         fFdRkSfOSzY97GCe+kZf87kEOrKhx+JNmsYIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589025; x=1798193825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=QlylVLeAr7aJJ7twMcFjrBlFISU8CTxBGmdhkEtivgsBRkq6z8FNpxs6zwcnymgMsK
         9EvmB9PCI7YicvCY/lvGA20eavuHyeKTzZwNFxq1l6XZCQDcD1htb0+1ImxH+NFfeW/2
         JC16oE7NrmJcuKMAONx2MtMMB6mvJhPnVJ2iQ+hgBSt2M3uU26d1UmjlxbZxCsxKOSqr
         ZVPXV8Vuzit1koqoXj9ZsTgV5Zw/z2t7VPbCIsVFNOjiQshM0H7Rt5cdvVEiHUE2RFoj
         tq8YzQ9TPGHlxnA5BzKfZuD6K83Fva0z4IRSERX430t3wsTycfiMgFAkD31QNeGwRlnz
         5xXw==
X-Forwarded-Encrypted: i=1; AL+hErFgvQYDawxbmTBFFm9IHgOsK1SZnXQB334Wrybci70l3e5K52LNwFUS89ERxidh/6DDd4ULhTrJlzSsVBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqUClZv3SHz+F2ptcxILfseCZ+RmUzFbyzUImNkoovORlAKDJJ
	CC/lwWAyZqm3Pt0jvc0cYd779Oes+mgtcwdgKEW5JB+Nj7oiiXHHxLTzN7nvjHAdUvwMx9h5sM5
	zpq0BrQ==
X-Gm-Gg: AZFdTZeI9OllSgDKfslQPW+q0QO8PaI8wUQvVC+0/vbkhxsyriPCgnT50pa9jT9IZZC
	gAjF14OgZ3vC7toqAAwdGS4uylE7a8LN9AcivUDAiRfT+5jVjg507qJCK/MdRVc7eSvQsECTn1L
	2QkfAcokoFuZKtS+8WlGAc+bOGN9WjOIfaEt0MOKlwgOYGgD5slajoCzWs6JuDJULxDO7iZvek+
	URHUdyt0Z+SzeCxuxpPz1uH4eCKu0asjamDvXlEAUli1SKY8Nsms4cs1U1/oz3NBw/3W1hPjnzq
	OSJXvH1qZmiOAfNWZj6ReT8Vn7q0rt452QN+gwK3szGPyfV8z+/k2D3SWHUrs4rdnah9UfROnja
	S9G67xTtCgcezqA46qLMYjW1JQV1mxqbTtFDGyPR07tkkRz0CruE3k61ELATWeIkCKbNLqO5Imd
	zcWnkqdOl7WtWlNQ925XJz9+/eFbamsb4h7r2AaBvMIkVfKEZF4E2bCPoq8hsL5bzGmj/Ffa23P
	dbObv5bodE8LjyfEeqghddelG8FZ1DYoMHo1XAmv294dSfN6N5rNEXzmMbDNR7dnm/1KSUmbhas
	rNTFMXWIJD+yh/WUBg5PA1HZ8p86g9dbb03Lh7Rmnh3yROB45iVPdAKvJfAU+luuiJWnywqiHTn
	943wfq3a0xQzlxjIVGrZ/3w==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr2033489eec.7.1797589024819;
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419cb30dsm27120165eec.5.2026.12.18.02.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Fri, 18 Dec 2026 10:16:41 +0000
Message-ID: <20261218101641.3284611-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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
2.98.0.rc1.299.g237ac43ce3-goog

