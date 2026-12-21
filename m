Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882251;
	b=SaOfgCTvv0gBOqTksxnR2Co2YOVISQP2F9qH119/rOJNXNVgDNjAizO1Uyog2WJzGEb8
	 bbA6dnZp8i2xDkHIyCtb4j3E48wnZXXPDiHxNR0+MlvhMrACKFA54+rO8sDTbgOpgI+NN
	 nDKJzp9Y4HfnZIV+vRcAft3amqglRYMVr3JU/3HohYryvQ3uE9vFa+BDepS6i6nxFD37e
	 ZzJY8SHECjBgDhzmhOhcOQ0U+UZqjTpBC2jqCpiQVqjWpqWSK54k/GzsfVBYrIk95EEJm
	 OhB1OhlQEsJS9jQHRaJ9qdBhpuk1yg+yEpqAS1zGOojMQusNJkJY6att08JelSh0njQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
	b=E6kp8ECWpA5+nPorVNtGrdSm/ndP215V4L67jeSsHUws3iOZg/9WgFfm8o7hUyf4szfb
	 zIONfREdLSTYgjrfJg4NyDjeJf4A8wUwQYXTCUoToA3kbZRYg9w8NAbltOLxdfcrVzolS
	 RAoXdHyjB7g0h4iEKkjrnwslnp5C0OLzoaFxQEHOLBDHWEmh0qaraezLxHT7tT2xLXo61
	 6Ki76244LpFrmW2HQEKiwwemdqetA2Zbcg76qdhSTHdRlP4lwMIGrlw3Dvka9WC6+wGtH
	 w732RMxWRZIKLyMFW9EYi9HYGsJWi67SHVtI6PI3Y45o+tByDlGLSsqUn4c9RKmyd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDF3606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e6cf94434so725001cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797882250; x=1798487050; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=agqgSiCy7QfiY3mrC0GIL9yNycAD/2lwefguHqXh///8S8HQLD9o6D6+xLNTNL5ack
         oMr4CFoLkUVmq2u7KCMyPT/Tfxu7zZGC7XzamFcGaat7nMAV82j5ahxZORyOmCuGiNRq
         xMgJYLGVwntjUkExhNGClFZn+3QCMco0xF7zjp6Xq0HncJ36G2RXDA/DgQ/lkS2s5urP
         XfGiA6mGIh9P6l7G4HWh+e/eeXJMb+8Rh2lYyDO4HynMl+lK40aHka3TLoCSbCWGK+g5
         oD13hCFBkGb5vFvUsZ9b5wVarfFT/mYGWg0vwJ3KdgMtpDlfMf+upDsRfeSdotxTPn7r
         WhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882250; x=1798487050;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=NgCOFLd8qZjnaGljDb1G7jIBq8FanBdnY82gbNMLMyuILG29Xk5gLr6MdPcwvy6Hyl
         y1kzDcExIbWH07FGujktTiHZUpgY1GhWdWs4Ak4dlcnhYUXZBQNvclazve7F/dUxKzWd
         cC5V/ZFU2DvU+FMnSjggQz7ONJZycE+VU9bYDna1ucIZpidN70AzMZDJ8N7oOqFBCtZj
         r2fVu+u8onMXXYY0z76bAR0Rfsn44hUuQOq8h6W4IdJcbyXLTi4JxzWNIfOsvwgwH/yr
         9jItu1n+obj8UJbaf2YySmDsXX196/W0XLrqZ5X2aA9aUwq6mHkmp6Y+JbpnQobG3D2P
         Um3A==
X-Forwarded-Encrypted: i=1; AL+hErFs5yjRkTeMkzGY8gXRes6CnyY5M4Jz0EuBNU8mJWToXS1mZyMkT2Ypl39vUXRQjUuPLRYid0KYJdtFZJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgesH00sposNK11Yvp48ljK0alJvENZ0Dw8f759Grg+WejJlkj
	fMoE8XjTmV/IfKsG2Y+1gaQXvCDiZNW73IA97GUFDcWXaO+iEp+fn2sxf3NRcvZcRA==
