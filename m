Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724799;
	b=TF7GprahpREf1jEP2g2MoEQ5SzVeMJd4ImJ23yOt4kii30jWMs0+NHocS04X4Z+vwdO9
	 XY8c5KtiXZsAZsBX6GDwe+ycpDYpElCFUhN3MRTMAf0SnlVvX7LW9QdW/poqTOrOOx4/T
	 iPoGylYIjJAfUcWHkYD1gHkbAaGJoAQO194/1epO64FQdsMQxfA54MMXElAQbugWZoIyU
	 m0xoiLg3yIjuR/syBjY3wjc02s4Kks9fnJMxaD4exZD9whF8iJfrB532SUUcCEhEoOTwy
	 RSoSnqV2jDId+V7ztBDsF7GlRi0RYvYD6FNe8TvtNzSRv6RAYuvf4jWmqpUwGqmdvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
	b=TjFY6YT96JcHmAr0e6NL5qxYlCoBppxX4ck+iAUYAwOBgmdRzQmAUahBsGO0zYNMNZnj
	 XUquWoMB8mTqblzM9IK9m5CbxRoHFAbB8rGUjJtfwPiSTP9F/3If5sLEF3gftSR6x/Umm
	 wdvK+Di/M2wiC0gwUiwmsNnjEZ5hr2ehwgyfwl74UPlVNQGk5vuXMZcLizntOCw+RmtGw
	 tWG4EIz5j/xMaPUijOHW3dzEJkyqC0mXqxQUSQseWJLSjDA0D16FZ+F6gVi1bbDDMTjid
	 +Q2qKgK/pFEF1hgn0PAV3I0r9+b1K/llcs1klRQxqlWdqvhVSl3DvMd98E4IWc+NdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WVZrI3QX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD22606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WVZrI3QX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6230005e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796724797; x=1797329597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=WVZrI3QXh+w7qPuRVMpfvspJ6CSvviKN6bS00sNZuUqQF1WOToguMNTYZ6euDeW4Ab
         Q+nOjUYFTZEdL0tKpOf3am3UiIfOKHZBpusVNEi/D3G2rqbtO2ICPWCy0xRLSGT2vy7q
         H6LQkUjNJUPey7moe0omlkdKEFq1zI8jScYhGQBb9mxrLFbAExVHDE61RWWCRMCedFCg
         hSeKmbEALK62z79pD+gzWRtm3/306SWo6JaBYBF1Wvt/MOA1UfCVViB7/jsboMpsG2gK
         cGogaMgs1ytGCVSX+eZ3P2tjGuqK12TzUyo3HNu5qf5w91YRPsHfkZeSjWqUiSD0tCHU
         FiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724797; x=1797329597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=QP/pmZcu54jLGmt7Lgo0VgdSUd1EdjcHb5l/ZBr0Rx8pIaxBfQRX8M6zKCOLXwYaUL
         wCxqSx6FPIK2OVlkO8tZz3JC5VaGuO+wYW/b/6PxQwMLpRMhwzgR5N6JT/iCQ4TtHmvn
         hOwr26yE9o/iNnq30RBY9/tGv9jGZUzILpGBw7BBPa1LbMOvPGkv7ooz85e4LtZbx85u
         yEFOZrDOZ1pufk4ZD4npf/whVtALw37TE1XvonY8h3WYNV2BNLnsHSzQnSa9+o4FCHBr
         W72MTlsLAJHa1iWqca7qVm8sbmTuamlF6+9HfeDuyqBsL6cRSbPMS+iFc9M0fHHhqeo7
         ifPQ==
X-Forwarded-Encrypted: i=1; AL+hErH+t2tieRlTEiplrsTuYlk+t8ndkXgdEUVp3Znoo1FTWh9773ZGDXVkSNFtXIdFhno7hcDCo5ekik4uoXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ku8pZY9UQUr0CtSqj/+kTCfHeNW6xR/dsgeQbSZPsLB00pJU+
	UrUNfsVABDdVfKPQHvey42ShpMk/dCbqWM5GevEuVhI7RGqMxJHp8rvum+HpQRhkREJdnwxZhkP
	L9BD3
X-Gm-Gg: AZFdTZeFB1Xj+4aIHL0wZo9l7jAreBDFfCxkNpyLtTxUdCL8U4NUkD+G8buszHQ1SzN
	tOcJbMNej4Wa5d/XhE1aDFjzBKOlf9Y714U0gEC4cI0aX5i+fqgjlRLSnUoCUrSUzci41OtfCAR
	66iPAviekTD5XbU0qoQf61H8JfcfADVvLuhIOx62f87JA8oAQsdyyvL6z3sJlUf5pyoz1Er/+gS
	Md1B677T4eHYt4GirP6B4iRPMT7wRRm8MevywChxJrQHs9US0caFUYAWUf89sjRaDWDP/IkFNkP
	2cKTlFSXEqsJ7gmDNpffde69JVzgPXWptuEUW7EgBI8MLUpn7a3mqySYaYcx9j6eIfhMS4fB8Uo
	zfPrFyYBHmKDPlwzKhJDIzY6xHAh6YNGRHi+hvMCEu6rBx3sLMv2xNBAHHJs12uq22tGfJg/Wet
	kuLcs6/5GyrGHWZdyqcaXYWJvS29iYt/0Cb6ywIFhRIWY/3B0XMEr3g+TDKr/93ytS/IalBtVNg
	x9iA6s3Wk/XaYaeRmxNw3vd3+nssVeh7q8SZUdBNqfOp8HRCetkLaIwn5LyPQZFQex8Xk2clY/J
	CTjf5736wtBP33UbpKjRA9/Kdnb3a7uQTkkcH85DkLWC3NEPYnSqTGHRANmhIYPQ0crsk+5J040
	xQhd1yO6cyh/etg==
X-Received: by 2002:a05:600c:6612:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bc06bc3956mr42698645e9.12.1796724796894;
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm50285115e9.3.2026.12.08.02.13.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Message-ID: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
Date: Tue, 8 Dec 2026 11:13:16 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Mateusz Sikora <ms1qaz@gmail.com>, sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06.12.26 11:23, Mateusz Sikora wrote:

> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there. cdc-acm
> poisons its 16 read urbs one at a time in the same way on close and
> suspend.

Yes, and that is inefficient. At the time that was written,
the modern methods were not as readily available.

> The last row is usb_serial_generic_close() calling usb_unlink_urb() on
> every read urb before the usb_kill_urb() loop. If you think it's worth
> it, I can add that as a separate patch in v2 and do the same before
> the usb_poison_urb() loop used on suspend.
If you really want to do this efficiently, use three passes

1. usb_block_urb() on everything
2. usb_unlink_urb() on everything
3. usb_kill_urb() on everything

I would very much welcome if you could centralize this
in usbcore so that we can share the code.

	Regards
		Oliver

