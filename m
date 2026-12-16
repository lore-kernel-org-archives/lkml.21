Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415174;
	b=DvNm5//SMw5nh5S/alodeKIdz04/iKey127/ldjiNMJeTTTzaDvwkN/kI4q/SQDObBj+
	 8N0dIoIEPvthI16+vlJwVSziiKJMmHmFXoktykQMUrceMPQIaLOGqBrO6y0QzQw/SY/rE
	 /BupzkXqFmfZOJDe03qAJPZmgraoyZp8BK4R1gxDTNX1ruZCiQGqy8OUXifDtv1rGw3o5
	 bbSieD33EC8N/iEEdGehdiuxJ1w4KmXGpHBESQGZwWwIOl5xlVTgUeZQJ+1+kpUe5fnqP
	 n/LC/+mW+P/f/703BXDw+fm5D0ZIPdd1K56uLfgjsFA0BzuR+JbFD4mp7WeRgnGCQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=99j5xeAl23w78iBlyifRxEfjtQV6cZ+m/MlHT/xIJRU=;
	b=X6z3CGbFzf0g2PvWyJPEslyeFsMAbttKY3xTVw/Wfld+p2GwLIz39bG/A3OkVOLo0FsI
	 SYcpKG9wirGEaHeRAdlrXgbalnKmRM7AOIaylYqhUPfhG90cVHZQ9n/oKfKa16zB56eqm
	 0VUUlGm6C1okh6Jw3vGotNnjwVtAlaNxkbFnJTFy7NBPSnH0wjO3kUoRzvvHPdaJf1cbv
	 EWjmu/vbqSKjrG7OYQM5YNfRBR4DQkTAsXD1MXl0QmwRVb5SrACJ5SxwoDCLCkb/EndLj
	 h0bx5JDEQ+S7AjkX6K26tDu2taKfsqbPkmOvmIoKGH2s1ve8D2hqaBuXqosdH70MgbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6LaHLsO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236AF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6LaHLsO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1372901f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415172; x=1798019972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99j5xeAl23w78iBlyifRxEfjtQV6cZ+m/MlHT/xIJRU=;
        b=i6LaHLsOIC5QB72IN/iI+ASbUi7P4DC95glKM6CUgvzTeU6LqgA3l8UpYpdlniUfex
         +Ob92mKSkwp6/IUQpKjHsT2htRQH5BulXx/h/0/hV1ZZFOA7Hx+TdvH+ND0QpHbJKQJ3
         zTklETkt5YDhauNPwBXLpln20hwGQCe8keWbPcFJOdsAoYohvE1uu3AhPs7Bhl1jMYnu
         vyY4Z726AJ2P83lMoZUkLx1sjK+B8tPQ44AxCus5jXkhNlhP/K8f9T2wpV+dyuD3GvQp
         PKvKW1mp0wreJm/Un6KPWWG8rl5Pevqu5RFDzp8/WvucgC9tu6NBDeBECR/Ry+o9Z4s6
         Q9Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415172; x=1798019972;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99j5xeAl23w78iBlyifRxEfjtQV6cZ+m/MlHT/xIJRU=;
        b=L5mo4lJ7RDoKZlONkS7aJsJcsqNaqB/fo+T2xySfSvc3h+h0tCftoeT83ilaIKOy8C
         zfd7ETXNuCfyGoy7/+Tbkbq4hKxdMg+MALZEEDzqJ59xdkf8KrrE7J7mePUkBnNONLXa
         XqP+KZ1XQwkVBKWyywHlWKsBgqWLQ89zYPBSBEy8BohKW8LGmVQDI0P/BidZOFm7tJmA
         iPS3lG1ropGC4UOuw1jdtXKVI70Ey592LnmMBjZFWVgbhz5fRFBt6v6m4vrclGFf8mXY
         sYQl6LPWr/niJnfb0kolqpP9wF/dKtQG7QDzMcyjg60uVLQ/facKGGqPy3z5uUaBoqx3
         1sKQ==
X-Forwarded-Encrypted: i=1; AL+hErFBBLvWjt1Tde0yVf4HROpj7+ex/PACwK5TZrTLKZlo/vfFQxia4zKJfqJjpaPP6sNNR1Qq2URdjXfCwfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Ckp4YXRePFbsMaM1zDCQWos6lxMBKXByRAzx042Zuxr3sIJD
	pBzPikDd+XQCyHgs0b+Mn39yLLOnjjNUaHKwJp3TOIVtMtEUzw98AEDH
