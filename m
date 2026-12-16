Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413741;
	b=rkUoh3GVw7X/UirNaE28FTvtI49ddSsBSteS8enZDdiWvlowhE5SqMUXOOa8AJe+BpBa
	 KdGYnCLBZf9pL8Viim/WIxXEwtyK8EI4SQiVCZJpzJtyECylwiGHsVcCK45yXOUY+LkyN
	 RKpeDZQ1yTeyiyO9s+DmDkZWWbtSiRFD/4fy+csS/5uynfBlvlvAAy0o7kBb0SffpeZ6G
	 4Vktficy6uvhe13mlyRzsXrdmmQOb27T1RDspzBC8pgnA1Ud5wrKuPVS8iJsijmzCjFeM
	 kuBU+LSr0RiqAeMrtz3JGjdEOldHoEUgCEGGBigByAoFxYGYGvv5heMfK4Ujitqaxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413741;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
	b=nor9fVkhLqIkSoRb1vzRBuBpFzUaUrLAWfBg0Ok7+En0dW+ctzqUIdF9cXq1hNHAiJvQ
	 XRCIsADkCNJUQvkqwJ11tLIQOj+K31Fnocno/MNyhL+VQrYa0p2XNq8U78R9n3DZhdSSn
	 bNhgk7vvgLGWxhO82o/uGFIFQdaJb6UHiw5jc1H3Xfk88+96vaYuczKFw0qkkD2MkzB/E
	 RN00lGjrvhLXVjQPYYUbjdAM9KcrfT9eUlmx9w0zXOuOojjp6efFGbtpeWALbfkHj/JHY
	 /ytx/SbPq8lbDEnZSd4eI4XKnFhQtv1+y/6IfMNVjyS+Zx50MAGqtnjZYxBfQbQb+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTwBwPTN;
	arc=none smtp.remote-ip=209.85.160.97
