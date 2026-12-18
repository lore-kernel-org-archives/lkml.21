Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584348;
	b=PLNNyt/uEJ1BExOnfuTwyjY0A+O5xBIZwqxPRURO2Dx+3vtVzVyKwN88pNc/gRyMy0Vr
	 8m6YcQVhiQYnowma4VvEFVcJ1nhQDu5XQOPk8nzj662CUi83N+qu6LQLVeIGB3l1Jrliz
	 NPzj2W1PtI2tFfz3/sY3rp/q2E+y3dJh3oKkQmZ83RuBEJqDb24sSi0COqCjudVJ7s7Qb
	 Tmk6AVuHxMZGuzT9q4QqnpZcYAxTvaRxZM0E1oVB2c2zKzwsQsavAfYWU1YYr45DVRQ5K
	 sU9kFx1bvQ5OLkJ6W9outvufSoRD+xAdGLWUzigx8WewJUsIjXdM00XB/dw8aFqXpMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
	b=U4EwSnAL1V5s2KLrSLKWEkpeQ2OF7FZAd3JVGk6Fl4XCf+quHk63/kSMZLwIT6BHvpnp
	 OMSkSyazhBqJZf1Q8azqXkuHPW32+evv0sUk6q76aE3WKdzalIn4xjh7lRodqupjpYyAS
	 gPRQDZbTrgptETORL+JOjX4Qlax1kfds20aTfDJ6PF9MxsQ/Ah1FMxmFVjwNW1dog9hwu
	 v03LDE3wEfrPitt//bWau8yfV9z7RVhk9RpSs0RrCSI2hORE/RYyGZ86VpCN6YdTClYLP
	 kA+/F0+jY8vvgMp2ZWO8zEyyGV/jwsfOoMK36n9Ib5ry7FQHXoNnwQpnum7tco86VLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6241606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6241606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c565597922so1044038e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797584346; x=1798189146; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=d484Rpc82nXYuGFcI7nEzQ1dZb9Cyjy3h0FtM50A1+SpM3i9G3bcJ0uTJPLYXYkzlk
         uCcanYv3w9lJSuqgTuFGYMTEdbasAEze9G7DGMd/UZw5Vw5H8wEsrhD/O5ipu+iIOYMc
         mCl5irnrQSP8rAc2cNKf/PJ2mQN9VnUNxxG6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584346; x=1798189146;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=AFkusXxQ4v6ZB1fvf9UAFUeSUfMz0BAWxn5JXo46l+GQgWvEsdeQKTdOV7vqnAwww8
         vY+5tr/VZn4MoO9lhaMEUrEtSa1POVKCxmPJ0E8mIgJUGhwEOAd5s0KQnDOGJlKW4xw5
         w5IV2M+jFDar8r1bXq6gdFl/YhFOdZBbUj8EVPB5g5cEAFnSQJBQhp8HKQ3ne+bWct4h
         Z9yC0o6q48cOMHcyY2MIKbQpcIrEaC3DPIyQ9tChuWsxUxjspkhFZH1ur0VCh0IzowMc
         fIvwsaL8c0Ydouox3be05TBXjmOkMNkJWBYd2Yc8yyo1MF1hYrqEq+S13SnV9YJQon7P
         gIJw==
X-Forwarded-Encrypted: i=1; AL+hErEsRiaWnETUeS6sKugyJK58mlTMDQUQ0J5eG5wrAnDgNMzeFjbt3pzCRoWmSNz85hdK3XHSVHmlOy1FcCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0VVSEAzw7XslMrYR6uKQO7PCe0MgC97BM+Cj3+OeV8w7z9pLP
	e1pQhQKFJg36LvxuavrcxvgtH2dc7Ub8TzktxImXTXuphuFFjBjW9DvTpnsnuovYKQ==
