Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746743;
	b=ahOTEXDIfziRhZj5LbFFu6YrJtXFp1fEjADPEtr7P64KykG1X/8X7Wkl93GKI4hdOINF
	 9OqMTi9MMkhO++1RNE9bDbuE84YRTBr9PmWAJCsfpnXR9Ni/hNbq/kAqBYRExZ+7PS8PG
	 a8VvgeXnwHUBKSr5Rsl/HA0+Lms/75Bgc64IBGQuMvn8EU+VenNPVvm+48u4eFJ4200UK
	 F3OQ/G7hH4HMG06pUNMfgIERV6GVSNMUCrPCd/aJaoisqYlpPP5gOrI93F0cwh67PXnY9
	 +TMH96jUvJezl5GjofeLrvRXxQ09mRth8nmtfq8O9lJ7lzNBJkQDu7r2JZXOOc+tmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
	b=5FwAZ4fdCoqMofjMRpLApwjvge9880tUBO87BNWgHFiM9Dveie48Yw7/POQB7RtOpZTY
	 eJ6bd7tHipbLOgx/UszoIYR+jd3qUKNWqAew8N9AjbcWClowZ/fDWqyxYavm1tPq+zGkE
	 +3TT1DVAFojhKRdXKJQwqdmHRR/skGx8pODX9MCb3hMdc3mftY7NXFjgycQ83/4i+GrrF
	 oz3rQaC+/niSWorg8eA5I+gOFXYihQuei+srUvtJHFrl5yNOJyW+DxA/lXryrkAbVdDKM
	 Y8Fga0yD7DhD28Su8Bzu4w29OyqlaD1wG6sKzbJQuI6GU0u2+p08BKMCeNWCiKnHUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=YQ3OPV9i;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42826606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42826606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=YQ3OPV9i
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921df18a675so43181126d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796746742; x=1797351542; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
        b=YQ3OPV9ij4G59LQhBk1DRbcV7rq4ZUIiM6YrCW9CsvPx19+/xM13QvnVk9CGhEREEh
         SBOxAA6AdQK2eI4MqEKyV2mBu/nj9RS2ZgGX/4Ye7un0cygJN6YJn4EVsbaw0VVmzcAG
         9joCOuid67ECE85+YccAdPNiAAwSzDveYzDzcNXKpw+OzAYqClyjqy0PEZatET5cw/Dx
         pvdS5Cx0qiPuo/I+YCD294gVpiZgNs82We1JXcPeixeppZqkAjM/BY39mQaH4Rs0gn/2
         moKIXp5EGWR5fncBL5PTyTJKgxoWGFkDnEnBvkUWVLVW1YddKTjMkS4fUxEch6F3NNRt
         /Zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746742; x=1797351542;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
        b=JwFmwVpgWVNYWpxCAEBa9YECVo0+Vu2e/NNyAUAp92OlnWwt0HMcjra5dvnKTK/1SZ
         3qppJ+MRuPm67wNGSVFwHS//pGiAPvwdyf0ze1ASGuuvlzIQwsuIZosj6jFcu9T4cpT+
         A3nMxJj9vPfzqB01IfhFvo7pdkBJw224hSmyzM54nszAQxgyV5Fn30lzVbF8EW6OclBw
         bZRcTOR7WXBe49NKZRBarVWDkvWMlLnnYTQj42Q5ukHVyTQeFsscfdyyDz0I92JCzUWs
         xLf2GR0Wb0ODBlJzUKyO9wUXWq6vtQrJvHjBhibYARndbmWfVpNpB9hbpno+7l4U/PVJ
         wNrg==
X-Forwarded-Encrypted: i=1; AL+hErFLgycjXJm7JxhdpIDN/ChEFMUKC0VmxcYuut8a9q4iqBBy8OW0oGVk0ZfCr1qz8zWk2eJPeFC4kFYsm34=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhxvj3CBomuXr8pR+A1XQ8zXuc7ARxcIhDFOp0VMZKbUZIQrSj
	Be4OxVM1OKmHK4ZudIKDmYCzVpPVARW5wlYn7cRc7HERgEbTxQ/XH+OqZreAgdJpyA==
