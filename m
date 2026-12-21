Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847197;
	b=nTghLg1mUrZSrU7aa069hNqFp9raGBxanzLWqZWt5bNaKUr12EYzrDsgntY1aJh2lpeh
	 WCDvD72KpLkzIuB5xpUXU5QducrkKpwZvTLtx0YY2XCB2OvvvvlzEAcGq8HMReq2HDr5i
	 OWGvBMAHOwAIAsA+Qz5Jjvu6CJlzITJwvKThIA5Fx+e/KHHIkTLWLLXTg84D5QXQXK6g5
	 KH3Ez9fbmgQ58COgNIPjZxVnRtliqr15ChYREYlFcBVhtAnh2CIOL4zTDTloOsWJ3PJaX
	 Q/qx5vUHd9uGB/Y1cLsGoDRUsdYZx78EsIXiEYNivFI0vp8Au9AR1S8YU2nxHTt7t+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847197;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
	b=SikZBT64XpoHRUj/b1HzVZWYXy5PwfGKmkbSr7Fgzc6shyrMif/xah/7gwxaqSN7oBKW
	 8peq56BMvj4walDkeEDI12YR9AeXcLCpvly7nFPIWZDNl9WIVPo4jgld5LUpuwhUk/FdA
	 UNd6hNc9KKUiwEc3dmAb6bm/wXiyvWog7mz9VgIfrosC012Sa/szWv9EHBQiyDgdaDBGg
	 YZvFzLOruXW9NgQ2SNWqKlObRnco6o2KJVouQ/jMSzKgoZC2E7BWMNjcSrOrfJHcMI8o8
	 Cu6gZOh3qYI4iQURKS22J4Vpr2w+7Xw4KMpE8tIAGep5NKXRzSFY/65B7obnFEKJpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gk74vMJZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kx0++uFG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8AF606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8AF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gk74vMJZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kx0++uFG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797847196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
	b=gk74vMJZYUsrQlm9ifv0EC3L0RQg1oQVZ6EpniAo80E64dQ4y9SbrSJQmZKQbDJKqPUgA8
	B0AzIH7Xbmi1RFsoy+w4mYpN8MXeFgKlgEY1qXu6wgk5OZLqHmcDyFh/RfcJp8J04DJ8NV
	OCBqWf+bPeqyyaJktzLPU2SPgksQglg=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-bCefCvjDPLq7Bkp9ChC1cw-1; Mon, 21 Dec 2026 09:59:53 +0000
X-MC-Unique: bCefCvjDPLq7Bkp9ChC1cw-1
X-Mimecast-MFC-AGG-ID: bCefCvjDPLq7Bkp9ChC1cw_1797847193
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso503749f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797847192; x=1798451992; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
        b=kx0++uFG3zZtZRfXGTGnZgBBTRvbLW1JpPeL/ZfqYOOtUG5t527+NGbPH7Mt6HQPtn
         JEdrKA1eFjO5FI28lrmlwsABbZ1qQ2/FOIHNK3g587fixzCM3fRIL6UWq3wPvDgNRcmD
         X/xVVO6lryz9EZ2OuobQ7AqdK1K//QtfOUFUqhk/MFuXw9DO7ZEcGCH/7j3qfqsRq7Gb
         PMA54NmTL39qHwEdhIobFMdJavYTjhBky4dROlzJ6XtzmwbEx/o5ASSbej4+Az0FfOqX
         Brje5GY0VpXlDpo9nW/iISLuKhhRnEIckjFq/+7R8gRwKxnqvHG6iUwy7QxNXqLNwWgL
         fbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847192; x=1798451992;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
        b=b7/g/H27VkUKGkHNrKO2RCnP9Pc6rg6hh2YTB3Wv55R5GgPmUp7RVjZC+9BXw/MORE
         7xKdjllAWRWty7PK6naw5Bi0YMK0Mt/C5tZXkEBRdd9ylQwPI2XJjO88UHcVBwKYw5Vr
         zSSLjBrbtW+U9hIftR+uzC16xujtQsoCdeSwBG0YHAvAsZUM3nDJeKgjorOF+cTk1TGR
         jFkGeejszYKqc/61wuhy4hgrk19usvpwU9CdoOe/dHSIQ6h9hAgbADRE4R/moe7ZhxgS
         BIUfN5z8fmRajIDzB1iLfnbO5Xc+T6/5brxfEbcHSsvDdeFBgsf0uPQei9DViW8I5wIf
         YBVg==
