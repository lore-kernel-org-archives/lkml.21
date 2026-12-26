Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266227;
	b=mYtAIoBmI9SbwFDCWtt/pqNPYliPfMaiSU65xodG/35JM/Tg0TSeHbVnr81zVhPHZ8ZI
	 rEp/5qkL+HzInDXaXjWW6/+rVEbc3dEipXIE2TGhoUS4SqEHeX9xxxCPXIyRyCX301hJy
	 ibiTSzz58si+3ESAUHogBATPv4q8jF0guQK+55yVwehDe/DfyoqpZwrtNUuTISYH+1Xw7
	 OJH3OSnnYzK+hg8KkcZRzPm5kiiBlObQoKKDMkq7NmznIStw4EzbUorlNrRh8hPLGNq0W
	 AUjL4TCw0hN3c1uCQfyGDQEr7oFIarne8QAjf+IinabG7j4nEbLStavS4ccEP341/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=KEuGEYPhI1LTa4IO3D4CQIWc6xLy8084ZBFqVh7oGGg=;
	b=bTFqLZ2QBnExploloOP3xajgmsvsK91csLE7ZWKLPd7KCulUJ/Oiob/Asw6wVtGoZXHF
	 9wiAzD1cAHDtK2Z70r41hAZXulcRoHcVeM2OLvyZhrB6/Ynin4js1jSCK48UUy53XVYAg
	 MV0l2qiSS4DeLqJLlgAjk5hIMs6u1qobn+NSym8ruvtwJURLCHmihFmasI7Kg2F4CBUHF
	 aEshBezees3rBfCVR10nl4bjurcsdAIEcjjRRkFn2JStyEV4I4tlpsGppYZcv4cGEl+hL
	 p00mbE9pjDkx7gihqv0NeTMxYDzizvw9Mrg1i/DX7fNqxe+Va9WILtOoihpE+m0nkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9kTGx4v;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A973606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A973606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9kTGx4v
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so4703409eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798266225; x=1798871025; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEuGEYPhI1LTa4IO3D4CQIWc6xLy8084ZBFqVh7oGGg=;
        b=L9kTGx4vTdEkqKPgH6Y+yMhn1Nwxl9Gi+I9+h1R4kFAjBY8261wwkAZnFsv25r0kWR
         KYNUBaw3jgKJfpCN2FjqhtXEF8WKhxhc1flrI9aaFM/HKjMDThkaMD0MzxAS0HAIb68b
         4SI3GE6BBkYIjyo3oIUZCS3FDfaTZ45Hm3A6eKQObzUMXSj5DpCWZTJuGrl4nOJRI3nR
         YbNtA/1VI1GERd30doZNuKsOR7V3DE7BQf9wpAsdaREgwRI7gMun5u4/Yd+fRBF61SAz
         JfRkoJztS04BEnc5OIxjCarx4iPBfUSegR1P4a0tq+g+YTAx0qKz3WXwzjbRj2UT5cVU
         hQRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266225; x=1798871025;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KEuGEYPhI1LTa4IO3D4CQIWc6xLy8084ZBFqVh7oGGg=;
        b=InnEi/gPGDjGI9v0e5ioN5GnmwIfT98KKGmFyGukTY4qZieaV2/WZ+2fglHSn74+Ah
         YWp7Wvmu+/pcZoaFNi27DCl1vpKoZ/KOevBrW+CPer6BMlxkabvHnhes67Tv9tpvZ+za
         teOOD0Ry2maIsU4vrUlkZuqDQg/oe/rk9XGd5gNanwpi/Q9TnSOUwHjE4fBkba41Dpqr
         sCmWbTPdpfBDg2mQaPR0ZkUCGtIM4b9T66QuRdUOFXV0BiNYrwO6Td0F88N38A8o95Cr
         UTDeI2zPD/B1rLCX+UfqyDgID8yw1Q0z2LsEApDEM+YcsfzKABLVc70KzmKBZ8rfGB9r
         I7Ng==
X-Forwarded-Encrypted: i=1; AL+hErFu8LFFkoiQUASzM8lTp9u8pJJ44YsyO5EfqQR6uBffBRfzY4mIUqhmbN4Et3SrT4evWluNLHQ67P/kTD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc8Er6ub9gM4C4XJV/P8ousCxd05FyQ7EU3bmKzz504jD7ojnp
	JR8kg8BJw5/F5fFvdpO/8V4MjAUQ7/4w0p2rKtWuhBJn7jDTBQZRwVqw
