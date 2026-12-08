Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754705;
	b=4EUfp2ws2xv8KBYL4OyirLkfk/dWLT0ncbDTCbP/ojr6VGhh1i1iPtbwRNP7X0SfbS+V
	 rvDZQfXc8NHhWGCb0lcbAcZASDRGz4iapjWB2Na7af6ArldoX/iRcckBy++07SPiyaAc3
	 M+GFeWo4uT/6Rxshv+OzldSmc7Y3BOau8sFGrCx4fKphPPy2Ux1KBvRMYknk9HvHC1+FT
	 hzMxoRgzFmQN/DR0wc2PPt4enl5M5lgxd8I1utKrRsA7AMEXyo51VRHOMK5UJBjm1B6ec
	 ublCYOvoGNRK5THIWPM9gfOt5YxqavoFWm2kTz3YM3Q+PZvVD6QMtuCUiRSvww6sCcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
	b=QQ0ngELbKIjEHQigF+Yzu8u5jDkdLi0+5SMyC3RHCTG6Z4AqqpRuKMVxgW6GoTBH3o8L
	 yUdA+9cBwAZEH1XHyFL81Ee0ImNbJ/CbvzbfIvNM4tWB3V9Ku4kWE0Maku4Hf/KXymOp3
	 ZDP3oTLm+/g5m9k5fF0e1SuoMptlWzcyEaL62M0gAd3kHST+x62LeN/Gk6k1ITivtqum1
	 VgPWEHSZvqEZRe+uC7VmGL5Ep5SN2J1FhOl4KY/H+bezC4wFyMbMNM+gfKOgcwzACJDXW
	 h5RoX2AV7PFjSSCnOT55UUki37csBJmvHYqYXXaoGh5fbVK7UADReHbsQs9k8KD+4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ghxnGjoP;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D99606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D99606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ghxnGjoP
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10815835e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796754703; x=1797359503; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=ghxnGjoPfvtLW0eUH7MNSQpJzeisEjSvA/KQXb38L3aLIR2fof7EhdYrAc8GWBddvz
         F6Mtnd4TGfcNK1Xw78BiP2ovo5gnx1Xd90ayA1/TS76BH96ivbmWrHWWIMWf64QvSN20
         SqLVxnowZkoLmxQneQNzFfsoKSDNAIl0WdOLw2q4RPqceybT989nGtQwt6iHJFc8VdUc
         UWZMGMRv9SCdryXyWEgWNWAqUBRlt9ge7AhAo2CSv5CS85/rh3czlu4qoOzSciBGmu7t
         rtrQ5ag6rA89vlV7ysqNyNQw2r1bxASz6rie+rjWshLp2ninF/g9TWoO+e2OeqgHX0VA
         QS7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754703; x=1797359503;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=SqK7YUWAgbda2QDgGAY5ug8fu1XFnf/195ZNc0QKsGqr23Y+TaHzIF3nshvc2LdzrV
         d3dYUv0jexqvNy13L46WYk6H3qBNii2E895wb7a/D2Idh9Q/9ayhMg2t7izVI9YP7Q2a
         V53COtckRMP/FvQTg8Q9rBGnbxqRhhzJAhAu5HVIrtIJ6bl+b8eMPXQ2gQw5A9W6TSMM
         8gQ4yrZlfk6F+3uNJ0Tm/4YyUaivktrY8S6OuVfKAS+5SgHyOUYgCLbh6zOYmutc5aaq
         RkAx8q0QtNruOh6DVtcB4Rwl0rVghskdPxx6Ipz+NowMsQ9dYvYNyhrANF4/vPMtTNdI
         oNzg==
X-Forwarded-Encrypted: i=1; AL+hErF1+I9tcN9/SUU/VJNLWxLXv3gSOrWhTlXBrSJ/ZzRO05ldL5OznsBabk6DS4E8li1E1miYMT8T9u8YlXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QwGYt+8ospKXprx6POElz33/ionGv7Jpz8iL6WWjrEBknXQDs
	MvKdBvsQmGdjuCqOTLMYJ1I1PbgfZz5IB+RnUZcI9lIaDzhRoBHTWJMQ4rTiotvRuNc+F2QZYhG
	+wUecNcA=
