Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623662;
	b=A3n+Vbjl6LZH9210HYROvWDDJ4uqdwmZUaxozU421KLkIbjlIJRkqUrz8Afr0a2B5Ico
	 Kc8Oeq9BNxUVUf+9h1fYvFXB/janDB5B2MK+i1Wtso/B8BS/v8j5FhmjbBJmv0hoXg6Ht
	 uA4nmnsep5zBTbnchlQ8Z4c46qNZ9pFvof/lfCrbfPOaUYSvzLBYJyhfr/f90z+VyOfFb
	 dW3DzaIvIeQIdBrPMLGC07gTNMMJdwYKuAD0koPPFl5dj1CVIeN3HhstbCgSrWD5g8Eo1
	 1feO990/TMTycT0aKEkuutp0tropsOpHioRyULsoVUORTmmkTLhuX97Mrqng3Av/SWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
	b=HEn7xWp9E8wFfKXOYLhnE2Q22P0NiP+l/0riyXUVHSEZ12wz9ewEvgPRvylDje/J5ZR/
	 LDJspjAmJV2wFNAcyUeldTZotUjASTmET2DERxGOl7apQW7Ym2tEz0bc8P59WT/UEoBXg
	 iMzEh1dCbaj+oWIcfeQ/jondXzzjUzPJ2ZGVO9uW4zWhko20dZ8y04wGZ7hxOU/NDMpV9
	 +FC5PGEYPo99vcNxtQSK3TjduN4xovj8s/5pyz9og19OH70Z+b9oSDYqQOKaDaErNn1kJ
	 /7w7NcWgrpflRocKYbGpWABpXNDkjgWPjo0TY5UVcBVqZC5C6fCSkfHUqtnEAbbkozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF0OGRSa;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC00606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF0OGRSa
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2126842c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623661; x=1798228461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
        b=tF0OGRSaammUhqKh3t65azQNIwoRA+kzFPQRlklnfrrnBrqmjbIpkTy+6RNdh5mNuC
         /T6uh2asK2WlXRpU7/1mMEoRSYa81zLHJNZ4jwy5ESi1O+zQEu6XE6flsbdE1yVvhgNI
         WEXQ7+BamBETWU+NAXQ9afL6zeryU65VLyavGlb6WeooKvBH4VDzknd3U3C68lPnm8NJ
         vPHmxeDPd3PUoerKz+l1YW8bbrX4dL0MkVfmaYilImU5OxPguhIKbb11Fb540oFKErUY
         x+JlxlHoJTLYYDNtBj7V5S+dawaxj4Nln3l1Nlkx6+P/FG+BEAuK8lTPnEBxVe/u+M3D
         O5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623661; x=1798228461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQDCDEn6cVL6+x9akUQUBp9OHCHm9IxUV+IDE0ACTS0=;
        b=n3Z2z6sZEQQIjEgZ+yEs09Y0JVVdmM58+S8+r1RfUYPBAW1nSVwkKNpeLghRzS8uIk
         NsXMPe+gCQppJna4PJKuA05xRpndtT1hGMJJD8uoqRuDyWSKqk08TeOu5zp5UmV/LgiD
         JI1u7HcmH4aiMGWP22dUIiVasgyeXlFNQlZMXNh/yWBuE9rywrhot2Yt0I23d7yEPvNA
         msBeOSd9PSLzH/BMT53AoW/7+4ghFBrvbwDK7G6fK5LErWM7aRsJYuiK7Z221ZnAJgVc
         dkv832PFcUijXoDPyde1Uav/fVV4bBRykkqz9bf0wNTbmYp08A1MhaLcm876F+cEj+45
         Hkhg==
X-Forwarded-Encrypted: i=1; AL+hErGyPO0PQB8W7lWsX5Wtm/lRK9QQsyMJyDgsNnpAKH3nlF0VSfb4Npe1VcTfavLAlo07GN6qZf6RaomBqDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHCJhdLv/haZUOpI2/E7hXSMqdmWy/6nawFEDbivVqe+mgDbBu
	RbW2TNvTeTdmhIb/gb8OCN4Q1Ejf78H5fnCXokm08z0M9BGjMC+yimK7x8l3Pw==