X-Gm-Gg: AZFdTZfbktG4WsbaKrwnykVjacHk8i1uimKqoBrHDVd+P/xNInru+dMIym83mdW49HK
	Qb9GJEmj+JNpuEOTsry6esqmqb3Zuq8+h1Eo5BxIVN4UHXJbSfVgVEWXVta+TJZE648rG0zSdiG
	GeV+Ygv1PoP53WkN2ggwtebBZLMs9Gf1dhQMMeUDptJ36zxkyL0re5OQRE2X/16C50FX/bAXGOz
	PDY6gH09NiLkk+g0hcbjuodcHa+3lZ0HNRhzntP5ExNS0KH6zBOawXke8/uGRdjM2vERRsqdzEg
	KgRtj0FQvONnN5uv0KdW8uyiNwpeW9B548BnhvrrCmxgZlUV60PmncV2yJBnQww/vMgpKZxxIgs
	1WwFRPOQd905PtcJ5Gei7DS7jBO0nxY7enynUQ7O3rLAR8Zu70bhBY7wyd1mQLHvVfwVXCKQ5Na
	0dGoYvmWX5rzlFirmWGrqtK9pO0Gm3BfjJqYCOcaMWSj0no8Ql/wA6HJlRKoIB538+F8kkIRMFs
	ZpVWVIYXdFkqC7OabqPE7xCcfwRwHBinAJO5NBOvqxps6jNxXhm/jd2+uJ85Ot9gIjB1LQ1lXkE
	xbBtdC//4P2NSpp006eZcWYqmS4rn81M85jVGL3LMiFimQRDa6Lg99IVQvRSZpYGMkD6CpIS/jC
	45Ghwfx91XIU=
X-Received: by 2002:a05:6000:2087:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ea7e8f8200mr2875425f8f.25.1797415172154;
        Wed, 16 Dec 2026 01:59:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm5115274f8f.4.2026.12.16.01.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:59:31 -0800 (PST)
Date: Wed, 16 Dec 2026 09:59:30 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jason Wessel <jason.wessel@windriver.com>, Daniel Thompson
 <danielt@kernel.org>, Doug Anderson <dianders@chromium.org>,
 kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org, Nir
 Lichtman <nir@lichtman.org>, kernel-team@meta.com
Subject: Re: [PATCH] kdb: Stop kdb_setenv() allocating memory inside the
 debugger
Message-ID: <20261216095930.2b0974de@pumpkin>
In-Reply-To: <244851da347beddfa2ec6523df9e3ceacf5e5146.1797371809.git.chris@chrisdown.name>
References: <244851da347beddfa2ec6523df9e3ceacf5e5146.1797371809.git.chris@chrisdown.name>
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

On Tue, 15 Dec 2026 21:58:00 +0000
Chris Down <chris@chrisdown.name> wrote:

