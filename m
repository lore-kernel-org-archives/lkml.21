Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617516;
	b=f77z+6iDIZFbNVGrulmQQ3m23T6z34IGcAUJBW4KqJIItlOPlBld4RBrP0BVYRVYPlCs
	 N0yte+Mz3rIGW+jzZRqxW+7rH/K7fGNMppuEahfm1D+lc9WguLEWhM6w3eaOtc+qKoloA
	 kKsPM+lJGu+4Rpwkl1JDmhKLdF8zoC1vxc07FZunNM9vf1fITy6qedGZ5kN4nGdgfHK4Q
	 O4Q5IK42LYHfHd1VtwUfWyigyimVON2PEC5hAPGnIDTcnvBbLV5NNqkhf9srz2ugbKBtd
	 qLkCewMjyBrgXAt7c1/aZhS7yAKvNf1OOwRrRHDM+BgR3Vs7r3VjVTyQ6gLHEcrPk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
	b=z1VWDyJuYt7926UyiYjxfVmt2t19l+clS4XlMHtTopnTfooac/0MHn0rO6E8G2aGwafh
	 W67YdFMO7VLUWSGEEZ5xcmZB9BhBDJGZuWrw4ELbJGBxRepTxUCJ706MX9HbQ/xU+n2ws
	 ykkYlLXl+iySUxUrUhqPrieKohA/D5mFJUHo2waCgOaCJ1lq0OmfHAzA8NHV8baW6N0rh
	 lDcyrATMpYIw5+/Pmscl/iNFB56RXkJmeX2v4FuNKFmBbD1k8EHlSChgI71I+pn1o4thO
	 9bUHsGYwFG0MOVHGiWqJ2galo91V9kY5Lh2cI0iTU+VwGgaOq+2vRC8LKvTA+6xYfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfOfClwp;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F011C606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F011C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfOfClwp
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so2971947d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617515; x=1797222315; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
        b=RfOfClwpw/dK8/VVQA80yyuwo7y2hQdewFZVRL2WWPgepYjvirKypVY0wCpPaM/tIe
         YSfTRA6pk27/gN3UVBTasYChkysne34U4RrHC40VOJZrXscMtuO67z6tMKtd0Xr5JvWy
         yE8Fj+WiGG+n7+miHG8pUbm9nc0FGasLlipT4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617515; x=1797222315;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
        b=zAWLNYNy/87gyUtKr7cTHjoGxmA/TcUNIvJesfroQnkYsJixotBcALzBCwMETauydM
         ZXSktQnFqZdDNZSD/2XNTiMH8E66r5emTq5flXsAG6SvBZexDQ0JEqBE+rWnkEXxTsGH
         Dbu4ah6CUqhTtMii0z1G5/9C/ZC3X0Gb6EgeMaSZ3o8fMD6Fk1XpAL/arnxsMgNBnQKx
         BEGdIyghyeM2cwkphThODrFNAJVpE7Ql7aOwcHiT7SAchwPeTWjgZsiTbt1LF2S5ukkA
         qiy0P48/n9jhGncFtUvGD4vGXGLjbQs8Yojd5f5itevVi64cjOOthqVfVsP9FhpQb4vk
         a/7A==
X-Gm-Message-State: AB4q+uEbCuJmQwAvT8w1yam/jnlSpn1lbdHlLykFJUgfWPNOoV+7oj5i
	f4H3TXvnANHN+aUWcA47HexQAC4P9TSP/4Bff6FlT7lHuAck7r/8KfHK7HdlF3SNt0w0s3+vrBV
	jStXlzJxeqJaeIRQ=
X-Gm-Gg: AZFdTZdyIbTwNrbtGHTGKTwhXYMolxkkKgyklQY70IVLL8E5FmAg5IjaOQ4UjXmsa9W
	HspSCJcZxsnIcGnWiMvpPH4k5Izbh/Vhi891VYgj9ChJBcNi3yBw6n70f876PWzGx7XtSMuAL5X
	3+x64Jef8ygrRstIuEk/0eEHTWh1+9KY9oY3SS8w/bFQ50kXaIcAL256rJnfbj2uKHlXfzIBlkC
	iEXLoybvMgvp7DE00AxyRmpwngMjxZCSAhvXilukbAiC+Wql7hZ8tSOnpJKgxpkFFLQk4Hu6dFi
	YU9/94BC7lahDlxE/KqAn6FxMYWRQep6Ewg+3TFgjZDrYg9j9NE/wcbrLnsB8z8oLGl10xWDb69
	3GA7owrzG1axu/tOoQpGks9hUI7N2UwrOshAdOhx4Ysonvi1I1Y7hB5YQy2is3y6m8zjb8qiZFP
	plEOZxkvXVybbf8WZgjA/eA1eWiFX5vdRLmt4kJSg/hcH3tfc1yxbpSPJMU2c8GrZbvpSfhJl/H
	2SSwOJljzajNOekGR2+q7g3KxWMvTVdofJPnMVkNfqyhcJKzNNu36J4S8esXWnhqajzTOB4LZ5I
	/440pw2BKtH8/6g9RGC1dpYXqw8Ns2JZ1xWST01JfRpQVkuRhFC4qWOky8chnndhP2+St4b8+0g
	+ZfBVbOb8gPwjx7TNA7NTBoPbmPwclG7X61gDWp6Lq/ybqFSCF7s+Ad1BaXhvEJc2Bg0uwRaljD
	Lv+1zt99gwPnuVaoDFNewy7oQ1ZvpE6H/+BkrpJrgdjcDmrmUbpM8uKkX2J/96+4A/0FnwbTYRn
	hrfHnxU3rismzO8m3U6aQ8=
