Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264319;
	b=IfgrXM6t+gGYYGJBq7NrNEGVgof+x0EQ/TbGHu2oCfgSfaL7XdGjqhkNVZcopSY5m5Yb
	 k2HGVdn0qFDgFJYsIqe10vbcHFojcwPqEe4lHl8wsbxfa06l0kNzfl66oc8mGns9nO7/j
	 qoQxCF953AD1Y4OL6G5O+OJdnm1mXAr6db66lHmW6AOSmEVWuY4NoYuTqoikpC0CSCZ4O
	 mqwnowa2sIV8Qx709XvnsU/364GnxE89tp0qKOb8Z6vBsC/jCP1GSti7f9nQ9/WI+T9Fr
	 AhdGMVgmwNRJK253U+ZDkm8+tAw1k7RsLHLCQckbf8gMo3YgzHX6Q7OfK9u+cm9MG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264319;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bc96Yw6JogfqYjTNFIkhzkBu+0RLwq09UJ608VGunbE=;
	b=IN/mFZXX2uhKK4cOpCoH2526R/zcdxpCEKTvHjvcoWLGvXxT5PMa1I9hyOy5P2UGIED2
	 kIZ0jN8Q7rY3oc1yVNsU7EfJovdFtGXpFe+i3LlCa21zrwVFDHQc6t0nJ8WZ33IQf6KwG
	 U9NgRGy48gNimy/1G7l6gq57WqmJzSSD9uG/zsgJb69WnCtYnarR/YmNKcp/2Kgnuljab
	 t9h9eaj2eOAHvz1px2THh52Et8PpT9qrJjxU642HuHRwuxftlz4gewSWxfUZCHzif5ABF
	 pjEFHJyHs0+ntde6gKK1bACwDU7BmLGLOaZTJxuxyZooGSkj/zPI60I0boSm9lxsyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=L+pqN0f6;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FFC606A327;
	Mon, 14 Dec 2026 16:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=L+pqN0f6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=bc96Yw6JogfqYjTNFIkhzkBu+0RLwq09UJ608VGunbE=; t=1797264317; x=1798473917; 
	b=L+pqN0f66yNdnJNiLrzE6+rcvrsJN01ddj3ixAGsB52xQkGMJ8T6J+IBveywhbvOXlu5qlW/OmC
	wgmyQG1JyCtVbJGFkvvP0H0QNRWRwf1VCm+J0ph3ggstO9S6lrE0BkNYSFBGzikXluRD8T4B9Jqcw
	AlngJ0bcpa6xdFYX/YDZWAzcj4j+LgotjOE3K2RVj/ouLaTj58cPpUt+DvNAVq+ogBKfSB94h/RZt
	6HsS6UG+tRBLE0plm3IJOZO7qbr8y5zeDoz8lH9xea24ySmsJPbjPLRvJRt8fHaFrepQZyXOqwq2d
	kTzBfntR06DFvtv+8ECjEAxBd390A9co3qhg==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Date: Mon, 14 Dec 2026 17:04:03 +0100
Message-Id: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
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
X-B4-Tracking: v=1; b=H4sIAHMTIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3aKSHIuKiopS3eKUzHxdY8PUNFMzyzSj5OREJaCegqLUtMwKsHn
 RSkFuzkqxEMHi0qSs1OQSkElKtbUANboWv3YAAAA=