> While working on my printk per-console loglevel series [0] I was
> debugging with kdb with lockdep and ran:
> 
>     # echo ttyS1 > /sys/module/kgdboc/parameters/kgdboc
>     # echo g > /proc/sysrq-trigger
>     kdb> set LINES 10000
>     kdb> go  
> 
> This resulted in:
> 
>     WARNING: inconsistent lock state
>     inconsistent {INITIAL USE} -> {IN-NMI} usage.
>     sh/96 [HC1[1]:SC0[0]:HE0:SE1] takes:
>     (&n->list_lock){..-.}-{3:3}, at: get_from_partial_node+0x7e/0x4c0
>       __kmalloc_noprof+0x575/0x7e0
>       kdb_set+0x162/0x610
>       kdb_parse+0xd7c/0x1120
> 
> ...followed by a hang.
> 
> The reason is that on x86 the other CPUs are stopped by an NMI, but one
> of them can hold the list_lock of the kmalloc cache, and then "set"
> spins on that lock forever.
> 
> Before commit a30d4ff8193e ("kdb: remove usage of static environment
> buffer") the strings came from a 512 byte static buffer.
> 
> Let's go back to static storage, but with a buffer for each entry of
> __env[], so that setting a variable again reuses the space.
> 
> KDB_KMALLOCFAILED also has no users left, so I have changed it to become
> KDB_ENVTOOLONG.
> 
> Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
> Fixes: a30d4ff8193e ("kdb: remove usage of static environment buffer")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  include/linux/kdb.h         |  2 +-
>  kernel/debug/kdb/kdb_main.c | 28 +++++++++++++++++-----------
>  2 files changed, 18 insertions(+), 12 deletions(-)
> 
> diff --git a/include/linux/kdb.h b/include/linux/kdb.h
> index 26fe4ab81b42..baa918c9147d 100644
> --- a/include/linux/kdb.h
> +++ b/include/linux/kdb.h
> @@ -102,7 +102,7 @@ extern int kdb_initial_cpu;
>  #define KDB_NOENVVALUE	(-6)
>  #define KDB_NOTIMP	(-7)
>  #define KDB_ENVFULL	(-8)
> -#define KDB_KMALLOCFAILED	(-9)
> +#define KDB_ENVTOOLONG	(-9)
>  #define KDB_TOOMANYBPT	(-10)
>  #define KDB_TOOMANYDBREGS (-11)
>  #define KDB_DUPBPT	(-12)
> diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
> index 40c332d2179d..75c30cf56268 100644
> --- a/kernel/debug/kdb/kdb_main.c
> +++ b/kernel/debug/kdb/kdb_main.c
> @@ -101,7 +101,7 @@ static kdbmsg_t kdbmsgs[] = {
>  	KDBMSG(NOENVVALUE, "Environment variable should have value"),
>  	KDBMSG(NOTIMP, "Command not implemented"),
>  	KDBMSG(ENVFULL, "Environment full"),
> -	KDBMSG(KMALLOCFAILED, "Failed to allocate memory"),
> +	KDBMSG(ENVTOOLONG, "Environment variable too long"),
>  	KDBMSG(TOOMANYBPT, "Too many breakpoints defined"),
>  #ifdef CONFIG_CPU_XSCALE
>  	KDBMSG(TOOMANYDBREGS, "More breakpoints than ibcr registers defined"),
> @@ -147,6 +147,12 @@ static char *__env[31] = {

Why not change the above to char __env[31][256] ?

(I don't actually see why CMD_BUFLEN should have anything to do with the
max length on an env string.)

David

>  
>  static const int __nenv = ARRAY_SIZE(__env);
>  
> +/*
> + * kdb_setenv() must not allocate since it may run with the system stopped or
> + * otherwise borked
> + */
> +static char kdb_envbuf[ARRAY_SIZE(__env)][CMD_BUFLEN];
> +
>  /*
>   * Update the permissions flags (kdb_cmd_enabled) to match the
>   * current lockdown state.
> @@ -296,6 +302,12 @@ int kdbgetintenv(const char *match, int *value)
>  	return diag;
>  }
>  
> +static void kdb_setenv_slot(int i, const char *var, const char *val)
> +{
> +	scnprintf(kdb_envbuf[i], sizeof(kdb_envbuf[i]), "%s=%s", var, val);
> +	__env[i] = kdb_envbuf[i];
> +}
> +
>  /*
>   * kdb_setenv() - Alter an existing environment variable or create a new one.
>   * @var: Name of the variable
> @@ -306,24 +318,19 @@ int kdbgetintenv(const char *match, int *value)
>  static int kdb_setenv(const char *var, const char *val)
>  {
>  	int i;
> -	char *ep;
>  	size_t varlen, vallen;
>  
>  	varlen = strlen(var);
>  	vallen = strlen(val);
> -	ep = kmalloc(varlen + vallen + 2, GFP_KDB);
> -	if (!ep)
> -		return KDB_KMALLOCFAILED;
> -
> -	sprintf(ep, "%s=%s", var, val);
> +	if (varlen + vallen + 2 > sizeof(kdb_envbuf[0]))
> +		return KDB_ENVTOOLONG;
>  
>  	for (i = 0; i < __nenv; i++) {
>  		if (__env[i]
>  		 && ((strncmp(__env[i], var, varlen) == 0)
>  		   && ((__env[i][varlen] == '\0')
>  		    || (__env[i][varlen] == '=')))) {
> -			kfree_const(__env[i]);
> -			__env[i] = ep;
> +			kdb_setenv_slot(i, var, val);
>  			return 0;
>  		}
>  	}
> @@ -333,12 +340,11 @@ static int kdb_setenv(const char *var, const char *val)
>  	 */
>  	for (i = 0; i < __nenv-1; i++) {
>  		if (__env[i] == (char *)0) {
> -			__env[i] = ep;
> +			kdb_setenv_slot(i, var, val);
>  			return 0;
>  		}
>  	}
>  
> -	kfree(ep);
>  	return KDB_ENVFULL;
>  }
>  
> 
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193

