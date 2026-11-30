Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050021;
	b=GoEAYJGOxGOTD1xbftkRgsri4MSIjHYpoY62U6tHBK7Si0x7H9PLVODOFuKfVQpXmhgA
	 lEO24pZUVnTrB9GdnrXSUPOvUrARWckSNi4sPkqtiLwL8zG/UWAIJt7pyaJz+hDvHuaGU
	 laR8utXrXIjdS4od6ABFse1PES9mnNJf+moEjkKRcA5wBJPNStS/pU32x346Hj6QVaLoY
	 Mb7UjOOefek8vpkwUp+42A27/zJHJcIO8geBWpI8nrinw89Qj0aPLFnSAB+A6YtujFkTJ
	 YE7yvnmelDu8Guy1bOXZcAnH8CW01gnq37xqA45xkl/vMSI9KSTPwlJ6zrgqJt5lazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lhjCcNXqArfdmFD+meibAEGZVe0wcZZEjPP95AatBl8=;
	b=FkfeYH1W5Z4zwhTJ627W4CWly49DXvbWvAEH7Rl/Mw8WyJrBtRZp9Ck9KUSwSoxF2duJ
	 LSFPyz/8NeZF+F7V7Aijl3ttOqKm5+XSl4zgjQcPhy5yBUXjH+beL8vL9pUPwUxHFoQ7X
	 ltBLjB43uoWeDhDCcxX9qug7rYS3S747GVP8mekU98Qv22GKRVmWSdsAXueFIdUZgqnFd
	 fbNA05Kj3egxGXQri0zskcF9DgyXrlVQQo8eUFkUJtOk/rKrcPnctgLG3VTqQYzXNVkmM
	 FxtR7nszu9BAL/r8QDqi3x9EG7fZMw9qLH4CHfaPeOQxAKNOXxenAMluTG2ydS1z9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oUuIMkNs;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194A4606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oUuIMkNs
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so81106641fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796050018; x=1796654818; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lhjCcNXqArfdmFD+meibAEGZVe0wcZZEjPP95AatBl8=;
        b=oUuIMkNsORHp/FRwHgWjnmC6vTgkDdtt/dGsCeDNzYCdRWtAVTj0Z1cHOxyBGzAm3G
         /u7lF0FFxQ+VHVOF3Xdwh1+ibuXAUHsDjvmIt7afoBBLB288aCtjuGZtc5TLTDzA7GnO
         n87hbaIpzzSQNNU5Y8QAWAtD26kw+SgvoStUU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050018; x=1796654818;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lhjCcNXqArfdmFD+meibAEGZVe0wcZZEjPP95AatBl8=;
        b=UP/qK3vZ8QOjMXLcR1DbNz0oTzaJm07JsJ0wNhodXJikdCo72IKOlbPEPTx9T2p+hi
         w+otR6RPLjxSEcbKI+x/FYFjRP8S0uVMrW3QhN56mSHpJRHx5YNp1T51tWZGqq5a+Oue
         VSxJnbT0TEvNEMFi94qonVTHPA7BBExrJOfqZgXVpL8sDed1JEziudw8ISJCe8kzh6qI
         UPnRtJIcjP01gUGLAQXM5fguuKa2kedJkQ2rpBsZnrP5YTm7wJC0EIvokNQaFapulzsl
         Ju7tee5vIO/DefRf4phNW3ykuIG5sNDJ24B5a4MvabCvWCFiGsrKQmyzB+cAzBltvv53
         EEKQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ5oC86kimUD+8kWLZShg8q2b/XL1rKEwTvegixf46usjbEZHiLyCMzJjPRfLKyinUmIBIu2zzWBVjolY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n3QZYxD4jYtbUZ6vual2E5vmxSVrnZvAZEa9mmC6T7oqQ3Fs6
	VgM6cd/mg43p1dQCQ0IOPuAf7DFj8l/RUJyv0HodonIi9sFU3/srDvAXEiB03iZdZw==
