Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469866;
	b=4xXYI/DD37eWyZmZ1Jj6sst8B84F6nSBa6MCqx3T80gxLFO/v7ctR024a74EiPCzMyRM
	 HXhHdx3YfAAM9+WWIb6QefXSEPOGYUJa6Eb4v56SH6IaIU6+97RjGFVcfFb9nSzVGyMJG
	 /7+aOD0FfrT6a2CgsFTIZXSxXTOVAl2o2TVf/EvSIp2mfBnJMnC44wJ7GqCsEa63UFrug
	 OKx2NlE0l/+BHRyQ09nP3ap8gmQQUjcnQ2GB2Ze5bg5uqQrC/0nHLQrJp+UC5Mo2i1NnW
	 ha9vfRDbJ0wWpQW/FqVS9YYSUK3QnOPI27LL6leSA3uTww6VCs54D4lGf6mnlusY4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
	b=BqjAWDR35uirCK2jn9W7nN3c7pj43kbUnpwKg3iWT5tgHhpmFSMkbSUe174UlCVp27au
	 1sanmwLygRcvalDXwsdxPVqYMEIEO4P9S4KCY08CbFQs3934v6AiqsKSJfofT7z2s7hlO
	 IclVSwtBs4ljAuWMVEvp6h8iWYcH6U43jOm5KdsDxCunJOSmKE7UXKlCPr9IOS+wGvHni
	 j17ZUeXDHO34HJGCHGL4hYT9kqSBecCy6DutwQe+MlChMfdbDjSiIKGuOlO2QMvPVlCXi
	 xXneniBy9VX1tayIVjFxTdSz43JyW+gt9CwewMGm2YVLNf37tSQkFAkY+XJ6lioerXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD0B606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f5a03b2257so34049945ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469866; x=1799074666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=O9Us5IhdSxe78jZ4GsluipeKXnes6atZuiN3sthrb2grfw3zzpbblYTXCTnVDBiPN1
         BclDVMErIgr3BzguYWcAkteYdvcZmImbv0dVVO3+glL6Ze82gLgwJ1SInoaxijIn0Bzz
         //UlejE76W9eNvVPfKwd1JEv1IwEkSVDOgm6HoQdMz2YkP4+xvo0hfTQNcyHa8a9OlgX
         aiu05Bn0F/tZ2BES/o9rPF1QUtgdYZoI9o1HymFzUSatypPdMV42rDrCUjzyx9q4C021
         Yx89vT00PWPvFP+oSgdgomJVX1ooqrXBFFl5JVePUMTfMW/RbVB0Za8WwlwD0KGwmRtU
         26dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469866; x=1799074666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=ZPHqwhF/ed4eZ1hh30EujeO7FmDnuTq4rvT35DUH++jFVzlR+OcyfK0F27ooDsgpkz
         p0292CyanJXgdswIkVxxhJAXRZcH4w0sd81whTHn2z9WNkaZYCrkHc61qnCQpjHGCXge
         3eqfCecysUDr7Nq8wahhaORAzN+Feie2HpuvaPeLjSLYjuDaRPQeOXlWo/BqOoitVdDs
         sOH8ysXY9lKblv2HsEvbG0LDJTNLAURcIzmHiS6RydbGKvcolTqkLMZLhy7KLrKNa9GA
         w8qCO35r8Oh7yrTNGgB3Rxz9ZtzePCyPHk1aPPU8Uq82zeEKg5m94XmbS0w3PApjVeOE
         hFOQ==
X-Forwarded-Encrypted: i=1; AL+hErEIFE8phk6tc2aIEafGGcs3y83viRF08RnAlKA0qt2tFPyTnciM1VkeirSSG23JUKeC+LyvG4VnYxM0QVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8j5rjj5f189amWPhGeXnZyb4mixWCnvdCsrF3PuKCUBgIqNnc
	cW3kUWoWn1iSy0RaG4PX2+CE9wMnJN61KwbOrI/4TtL61Gj67VU1ruHx
