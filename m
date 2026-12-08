Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748081;
	b=aaVZUd3zqY7XLvJy7vWY+zq+szBspmpcEytvfYR57JszeeHDKKkk0s3WopeZnQxrAmii
	 ahzyui0TZCr24pbsA2OBi0s4UFiXdLBVvfdcDSvKiTt32w7bZaP3YPrDEjzJEaOLfaz+P
	 OqYnbjS9EOuklO3LC1dW8uTbU/434O4dTADc+KeCnZJ8grWUPHMWsiqIktsAnph9Bjo3i
	 9nd6kXaNyWfjx7cG9xmOsRNmTr63ofN/RgPpPaJwY/2ku+ngItNMlSfe55s3RDVImSfiB
	 hzXAcQKSR6xGqkdxJDUzCZPY2IKbGa0Ck72tETmrfn8oQ+8RvquSgLA7vMjdnZjIP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
	b=kRMxQJHguisPdfyTKPVx+pk0CDydNWQByPkO9LSBf7WMbqlhEYkV0aL5Vzb1cbvLegQO
	 qLpYqQWtYOHhK4jDCIDjElZNPcwsAbt2MlStRl4jGF9WPR7ahnUNnQqbujd/kflYzVLTw
	 snGKepyUP83LGpd2X7+qX5NPqmR58B0fWUlBgJiADlZ3EUMQNrX1sClrVsU46z6AknXMK
	 1Ym5cqoRmVmpmTYJdtLxK/2Cbg1DuGicBYRsIddwtzSeRoywClfvXSOs/T9xI7gXYx3mW
	 2Gi1YDDJtwZHdZVwEiGmesW+hPThk19qhUzeEiEOxcqduMoKn/6VMUIdUXouxt7ZXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="p1/QY0P6";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D6A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=p1/QY0P6
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f22a8515eso3367385a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796748080; x=1797352880; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
        b=p1/QY0P68fFcRnLFdf/mctFdT2/Ppx5rTNCbiuCjRGxQR4b4v6IlCVTvg3Tg2CAUpC
         pkoiIQqvaSirKzhTpJC46EVfPwJxef4tIdWzffZlmChdmYpbnDdT6gRgDgxhfp/zVCgx
         w9mfTMWA0U2CLTfcxYdTFVML0IoOxso2eVWaSHX2yr5ogcJNMMbdBuABKnnO/+l8lkOp
         tyDY7rHlJUH3m6LpnL8VwU35Z2a11Oz3Y3xqjkIcZ/lNaEjSYBtTxozVyq/s9ycn1MTY
         uVr6E2BE39uuqESIUKcvM3bgSVX1RrpmgC+uYr+Ub6M0sU5NgNuIL9irO57KmlOIR5y3
         Lvpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748080; x=1797352880;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
        b=rgQyGOTIWcA5U6Rq0pkZjD5/92y4MtjS5CvreU9Y6l7dVif9MoLVctuukfOLVk+PiU
         eoriidW8LmcWzakw6MHY5CI1Q3R1sbrVklbjILImUj+umsCovTt3JxWHcaH2Xm2qaDhB
         u42KaphlsDPXvefmf8yv9TdTJ6caqMQSsKVXT9pNWuYAvbKfpiTngH/0fvSj77KA5xS8
         nhG2oeL0z2Kfa8RTDYL+N1jYIs9fZGqiKKwdgHN3rowpQzBLdqMeAxdJfqDRsUfqc8mL
         rYl1N6OvxuOBtJ3HrhYDPKxGrl5ufwBxmmvXjXI6Yzu5XeFGiS4VdqvNSZqGOOmel66F
         4UPg==
X-Forwarded-Encrypted: i=1; AL+hErFploRVLKU8vmHYdGAZDV0MmfdQXXE0WI5+NBWiVHlTyFLci5M36gcem19Bcn+NQ5Wl6traZPT1QdNA+3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dS827uqMU/LsQrSEFOMAe8L0JcssQAriemRfyblRfl26WA2Ec
	Ups6RWY9bn4udzfBWdB4vhVHtRLTuSAFNbpRSwxKl5R9mLcFX7EPmDqmpm5g4JbCDgxdwOcWQI5
	CwffyVA==
X-Gm-Gg: AZFdTZexBdbLq+TXv+CWJIkWuJ9CL7JjEndwItbBAVKMbJNagRphooEDeX3ygAc7aYa
	ArWu0TxERHF9dZF4SLhHcLFqH4xq00YldsySulVPMRYZ0Slz/ieAv6Ra7aZe+0BEGmmQMiMWMk8
	3+OEJI4wdqEcAsGgEKoLFGt4DS3/GbLEvVrDiScbcAhtMcGgYcXai1GuzuUYs71M2SJoGNz9C5T
	vg1ZsT3A9tFmTdUTM7qlp6Zp2fbSUf7EAtXOQrgk+wLNhY5DxMfyavToAYkJr+gxwfLdK8YL5z5
	Pu7XsnvdemJtAIBYmqd/4pIel2b44O0QOIX8n1WVY8xAfYS8IEp5Fo/F0nvoWVb8su30y/r96XD
	lKT1sEwAv8mMDD8Y8gog648xkK9l22JMCHqByRj0LQ9fOvHA/PRdMpPMOPpIHcinQOE3lsMJRYC
	ErWviELJ+GucPqldKIxIpMeDFb1itOJ6fVpBbgnWFVTYZHTp7QzaDsszvipI0ZyZLAqni5Dvc1R
	X3kWKM6rxhOcM38RW06e+Y72IeAWGSvqTz1HXFLlgeVV7EnROdeQplNWtftJkq5/yieorGf9pMI
	7W2Tz2+sOhCjmHTigiOxI4BIxqTM
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr11614385a.46.1796748079878;
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm1208412985a.16.2026.12.08.08.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
Date: Tue, 8 Dec 2026 11:41:16 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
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
In-Reply-To: <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 05:27:32PM +0100, Mateusz Sikora wrote:
> On Tue, Dec 08, 2026 at 11:18:58AM -0500, Alan Stern wrote:
> > But it certainly does matter here.  URBs should be unlinked in reverse
> > order.
> 
> You're right, thanks. v4 will unlink them from the last one in the
> array to the first, as usb_kill_anchored_urbs() does, and the
> kernel-doc will say so.
> 
> For the two users in this series it narrows the problem rather than
> closing it: their read urbs are resubmitted as they complete, so the
> array order is not the order on the endpoint. With 32-byte urbs as in
> ch341 nothing can be cut, but cdc-acm reads two packets per urb. Killing
> them one at a time, as now, has the same problem with a frame per urb
> as the window. I'll wait a few days for other comments before sending
> v4.

If that is the typical pattern, you could add an argument to specify
which URB in the array was submitted most recently.  Then unlink them
in reverse order, starting with that entry and going down to 0, then
starting from the end and going back to the specified entry + 1.

Alan Stern