X-Change-ID: 20261214-rtl8xxxu-sdio-31ef569f2cca
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3084; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=s7D+8Y6Q2ErSVATDSI5M89SOvQOJI9Igk9bgXjTNrRY=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBN5dJnUvAdKnqyMywGJ3cILIjpwSp3djVIY2
 U703TKXpTOJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATeQAKCRCEYUX6QCjc
 8a9xD/9sUbxMDa2aSWiiaz0v0qnZx71o5ZnZhKNXj/S8e0i6SJmE8XB2UeWGkcoK+LLNMsrSG/E
 F52Frz8h85xL7BJyQodTLxOtd7XX/HAntQB9TShkabvRQcOpn4PUhU0+xzTszdavlZTk0dt40YB
 La9+YMgko7jCxlRJpSxjkJYeX9Yj+1+o1bVYrDDg0RNjeWMo3ZHjF9rcC9ewFOM4igmzpqzwrtK
 bU4P302tJejW3UVUEaidJgfvasBokvUP/a/oNfypoPHHZSRWXJHOxOjMxXeYk0W2RTnBahSGmOJ
 Wf/L4uoVTkU2Q8mAW3bVSBzilqT48TUQl0wIw5bUqVB/74hL/GwWCjkxGkY3W6aOVFA+dJ0pdCb
 wReNlMqEpRAXaixjRIIKjI6CLY4pm+ImYKgggBrrkNEC/ZV2iLqpLBjyqf6V71rjxIt4eZasgq+
 M9BVYfYHhhB3XSZ4Rr3W2lUN7E8FissJ/UHJaA8cSLomnFjORWn+Gdx3fFjHoBvtv29W7rbroj6
 +Qm2pwSORnvUT9RPBuRmH93V4k0g+IEtvRd2IuexNDWno4AKI9OdjGQlrk3Lga5V22R/C0WWCcA
 zMQYF1OeQZwMPqRNo92lgU8IAAjf8v69QhksyyzETMzJwc6xTfdxCVRDkcQOtHyyIEbElHsaS/k
 TsAkDLUKQ5z7Tdg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Most of the code can be reused to support SDIO cards with the same
chip but having s in the end to indicate SDIO instead of u for USB.
There are several SDIO chips which are only supported by out-of-tree
drivers. This driver seems to be the most promising place to add them.
 
As an information source was
https://github.com/jwrdegoede/rtl8189ES_linux.git
used. Testing was done with the Kobo Clara HD. containing
a 8189F. In the the above-mentioned driver it is treated as equal
to the 8188F. Tested was association with a WPA3 accesspoint and an
unencrypted access point, iperf in both directions, system upgrade,
pings with differnt payloads.

A RTL8188EU stick was used for regression testing, Performance
was comparable.

Regarding firmware: On the Kobo Clara HD the linux-firmware file
rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
on USB vs SDIO variants was found in the above-mentioned source.

Development process:
Initial implementation was done using ChatGPT under the author's
supervision, pointing it to the above-mentioned driver, the commits
reviewed, After that some manual bugfixing and rework was done. Final
commit messages were written without such assistance.

This is RFC, before any further cleanup I would like to know whether I
am on the right track and SDIO is generally accepted in this driver.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Andreas Kemnade (7):
      wifi: rtl8xxxu: use struct device in non usb specific places
      wifi: rtl8xxxu: export symbols to be used in bus specific code
      wifi: rtl8xxxu: separate USB specific parts
      wifi: rtl8xxxu: limit some USB only quirks
      wifi: rtl8xxxu: factor in different location for MAC address for SDIO
      wifi: rtl8xxxu: add SDIO support
      wifi: rtl8xxxu: add untested SDIO cards

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c    |   13 +-
 drivers/net/wireless/realtek/rtl8xxxu/8188f.c    |   19 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192c.c    |    2 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192e.c    |   17 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192f.c    |   17 +-
 drivers/net/wireless/realtek/rtl8xxxu/8710b.c    |   19 +-
 drivers/net/wireless/realtek/rtl8xxxu/8723a.c    |    7 +-
 drivers/net/wireless/realtek/rtl8xxxu/8723b.c    |    9 +-
 drivers/net/wireless/realtek/rtl8xxxu/Kconfig    |   37 +-
 drivers/net/wireless/realtek/rtl8xxxu/Makefile   |   10 +-
 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 1372 +++-------------------
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h |   41 +-
 drivers/net/wireless/realtek/rtl8xxxu/sdio.c     | 1033 ++++++++++++++++
 drivers/net/wireless/realtek/rtl8xxxu/usb.c      | 1175 ++++++++++++++++++
 14 files changed, 2516 insertions(+), 1255 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261214-rtl8xxxu-sdio-31ef569f2cca

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

