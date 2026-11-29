Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966707;
	b=4ijo+pgHvAy42n3C9eytqE0ZDMLH5h9L72N24Ya9tSOzDgE9LiKeVmKdXzPVoaQTeRMX
	 fWoKWvKTFUUZBFX908d/pQkWPNMoeOJxkXK28iuF7w4tpen0DqEd7owL8yhkHhn09MqTK
	 Q5/FOed3CfqIQ/Eg6E1SStLs/D7Zl6Llf+UbzAe1nKlVoLGfLyvssgZ2r/o76Pe+hkzVD
	 8tbWq1wCpmrhO4Bsdn7zeO2xJ1io8MyqGQ+G8oSwFfUkAKi2kKGR8l4hjlatIhJDf2JXo
	 I+Taqfmz+Qj2Gnckrhj58jiOcLq7eZx7t0GKOZkLdBxdg4KGJMyc7L6d4btViRakRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966707;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
	b=Drd8rKBrmyFrSQQYblToD71Zek5A9nXGVv9KR3xdVNbuYIwbR5kj1o+8HyBtaq/V1BaR
	 qkXNappIwuAfMTAwwxnlUMLQu49ajA2w/TfYfGFqeRSyvZOWIuAixxVVepcIyXNp5F3bL
	 evn21ojauOvgav7EMgukyNchBP1Cxk6XaRumTDhGoZYatzFPJF6WiX/7oSqdR5W5xFXU0
	 PN+4O61CMXWRjfuaM3a9ubduA/CHihkXCrZXUWlBiByO39rcovWKIRBAajg7ofllRHvEg
	 Sd2ay3EZAHGBuYDF9Z7gB5AEMy/diEMhQonEUNg9hn5skT9J9JgBhXR0DDpAKV6tMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fdqd87Nk;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9903C606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9903C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fdqd87Nk
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so3975435a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966706; x=1796571506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=Gvf+CyGGA7nj7es7JnS9GcUoAi2g7OoGl/KOjATzIsZEZk7TbAl/Yp+3S2Zb5aWzcd
         +068engPFFTWg1mgoOab2umCAFwEr8kjLqlZER8KYybdDKObKBvkjrbK2iOo9IATBquj
         er7zz22TpOKOGBeHJcA4MxsfI9dsdB5rVvbIWtJEYcp3t1hHT1E6SYh9p1MWYxVc4Qqv
         sMyGrrk4jdUxUD9i3xPpOSHdwopUizwEcF2wld27m1MXB8ghWOTcrCEwKkwmXKsVJpsc
         fqFwLBlDJmSh+WG2tZSeO9+XJEW/TVSYTIfx3XIR/N16Tdjve+btmava2rlPEjjELQVh
         6kSQ==
X-Forwarded-Encrypted: i=1; AL+hErFrdw+uDjPgbf7AixWK/yM+QxnPgy/KPZLxmxlzy7oVndca/nwUOwa4opom1nM++IVLog7WJUDrOzSqIP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ikhsVFQkYObLXOI7QTSEmHv2qpR5bDMQdM8lnjYjt3LlSmQYb
	UMRP9vsydieYDA+QYXPD5W9fFMFLvPTsgsiYw3YpJuJbGa/5vGeEmMa5EeYjt/RRVBxM2FKEISa
	VspYngqP5TmmprdHB/btsZl/COlPT6HaaIv98qghYMB2pmZfePDHJY1zqioPVtruRlYz7YTrYU7
	gUpJPZwkIYzcGkw8TNnuvTnZCADicE/3VhRSi2Ea6enkNEzq0stCYVPJkqRdJ0c04giQWK61Imz
	d5OlCoZL7FcN1Wk+/klpuE=
