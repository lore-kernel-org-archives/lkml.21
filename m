Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918509;
	b=NrqVbaZLGO9GEs05wUscAmZ+y4WKEMCSpPzGNwYq79fRhmY58IDAvtZ/j3pyDoqGDCrR
	 XxGKHuOxKCXTIY+37BfK4F9iKlA4ZGMEV0xrPXgrbIhN+i9XfNBouOa9bYeFbZozsISgp
	 pBzonbWIrFlEA7o0stBvqgtee7qiG6I9cCq5iZeB6QrI48yg1+tmqlofyL1dCr91fteO3
	 SDcXK16lT17/bNd4XdiXsS/Dljik1DBe5RX/9JljS6lYaVsWfU3x0mQpZE16GyFh6wKca
	 BW8V/XNkz+qQoko+2NPqE662pC/WvIHGV9lSvZq3iKMBZ5SGyTPbPM3UF+FrvEHGmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
	b=Vktt+tAOBMEpDFjta7Pw8n15jIISJtnbhlkKFJhJWwekz0eprFjnW9YiHISO05Vino6I
	 PZnmJaN1GH5rMwa5lRTOh+EMCS+K6vHQsZdZWzmiacQrFDQyiKxIFE3PwHV3/s/w9EEtP
	 zfZEY35UGBziFtfPeMXpIkl7qsC1tV1avlIb1EO9/zdZDRUL7q6J1B0ww+Sip1t6OZjP6
	 t44/wzAvzNw4ShR8lbvYWs+ObRo41w/i5bLHGrLUYBEEWp7VXRr3A2cEvfKClo1VSftku
	 +1jTO0U9urFkkyGch0badCfZ8gmdtixwqkoDoT4XwyXaKPXw2AUziD0FZqOj9FjVpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D813E606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D813E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1657612f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796918507; x=1797523307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=N4GT8mOpIdFhJ2yboeU+zHVr5hhXFDEdEI+aZk2YYGOikYZL9JwOewEZkJBKTHFako
         jW8dMhBnmV7iuQvp/IgaqLmYBnsVLdbVGReq5GMSOZKH1jqigJBjRUEKFQxa3H3P3IO4
         CLgClBI3CCuPVec4YABRpE/L5A2VeHkbrPzr/uwfBmkkjAx8+rZK8Cfb4+Sx13BrDF9z
         xmzA0TEGUOFOt8cd1ZIMR7U9lhxJIxZVRzc3rvr/22yL8J85U0lLXbZrjL3cxXAhvq3R
         MD/eiDzeVS+MHM3krw6ckxN8m3lOD10d+4HovLxMe6sUlLFQKZbfDdHT/9TfQ7tnjD0x
         4u9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918507; x=1797523307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=GmCU3kZEnRuu9zInW7wmr7qZG14XbXsUIVD6iEWddZyqTSyipUC41mRpEuL+dqzc65
         9ykot9QFX9wcsbw2/WhHT/MqChksGGkccAF7hMLpjrszVgn1aoZwDusd9NwQZ0GqRA67
         zUBeapaTh+KWFxBL8HhXHUmv4roUroa4WB0GZv+FQw74OtX5CClC8z3w+lgbwfWvW8r1
         2ndexzvC2wUi7B8erw8k7em1qUo3cR9J6naLKVEmJVEHVsR2Wjq6gjprNeOpN09m2p4V
         QW5JxSiUGeW7DsIklTSOelMdHwbLNinhGL8SEKgLr9ynYT2g+VuakjxhFF+t3MOPAS17
         W3rA==
X-Forwarded-Encrypted: i=1; AL+hErHa4WsYtoZDW6+WAblQrUH34DVTyVFaZqyxi4PMJtY1hhvTVvSDTAL8h06rY8zycboNfJ+4ADQRrFZ6q/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVClY1bdh0j80shgA3NfsOg1o7ZuDxVzjM3QkAZA0XW1zdaiu6
	csvjlOsbaQrDdcXXedMkFxa8aJ9I/4r83rWgfdtzhE6WzsMuhjNLApLuX9+TCByxwCz3Uv36BNt
	9/vd9Kto=
X-Gm-Gg: AZFdTZdUHTiISFxDaQu9aXnGVcLdMuIxRcKQzckYRgnTBdG3rQT4HKnfD4bfQW5qDri
	s14eL3X4VTMEBNAEq9onVaowH5+KGI35CJJvqr1M/pOeYqv/ODHSO9y9JnZrghgIs94VIPnDaQG
	v7/NX/i/negUmC6cGmIkjOOLHyIS/IHCx5iRUK6VZO/S3i+NA4rQO8EFoiwGBQgrOJHDLX2Aeje
	XqJZtaaoP/jVutqQE3Rjev6NuV67BYxCMs2Rqszk455EVpvtVInvkY3vD0bKrOY3N+55/XCo4l0
	Pqu95yE2YhD/xkwJ5B4LYOWovOIRLnTwI7rnEh+xiDPjW7rr9Es2T0pEBDI5c+RURZt3+J1SWvy
	YshssvmpVmMbnmd5Cz3efxehV6LN0WkQW2Ot5dpnzNkkc1JhCogtPIZk2f702eH3yvLICTMyz3W
	kt7KLmISAI5NzrELlgXQA4io/ixVIa9I3mtsY+M5+wN9/UC5blDnYYDI53FMAq9FV7Dm1WvDoRy
	I5PViyphwoPZuS5Nj9GVwDojdf+k9zviW7RU6VFbns1R/UXHUSW12P+jPtK+9Y7q/+yLbx1sfFN
	AbzdDNG7e9cRT+RKPQA5
X-Received: by 2002:a5d:558e:0:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e04a82ce95mr8813657f8f.42.1796918507182;
        Thu, 10 Dec 2026 08:01:47 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14040213f8f.42.2026.12.10.08.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:01:46 -0800 (PST)
Date: Thu, 10 Dec 2026 17:01:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axrM6F6kueIpBHzl@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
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
In-Reply-To: <871p7pzbn8.fsf@jogness.linutronix.de>

On Thu 2026-12-10 11:19:31, John Ogness wrote:
> On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> > Since commit c83a20662dd0 ("proc: Add nbcon support for
> > /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> > console, but the table in proc.rst was never updated. Let's do so.
> >
> > --- a/Documentation/filesystems/proc.rst
> > +++ b/Documentation/filesystems/proc.rst
> > @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
> >  /dev/console, you may simply look into the file /proc/consoles::
> >  
> >    > cat /proc/consoles
> > -  tty0                 -WU (ECp)       4:7
> > -  ttyS0                -W- (Ep)        4:64
> > +  ttyS0                -W- (EC N  a)    4:64
> 
> What example are you using where CON_PRINTBUFFER (p) is no longer set?

Great catch!

I have just seen it on my system with the command line:

nosplash earlycon=uart8250,io,0x3f8,115200 console=tty0 console=ttyS0,115200

It happens when there was a boot console registered:

void register_console(struct console *newcon)
{
[...]
	/*
	 * If we have a bootconsole, and are switching to a real console,
	 * don't print everything out again, since when the boot console, and
	 * the real console are the same physical device, it's annoying to
	 * see the beginning boot messages twice
	 */
	if (bootcon_registered &&
	    ((newcon->flags & (CON_CONSDEV | CON_BOOT)) == CON_CONSDEV)) {
		newcon->flags &= ~CON_PRINTBUFFER;
	}
[...]
}

Would you prefer to add the 'p' into the example, please?
Or is the patch OK after all?

> > +  tty0                 -WU (E   p  )    4:1
> >  

Best Regards,
Petr