X-Received: by 2002:a05:690e:1486:b0:679:b8fe:a6ef with SMTP id 956f58d0204a3-67f6a3b7e9fmr3515140d50.14.1796617515062;
        Sun, 06 Dec 2026 20:25:15 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm4280559d50.22.2026.12.06.20.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:13 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:10 -0800
Message-ID: <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 05/18] printk: console: Add per-console loglevel support to
 struct console
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The printk subsystem currently uses a single global console_loglevel
to control which messages are emitted to all consoles. This works well
when all consoles have similar characteristics, but consoles can have
vastly different latencies and throughputs.

For example, writing a message to the serial console can take on the
order of tens of milliseconds to get the UART to successfully write a
message. While this is fine for a single, one-off message, this can
cause significant application-level stalls when the kernel writes large
amounts of information to the console.

In preparation for allowing each console to filter messages at its own
loglevel, this commit adds the basic infrastructure to support that.
Each struct console now has a level field, and a new
console_srcu_read_loglevel() helper is added to safely read it under
SRCU. A level which is not positive means that the console uses the
global console_loglevel.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/console.h | 37 +++++++++++++++++++++++++++++++++++++
 kernel/printk/printk.c  |  3 +++
 2 files changed, 40 insertions(+)

diff --git a/include/linux/console.h b/include/linux/console.h
index 20b431e66cdd..b0a8e58b0a91 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -319,6 +319,8 @@ struct nbcon_write_context {
  * @match:		Callback for matching a console (Optional)
  * @flags:		Console flags. See enum cons_flags
  * @index:		Console index, e.g. port number
+ * @level:		Per-console loglevel. Values > 0 specify a
+ *			console-specific filtering level
  * @cflag:		TTY control mode flags
  * @ispeed:		TTY input speed
  * @ospeed:		TTY output speed
@@ -350,6 +352,7 @@ struct console {
 	int			(*match)(struct console *co, char *name, int idx, char *options);
 	short			flags;
 	short			index;
+	int			level;
 	int			cflag;
 	uint			ispeed;
 	uint			ospeed;
@@ -553,6 +556,40 @@ static inline void console_srcu_write_flags(struct console *con, short flags)
 	WRITE_ONCE(con->flags, flags);
 }
 
+/**
+ * console_srcu_read_loglevel - Locklessly read the console specific loglevel
+ *				of a possibly registered console
+ * @con:	struct console pointer of console to read loglevel from
+ *
+ * Locklessly reading @con->level provides a consistent read value because
+ * the level is read and written as a whole int, with READ_ONCE() and
+ * WRITE_ONCE(). A reader therefore sees either the old or the new value,
+ * even if a writer races with it.
+ *
+ * Requires console_srcu_read_lock to be held, which implies that @con might
+ * be a registered console. The purpose of holding console_srcu_read_lock is
+ * to guarantee that no exit/cleanup routines will run if the console is
+ * currently undergoing unregistration.
+ *
+ * The level of a registered console may be written without the
+ * console_list_lock, so holding that lock does not make a plain read of
+ * @con->level safe. Only if it is _certain_ that @con is not and will not
+ * become registered may the caller read @con->level directly instead.
+ *
+ * Context: Any context.
+ * Return: The current value of the @con->level field.
+ */
+static inline int console_srcu_read_loglevel(const struct console *con)
+{
+	WARN_ON_ONCE(!console_srcu_read_lock_is_held());
+
+	/*
+	 * The READ_ONCE() matches the WRITE_ONCE() when @level is modified
+	 * for registered consoles.
+	 */
+	return data_race(READ_ONCE(con->level));
+}
+
 /* Variant of console_is_registered() when the console_list_lock is held. */
 static inline bool console_is_registered_locked(const struct console *con)
 {
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 55cbff58cd62..87c1962ae8ba 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -3954,6 +3954,9 @@ static int try_enable_preferred_console(struct console *newcon,
 			if (newcon->index < 0)
 				newcon->index = c->index;
 
+			/* TODO: will be configurable in a later patch */
+			newcon->level = LOGLEVEL_DEFAULT;
+
 			if (_braille_register_console(newcon, c))
 				return 0;
 
-- 
2.56.1