X-Gm-Gg: AZFdTZeljJLhI2e3DfFh8pMF3+3GG7TeupBRmR0hV754LiIChCEny85rcMus4ljfgeW
	GoupptvYkk1jnx98AXxYVdMHrG2vESY1YQyCoApf15Bf5gtBYpV4YPT5i8oBJv2KlT+wfpi/D5k
	rm4sjZYRMSsN7Wr9+cZeiXIBizOWKD8R+KvaqSfjJVed5cKo0hNVkESPjZWkqaeaTO+RR5rC9ZO
	dZjHhCs7f0MA83B/6NRyeCYkCp2H9lXtWkMxFJiXz6TvTKHUW96n/XPgx8asp3zJnLLdxS/if6x
	A2PxzpVCglbJltxjAX4Tj/oKQg5fQp70kjfEQfHbHecGTXPRNqNTKoKiqpMTvhWXNjO150LCpvB
	NXKxYFRZZULZoQSCXGbjXhqVm4+KTE+fDn4DGhw46DSq+WK0dynMihhxe7RM9CH/pB/toZ5b0a/
	XlQbseo3yLoJ+2fbBrd+qN6+XiTiolHyw5zm3+dy/k/qpt7kN7q2dWZqcG+QTNK+ah1whhq3n2s
	cO+bVgUkCnjILPBP9t5n0NB1dFU9KHwM6CN+RKgIv1mzUPmiRY0XL2vWyM23pr5s6OTNz0FpWgA
	eAcVMSjkDKp1tcnk6ps4jLR29ePiiHhNEcN3rqmcgOb4jfeP5BA=
X-Received: by 2002:a05:600c:5022:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc0ed33184mr4581185e9.15.1796754702588;
        Tue, 08 Dec 2026 10:31:42 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb0116sm4280075e9.9.2026.12.08.10.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:31:41 -0800 (PST)
Date: Tue, 8 Dec 2026 19:31:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axhNCyVB6UzOxJe9@pathway.suse.cz>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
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
In-Reply-To: <20261127071548.333115-1-xuanqiang.luo@linux.dev>

On Fri 2026-11-27 16:15:48, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> When console logging is temporarily disabled via syslog(2)
> SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
> do_syslog() stores console_loglevel in saved_console_loglevel and later
> restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
> plymouth-quit).
>
> Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
> re-enabling logging") clears saved_console_loglevel on
> SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
> implicitly re-enables console logging. However, /proc/sys/kernel/printk
> uses proc_dointvec() directly and leaves saved_console_loglevel stale.
> If systemd-sysctl sets kernel.printk (e.g., "4 4 1 7") while console
> logging is disabled during boot, a later SYSLOG_ACTION_CONSOLE_ON
> silently overwrites console_loglevel back to the old saved value (e.g.,
> 7), flooding slow serial consoles with notice/info messages.
>
> Move saved_console_loglevel to file scope and wrap proc_dointvec() in
> printk_sysctl_set_loglvl() to reset saved_console_loglevel to
> LOGLEVEL_DEFAULT on successful writes

This is good.

> , while leaving it intact on reads,
> empty/invalid writes, and non-zero-offset writes ignored under
> SYSCTL_WRITES_STRICT. Because /proc/sys/kernel/printk always writes
> starting at console_loglevel, valid offset-0 writes clear
> saved_console_loglevel even when re-writing the current loglevel (e.g.,
> kernel.printk = "1 4 1 7"), matching SYSLOG_ACTION_CONSOLE_LEVEL
> semantics (at the cost of also clearing it if a caller rewrites
> console_loglevel solely to adjust later fields).

This is a lot of words which are hard to follow. It might be enough to
say that the saved value is cleared only when a new one is set.

> Serialize saved_console_loglevel and console_printk[] updates across
> do_syslog() and /proc/sys/kernel/printk with a dedicated
> console_loglevel_lock mutex

Using mutex for synchronizing few assigments look like an overkill.
Sleeping locks are typically used to synchronize non-trivial
operations.

Simple spink_lock would be better.

> (using READ_ONCE/WRITE_ONCE for console_loglevel to match proc_dointvec())

This does not explain why READ_ONCE/WRITE_ONCE is there. On the 1st
look, using READ_ONCE/WRITE_ONCE in a code synchronized by mutex
does not make much sense.

On the 2nd look, the READ_ONCE/WRITE_ONCE actualy make sense
because console_loglevel is read without taking any
locks in several other code paths, especially in
suppress_message_printing(). So, this is the reason and this is
also why proc_dointvec() uses the READ_ONCE/WRITE_ONCE.

> , keeping syslog_lock scoped
> to ringbuffer reader state and avoiding contention or lock-ordering
> dependencies with syslog readers and console registration.

> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1737,11 +1737,17 @@ static void syslog_clear(void)
>  	mutex_unlock(&syslog_lock);
>  }
>  
> +/*
> + * Protects @saved_console_loglevel and serializes syslog(2) and
> + * /proc/sys/kernel/printk updates to console_printk[].
> + */
> +static DEFINE_MUTEX(console_loglevel_lock);
> +static int saved_console_loglevel = LOGLEVEL_DEFAULT;
> +
>  int do_syslog(int type, char __user *buf, int len, int source)
>  {
>  	struct printk_info info;
>  	bool clear = false;
> -	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
>  	int error;
>  
>  	error = check_syslog_permissions(type, source);
> @@ -1782,26 +1788,32 @@ int do_syslog(int type, char __user *buf, int len, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
> -			saved_console_loglevel = console_loglevel;
> -		console_loglevel = minimum_console_loglevel;
> +			saved_console_loglevel = READ_ONCE(console_loglevel);
> +		WRITE_ONCE(console_loglevel, minimum_console_loglevel);
> +		mutex_unlock(&console_loglevel_lock);

Sigh, this is rather complicated. An easier solution might be to
introduce a variable similar to "ignore_loglevel", e.g.

static bool __read_mostly force_minimum_loglevel;

Then this code can be as simple as:

	case SYSLOG_ACTION_CONSOLE_OFF:
		force_minimum_loglevel = true;
		break;


>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
> -			console_loglevel = saved_console_loglevel;
> +			WRITE_ONCE(console_loglevel, saved_console_loglevel);
>  			saved_console_loglevel = LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&console_loglevel_lock);
>  		break;

This could be:

	case SYSLOG_ACTION_CONSOLE_ON:
		force_minimum_loglevel = false;
		break;


>  	/* Set level of messages printed to console */
>  	case SYSLOG_ACTION_CONSOLE_LEVEL:
>  		if (len < 1 || len > 8)
>  			return -EINVAL;
> +		mutex_lock(&console_loglevel_lock);
>  		if (len < minimum_console_loglevel)
>  			len = minimum_console_loglevel;
> -		console_loglevel = len;
> +		WRITE_ONCE(console_loglevel, len);

The WRITE_ONCE is good. But it is should be added in a separate patch.

>  		/* Implicitly re-enable logging to console */
>  		saved_console_loglevel = LOGLEVEL_DEFAULT;

The variable saved_console_loglevel won't be needed anymore.

> +		mutex_unlock(&console_loglevel_lock);
>  		break;
>  	/* Number of chars in the log buffer */
>  	case SYSLOG_ACTION_SIZE_UNREAD:

Then we could update

static bool suppress_message_printing(int level)
{
	int check_console_loglevel;

	/* ignore_loglevel has historically the highest priority */
	if ((unlikely)ignore_loglevel)
		return false;

	if ((unlikely)force_minimum_loglevel)
		check_console_loglevel = minimum_console_loglevel;
	else
		check_console_loglevel = READ_ONCE(console_loglevel);

	return level >= use_console_loglevel;
}

> @@ -1855,6 +1867,34 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
>  	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
>  }
>  
> +#ifdef CONFIG_SYSCTL
> +int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
> +			     void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	loff_t pos = *ppos;
> +	int old_loglevel;
> +	int err;
> +
> +	if (!write)
> +		return proc_dointvec(table, write, buffer, lenp, ppos);
> +
> +	mutex_lock(&console_loglevel_lock);
> +	old_loglevel = READ_ONCE(console_loglevel);
> +	err = proc_dointvec(table, write, buffer, lenp, ppos);
> +	/*
> +	 * Implicitly re-enable logging to console. Under SYSCTL_WRITES_STRICT,
> +	 * non-zero-offset writes return 0 without updating table->data, so
> +	 * require either offset 0 or an observed console_loglevel change.
> +	 */
> +	if (!err && *lenp &&
> +	    (!pos || READ_ONCE(console_loglevel) != old_loglevel))

Why "!pos"? IMHO, the handler is allowed to skip spaces when
SYSCTL_WRITES_LEGACY is used. I think that ("!err" && "*lenp") check
should be enough to make sure that some values were updated.

Also I would skip the comparison of old_loglevel value.
I would assume that a successful write disables the forced minimum_loglevel.

> +		saved_console_loglevel = LOGLEVEL_DEFAULT;
> +	mutex_unlock(&console_loglevel_lock);

We will still need this helper function. But I would just do something like:

	err = proc_dointvec(table, write, buffer, lenp, ppos);

	/*
	 * Successful write implicitly re-enables logging to the console.
	 * Under SYSCTL_WRITES_STRICT, non-zero-offset writes return 0
	 * without updating table->data, so require some read lenght.
	 */
	if (!err && *lenp)
		force_minimum_loglevel = false;

> +
> +	return err;
> +}
> +#endif /* CONFIG_SYSCTL */

Best Regards,
Petr
