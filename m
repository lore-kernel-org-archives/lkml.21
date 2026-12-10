Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936307;
	b=CpNIOVVymG9SxZlhpo8HvSQ8Twy9+pdx5rJKRxxDcfzGd4thSJUStB8YN31nOL6Y2xXy
	 OVC9Yay0T0O8O/Roi6x3jyxfTwKE3yGOcwFlZefeFlU1iY9IWxW34zkXYbCtROPF37ipg
	 Vq03aCgGgDu15hyrE7tRxABnLMpRjx1hjA7LuvXulaSpvt9aP3/C2IbDdIfzZf6ZIp6vN
	 A62uqf/GhOQJfOomRiKwbpM3SKPcKC5UZwUIXnzdoBs5nOxzbunv7QjvtfGU98pZNM8o1
	 FxffnYj7nLFXmmH/KqV0jBvBYzNKGoOOfT7vrHqN1GUjgGiKjlbGUX8tOE+VG7P3E4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
	b=NaG2TBea/EWJH9b32WDXE/m1V49mmsfabkK5aUyHwx3FksJs5OnwVyiseGiTorq6pZo5
	 M3/qHhUsIt+SXJubLehrn4DU4VbrD6YV8MpKjwkOlOZRusdG7hkjewqW9VKDeQ1bk/ND4
	 VZCTXShyQaBIvg2yyLolWuzQdhI7RVlS2o2HeuAk58XNQCrwxciBIYAeeOgCBKjX6WeMK
	 NeJPHOy0k7aSfJdW4bKQzHHjv3/Eo8gOwBquELcgB6HlMUDwt5TfrLssuWN9ctXDkYz13
	 AReoT/fh7NHpeZSivzf2yo7/QXfgdt6sQnHdI8btDfgFQqn/56CKRmRbStXj3qsx6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i9hhcZ8/";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFBB606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFBB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9hhcZ8/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so188533a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936305; x=1797541105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
        b=i9hhcZ8/SCEyGuryGT/rIiaXvlo8FBxVo3Mnz4Tbz0++o2tGyWwFxfvO/qAqa6PJbE
         nPGI0F1j1uoE6FZfZb328vhXysmPBKvpP0HxKs8m5Fk+gL+vh9t6WueeaJ3sDznlWbBe
         yp9NkK1Tv+zofrsqLsg2kw+YM7RFLeaIqHZdsgUWU6EtTdST1kru5/n0VxuAYJ91Cr1Y
         WjDGM9SjAP5GP4yi7FYByb+o3JWTImNYHnV+/U/CplB/luH7oLP1V5zP82G3KRVZysUU
         ep65Gu/fBbm0oYzy4j0A7omdqTlKMiRyzumgwe5lmmsmDRFdk1pWdV4SJenNN+bwmGMM
         sNDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936305; x=1797541105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMPFJ33pfNLgrkSkV6tks7LQ+LLwgmB81Ez7m6XlMhg=;
        b=MRJSdowT7Os+AHRJwCIK7d6xja5e19guV9n/pF22TmnpKbw/5jfzaoYF29UNiAx9Wk
         W1xK0VpZxF5NPu73APdQDIhy8XBEgwXRk6Z6DcRX/WxRxg5anwblvwCqlbMMVPMqu9gE
         xWUfz9fwuCHQMIEdc6QZiJKPefw0Ut6rdpm2wdy+Cc6Y4XaUakuETe8eCp7HxsHRao8q
         6696yoXWTmdPEcvOw/YnSibiZQXmzxSRB0GPCWBh8ceqpBvjFZ5u7Q8UCiYeOsl4gUix
         gOaIETCaDH06/tID9URdNYHQjINrAu2bpOYh9XhwfJY/x9KuMxl/rCu39xY8aAArEE7a
         fK5A==
X-Forwarded-Encrypted: i=1; AL+hErFLpkB2YcyLIJGS+LIRRdhWusM5P6Vmpk88Eal89u9ycSGmTKBeUU4NpCQuVlhtjsZ7kVp7N2vEXXQrOzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdHhNZSJs8byYANbMoXlVAMm0ZrXaG7+iV4ScQKFUCbdP7tfbw
	T4GAltiQuoPCcWoTGZ878he+zCKuvRBUMyoXikjqHYtjsdJz5H8usmZ7