X-Gm-Gg: AZFdTZcTIOTCia4qHhHy2g8IwNLQC2H39scqFiI/njlOXGp1l2f+Q3SZaxfjyoNwDym
	Tq3rRF3nRmzTA+nowP3Wi5LWobIxj7GSc7YX7RiNQrKht9kTIs60yjRUXedH1V7PRJr2qe0aTqi
	o+I9h6Iw942EWoy+8dQb5StUe5wM1j0/tKyQ+VhInrSprvBe2Io+1yefk6RAvX9Ju+1bH+c5elj
	1t1kn19WjqREtrdtzkdbmzO6zfvUy/QZDUdAvzOaY6WRRkXvaj351CiTahHrV3BrKtHToKVhtPx
	aoOFHncwi6pvXQn+wB3YkgQ3yKSmOUVTqcq8prhj3A74XvU6cexJUO/zWsDBwbO1hrXX7ukoeDo
	R2SzEpu8fwhljPQwjTMZ13tLZjb4egbv1UDprOBIiUVYGT6HtFyOw+S3daWCeUQhnhsr81ix8rL
	rPcIh7ux82YF1pN7tgFsUjsyqvcaUbEZxV7xn5lEsJA9F/zqIUeIFMScCExdKQ+ZmKRwlBDh+5X
	xJIf2NbkTLUy4UyUqRW74NwJMZnBrZ+nDx4nG7k9jmSy1BHnqHXUXfmAeCY3VV0Wq01TvcinUuC
	NX6bido6Y0Ze4Kh8PdXBYMkztRaiUqg1oxt9oDvH8FO/NDVncSUYiG3+TdqT/uNDUagysQPNxhe
	xjHHl8MMQvfXNq1hV3w==
X-Received: by 2002:ac8:5f13:0:b0:560:4203:6aba with SMTP id d75a77b69052e-5606c4942c9mr138984381cf.51.1797882249502;
        Mon, 21 Dec 2026 11:44:09 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm50865401cf.15.2026.12.21.11.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:44:08 -0800 (PST)
Date: Mon, 21 Dec 2026 14:44:06 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <b30768cc-5623-49a1-8a42-28df5f3a9b0d@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
 <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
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
In-Reply-To: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>

On Mon, Dec 21, 2026 at 02:19:41PM -0500, Alan Stern wrote:
> On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:

> > @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
> >  
> >  		len = min_t(size_t, len, dev->setup_wLength);
> >  		if (dev->setup_in) {
> > -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> > -			if (retval == 0) {
> > -				dev->state = STATE_DEV_CONNECTED;
> > -				++dev->udc_usage;
> > -				spin_unlock_irq (&dev->lock);
> > -				if (copy_from_user (dev->req->buf, buf, len))
> > -					retval = -EFAULT;
> > +			unsigned int	generation = dev->setup_generation;
> > +			void		*kbuf = NULL;
> > +
> > +			if (len > 0) {
> > +				spin_unlock_irq(&dev->lock);
> > +				kbuf = memdup_user(buf, len);
> >  				spin_lock_irq(&dev->lock);
> > -				--dev->udc_usage;
> 
> You should keep the increment and decrement of dev->udc_usage around 
> this memdup_user() call, just like the code does for the copy_to_user() 
> call in ep0_read().

Forget this comment; I made a mistake.  dev->udc_usage matters only for 
unlocked calls to a UDC function, not for copying to/from userspace.

> Also, I don't really see any benefit to clearing dev->setup_abort here.  
> That flag means a new setup packet has arrived since the user program 
> read the one it's responding to, and this fact remains true even after 
> the -EIDRM code is returned.  (Of course, the same reasoning applies to 
> the code at the start of this function, and the two places should behave 
> the same way.)  In the end, the only difference it makes is whether we 
> return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
> reading the next setup packet, so it's not a big deal.

I see that patch 3/6 uses setup_abort in a more substantial way, so 
never mind this comment also.

Alan Stern
