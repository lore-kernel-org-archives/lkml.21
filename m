Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158515;
	b=Bv+1OLXwYw/By6Bq7xhr58fAxpzoBC/CBcCLUc0EIJNFnTpdsuyqPzW2FQbNGM7CsQA5
	 0RvLlzkWRLne+FhwXXd/ACgYlTZOheMPe6YGNVxtLPL7N/tPyCBRUJcuzOzS5Y3tMx0vR
	 ULRcL1t0G/5kl/c5IKYQYW5iWt7NaA8wHvgcBRRPw7hllAmfKQge9tXO7EybYW+DOBHCK
	 V2G2zsQQYTa0pLD4G2Cths8FqZV4tgJSOAu0ddD0B1oxmpIza6kY8HyqJ96Wm8iU/2dSt
	 zGkrvU1tNQxwBfh45h/LtIzxSYqEfL7W9g9wV+dg/uMznzQZu3Qef0EFvStfdksDbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
	b=quhl3uNszoxusr10u0HiZaPWHJdp1SGm9na8z5Uf5NEowQpDg8Oy/OH6QidK4/dMG5Lr
	 pOngOmgTy9SCRp6AyevRYu3C88BRPNEtPvMybtwq+xeLg2w5y9FfXlGJULieSiL670ve8
	 6bCTGLKvcTrKHvtmkopO99c4Rk43sMgLtmLVp5VqnqPHmlCbrgOxKq9hGGcY89x7AFgkH
	 IEK6z+hMs1Xzqc0buqpKL7+VWv1aXK717KSMyXogAE6IuihKVty+AVensEwoJVqmX97tT
	 yUfcblxTeyHg6qG535oFHmxQYhNs3Mtww9020/8h70skETEGDCE37BXt6QOw6hvlf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=A0peCnH1;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F04606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=A0peCnH1
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d6deecef6so123494521cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796158514; x=1796763314; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
        b=A0peCnH12sEMvje1iVmYQm6H9gr6wDOwjHQsvGHThtM/O0Nz3b+N/rWqgAoUkAXoD4
         w1BoQ7np/ILKMd8HYH+oZ6ERVAMx79y7yNMi7P6pvroCfo/QOd1yeSxnyIUWc0MYDIom
         y2hhTNDymwjm8UY3umboh/4Ys9RMnur/C2GYOcqWHZYI8ni61sErAtdjQCWQmRQ7Pghz
         CkQKTJhArvh7xyHfZIGZTQ7obgPe6CgNZ+gqvyrN4/ojTJCFA24gN3p0pG8MdDtXX2ai
         +xsyjhYO4bRugTisEIDX7CJwh0up5HMp2DKa9lKVkkh55FwR50vw7QT3G3qbRh/I/TIL
         UaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158514; x=1796763314;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWzUAcN7uZee1fBUrU29TfeV7WKZcMnbdW+vhHI9TrU=;
        b=iH0ZfqR2uEYc63vHDfEnyfmJnewXmuqv5T8sQ+jhGONLHFfk7fJdkHC3qVd5RWKAnd
         7TUtVXvXGMydvxz71NTP71TBjLFkiSbGkO6WU3aZGpQbBTwS5Fo3ZCsVyLRe+dgKC5lT
         vEcy8rvN3DZiZhmpCLTXP5uILcgW2SRUJOgiJYAvfbcAaMqFzTmXMWqHqMIaqlEcPP2/
         TNcXJwjOZMuqnT+90K+0h6Bm2HVIU7K5dzbkCsV7pBA2t7Gbei6ifDhepkj2OaKFEiNs
         VIy0A3SjK+rQb+xIWDo5I7K43nNNAhdoy8YbDNEgAoyhsfSqix4SGgR+vB3EU5WsikAb
         EN8A==