X-Gm-Gg: AZFdTZdmkXE4YvUsIk5G/M0Gfl4ZGHCvG8hVgbmEQsDNCHMsWe5xBtYIp0n/l8zO/hY
	CPsKSYD9TEhuZeCTQFrv91TwIPI2oWRtE5Hfjx1o7N9IxH1ujI0OeKdIFEIS0jX4hcXSRsnU6U0
	yDhfUe9ul/eAlvd4MffmYKjjPVCDqwlEP+sdONQoknMNuWtkE7/GWCmQRXKltIfsDS7918MztAm
	Pz4Fh87HdapVWAeatERQ1VYoE6MAyNRo4Fa9VXGzt4lAXRsP5vJQ46LoHe6s0h0uohI/T75Tsja
	WHMIXQzcqOBOK6MNq7jyi4MQSXPp0oXzdThL11mn3X72e0OzMOfZZeUgiUtezoLiEHKTUxsrd+j
	yF0BLMcTd6irECz9dUC1lFVUTLvi7xI7EMPOpP1fB2XaI4jMWkv0WgcRASYNFAiufFV+5JH9nWp
	fM1J/551A6GtPaY3qERU6L8tWfvD0bLMXF9YPSeF+khhj9gfn++7Jtr7ea1yERUR9L4bKeU5nzj
	ASDV0T7UQBIHFoQts9RE0GOc23FHw0pi2IGSAwr/HlHymzcPD6Pkcx8mgBKmMBsTi/DeTMA2E2E
	KTFRdUGFsrqNv0p5T+1Y6eLTL6IqUhMBYQ72eQ6/3Y1qqw5pEygGQsXlsMJWy5ONLdZLbyYHsAh
	mB8rjWENWNk5l53pO
X-Received: by 2002:a05:701a:cc88:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1bc0bc403cbmr5697013c88.26.1797623660668;
        Fri, 18 Dec 2026 11:54:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:acc0:723a:cde9:fb73])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm14392027c88.15.2026.12.18.11.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:54:20 -0800 (PST)
Date: Fri, 18 Dec 2026 11:54:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Joshua Perry <josh@6bit.com>
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ACPI: button: Send lid events via netlink
Message-ID: <ayVtNeVu4jqQHAhr@google.com>
References: <20261217113809.20630-1-josh@6bit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217113809.20630-1-josh@6bit.com>

Hi Joshua,

On Thu, Dec 17, 2026 at 04:38:09AM -0700, Joshua Perry wrote:
> Lid changes are reported only through the SW_LID input switch, so any
> process that wants to follow the lid has to open the lid's evdev node.
> That needs root or membership in the input group, and the group grants
> the same access to every keyboard. The power and sleep buttons, by
> contrast, also send an ACPI genetlink event. The acpi_mc_group multicast
> group has no GENL_MCAST_CAP_* flags, so any local user can listen.
> 
> The lid had a channel like that until /proc/acpi/event was dropped by
> commit 1696d9dc57e0 ("ACPI: Remove the old /proc/acpi/event interface").
> After that, a netlink event came back for the power and sleep buttons
> only, in
> commit 0bf6368ee8f2 ("ACPI / button: Add ACPI Button event via netlink routine").
> That fixed a reported shutdown regression (bug 71721). The lid was not
> mentioned in that bug or on the list, and has had no event outside the
> input layer since.
> 
> Send a "button/lid" netlink event whenever the lid state reported to
> the input layer changes. The event type is ACPI_BUTTON_NOTIFY_STATUS
> (0x80) and the data is the new state as returned by _LID: 1 for open,
> 0 for closed. This matches how ac_adapter reports its state.

I guess there is already precedent, but by relying on netlink you
confine whatever solution you build to only work on devices that report
LID state over ACPI, excluding a lot of ARM devices and I am pretty sure
some of x86 Chromebooks and Android tablets that report SW_LID through
other channels.

Thanks.

-- 
Dmitry