Received: from mail-oa1-f97.google.com (mail-oa1-f97.google.com [209.85.160.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95144606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95144606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZTwBwPTN
Received: by mail-oa1-f97.google.com with SMTP id 586e51a60fabf-4911df1e196so959391fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:35:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413739; x=1798018539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=LeHQMZJjoahVBEnTY/Ul9etwQWCPWK1a6TYH+Z/Ow+fQPtH/PIYyh78njKKSAJ5ytU
         +s2tacD4srU3kt90LRvFXNGyiMN0LfYUp/DFA3jEbG24GCjnkClLxI45YzP3FE5WrnXy
         J6Yjee/jrOfkpvWyozMMe8loArFCDgofpkmUR7V2yOICCYjU8YYgEU4vVdbUDFzs1YWi
         53SdgtElZ58y4pSkZRKJeJFEEOod5cRjgGjS2wJHsmaaivV8sNRtlZDoyRsFTWQmStxM
         BEKj23xM8WNkq4hJbBbtRux9Znhii9UDF6tI3mTzHlOQeM3U/ceXiBbHjElhaTM5qAIq
         iWgQ==
X-Forwarded-Encrypted: i=1; AL+hErEnQWT3xt1QstKJ23L68WPIeBwRTXa/rYxBC2Axpg2Hxca/BV7mESz7iR4v/057UDUyWbc3Xrs4s0lnecM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdupXYKcYtMJ7lUXBy6uzpDfaxENsItYhqrA7CFpG4lyKSxqy4
	Tpa6Jpry5d30ylIQosq+eIPW1Facsyz5m5DCXComIsjIgj8GPZnb5pdJGBaIXOWsBEGlFMiXX0r
	NeV511D4ldkrG8gjGPeel3bwVg62BWPm2urSRUsc7nOE42+ippSk79g6uO6hQh05YWPmmo3XuRm
	L2nRGbQzOf5hkwWmT7LQthym2TjnX1v9/NvlYvnWduh2yhF3xNYZPcKYiLMXGopDNEyOuRc2NBn
	PF6ssIY3g4bDrzpUVKdzdpFNQ==
X-Gm-Gg: AZFdTZcoqA/UPFcv4kC3F9W/mDxt7An6j6xwWQ0t7oX6rClkd2PSwHMX/W6KRHRH2wk
	f1ywmJwhHzEQXoPoy6SrDOnfbtvxT/SI6vqETSrBmScSEAzau5pEOAjOuDRNYip1heiD5hyXmT2
	8LuGWAFvzQJIqG3AA82jY5isA/zbE/SfQP5949TFJRCqcqURQZvCkcZdyQo9nR4c9W1cPs5RzAF
	WMubT/+rTc6iZQZqyEpiXF7Z+NJh9xeWtd0qzEmfjWT7PGjdTT6WSo0W4gOrY9TRSR3j9WqtqJI
	XbI7idKpT/hHQBUzCM9K5V0frc0gcq7Y/BeQgvDOHdUKRU9Ilr/P0T12bqJBMB6qYjSRmK6VSCq
	drftp4nO0c7IxA84Hu9fe9COjbqAY5tfe+RDI9Ct1dMknjvT6PiS13kZbhRCgM2XlQeTNdVkXPh
	EpZ0NCNoQIkIJhnqcFM0tcv+/DPOqATiEguXR40KTBrae6Rz8=
X-Received: by 2002:a05:6870:b17:b0:4a7:4a7f:f971 with SMTP id 586e51a60fabf-50923fe5e2cmr1442627fac.34.1797413739340;
        Wed, 16 Dec 2026 01:35:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506bb8138b1sm106126fac.20.2026.12.16.01.35.37
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:35:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d9a3a6edso29809766d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797413737; x=1798018537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RevfYKCKlkkIX99TXnGP+1nx/u/OsHnLFDo9u4D+9I=;
        b=ZTwBwPTNMUmOIhMYQQEPct5jS7fb8MLrIXho/U/AFGfNNnGXK2VgVZJJCTXqwyYW18
         f8mn0aOAFHjPsbahLLLNZnz5CU4resIHAN1NcMpCtLrl8N30MSq1CYY7T4k2PK9ewuni
         V3O9KN65QEdAWT3lV1VedwBb0bUuYGg1OS0L0=
X-Forwarded-Encrypted: i=1; AL+hErHp7erbxKMFB8TmMD6RoMlp3EfGqp+92s8sRo2Pko+hmyib+zKWywcEx/pdv+nALx6BGcmuU7byn5Uu2yo=@vger.kernel.org
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33023036d6.3.1797413737305;
        Wed, 16 Dec 2026 01:35:37 -0800 (PST)
X-Received: by 2002:a05:6214:5b09:b0:921:161a:b17e with SMTP id 6a1803df08f44-924364a29fdmr33022816d6.3.1797413736763;
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435297a11sm15369276d6.0.2026.12.16.01.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v4 3/6] wifi: brcmfmac: create and remove the AWDL interface
Date: Wed, 16 Dec 2026 10:35:32 +0100
Message-ID: <20261216093532.1570341-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208122902.176043-4-dev@deq.rocks>
References: <20261208122902.176043-4-dev@deq.rocks>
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

On Tue, 08 Dec 2026 13:28:59 +0100, Andre Eikmeyer wrote:
> Firmware with AWDL support creates an interface of type AWDL with
> interface_create. The host gives the MAC address, the firmware
> interface index 2 and the AWDL BSSID 00:25:00:ff:94:73.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/Makefile      |   3 +-
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 300 ++++++++++++++++++
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  54 ++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   6 +
>  .../broadcom/brcm80211/brcmfmac/core.c        |  65 +++-
>  .../broadcom/brcm80211/brcmfmac/core.h        |   7 +
>  .../broadcom/brcm80211/brcmfmac/fweh.c        |  17 +
>  7 files changed, 443 insertions(+), 9 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