X-Forwarded-Encrypted: i=1; AL+hErEZF3rRfDr8mGaM9ivkTXmnfON54cxjdMWl8iWG9F7SxXaLS1ylAAZd4pKY9g0ZsOTLy9e2fSYvM4rGsuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE1v8xjYgEem5aOWqHQTLQT9uKGxSWZAp6gaCHhhhdpJuV2ZUq
	4wLyKbRhSZUeQLOaeHdnkfs6NtIGxp/QlgTyuLTPFFSIrectMRnJE5tRylBdPbz/xEm/XKCRMJ6
	3yU4EW5e8YU6gVgMwqOg0gRfwAi4HnNOt1M4b9lfZUtgzA+sRHKwdDhLpAPMyFPiMFQ==
X-Gm-Gg: AZFdTZdxAdK252iK/hq+ES8ClM2UPScgM9mW9oOz+s2/zkxwueGj2/YnRHgXtQbAzOe
	7B4s7KQ981hJkyb9DPk+OeEh3ifRSaDFt2Z+Cgec9ZIgh/U73Jb/7LGGFiqF5KFmdrgfUyxxRK5
	YTsOCM58MUjoeKHm26T1VPu/tNR9GlW3po848VcNzHgirbg8iqkN15QZrQJL6Ju6Dmeds2X7nnK
	J0m9HX8Kn3J7mAAkL/5Un3wPaKyCvHQLUaYXdWntnRAtfvoXf4/KWJiuGlVRr/OTn1NNSziMmea
	IU2H+1Gr2aGvh/m0tQ4pzhvNbTVGJeUiBFp9Gyj2+AFWRynA1lhM9MbYLq7EiZfyhFeDnp/xpXp
	27L93vzMaGot2f3L5VeGdOTUwNSy+aV9leACOhkgNfqcJM1tWhWlNEoFFjomS5CuC7wIWdKfJnX
	vY2LpJ9lDUQxGIMhRHkT7wkkpMfnuf2Cc4NnIpH4ImpdeSzx80eQ==
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4eee2765317mr9503311f8f.50.1797847192442;
        Mon, 21 Dec 2026 01:59:52 -0800 (PST)
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4eee2765317mr9503260f8f.50.1797847191964;
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm10993621f8f.58.2026.12.21.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Amit Barzilai <amit.barzilai22@gmail.com>, Mario
 Limonciello <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the
 SSD1322 to it
In-Reply-To: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com>
 <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Date: Mon, 21 Dec 2026 10:59:50 +0100
Message-ID: <xlv18q1jnecp.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

> Hi Javier,
>
> Thanks for the detailed review, much appreciated.
>

You are welcome.

> On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>> Instead, what about adding an .init and .set_contrast function pointers
>> to struct ssd130x_deviceinfo ? That way, you could for example use the
>> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
>> .init, instead of unconditionally call to the ssd132x_init() helper.
>>
>> The same comment applies for the rest of your logic, I really think that
>> you could make extend the other ssd132x helpers to accommodate for the
>> SSD1322 differences.
>>
>> For example, having a device_info .nibble_hi_first, .segment_width and
>> .needs_write_ram fields for ssd132x_update_rect(), etc.
>>
>> I believe doing it this way would make the driver more organized. But
>> maybe I'm missing subtleties, so I want to know your thoughts on this.
>
> This approach makes sense, and I'll rework v2 along those lines.
>

Perfect, thanks a lot.

> My understanding is that on SSD1325 and SSD1327, one column address is
> 2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
> and 2 bytes, while each byte still holds 2 pixels. My direction would be
> to use segment_width for column addressing and alignment, while buffer
> sizing, pitch, and the packing loop need to stay at 2 pixels per byte.

This makes sense.

> But, since v2 touches the shared ssd132x path and the init and contrast
> dispatch for existing variants, I'll only be able to test it on SSD1322
> hardware here and not on SSD1325 or SSD1327.
>

That's Ok, I've a SSD1327 and I can test your patches with that display.

> Finally, before I re-spin: Mario's connector luminance v12 rewrites
> the same contrast and backlight dispatch as the .set_contrast prep
> patch. Should I base v2 on current drm-misc-next ahead of it, or wait
> for his series to land first? I'm not sure what's the proper etiquette.
>

I would say that you shouldn't wait for Mario's series. Since that affects
core helpers, it likely will take longer than yours. So Mario can rebase
if your series land first. Or could drop the ssd130x patch from his set
when merging and then we can land the change to this driver later.

If you rework as I mentioned, your patches should be ready to be merged.

> Thanks,
> Fabio/
>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