X-Gm-Gg: AZFdTZdYIFyywEwm7bcmAoOV2Maqt7THqp6sldEFuU0j1og/Pan1XlpohDFOoqUmK8h
	7GS5OD4fW7y7SVoNMmd+Tj6kKing+deEqMJpMG3PCkDacvn41BxaP5FjXO+H2d9gK0fc3UR/+BR
	hORfnZkZH3qPKqke6VvdXE3s7qehzIQAuoq/4YXH9jb4CaAXskITfNJQqEHx515HPbBwTIL88/l
	qRGYeuT7FlIvXjX3ugiIo5kBXLsB7/14EmSfErod0XHD/Prrio1w+zsAva4l104gyxNAUkalYxY
	Xl73hnJtDb4MJPwR3NKZWnBMPHB49n6WKm44YDu3gpLD/HM/QrFftxrH8bB5h/8P/MOYdV9bSQF
	YSN7loMZE+IRkVr8rD6t8U+d2WYQ7EmAKF9lBSL9XI9i4y0Gia1N20QXgfCQHZaefFpQi+QoRDn
	Ulsq6JQrUNPXX+ey+RW0XUqwcYk69KF+EFNs/YRhM3+CKdEIyfdMemteuVPJwmgC0snd5n8t42G
	262nOPPBH89KkV6U/CnG7RGvyGSHxrmmpsjkPRhfRHKlb6Bb9LCjdxhWh0THdTJbWJkDy3D9Mgs
	gUMH0hHbaKnRdV72+jhfWSvde45/YdQxirANW1s+1BIUxYFpno+eeen/nU1D9n6bSa2LpMf+0/g
	3BIS0y8PhV/MlWhhyHDHzigptwQOQxVE=
X-Received: by 2002:a05:6512:108b:b0:5c3:8fd0:4b09 with SMTP id 2adb3069b0e04-5c55ad8b70emr1232125e87.17.1797584345974;
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm18725641fa.33.2026.12.18.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH v2 0/2] usb: don't build of_usb_get_phy_mode() into every
 DT kernel
Date: Fri, 18 Dec 2026 08:59:03 +0000
Message-Id: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIANf1JGsC/22NwQ6DIBAFf8XsuTSClZCe+h/GA+Cq2wRpQEgb4
 78X7bXHSebN2yBiIIxwrzYImCmSXwqISwV21suEjIbCIGohueAtS9Ew653zCzNDKxt1qxulJZT
 BK+BI7zPW9T+OyTzRrkfhMGaKqw+f8y3zw/sbzpzVzCg7tkpqVFo87By8o+SuPkzQ7/v+BTItI
 kq5AAAA
X-Change-ID: 20261215-usb-common-bd56384038a6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Make of_usb_get_phy_mode() build with CONFIG_USB_COMMON instead of
CONFIG_USB_SUPPORT like the rest of the usb of helpers.

Now that we have an of.c file in common, move the rest of the of
helpers there. This does not give us much besides nicer code... so feel
free to skip completely.

Testing
-------

I have tested the following configs (on x86 with gcc):

1. USB disabled, DT enabled (allnoconfig base)
2. All modular, DT enabled (defconfig + COMPILE_TEST=y base)
3. All built-in, DT enabled (defconfig + COMPILE_TEST=y base)
4. Built-in, DT disabled (defconfig + COMPILE_TEST=y base)
5. PHY-only modular, USB=n & USB_GADGET=n, DT enabled (defconfig +
   COMPILE_TEST=y base)

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Changes in v2:
- Add drivers/usb/common/of.c kernel-doc directive to
  Documentation/driver-api/usb/usb.rst in patch 2 so the moved OF
  helpers remain in the generated USB API documentation (reported by
  Sashiko).
- Link to v1: https://patch.msgid.link/20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Ricardo Ribalda (2):
      usb: common: move of_usb_get_phy_mode() into usb-common
      usb: common: move remaining OF helpers from common.c into of.c

 Documentation/driver-api/usb/usb.rst |   5 +-
 drivers/Makefile                     |   1 -
 drivers/usb/common/Makefile          |   1 +
 drivers/usb/common/common.c          | 160 +---------------------------
 drivers/usb/common/common.h          |   4 +
 drivers/usb/common/of.c              | 196 +++++++++++++++++++++++++++++++++++
 drivers/usb/phy/Makefile             |   1 -
 drivers/usb/phy/of.c                 |  43 --------
 include/linux/usb/of.h               |  15 +--
 9 files changed, 213 insertions(+), 213 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-common-bd56384038a6

Best regards,
--  
Ricardo Ribalda <ribalda@chromium.org>

