Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620563;
	b=34Nqyf+xeNqJWiRQzKDqUQ2kMovuK0xpMKc9HCrk+D4KJSCN9PAdGN6tTXc7hIw/7Dnp
	 KKfRBzbnKxm17PSO1Je87uJjG7X97IcxFoQICicmFciTcj1hB+jymjMWXk3IiLIt181Tt
	 LuGilW29FALQuJggIvajhkpgb4UpOBLbEIkmtMs97tH7OE88RYrJMLN8I6u/12lRb0t0N
	 nUm3szSi72ThzioJf1DNDsfyWYap6RtB2YCcdeeHF/StTyVv4yU85HwlEfhwXx+w1iUVH
	 V99CatPBWfjAD/wqYe+HEdJ4QiATA4FzkdUkyUk/nYLGP7Q1Gz1NGrfxNRcNJJ6K4TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620563;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lvpjTNMmbH2yH0WaiQJQ1mP97yIItcy3rbqzcyogRgw=;
	b=Mqe2hPMHjY4bCw3iwbO7TaU0m9tdKe/FiOkfIBPpG4G8PdcgPE978K4QWWgLWQOAuPRF
	 JJ/N7jvfxSkZA3f/SmVdveI2xNe8B4ZD1q8/IxPIfosnfHRAN/PQNqA77xBr5c2lt+YpK
	 nnotdXvkoKjPxsqHEP/arWH1KGzYtFAFHWoCTAJwwTy2O8iRDoA49zTI1Uux+PW1gIbGj
	 pzWI7KvQ3kSe1gCHRRO/iRXuszOC4d89zU/IVUpHwHeTbFNdx9HJTZ7qWnNQhwPA9XDzX
	 qNp0ABaxMYnxfEnO1BcM2F2Sev+9X9Mspm//vfFd1/HRmgAz7f2Kyy3wCtHACbi6heA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+FW7i7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7429606A32D;
	Fri, 18 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+FW7i7h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797620563;
	b=UWtYw/leHlAJU93gBdY1ufoRZf3r7Ybu6PxF/zNy9v9H2dY+9tvp/573ibGtundesP0A
	 rSz1xzZlEa3NGjO0qP97PfaL6UNU71wpRTJC/4GzwHNjOiBSEoqTuedW+VUI4bUbix1gw
	 GgvH3gsuNU+aW8MEooohQn+Cms6s0OIMT1XiAhJhMrvrUiyV3yfdnIUPREu4EkpXDeWZQ
	 eyXexuMLMuGXQDShs+qkyV1v2ydpAdNNy03xOw/W+PBSzLT/bT6JQWyzGTPx6KF3Yh++J
	 PY7IGMBGxVcUWcRiWKj98hfWK5+c3ZtVKa0BTc40LHK8X74GugewhueerGVneZfCFFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797620563;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lvpjTNMmbH2yH0WaiQJQ1mP97yIItcy3rbqzcyogRgw=;
	b=IMkOeXatZXdljuPUoCEFsxBGpwXvVWYFRZeHBpG4PztdD8t/LdewPJ80nVrcm6e69B7Q
	 nrEirHseJK4lNh6p5d3HmV5gbtmA7HQVV5gJaTRXE7H9MNxORnL4/5GQCJyD3DOpzeH+p
	 S035a6UvyV0Tc79k6i+Ligv8Djbl2O0ULuug6cO48rGG84CO0SLgR+tyGFJ3rXG4PxdN/
	 eW5dCwUXIXzUFR6zHd2QnZ1OgDIzrNBhvLIEByRktFjD7gtZMPUkQaj46/SVq1u0ssTyl
	 hSKOGl59GyWY7TZ9AhU3ZT+OD0Lcb277pm0EcwpfzTWOpjQ313qPFZLfR1ho0zPV+UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B664E1F000D9;
	Fri, 18 Dec 2026 19:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620563;
	bh=lvpjTNMmbH2yH0WaiQJQ1mP97yIItcy3rbqzcyogRgw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l+FW7i7hZvO0Uu4JMBEMBpY7Dul4Hm9GqoZ4NvWm9q15FB1Xs200aHK/3OL0z8bkG
	 b/Eg8O2W4FtFUE22oKlN8ULHzqlmEMQmFHnO8DnUg5P0hGwgRtcnNMc8Qa0WUpuzZy
	 rsARQha77xxrUbjTZgyrmNGl8hFlEbxhQXQrzzKGOMlOUZfWS0RxgSf44WCYoOumVq
	 kAiN2DhZSf/z6WF01Ovp4v7zOzmwAhU8d2xgH4zTGaB4AkZO01bfDDX4L1SEwmSUY5
	 SGAlU7Ql0NC4hU6ee06M62tOtsvTmMEyBTOwkuQxUvKC50MugRgdYMfgXIdtdtQPBQ
	 Hx5lFJAGYsZGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 150C45547F;
	Fri, 18 Dec 2026 19:02:42 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH wireless 0/3] wifi: end scheduled scans whose stop fails at
 interface close