X-Gm-Gg: AZFdTZe7ZEO+JzJTiaXR67ciV7IIbZSkYO6zMm7T0gz8faZ2cPQn+nV6VFEJkTN6GTF
	6m6Dq098XSrig6bbE/TR6nd1SDB/yRCm/CSeQerjbQKHKfMdtSmJFeoAjC7XKHfSX9QSW3RArZl
	0uaaVdw6mhnIAE16iHFrxcNtZSeoa2r1ewVQbl9z8muj4HhF7JxdNh3dMpVpkkiytaWer6jjXpX
	au42pWkF0SeXsVINp/muWhdqW1tucrDtxk12F4SR82GMiW9lE14ZfLQrkwCBAZE+kxOEfRBiLOY
	xJ8/CxGOw17IVcqc1fwHpmt0uesZuV+pNAGzOUV5DzVoI37kOY1hl35LtlFm1IRgRkQrhIlplK2
	rzNuZ1rWF7oTWh4PquNDd08KGEa9F92mTO6BsMGbf1+jZa+XVVs0ylutJL9/CEBN+V7101/B57X
	tLzoFsXc9wgPPcB5TntvHJyyn+MayK5ZkOPxNTvV1czQ==
X-Received: by 2002:a17:90b:4ad0:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b41c938c77mr29766650a91.34.1795966705856;
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffad038sm9101493a91.3.2026.11.29.07.38.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921052e3e92so162713256d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966704; x=1796571504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIbmw46R9ZUZogqU1hTRS+NNwFDMw0BeUx7Bzi6Anv8=;
        b=fdqd87NkodDZfq5EE0+oG8CLDjoKc/QxRWLrffCVxhYw7AGeOwmqql7LQnu0VsalN6
         8Dc2amEaBuplOJC2lpcEPYzJMMZ5eZt7PrYC77w71dB2GVPtvhRCCln0mKcwjwPmElRd
         JqzJ7W0khMw+ASEl2Bz4NS/W2abnPRUrgjoqU=
X-Forwarded-Encrypted: i=1; AL+hErGfnEarlUvSR2NAHVX5RjRUNFHe5hYyAwPZN21ShvX0BZSuECUiH/ABLmeHpl7YaEEJ0lGHSFot/bFOBE8=@vger.kernel.org
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730446d6.25.1795966704517;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr569730006d6.25.1795966704010;
        Sun, 29 Nov 2026 07:38:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:23 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Sun, 29 Nov 2026 16:38:18 +0100
Message-ID: <20261129153819.1017394-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-4-dev@deq.rocks>
References: <20261127124104.233236-4-dev@deq.rocks>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 13:41:01 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 292 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  53 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 434 insertions(+), 9 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.c
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/awdl.h

[...]

> +	spin_lock(&awdl->lock);
> +	own = awdl->adding && ifp->ndev &&
> +	      ether_addr_equal(ifp->mac_addr, awdl->mac);
> +	late = !own && awdl->abandoned && ifp->ndev &&
> +	       ether_addr_equal(ifp->mac_addr, awdl->abandoned_mac);
> +	if (own) {
> +		ifp->awdl = true;
> +		strscpy(ifp->ndev->name, "awdl%d", IFNAMSIZ);
> +		/* Keeps udev from giving it a name from the bus path */
> +		ifp->ndev->name_assign_type = NET_NAME_PREDICTABLE;
> +		awdl->ifp = ifp;
> +		awdl->adding = false;
> +		complete(&awdl->if_event);
> +	} else if (late) {
> +		awdl->abandoned = false;
> +	}
> +	spin_unlock(&awdl->lock);

[...]

> +	if (awdl->ifp)
> +		return -EBUSY;
> +	if (brcmf_awdl_ifidx_used(drvr)) {
> +		bphy_err(drvr, "interface index %d is in use, no AWDL\n",
> +			 BRCMF_AWDL_IFIDX);
> +		return -EBUSY;
> +	}
> +
> +	spin_lock(&awdl->lock);
> +	ether_addr_copy(awdl->mac, mac);
> +	awdl->adding = true;
> +	reinit_completion(&awdl->if_event);
> +	spin_unlock(&awdl->lock);

A retry is still allowed while an abandoned interface event can arrive.
When the retry uses the same MAC, as it normally will, a late event from
the first create matches "own" before "late" and is accepted as the
retry's event.

If the retrying interface_create returns an error, awdl->ifp is then left
pointing at an unregistered interface. If it succeeds and sends another
event, brcmf_add_if() may replace and free the first ifp while awdl->ifp
still points to it. Please do not issue another create while abandoned is
set, unless the two create generations can be distinguished independently
of the MAC address.

Regards,
Arend
