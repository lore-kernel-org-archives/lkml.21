Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263174;
	b=aDi1uglSODpkCEwhIb4JWUs+Tdyy2iufqqMvvZvUA66Pe8GBeNIvLQdgCqr7I2/WjfXF
	 cqea9xx07vhLBvK1h3xdxQpRYaoD7VloL2sLVVASB1W5AIclyzRYVGY7ydf8K4zkMG2lM
	 2B/6AZMuLtuMAqajGfIbDdAZnYlYZeGVBZoZs8DMgQkK7FFCSlCO2tBX3BmJcFxwYz5ag
	 uRBKkD/Xd4ukz2PYMxKOCXhpwbyDN0GCFchiiX7BzEv+5mBt7wh2LsXG6jkstmBw8NbKW
	 IVPYzNXa2q/4FTb0PsiyFWWKnsIzEtTb5Q4XhVsPgXSAO/8iX4SUg+7lULvLfWCxpjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
	b=e80hfVh5ggVxI5GyJ22mxJDHFW5o3d+P15uJDDH6lEiGhY8u7NURBmt+DaHuGCN3yodk
	 uq0+ORzJnUZ6gZFTr5fuzbV28MVochNYWSGjNeF671FFNrQ2ov+3OYnOtorCV6GRJHGJT
	 bPKPt9qYIPZsh/sG4ItRAKfHsEds9pJd+YES4yfnupA0WH48F0p3HscvGH8TnRTuSrJzM
	 Fls2dhSF/buQavXKQYfve04gurpqtG8mZvjxUmDpo7IwnD2DYoHZx8WfeWsz6Q9nf8aES
	 6/s/mH92dhe+/6pcAKK1mO5zIXkY5ti4OGWS2ZodbN6D2UrLaFBY8w+CaSZLU3Vv0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=C9r+Drp7;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F54D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F54D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=C9r+Drp7
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eafee7931so25312611cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797263172; x=1797867972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
        b=C9r+Drp7+p4zDIA+jZ4oM7N0rXA1w0v3WOw3rlCr+13aAuNvcU3xAhv0/wImLbcPTF
         QD+bFYE0BqDFBREjK+Mq3GeTsvVZasIT68KbWo0ylCQ6EeZSchhhNG5RB7HqaLc8h6cl
         1LqeZTjjF2mPkp+BDGDHRTpxa9X3zAZjilOniNYR4bYXio8Pal2Sx4JzN3LJ5+mczO8Q
         ejyAgJjMINzOg3tLAlPMUoxIoelC8/js0cSgMpkl3qlQDj+bCF0Hotlzu1ZGZ6zPHRvV
         HF+ACmDBK4YP/xiII9GSvvNriEcGGDrD8VDZUdx9NLZKooDBmYeZjTrXMHYHmJ79AEd3
         v+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263172; x=1797867972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
        b=jUt0Q0002/xcQ/VHiPH8u7F6dAAM21m9NYfW0fyT4vExxKcAIZJljBrhtIq0YcioCM
         tuBsWNCj0wkJ5L6fPmMkB//I2MzCS2ZZVJ8gXxkd6ZYwex40S0EdprvBERaMJJ9aa2Gq
         yg7we97ySuHSjGXjIcA+sW+OpnUtgm0+Flr1zVbHjrtsmu8jROmtUvNnbuh4KNkahCtf
         6laHlwBTfanak+0LoixeGXvn5zCW7uqTD81Hy9nsbFwyM+0954IAYdrisOppu+EsxM+W
         xUFV3wS4xi8nBZd1qMWyDyb1l9bSfGnSGMF62PtZEmoVLTRhXZDkRmoxQmdn01IXhC4A
         jUGA==