X-Gm-Gg: AZFdTZefHxObB2inCgyY5Pl8BbgrpS0ViztzwRuxOp3W2CIH5MaGMRHj3n54IWQwOFp
	P+PuoF+21cFmbreiOlkQbEoZuMaFgerlCBQRIb8KtNbYfZ/i00DL0qmAZDw7edn940j6R+LCawm
	xs6hPzR4wqFpVXtvAKyNoyVXNRwiT9MxItM7eFfh9jr7eR2wYrmnY11Ad7lnfmFTCgzAHDwZTVY
	PO+fG8+nNkFcIyu6sVq/rlWBWx2V5Wugh4qQabzDiE/DK80EzK2QH3SQILuFCFbN3CjOFeR0Mur
	5QW3g/WGUTO4SnWZ1y186ZfW5ujw33VvtcJmb0+uNcweYj2Yy6HyWrhNEKvPkEzN7SgNy/kTcry
	I4iqp/xiLXjTQ0ZEWdiU261Z87RPxFFhD+c3ZPjP/WKB5OnvPQyI1+BNsDRDbY2/ycPFL2zfNzI
	WMox9GORrGJnkwJ9FtpnTZF2DKBkLibjB5n+T+trnaMgQeE7GZPso1n9EgNbTMM70QpAPZAdOI9
	mTdHoiVeqZCwqZfgePKUbrcJd4Vy4WR86JL4VwIsMI84Vj+JOVWfPwO6loKgOqfIpuXHH/wK2Pi
	h3fJEjAU927hLYTSf5xxrhcYbAUxA8mCvOe+3oNL
X-Received: by 2002:a17:907:1b08:b0:c55:70c7:a1ad with SMTP id a640c23a62f3a-c55d1507535mr25886666b.36.1796936305288;
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Thu, 10 Dec 2026 21:58:20 +0100
Message-ID: <20261210205822.701768-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for open() that the cover letter of the RX buffer series, now
in net-next, said would follow [1].

That series went to net-next, so these are sent there as well. Both
bugs are old: the first goes back to when the driver was added, the
second to its switch to build_skb(). The Sashiko AI review of v2 of my
earlier series "net: bcm4908_enet: TX ring and DMA fixes" reported
both, and I then checked them against the code. I have not seen either
of them happen in practice, and neither bug was reproduced.

Patch 1 makes open() return the error when the RX ring cannot be filled,
instead of going on and enabling the DMA with no descriptor ring set up.

Patch 2 makes open() fill the RX ring with netdev_alloc_frag(), as
Florian suggested, instead of calling napi_alloc_frag(), which is meant
for softirq context, with BH enabled.

Tested on an Archer AX6000 with OpenWrt and Linux 6.18.55, with the LAN
going through this driver, whose code differs from net-next with this
series only in one tree-wide change and two test-only module
parameters. With one of them making an RX buffer allocation in open()
fail, each of 10 attempts to bring the interface up failed with ENOMEM
and left no IRQ requested, and the attempt right after each of them,
with that parameter off, brought the interface up with each IRQ
requested once. 20 more down/up cycles brought it up every time, and
TCP ran at 941 Mbit/s in each direction before and after. The kernel
was built without lockdep, so for patch 2 this only shows that nothing
regressed.

Changes in v2:
- Patch 2: use netdev_alloc_frag() when open() fills the ring instead
  of disabling BH around the whole loop (Florian).
- Patch 1: unchanged, Reviewed-by added.
- Cover letter: how the bugs were found, as the netdev bot asked.

v1: https://lore.kernel.org/netdev/20261209152016.3293927-1-kudzo51@gmail.com/

[1] https://lore.kernel.org/netdev/20261202095611.156840-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  net: bcm4908_enet: fail open() when the RX ring cannot be filled
  net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX
    ring

 drivers/net/ethernet/broadcom/bcm4908_enet.c | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)


base-commit: cfb957f319843eee290c167877e5ea7213de0680
-- 
2.56.1

