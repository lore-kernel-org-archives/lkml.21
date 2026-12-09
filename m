Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834250;
	b=pVBAlTi24OUPTIDCBdtZDHHFHADScdSkE1hSlkFc5wHqFjJTQyCt5GLPnEEIqmxmn6pw
	 hDYvF87etb/dVxphF49aYcoUG3OQjnTYR3GnmN90am2lgDw7DWeI3dVUkdLgfAP1Rwwdc
	 5GdwEequ1ix9Odbd0sHHI7Iq2Ej/670ih61Gp0MmJ22AiczeSNWINckSgqNFTdoElmln/
	 aHyKVMhbw6zXGDt5O0Es9OYub9ovl62BycRr+fGcMr8JHBNBQ/og2EJQWmKZTIS68DdZL
	 FXfmkKn/BdteRFZuMNvcAOfoMsQM2WCtnhheaBDMxpkKGnMOZxvD1t9xJEboVYwZd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
	b=3s13hO9glTcbmzgRtJlAYR2FVR5iucn8e8x+REPtwp9FecR44TraBq200QZa7mjlc9O4
	 ylbD87+BAcXQpLrWMKmGa6aWgfHJYb1TuPPDUJ8uesAatv3QxD69JRIKhECXYcS/kQqC0
	 TpURkpa6/TmsLHzkRrnd4ZTtvvHTuqmamd9eyxE8e2sVWNy4MZl3fjDJmpq6vWW8zuzMJ
	 aOpG3+WSY6WHMmW1TsqkcT6SuN5YvviV9teZO+LgPoJgfE6b5lVKY7wQF1FKmzYbqRSQo
	 2Hjqx33/Z4IwJgSoTZKD/+X6daLFzXF1p7ztydocyPizbE2GXUrmHhQQF3orllBMJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DW6d4+qE;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02466606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02466606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DW6d4+qE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so797088f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796834248; x=1797439048; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=DW6d4+qEQdzVnFNwETsBdN/vwSIYQ9jsTWmqSu3q5GMr11+ryOkKpMNLwQiJ6WRBBa
         H2sy/ZC4ER4EaU+zKAIbLAbOSQ7Ih2DCORf2MUSpvJwocCp+7TdB3aEh0wa6rMbWdMLr
         IVwgUJ/fmoDRLKZzj2AkOCDSV6xsO+D2TOHtmxRe19aAwpm/yAdBnpBwAvuqUtebamcj
         sAmz6Lw6gqYExMyEzqw/Uo2f/yngDVyZZcLjWZzQMEU+NekTHMvG6qdpA+VXt8fX3eCJ
         YpY6ULA/aXT3M64G96OcZxZFzMjjyq8LTzMAcn+Ju04meft4Ch8qFjUOZyVBMrjK2l3Z
         6y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834248; x=1797439048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=JLNKa6w9S2t1OVAjpyvPxRVG5tNpGRa6nQGFWBmPyfFWUt5+ibxd4ZoMkUtFXNHYDb
         ik00YAD8PBmOWcU6K6zbtyJLo9FuiaS5Uc5px0QWEYVnc78P1vUO0ahhHLI2SXIRAMKm
         PZdqq4HN7CEnqvU/dsSOz9nlCv21VYyswuRNWQL3SFqDCpELBdU0ZY2+Q/DHSG7O89uu
         OV9X7b+llkR47YHhe5vWEgan5OCv0HoIbVPgKVyZdTa2Y14bBQ9P5+Xl/3V2H1OWCYgo
         sgEMJ1++MhrO98M9aSzb5C2dgQsDEM1wi60s0xMSpbmA7IGRjFbe++mjMiN7zTk5vkE7
         iJJw==
X-Forwarded-Encrypted: i=1; AL+hErGtnBHj5XtAdBZP3eW5zvov1AqukSgQvEK+xxcReAuKFjJ3+UyiaDYe5ctDZzD+zS7QTjOpr04zLevRYUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMRECRq4NVkvZX3lDdIIDNFRvoYGShuY6vcMKEwcU1xptJAZsO
	KtZv4Uq3aRZlKn9GLxtiUSD2hhXvH7/MDXOxDqnZYdH9P1SsecwVh+DczbJBro5dSkE=
X-Gm-Gg: AZFdTZc2THZAuiD7gSZ/1cs0Ff86pM/gLFdqDpU6vN5fdMZpFUaKouI0n32KgmTlUAq
	yOG1KZvgP/hQ72144mRKKAYbjhTyrrTvVfhKLPXqT9pc5wISqB9JccSp1HcyrilQxkbqQA4D6cn
	VNM+Y48wc+Gn1DvHjMcog0b1CmOHYUsWH92+xD0L2dTqZBBG4W1w+LcdmtVF07/ziAy/G71MW+a
	45M3UrFPYmL5ByqbbTBuSEmEywKElarjrdyLkYHhyAU9egUTV6cstNX+MobITxAIHwS/idccBA1
	9CR6oA1ksOMTFzhFtxe+JFAs/9FqGa8wDme1tzmWIKqXLQl/yd/b59qx1Bk81cYYWdCwKcReKkD
	CXoc16pQWg8uw6Hu4IY/B0OFLvn1ar+rCMKAL/kVaVqsg85QkOM9EEeXdS4/BS8Nv6IsEjY9hlf
	ZJObYpS8jAhg98YwoKI20n/vSSK53wIuuFAFYuSaeyJXfbxhuaoi9jK50TLrDF0qD+lIEt9URMa
	T1igS5H+bezoPMi2TpEssnblE/w19d+5zUpcTk6JzXnlhFvpckvW/9Pz65fIW74yE4FVnnleVg3
	3plnB83+F7P+Nv80yX9y
