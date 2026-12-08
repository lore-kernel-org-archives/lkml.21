Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761966;
	b=3P1YwmUZHaD2hxLbhUdfJg0S2xfT7rG10AKse+OZ/W5OUVac7uqexuoNqdNcnBgUokbZ
	 fQwXGtkvedSKI+85rC9lSucba+3NIM0mJqJLocZQK7fWBS1Ew4z0bCIzbFkf1lDivDFTQ
	 /LkIM2rbQjq/oZRPQ2blvLSwx40AH4k7AdK1TCel2gE6p4HZGFYOMuh++La9YZ1drV6GP
	 9E0rIma23iwnNas5idpve93H11ft8pZohtIvsyZON6YsUY+r/h1LADnCBPmNX9CE/yaSp
	 7PvwyFeyh1mFFGLDt/Sp2wjWt0PBTPery3w/V0tcAc778yySZV12RoJ4DDZ3n1o/6YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
	b=XOh9YdXYd3MmIHFr3v748oUyXxX0xgCkD7Hvs+uNZ1grqNRXN/wIJfR6CdyqYu4KsYMI
	 UQOBUx1CNe1EC8R/N6AClJZCQb3bSOppV9/eRqK1gQ/xtjhmvzD/0bqU2Tt2TbdArnSqX
	 huXM1qin4R0fsraKJY+exx+gXA3octe9P3o5aktTnCkGJ3mjN1tUdJvcoqdqFQ+J/Vhj6
	 uF1ObnHYFUjFkG8gGid+BoCHHPZGMsXLTpe/Lb+Hr+53cUN0Cx1/YrwpwKB6qpvaXj1NG
	 JqaZ8/Je8ZjpgymvJO80gtun9BS+/O2qG95AO/3iltf2/w4rVpXWkIOlyfLB5vA6/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=PwnEAuwc;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF1A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=PwnEAuwc
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d3563e50eso110811cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796761965; x=1797366765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
        b=PwnEAuwcOEgxJ25Y4BXzhhHe39PDgaefsXQqFFQjCPnZb1laT+SnISGihe1gRhGd/i
         KGkaqqvHBVdMc367nrOoEkI15XFVzoIuE6LWVEaFPE5Q58WmSaZzitpCQDdxd9TwJwCy
         5CVzYq29lv2CsXnHxDh6AR48rlL/yiJCmFPaAXL+B6NGGgthNRHItFnAZbCyuESz1i6L
         MM1XLcueBotMYRLMGH/k/4sKIa+0norFIrE/meRatlZ3FHFeCA4Q/wQqPD4OV+NK/lXC
         A+A5eRcWm8mamtoAvb7XY3h36apX823w7mdR+OTicarYfZrhupDqA6C5BgvLurxc0EMA
         mJUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761965; x=1797366765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
        b=Tz8g0ZwNGTgYuG8isHeJbBggtHFz6kSJ3OJWEfYqA35yuR5WpVVBjAopqBsS4+AXaO
         jMSW2sNXea2+2SzI6JvaGcOEmvAmeZEUI75afmUU0Kz9aOnFkbGWza5Gvw4BGqwbveL/
         2ufNRquK4vRLi1Gyf8CMnrgTGrLsV9K0wScAAPL00TApf45Dumj+9XsT03AXk9/b5dwd
         Hm5bGaoLkCAG/ij0H3JXmQDy50Zgm7lLnoQ9lZTrV4WbJxaLKbn5F8LYfkEJh/9ksubs
         6Quv6YwiAFxty7KOTs0q/aNj0sDV2v2kxSar+yFHlK85KMPbXA4T6nqyzf+GygAcSkgN
         jWuw==
X-Forwarded-Encrypted: i=1; AL+hErF+2gNFmUaIwvtGJ3ZoJkqiit/lFe+jqPXHXKyd0n7BKp4W2hv/Pgj99UXfbx4z0RXcNy/IB5h+ewe6Iso=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0bZB5CSu5AEZoscF9MZ6rYUOmq0+H9OVhzqRO652oZJxZaOAK
	2NcVNVnCha/EXge7bXNhqGwUU/lzjK9VI7uwFZ+66qNOPljBi1tgO30BZ2EZiuVxxA==
X-Gm-Gg: AZFdTZcp+e2rHD8Z5DVdpxjJV7evORY0Jmp+Q4ITNxIvumHOFfq8XYwyQehJSmapS/8
	m0zKxepn1f9kB5zIiB+7xfjSMN4p8v7uVKLDI/Le5U5hxKcVjynRahSwpabPh9WJmqhUife5Cw/
	9vT/LsLKQhihEuw7bx5eNtkRWS9RUTVD47jav/2leQIg/FxrTm+5JcHAJ6iYEeqJ8iLrWdEImy3
	t66oUGLdJ9W5ngfhqYyIzSHx287T6gcTtOySwHislhevKmbyEW33dcHa3egoUd9PhhDLq6toDkm
	QN4mOGB26ZWzk/zgzsW72u3dAZhkhiaQ6cvxK2oft1g1JEiwUsu94ukkqK2FnWGVrXvQGvNjl0u
	m9TPSgE3AnaJLbtxvkLgURLVqy4YsYvUU7GRzxNdNEHQaJpB2VqyL8mgmWlxQ2JxBQGJv0JNbdu
	/D+EAkxQYx23jbCwCZtYR1SCZBndYsUPEB7tyZrdOx5xHB10M1/Nkh5emv7uHIUs1tn09H55sf3
	Z0ZOEdpZxy8loD/A0YVEv31h6xVOGpndQbkMQMShpqBnsvK/tXpR9YiRJgfLRzc63/RfRz3aCtg
	xvC5clmjs2sGPWRColrDFkkPb1JS
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr2989931cf.30.1796761965222;
        Tue, 08 Dec 2026 12:32:45 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c48ca07sm4694601cf.22.2026.12.08.12.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:32:44 -0800 (PST)
Date: Tue, 8 Dec 2026 15:32:41 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
 <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
 <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>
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
In-Reply-To: <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 08:23:10PM +0100, Mateusz Sikora wrote:
> On Tue, Dec 08, 2026 at 11:41:16AM -0500, Alan Stern wrote:
> > If that is the typical pattern, you could add an argument to specify
> > which URB in the array was submitted most recently.  Then unlink them
> > in reverse order, starting with that entry and going down to 0, then
> > starting from the end and going back to the specified entry + 1.
> 
> It is the pattern while data keeps coming, but not after a throttle:
> both drivers then resubmit the free urbs in array order
> (usb_serial_generic_submit_read_urbs() and acm_submit_read_urbs()), so
> if the free ones wrap around the end of the array, the most recent
> submission no longer gives the order. Both drivers would also have to
> start tracking that index.
> 
> As it only matters for cdc-acm, only on close, suspend and disconnect,
> and only during the unlink loop, I'd rather keep the plain reverse
> order and say in the kernel-doc that it is exact only if the urbs were
> submitted in array order. Would that be acceptable to you?

Yes.  But let's see what Oliver has to say.

Alan Stern