X-Gm-Gg: AZFdTZe62K2I90pJew3+z3ZJOx+5AmfJqz+BoStynUnvtA7DICvT2YJZ0y/JMTlT3Rr
	n9JekhsHqMXruO9nn9mtmMj7n7D3rXK6uBnj4oE2iuI41HgrtvJPsW3ggHQBDOcEvS4mQd1/60g
	nA3kOd35rSPLxzCJ1Lzb6j7HdODOFOhi8vsbOSx1V6UsHVBwKUL4PEOejxUqn/G6embNWRpVk8Y
	eg7BGDOIqKs01XJIAPU40RfUVrK6g1ou4AuASKnn/NIVB4Rrd0Y7q244gcLPMsC47vC/myGrdWR
	OGlktSnd1OlRAOri91eYHC8nnVYBX08h6Da4StpidxMtc2oRob/QaBSVGRAbSbu6092RMlNhvG5
	1U05KRYuI+4a4F0BRxNYzrTE+IKCibkMDDBRq831A6AZphnn24abR1J50KppAhbnETw0NAhK32z
	VJYJYTBsagsLJbo+69gGCpXTZ9ViFFnR5nyJQPGipjjEPn0gBg+3+xJDdNQNb+407VJXM4b3g9F
	CqPNVao6wUzQ8meErXJGFC0NbPrZ73fVDXAHfDyaMI/mN2/dPnn6J/EZ8MikaAgFeRoWd70s9tV
	bdjj/08Exz7JTGKXgAUomOyb+Y6k
X-Received: by 2002:a05:6214:2f0c:b0:921:3f1a:ee86 with SMTP id 6a1803df08f44-921e2461299mr188255846d6.25.1796746742086;
        Tue, 08 Dec 2026 08:19:02 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm101934346d6.16.2026.12.08.08.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:19:01 -0800 (PST)
Date: Tue, 8 Dec 2026 11:18:58 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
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
In-Reply-To: <20261208160626.17200-2-ms1qaz@gmail.com>

On Tue, Dec 08, 2026 at 05:06:22PM +0100, Mateusz Sikora wrote:
> Drivers that keep several urbs queued, such as cdc-acm with its 16
> read urbs, kill or poison them one at a time. usb_kill_urb() and
> usb_poison_urb() wait for the host controller to give back each urb
> before the next one is cancelled, so stopping them takes one round
> trip per urb, which on OHCI is a 1 ms frame each.
> 
> Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
> array, unlink them all with -ENOENT as usb_kill_urb() does, and only
> then wait for each of them, so that the host controller can give them
> back together. Blocking first keeps an urb that completes while the
> others are being unlinked from being resubmitted and then waited for on
> its own. usb_kill_urbs() unblocks the urbs only once all of them are
> idle.
> 
> The following patches use the helpers in cdc-acm and usb-serial.
> 
> This patch and its description were drafted with an AI assistant
> (Claude) and reviewed and tested by me.
> 
> Suggested-by: Oliver Neukum <oneukum@suse.com>
> Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>

> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
> +{
> +	unsigned int i;
> +
> +	might_sleep();
> +
> +	for (i = 0; i < count; i++)
> +		usb_block_urb(urbs[i]);

Does the order matter here?  I don't know; I haven't given much thought 
to the question.

> +	/*
> +	 * Order the writes of urb->reject above before the reads of
> +	 * urb->use_count below, as in usb_kill_urb().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	for (i = 0; i < count; i++) {
> +		struct urb *urb = urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_hcd_unlink_urb(urb, -ENOENT);

But it certainly does matter here.  URBs should be unlinked in reverse 
order.  Otherwise you run the risk that you unlink URB 1, preventing it 
from being sent to the device, and then the host controller sends URB 2 
before you get around to unlinking it.  The device sees an inconsistent 
sequence of transmissions, with intermediate material omitted.

If you unlink them in reverse order, this problem cannot arise.

Alan Stern