X-Gm-Gg: AZFdTZdOIU1O7fK8cSp1GEdRfYU5Sd7RK8qbMihGZVzsJ4nEmPxw6OGv+zAQ/LYnTzU
	+SUHrnAVxDH3KdTtwY+MNvsYwibrzy7JvSBtOGiGxKbmAKsIAWvODcvJFFrK9GhxeNS/jefS1F7
	oEG71+5tNNiOIS/R4ROaB32ha5SZ6X4XDv9odaoMW2OLKpqU8lJtS8afNtHTgq314bg1F4PmKSK
	tRERLgSEnpvQ27UpoCHgmTLAXEt+f20o8PmvYT1x+tBmxp355KkcKtFO+7HKpA1GCMqekr4Di34
	6TxqucTrFKFOnrCVWCbp1jJnIxU5aoIU304uygpDfpYeQG3Cx74Qs01gLilWZqu2eVtpThDU5an
	vskyGS3Y0YFJWDhmQcEiP38MB/1I1NE9b9mXGFHVTLDgemmWgsJbC9BEdOYfQCQp4oH0zB09wuS
	+rTdsKo2vSlDqctRWMxd06j7RUptKanY6lLohfJ1d4XPdXiBsnslB6l9+FamLbUrKbpT/U6euW5
	D1TsvFlP2rEPRtY5E0TlLycFZfjZF1JfKpn3EYdzbaPpuP/NgEaEW6udjJhzWRqVcIKwSkAM7wh
	AFmbM1jyVZkZrLrhGqzSy5/1kpN75iKQCs0Sc7NLM88rsOsz1vetjp6Honkcknu+K1AX1Thw53S
	dYPL5SigziqgDKRffXKxTBe5BduNQkUqYUAZlnuXvi58h5ZrH8HVCwwxxZCR6EDVpwi2HMnNvcx
	gfWpXqy4+A5e0P3QylyGEllNae9UTxa6MGTPalo/KCO/SD4IuriR3SUfKv+AyOC8z3Iqz8SZDUs
	A4WLHzs36CnbkcVwlbxpdxhU49+qGlWiDJ4M2Os/mBPa6qGf1tmGpTHJG9aNuggnqpatVq848IY
	O+O7
X-Received: by 2002:a17:902:fdae:b0:2f7:294a:5f9 with SMTP id d9443c01a7336-2f77233b372mr174023795ad.27.1798469865725;
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 0/2] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Mon, 28 Dec 2026 09:57:35 -0500
Message-ID: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

This series fixes a use-after-free of a net_device in xfrm_dev_resume()
when software ESP encryption completes asynchronously (cryptd) after the
egress device has been unregistered.  No reference is held on the device
while the packet waits in the crypto layer.  It is reachable from an
unprivileged user+net namespace, with no offload hardware involved, and
was confirmed with a KASAN proof-of-concept that produces a
slab-use-after-free in netdev_core_pick_tx() <- xfrm_dev_resume().

v1 was a single patch that pinned the device in validate_xmit_xfrm().
Review raised three problems, which v2 addresses:

 - a reference leak on the espintcp synchronous-consume path, where
   ->xmit() returns -EINPROGRESS without a completion ever running;
 - a remaining use-after-free of driver-private state when the crypto
   completion runs after ndo_stop()/ndo_uninit() (the dev_hold() only
   keeps the allocation, not the driver state);
 - skbs parked on the per-CPU xfrm_backlog never releasing their device
   reference, blocking unregistration in netdev_wait_allrefs_any().

Patch 1 takes the device reference in esp_output_tail()/esp6_output_tail()
around crypto_aead_encrypt() (so it is held exactly when a completion
will run), guards xfrm_dev_resume() with netif_running()/IFF_UP, and
drains xfrm_backlog for unregistering devices in flush_backlog().
Patch 2 migrates xfrm_backlog when a CPU goes offline.

v1: https://lore.kernel.org/all/20261210081220.971668-1-atharva.a.vartak@gmail.com/

Atharva Vartak (2):
  xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
  net: migrate xfrm_backlog when a CPU goes offline

 net/core/dev.c         | 31 +++++++++++++++++++++++++++++++
 net/ipv4/esp4.c        | 16 ++++++++++++++++
 net/ipv6/esp6.c        | 16 ++++++++++++++++
 net/xfrm/xfrm_device.c | 21 +++++++++++++++++++++
 4 files changed, 84 insertions(+)

-- 
2.56.1