X-Gm-Gg: AZFdTZeW7vlJmI8nUIuXvNNneXV1jyFQeg2RF2hMjX4+blOKWUneWW6KoiJbUoNpF3D
	0ATqxjg/+j4NEnCH45+mppd3VDGk5AovAMma7a206aP+I79boSD7VdLVniAQoy1WK1Y2Zx6+E/t
	UKj3ETWmcNvzSTPFGTYYKchDqJCvbnL85KAEQuMeevRws4wSJTtuWEqNtxT5nTcwjbJki/OfG5j
	aXG8+gvHZjzS/LUJyyozxzXqu0fcmo60WaHqrxxBlEbQ/YLb81T0J/gJwTGS2YNoCAGUQqPJuvm
	FgTZ8n1f9S2oeOi9havPnKK97H+zcsaEkjLlbwmEKs5QggZX3PSvDV0PP/uBZ/E4PftKPOXHzGR
	RVKRwr3cJEsCqFYlnRQHOWcY+c+T0wU5ffEMRxpzZpoerFQDeLnH1JP1DOI1Cv4rLTsqxI3cDab
	7/bGwr6yyuC8s4xRuS5TYkZdrqT3dptNIAexHX+9KJkgplDf3nyCK/xkK/pjV8QH+b3z3XTB9JC
	Kxr9bzst+BHxkIIlpWOHZtOWbjfiRiuHw+sEwRTx9Bp9sIxvzQlwadOtlbJlK5RXyZWMUwu7rRY
	+0T1zWTLLQEU+GDb/Nw/86OxjfT0RG/atu5d3E3A8oMh06+jMdyposutTuUK1SCKaUNQQeL22lE
	I5Inqpb7N1aLr0Q==
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr14961014eec.26.1798266225231;
        Fri, 25 Dec 2026 22:23:45 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm33611334eec.29.2026.12.25.22.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:23:44 -0800 (PST)
Date: Fri, 25 Dec 2026 22:23:44 -0800
Message-ID: <d221b4961e353030a7eb5566e0ec6b7c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Murilo Scolari <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: xpad - add GameSir Tegenaria Lite support
In-Reply-To: <20261224191356.165902-1-murilo.v.scolari@gmail.com>
References: <20261224191356.165902-1-murilo.v.scolari@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Murilo,

On Thu, Dec 24, 2026 at 04:13:56PM -0300, Murilo Scolari wrote:
> Add the GameSir Tegenaria Lite wired controller (0x3537:0x1093) to
> xpad_device[] and introduce FLAG_ALWAYS_POLL for devices whose firmware
> requires continuous polling of the interrupt IN endpoint.
>
> Unlike standard Xbox 360 controllers, the GameSir Tegenaria Lite firmware
> resets its USB stack and enters a disconnect/reconnect loop every ~2-3
> seconds whenever the host stops polling the interrupt IN endpoint
> (EP 2 IN). Testing with usbmon confirmed that:
> - Sending the Xbox 360 vendor init control message (bRequest 0x01,
>   wValue 0x0100) and LED output packet alone does not prevent the reset.
> - Keeping xpad->irq_in submitted continuously prevents resets even without
>   any userspace process holding the input device open.
> - Killing xpad->irq_in (as happens in xpad_close()) triggers a USB
>   disconnect ~2 seconds later.
>
> When FLAG_ALWAYS_POLL is set, mirror the XTYPE_XBOX360W lifecycle for the
> interrupt IN URB: omit input_dev->open/close callbacks, start polling in
> xpad_probe() and xpad_resume(), and stop polling in xpad_disconnect() and
> xpad_suspend().
>
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
...
> @@ -799,6 +801,7 @@ struct usb_xpad {
>  	time64_t mode_btn_down_ts;
>  	bool delay_init;		/* init packets should be delayed */
>  	bool delayed_init_done;
> +	bool always_poll;		/* keep interrupt IN URB active while bound */
>  };

Let's store "u8 flags" in struct usb_xpad and copy xpad_device[i].flags
directly like we do for mapping, instead of adding a bool per flag
(converting delay_init as well).

...
> @@ -2225,9 +2230,22 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
>  		error = xpad_init_input(xpad);
>  		if (error)
>  			goto err_deinit_output;
> +
> +		if (xpad->always_poll) {
> +			/*
> +			 * Some controllers reset their USB stack if the host
> +			 * stops polling the interrupt IN endpoint.
> +			 */
> +			error = xpad_start_input(xpad);
> +			if (error)
> +				goto err_deinit_input;
> +		}
>  	}
>  	return 0;
>  
> +err_deinit_input:
> +	xpad_deinit_input(xpad);
> +	xpad_stop_output(xpad);
>  err_deinit_output:
>  	xpad_deinit_output(xpad);
>  err_free_in_urb:
> @@ -2245,6 +2263,8 @@ static void xpad_disconnect(struct usb_interface *intf)
>  
>  	if (xpad->xtype == XTYPE_XBOX360W)
>  		xpad360w_stop_input(xpad);
> +	else if (xpad->always_poll)
> +		xpad_stop_input(xpad);

Can we move xpad_start_input() into xpad_init_input() right before
input_register_device() and xpad_stop_input() into xpad_deinit_input()
before input_unregister_device()? input_event() is safe before
registration, and that avoids exposing and tearing down the input device
on error while keeping xpad_probe() and xpad_disconnect() untouched.

...
> @@ -2286,6 +2306,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
>  		 */
>  		if (auto_poweroff && xpad->pad_present)
>  			xpad360w_poweroff_controller(xpad);
> +	} else if (xpad->always_poll) {
> +		xpad_stop_input(xpad);
>  	} else {
>  		guard(mutex)(&input->mutex);
>  
> @@ -2307,6 +2329,9 @@ static int xpad_resume(struct usb_interface *intf)
>  	if (xpad->xtype == XTYPE_XBOX360W)
>  		return xpad360w_start_input(xpad);
>  
> +	if (xpad->always_poll)
> +		return xpad_start_input(xpad);
> +
>  	guard(mutex)(&input->mutex);
>  
>  	if (input_device_enabled(input))

In xpad_suspend() and xpad_resume(), you can fold this into the existing
wired branch by checking "(xpad->flags & FLAG_ALWAYS_POLL) ||
input_device_enabled(input)".

Thanks.

-- 
Dmitry