X-Forwarded-Encrypted: i=1; AL+hErFyiEMS+Y+MVR+ZSH7IkNWokFFe9HNIgxrFEPRRG2+hYakcXGmzsN4TjdDU3Zpwjou6rt/aN1qbNpob1A0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s97i4tZbhRgXTx7nXpLmNfLExRA3eAC3Lku7nj6kCIbUshlj5
	wO2BhGhIQFAVJWBdZ96t2bRj7hpZad1g+A9VdaW7zRolDqLGFFOnDbFXQEJZlmT7Yw==
X-Gm-Gg: AZFdTZeL3JtmpF/sOk2IsxuyMOAy6Z1EIl7+Q0J8X45I2FnNd5pzZ1WguGbRyWVJt0W
	hDVwrevA/tp9uAL9Touyv9oL2mGctAi1BXC+v/L9682SBe1LwclQR3sl0duocyz4X5iPyBNvOb2
	wPHSwnr3j9n8qM5Jo+DVenq/NOsdzGLzM2ziVkkmKdzLo3e3IT5cLShAf9ADtTVZ9UFkLOPbeI4
	w9FHWfPVF9OoaUk89N77PzLabjbhav2XpiaxnMovVk9yRZDVusPFv8lsnMiMCTSeh0cvzjX6X2D
	d++UzUpCLqLHaiBMVv515rO4ZHcPxG8jiOYdbd6ApLikr9GI/SQriRgIulvwQ7/ie0li3YL6SOx
	yjt6vUU6V3AzTw2xjbZAV5ieP5HXFhFKF+yftNKZUOjQ7UNXgvyRPI8T/S8BrUK72ib/vJxxtTD
	aAE3SCYkRLC4omrANtht28vLv1jOulhOoiVI6wpzuMopZhvVxZSyo9/Asuf6HBWLF2BJKQJDH9+
	8itFAPHvm4UcYJikB2KMpCiT+bqJ/aU3zxGN/AMhT9bVqiGcP5eTD8wz8QX3Q4K32QBWHfB7lmx
	uP3Ua5bN8/Ie5I1V4mjozbiC1dp9
X-Received: by 2002:a05:622a:5984:b0:55d:2fba:6e79 with SMTP id d75a77b69052e-55d76a4ffa0mr709387471cf.34.1796158513878;
        Tue, 01 Dec 2026 12:55:13 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213479655asm330998686d6.4.2026.12.01.12.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:55:13 -0800 (PST)
Date: Tue, 1 Dec 2026 15:55:10 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: lihaofeng@kylinos.cn, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org, 13266079573@163.com
Subject: Re: [PATCH] usb: storage: shuttle_usbat: clamp device-reported read
 length
Message-ID: <5e690176-2e2c-4166-af06-9a35ff190173@rowland.harvard.edu>
References: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
 <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>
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
In-Reply-To: <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>

On Tue, Dec 01, 2026 at 03:24:46PM -0500, Artem Dinaburg wrote:
> On Sun, Aug 23, 2026 at 03:47:28AM +0800, Haofeng Li wrote:
> > +		/* Device-controlled; clamp to the command buffer to avoid OOB DMA */
> > +		if (len > scsi_bufflen(srb))
> > +			len = scsi_bufflen(srb);
> 
> I rediscovered this issue independently, with AI assistance, and was
> glad to see there was already a patch for it. In my opinion it would be
> better to report a transport error here instead of silently reading a
> part of the response:
> 
> 		if (len > scsi_bufflen(srb))
> 			return USB_STOR_TRANSPORT_ERROR;
> 
> Combined with other bugs, this one can lead to kernel code execution,
> so it would be good to get it applied. It has had no response since
> August, is not in mainline (19cc08c1a6a6) or usb-next as of today, and
> still applies to usb-next with an offset.
> 
> The patch could carry:
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

Sometimes things just get overlooked; there have been an awful lot of 
patches submitted in the last few months.

Okay, if you want to submit a new patch for this (perhaps giving credit 
to Haofeng for his earlier discovery), go right ahead.  This time I 
won't ignore it.

Alan Stern