X-Gm-Gg: AZFdTZeA7Wqh45Dj3K+0htaPQWko8RpVtWotOBoKHiUnce24xoVFmfl6OLXFsD0JDh5
	0JDmw6rNvUx/Dzpx+DVd5kqk5NF46fztgXfYl2WPeSa2Q+H2tq4w99z5ewqvCpqzDc7rDAzxQqM
	5uqVYZbtBzofvBXkA/mzKHKKeD6+7Lks/Ud5AxGy0nXcEXx3ITmKUSJlaeU+uPbcrumfAl1cs7N
	vONxawbsxyn/gBk12VIn2saEV6ftWd29x3biCjK2smLD44v6slr6GT6e9WOVj7Dz9ESV+Vu8c/w
	9D4vxxZA5JMXo5iiuzeF6vj5gu1uHs2KUthCa5rA+8onTAjV8PvhZfOr9GBWYB+vJ+NubrWJRcw
	fstChzWnhPAhrHE1sEHwprw9ZRv9IDnr/OFzmlguBIsUZLGbR9qu04sqC+Pmd5tuwxxRb11PQLP
	glQ2tuPb4QTMnVaY6+x7x1paGb7/i3ECfjRr/hzncHJmCPeb3DcCPUJVs7Aa08/FvgUfMSHzDVp
	L/lmtWm3bl4T6JqiYb7qrfewVQ8Zo8aRzNJSQFgI2xk9waEshxv/+xL1/LOhQ/5QVc6LbB3r0Jy
	ieu8RB0sneEl5dzoLckcXiMEZUMgPaGyEGnF92sjyLbGKgIs2x4NVax7zRqsvvnOhF8zHxes/Q3
	VxFapwu5XDw==
X-Received: by 2002:a05:651c:a1a8:b0:3ac:48a0:e253 with SMTP id 38308e7fff4ca-3ae7fa1a13dmr99191001fa.23.1796050018297;
        Mon, 30 Nov 2026 06:46:58 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056b207sm87121081fa.37.2026.11.30.06.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:46:57 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH v2 0/3] media: uvcvideo: Automate quirk sorting
Date: Mon, 30 Nov 2026 14:46:54 +0000
Message-Id: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF+MDWsC/23MQQ7CIBCF4as0sxYDWDC68h6mC4WhzKLFDC3RN
 Nxd7Nrl/5L3bZCRCTNcuw0YC2VKcwt96MDFxzyiIN8atNRWSanFWpzIiRf04vJEgye00oQe2uH
 FGOi9Y/ehdaS8JP7sdlG/9S9TlJDCmmA09v6Myt5c5DTROh0TjzDUWr8YV/iYpwAAAA==
X-Change-ID: 20261002-uvc-sorted-9be5e3e605f4
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>
X-Mailer: b4 0.14.3

As the number of quirks grows it becomes more complicated to keep them
sorted.

Let's rely on automation to check that all the quirks are where they are
supposed to be, so we can focus on reviewing the more fun code.

We use this opportunity to modernize a bit the quirks.

I have added an "optional" patch to relax the 80 column rules. Please
feel free to either squash it with the previous patch or drop it. I
think that the code is nicer with it... but I am biased.

An LLM has figured out the regex for the second group of devices (it is
more clever than me writing regex). I have tested it.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Changes in v2:
- Drop the patch converting Bodelin ProScopeHR to a per-device check in
  uvc_status.c; keep it in uvc_ids[] under a separate open-coded
  matching keep-sorted block and update the uvc_ids[] comments to
  document the grouping.
- Remove --- from the commit message of "media: uvcvideo: Use
  USB_DEVICE_AND_INTERFACE_INFO macro".
- Allow longer lines for quirks.
- Link to v1: https://lore.kernel.org/r/20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org

---
Ricardo Ribalda (3):
      media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
      media: uvcvideo: Relax the 80 columns rules for the quirk db
      media: uvcvideo: Sort all the uvc_ids quirks

 drivers/media/usb/uvc/uvc_driver.c | 737 ++++++-------------------------------
 1 file changed, 122 insertions(+), 615 deletions(-)
---
base-commit: 79dd149ff9244884f7c62356a9e499a934ed6071
change-id: 20261002-uvc-sorted-9be5e3e605f4

Best regards,
-- 
Ricardo Ribalda <ribalda@chromium.org>