X-Forwarded-Encrypted: i=1; AL+hErFkU3cD2/4/4GyOcfq2Qqc1FDn1GxWCvo/T4JVc+hdt0INo5e9hh5MF9Tc7yhXQ+Lk6sjRbNL/+nX5p5eo=@vger.kernel.org
X-Gm-Message-State: APuU4Z99f1rkzoY6EnxlVL2b/uAkF0AD6fTVBBIVwvpcbbhWDBRmVTya
	lRGtfjvuRgDRsS6qda8ccwu/hav1BGC1b3hwQkUu7nQnhJMIpwHQoNK7uo61RRV67g==
X-Gm-Gg: AZFdTZd5c27Jh7tZok5+c60A0r7vxOfpBNpZOQmurE+6WoNCQ78K+0mdfYLpNcddI+N
	EtB9Q8HivYMhQEHORx2Qat8Q4RE/yxU8PSUtpqRhHU26QnExtI1lilaNTqixPuKXox/JQ5apsVS
	4SVGZikdGxWz9X8DFmEgcwlyItLWGfLaou62eZLEJe/phrXbFYEJ3GR5bMk33e7rgIQhhTPRnes
	9t6cjleZQSYMTOQi9RgqsrNB+X904VRdiNnfaq2eGwTQNPSrTz1YONXEqzH47p+B8RlwN/9ez0N
	Lb/4Dg5ZlcE1nMtPBYgWofHjvhSKSDQn1+Q9bsKD87iZwWLuVcndEKyY7JYWuLZKn/dxrzrpn8y
	Z45sgD1B9jwApcDnYuuIaSkdzDt1o3IgH3eVIhV++cJXscsr8TbsYzDjegQNWZJ83/5b42p/Jh1
	N/BlbbFpJ1X182fUpeOlOuFWJscVhWoTk+Xm92M9S0gQEGPK6r5Sb7SyIJNDLv8tR1MEHWJTs+u
	vde9uWsE+Zt18Yxk4ozGs8pT45CbstToluS6KA6fzI06b6J+CKFGeGIkQc55A6l+oNwSWMkJQCS
	dxGFZzmWSGuRb79D41imElYn1ODFUY0F9VZVvEcgt+RO4MtiLYxduEBdywEOn7Mjs+mY
X-Received: by 2002:a05:622a:4c6:b0:55c:9b4f:f362 with SMTP id d75a77b69052e-55eab59df47mr126134191cf.34.1797263172376;
        Mon, 14 Dec 2026 07:46:12 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f292d2097sm44124801cf.0.2026.12.14.07.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:46:11 -0800 (PST)
Date: Mon, 14 Dec 2026 10:46:09 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
 <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
 <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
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
In-Reply-To: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>

On Mon, Dec 14, 2026 at 11:19:52AM +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> > I would say: so that all unlinks can be handled together efficiently.
> 
> Thanks, I'll use that, and "host controller driver" above, in the
> next version.
> 
> > That's behavior change for every caller you are about to add.
> > Is it correct? Is it necessary? It it a bugfix?
> 
> It is not a fix for anything I have seen. Alan asked for it in v3 [1],
> as a urb unlinked first could otherwise be cancelled while a later one
> still receives data. As you say, that only holds if the urbs were
> submitted in array order, which for these drivers is the case right
> after open or unthrottle and not in general; Alan agreed to the
> kernel-doc saying so [2]. The loops this replaces went from the first
> urb to the last, and ch341 cannot see a difference either way, as each
> of its urbs is one packet.

I don't see how that last fact is relevant.  Skipping some URBs or 
packets and then delivering later ones is a bad thing to do, even if 
the driver ignores the data in those URBs.  And what about OUT URBs?  
The device _won't_ ignore the data they contain.

> I'm fine with either order. Alan, would you rather keep it reversed or
> go back to array order?

Actually, I'd really like to have the unlinks done in reverse order 
starting from the last URB submitted (which means adding that extra 
argument).  Anything else just doesn't make any sense.

If you're certain that the order doesn't matter because all the URBs are 
IN and they will all be ignored, then it's okay to set the extra 
argument to 0 all the time (with an appropriate comment explaining why).  
Otherwise the drivers using this API should be modified to keep track of 
the URB most recently submitted.

Alan Stern
