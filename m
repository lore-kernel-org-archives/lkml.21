Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627910;
	b=xVN9NKPgSPnRsXxQylLEBVVadBH0MCQKptmDqmHVNTRJyAeXtlh9UGkZex8t+qAMoyJT
	 rBwIUzQx3wCsVi7UkbThEbZ4vf4p9daLVwA32sRwu12EzdAg1JH9nW1fPzR1gVRrG4ApD
	 /KevsllXSEGaFZJVg8z7dwYuqlFsXz6EQ3cZ2e/SHV4oDL6bVrTFlh1l6AWlE05dxpj9B
	 AheFyCWrHJH6bqMybHAiA06o3T/zNEg4LnrJhhAJMUWvq/OwfffrilB9dvg330ALSjF5X
	 BzopJMBH3H341TmtP62glnrc/Ok0gbGOU8gogZBQfhw0sB6ll7jlIYIcj+A6L3LNu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NIXAPAx3I8rdEuiAlM9ta3pIsxlncIfjFkhVXi1KKlk=;
	b=vptwKMbZHhlpjTHj3xj2I5ohr+7HEIMj0U2bw6I9qYjv2/+OHt9tb0suqf2kOC6P5Sy7
	 SHJU2Np/uF0rHeKiT6bdxgiVz5HIydzbZvKqjfEu2jV4OMsshVgpl0CW0V9S74rZLYe+7
	 QAkccJg7kj3lNUtXKSSUds6oaqT7nSk49px4/chp0xSb+QzCtMQTTCRK+t68+ETYohakS
	 hlOrrf/OdiVXZAXt/S5qwxC8aOxIGTAqQdFPbOgrQI8E3ICAkd+2rrPM+blOTBEp7N//3
	 9WOb23gAQA6w5lUi5l2N8TAR/+vU0X3ROgRnC74hRyGqG3miLb1Ez/MgoT9iNsaa6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UkPl7x6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710DD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UkPl7x6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2321345f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627909; x=1799232709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NIXAPAx3I8rdEuiAlM9ta3pIsxlncIfjFkhVXi1KKlk=;
        b=0UkPl7x67dZ6Vxhtg1tw89qZd0e7lfsv+wO20K3YUHttX7JkNqf4rHFjhJ8BSY450Q
         OBWlRJc3v4DBXw37pk9BsW8Er/I6RNcsbo6ZQosgYTiESRMq9R96PZ2opciZF9IZOTKA
         ml6AZ7KWnEeYcna1VCbIxbST9GkzcM6zohguUa8aXD1b5/9oRy3QRyhHgRT5upNmTJzj
         9cdBRrWPO+edJag0oghvnfsObRedico1Y+gKl6AsWwu9OInno6fCC2hMSBR6EXoB3SPx
         JxD6KIcEVaCvzUpcq32wCnxkYIHe+nfJAI3M0biaNYra46HUjnqVrqt0eUnbUqFJWsLd
         e9/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627909; x=1799232709;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIXAPAx3I8rdEuiAlM9ta3pIsxlncIfjFkhVXi1KKlk=;
        b=lQtxZHtUjONQyMfyuE1Ra89+C72pmSsGWovBhFs7dNMV5vQGPhPkjKk53MPsf9sdPd
         fxkltXasV7rbc6Cx8MynVZPl7zEStBq+8xMO6HBaIVoNgCqcgZGwr6ZIwPOgRFWxopIk
         ZFO+XosKt2HDXKi32XsM95/5kbmfRtBBzBEl6jUn7HPDjta2A/IxSLlrik9fz6ScBR6s
         BhgTpide4XUJ3LgX/URo2dCc6P6wqSevAy4QQKLRWHqVWPWIR78ecIQgPb0UowWStu+c
         XqznWw/OwBvcN/36Ekd6kZZkO3K83+Asw9GipFZR62rIBWqVp5q5TTghIqg2onebRyz8
         xGKw==
X-Forwarded-Encrypted: i=1; AL+hErFS7y+GVlQIWcNT9q1uF/QYmEWACS9S1UXItEIrHmYoqTtzh7uReprJz2RntEc2i+PXJJnrIyKQbfCZHfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHvHAq4OK1qAmXNwLBI/xLVHCmKzF18PzYAaxpWkqAOVASCjy8
	7BawKIrgAusoWdnZTh0dYZdQ+O70ylxIlH6Be/K26MYOu+qoDKHwtTMv