X-Received: by 2002:a05:6000:2902:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4e0495f61edmr5350242f8f.21.1796834248073;
        Wed, 09 Dec 2026 08:37:28 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm7357827f8f.43.2026.12.09.08.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:37:17 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axmDvff6zyh0d4Bj@pathway>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>
 <axlJaOx63VQDAkeM@pathway>
 <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>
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
In-Reply-To: <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>

On Wed 2026-12-09 22:13:23, Xuanqiang Luo wrote:
> > Right, these paths would need to clear force_minimum_loglevel as well.
> > 
> > In fact, these paths were buggy even before because they did not
> > reset saved_console_loglevel. They suffered by the same bug
> > which we try to fix by this patch.
> > 
> > > One more thing I noticed is a user-visible difference on reads: today,
> > > after dmesg -D, reading /proc/sys/kernel/printk shows
> > > minimum_console_loglevel as the first value (which also matches
> > > man 2 syslog). If we leave console_loglevel untouched, reads will keep
> > > showing the original value unless we also override the first field on
> > > reads in printk_sysctl_set_loglvl().
> > > 
> > > I'm honestly a bit unsure which way is better. Would you rather go with
> > > force_minimum_loglevel and handle those cases too, or stick with
> > > saved_console_loglevel and a spinlock?
> > 
> > I think about introducing a helper function:
> > 
> > /**
> >   * set_console_loglevel_force - update console_loglevel and prevent
> >   *	other limitations
> >   * @level: new console_loglevel value
> >   *
> >   * Use this function when the user clearly wants to set another
> >   * console_loglevel and remove existing limitations, e.g.
> >   * a temporary minimal loglevel.
> >   *
> >   * Note that ignore_loglevel always have a precedence.
> >   */
> > void set_console_loglevel_force(int level)
> > {
> > 	console_logevel = level;
> > 	force_minimum_loglevel = false;
> > }
> > 
> > We could use it in the sysctl, sysrq, and console_verbose() interface.
> 
> Yeah, introducing set_console_loglevel_force() sounds good to me. And
> you're right, fixing those paths together is much cleaner.
> 
> Just to make sure I have this right: in printk_sysctl_set_loglvl(),
> since proc_dointvec() already updates console_printk[] directly, I can
> just clear force_minimum_loglevel = false on a successful write, and
> call set_console_loglevel_force() from SYSLOG_ACTION_CONSOLE_LEVEL,
> sysrq, and console_verbose().

Sounds good.

> > In addition, console_loglevel is updated in:
> > 
> >    + kdb_show_stack(), kdb_dumpregs(): I would replace the
> > 	console_loglevel manipulation with
> > 	printk_force_console_enter()/exit(), like we already
> > 	do in __handle_sysrq(). I think that it actually better
> > 	handles the purpose.
> 
> I checked kdb_bt.c, kdb_main.c, and kdb_io.c, and replacing that with
> printk_force_console_enter() might break kdb logging. Both functions
> run with kdb_trap_printk++, so printk() already gets diverted in
> vprintk() into vkdb_printf() and printed via kdb_msg_write(). When kdb
> logging is enabled, vkdb_printf() intentionally sets console_loglevel
> to CONSOLE_LOGLEVEL_SILENT before calling printk() so it only records
> to the log buffer without printing to consoles again. If
> printk_force_console_enter() is active around it, vprintk_store() tags
> the record with LOG_FORCE_CON and bypasses CONSOLE_LOGLEVEL_SILENT. So
> I'm inclined to leave those two kdb paths as is.

Me too.

> >    + debug_kernel(), quiet_kernel(), loglevel(): I would keep it
> > 	as is because they just set some default during early boot.
> > 
> >    + vkdb_printf: I would keep it as is as well. The code just wants
> > 	to silent the console which is similar to
> > 	force_minimul_loglevel.
> > 
> >    + uv_nmi_dump_state(): Here we might need to clear/restore
> > 	force_minimul_loglevel. But honestly, I believe that
> > 	the console_loglevel manipulation does not have any
> > 	effect here because this code is called in NMI context
> > 	and the console handling is always deferred there,
> > 	see is_printk_legacy_deferred().
> > 
> > How does this sound, please?
> 
> Also, about reading /proc/sys/kernel/printk while dmesg -D
> (force_minimum_loglevel) is active: I'm leaning toward overriding the
> first field to minimum_console_loglevel on reads in
> printk_sysctl_set_loglvl() (passing a local copy to proc_dointvec()
> when force_minimum_loglevel is true). It's simple, keeps the existing
> userspace and man 2 syslog behavior, and avoids showing the old level
> when console logging is actually muted.

Sounds good to me.

> If those two points sound reasonable to you, I'll prepare v2 once the
> proc_dointvec() discussion with Joel settles.

Yes, please. And give Joel time to respond. All upstream maintainers
and reviewers are overloaded these because it is much easier to
generate new code using AI.

Best Regards,
Petr