Date: Fri, 18 Dec 2026 14:02:40 -0500
Message-Id: <20261218-b4-disp-7d662483-v1-0-c7f5badeed9b@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4Xs2U3oUivxV4wHSp+6xiDpopIQ/
 p2qx8lkZiFDVhgdq4Uy3mr6HAq4XUX9rRuuYE2FSWoJTlzL0XNSG/mQQhDfNuz3se6cR4Q0VLI
 x46Lzb3mij2Y8YEbnv7FXvKOfvkda1w3w/ITUfgAAAA==
X-Change-ID: 20261218-b4-disp-7d662483-45b0a14ebe23
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Luciano Coelho <coelho@ti.com>, Eliad Peller <eliad@wizery.com>, 
 "John W. Linville" <linville@tuxdriver.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797620561; l=2364;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=AO2bDEy89Kv79+aMjck/VdhDxblge++KuyLUSr6dFQY=;
 b=9y04ke7W8bRuyNm9+p28AH6BDgL/1qdETUE8UKfvRIJSxDbcIFcJf32D+Dz2rUV5Ihrw9eQbO
 1b5qTZXjHCOByGPNswlVIKHehjjceITaGS+Dua6TK01P1sVNiHk8WZQ
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

When stopping a scheduled scan fails at interface close, cfg80211
keeps the request and its req->dev, and mac80211 keeps
local->sched_scan_sdata. Nothing clears them when the interface is
then deleted while the wiphy stays. Later reads hit freed memory.
Two were measured: a stop requested on another interface, and
mac80211's RX path when a probe response arrives. Starting a
scheduled scan needs CAP_NET_ADMIN. The series does not change which
interface types may start one.

Two ways in, both measured under KASAN (see 1/3's notes):
  - an AP interface with a scheduled scan is closed and deleted, with
    no fault on the device. Before ndo_stop, cfg80211 stops scheduled
    scans only for stations and P2P clients. The stop at NETDEV_DOWN
    comes after the interface has left the driver, and fails.
  - a driver's stop op returns an error at close. mt76's stop ops do.
    A series on the list makes them return 0 [1]. That series does not
    change the AP case, which needs no driver fault.

  1/3  mac80211: end a scheduled scan when its interface is stopped
  2/3  cfg80211: stop scheduled scans of every interface type on leave
  3/3  cfg80211: remove a sched scan request whose stop fails at close

1/3 alone closes both ways in for mac80211 drivers. 2/3 makes the stop
happen while the interface is still in the driver. 3/3 is for a driver
whose stop fails both at NETDEV_GOING_DOWN and at NETDEV_DOWN. By
reading, I found no such driver in the tree. Such a driver would keep
a request whose req->dev points to a freed netdev. With 1/3, no
mac80211 driver reaches the removal in 3/3. Without 1/3, 3/3 still
leaves mac80211's pointer behind.

[1] https://lore.kernel.org/all/20261218-b4-disp-2d130fbf-v2-0-a7e077da80eb@proton.me/

---
Bryam Vargas (3):
      wifi: mac80211: end a scheduled scan when its interface is stopped
      wifi: cfg80211: stop scheduled scans of every interface type on leave
      wifi: cfg80211: remove a sched scan request whose stop fails at close

 net/mac80211/iface.c | 15 +++++++++++++++
 net/wireless/core.c  | 33 +++++++++++++++++++++++++--------
 2 files changed, 40 insertions(+), 8 deletions(-)
---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-b4-disp-7d662483-45b0a14ebe23

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