X-Gm-Gg: AZFdTZcO6HVDmPGM3anMXFccpibVTOKfmwPoXYLLn/CzQdHv0UCLFx4/3uWMpH4+ulM
	6xH8gBoikcvO0NFqXi+9vVrqU0dcgNNUw+7HzTAuBaAtjh0qTw38IhDl+AUVz/tQERdeU8Zs+OJ
	uV2FtxhRQaWPzaXqZBcWIwfevxSUM4EFjEjeXI4EqUje38Qx2HdcmHgRLHfcriTArW3gdiFLVUg
	o+1zESdEvOtRr42RNS+QIJvPpPXWZGlYterZI3el6l+Ffhh5JJBdUPBs1HiohlLNxGywb1OxSAm
	ciYvQ72yrsfWvZoYPbgKG8iI+v40cZKOLbse4PK7YXlEY/36EZMhRlzMClUDaylJKoDMu95QpMA
	vKugn3BVdyI0rO+bkEhbc3CzM66jrEnMCL/jQM82lQcz6RVXUNZSSrs8SURU4/RFeBu2M2Laq5o
	e/xMCA2hxJDbaeLXcnMqHPr0JzJtQEEStI53vqQjjb0R00jieezANjJhoIUG85YW7mpUUSAlRYT
	1KSAIUzlfzqtksIYmkiiooVnMT3J+Inf7CqyFzk+uvNEwG3hUP12PMVcl9PkiMkmTdXlMv29jK5
	iTNsr4HuexPdgQOZnUx8hA6DDdaocdiSNIRipKlyFTYfX1BD3JXNvJScT9bFQCJmF+ABmj3bTHI
	3LJo3nS5dXvg=
X-Received: by 2002:a05:6000:2507:b0:4f1:6dcc:f245 with SMTP id ffacd0b85a97d-4f16dccf3fbmr12584561f8f.15.1798627908604;
        Wed, 30 Dec 2026 02:51:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm49865009f8f.41.2026.12.30.02.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:51:48 -0800 (PST)
Date: Wed, 30 Dec 2026 10:51:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Ashutosh Desai" <ashutoshdesai993@gmail.com>, "John Stultz"
 <jstultz@google.com>, "Thomas Gleixner" <tglx@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Miroslav Lichvar" <mlichvar@redhat.com>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Message-ID: <20261230105147.32a9e8ec@pumpkin>
In-Reply-To: <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
	<8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 09:42:50 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

> On Wed, Dec 30, 2026, at 03:24, Ashutosh Desai wrote:
> > diff --git a/kernel/time/time.c b/kernel/time/time.c
> > index 9d179ba93111..7047d575dbaf 100644
> > --- a/kernel/time/time.c
> > +++ b/kernel/time/time.c
> > +	 * With a remainder of at most one, truncating the multiplier
> > +	 * loses less than 1 / HZ_TO_MSEC_DEN for any 32-bit j. This
> > +	 * cannot change the result when rounding up to milliseconds.
> > +	 */
> > +	if (BITS_PER_LONG == 32 && scaled % HZ_TO_MSEC_DEN <= 1)
> > +		return (j * (scaled / HZ_TO_MSEC_DEN) + U32_MAX) >> 32;
> > +
> > +	return DIV_ROUND_UP_ULL((u64)j * HZ_TO_MSEC_NUM, HZ_TO_MSEC_DEN);
> >  #endif  
> 
> DIV_ROUND_UP_ULL seems way too expensive on 32-bit systems. What even
> uses HZ_300 these days? The last Arm defconfig that referenced this was
> removed in 2021, so maybe we can just remove the special case
> entirely?

I was also wondering whether a multiply version would be better for 64bit.
But this test case is largely 'broken' - the fix is to restore the default
ms value and convert it back to jiffies.
That will work for all HZ, including those where 100ms isn't a whole number
of ticks.

In general converting ms -> jiffies -> ms will return a different value.
For some HZ jiffies -> ms -> jiffies will also be different.

> Do you see the same problem for HZ=128?

Does anything use that (or HZ=1024) any more.
One possibility is to fix things so that jiffies is always ms and the timer
tick adds a small value to it (HZ=300 would need to add 3,3,4 in sequence).
Mostly it would look like interrupt latency causing lost interrupts so should
be handled ok.

David

> 
>      Arnd
> 

