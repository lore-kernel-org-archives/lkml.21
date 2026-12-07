Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686285;
	b=czlelFx3VcaHw7DnIJggGZ2HU4x7zRy4YPYt7ibQX1k81LMkVOhm9zP8F++tJavbtZUE
	 ZCCN4JTotpbJBPnTePXVBoyt4SoIADpGi9CRukqSQpouyjSs6wB2JeJiqfFQlBwJbPaer
	 F374J0rLkLVhJupeoVbujWqBctc9kiIbZfJQ/VsF1x/1hvi6nnEf0OpBgUwmWnJdiwxh5
	 vB9KP6D5p9gckQvvXvMzSRIyXNrk9l1TXPXThsMgVw4WpUm6VcnYfDKoTPEChjKG8EIPT
	 UwT2xHA5uUkHuC55eXzuyWtSZfk5Gow/0g0yUhErH9gRwsfTD8nWPrOJnYP5fUHXQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
	b=GrwhL81PNhrRig9UJDo/stXY4fsRpddxng71fuDA7AAn/MJPokmbkA9uwvSG/pIijcXk
	 llTP8TWhYLcOE0nRB554VWESTtECxkuvf47gH+vHwBIlnLuCF3dlb+fPTWUvqy4ykyTki
	 yaVrv9Sbcv7kv8DuPc7B3S9/jTG37Rr7dUTIWH6SeL1JASRr5ONO46LTW2MC6wQNTaVpC
	 u22eJtZM4hnSlt37LveqJu9jdbojGlCYvbBCRdDJu96mosQmBLV9Rk3QoLwp9jEn52bZg
	 ptlspLQG70m7/6VGG1K5XFgQ+YbX6LmX1FV+sOyARoayU96eNA1pEe+SCYu2AUq287A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERpHG1y8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9936606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERpHG1y8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so40720105e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796686283; x=1797291083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
        b=ERpHG1y8NzCpkT8WcWAJ4KDrfOUArLLpJXFZgYBeLAGd7sz3PLWV1rsF4rzOShlM8U
         f8proLHOc87qxwm5/vqbfM4Cn9QB58iZLvD0WZ+6BhmSEs4wr0wRteshlNh4aMxx139W
         flJOOE8poqGBInQnKv6hLwmxbYBiA+iB1QrpPbT20P+0KUpJewooWoac/RYRtjW5rm1k
         yzOb10GZLnHffTdYmB+zQqJfksBSZDAc4IIQMNC57CAU2wVoOBkNmBUAYZ/2LMLmvjYo
         J8TVSITcfndt/TC2sQ1zvldPF2MqVaKlV9Nn0aWaotoibE+ny/bQQuKMXqk4rfDyWzuq
         m3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686283; x=1797291083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
        b=DApevHcm/xPOVAolrGEpX51FU9A9ah8XqSXpnqGMe4ydS4lUt9JMeQuxnGoOAuIjsY
         iltCsBOwcIsqBSxOzSbsGrE9emieNhUD1Xc396MJYKZyZdVLzmb9Jvf4E03IjIAq1R1e
         q5dzjlVIyBx4trZtIuPS/BK1VEYLLawshjfG0B2SOr3/nSBtAYrXdysvlyV4Rxot6GWO
         fyOablO8xjR66psrjv6TGSgMbjoVVy+MsQAV4rGfJTeyY+/7NV5Zlk6uknYuR67eLvFx
         A09TeYsTk+a8vTYtcbRTHi5OhMWX8B6Tr1K6Qq6JTCpgVWYSfQuSFq1wbhe+kiie2vqR
         1GSg==
X-Forwarded-Encrypted: i=1; AL+hErHVcomPaIj9X3wKx4CnitxKKHMVt757izrDQK6pb2ne3jXhXcMYjSemID/OOCnYzFvl3ApU1rxKrajE1YE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q/mdl83fQzi0/l5fSzQcq/DjbAL9MkcIFnUrkECvvZCvD2oFG
	GoFY2gZujf22jFVo5vkV9e9/aDKN8opLbMKtJvpNAcW3eepfk3eemugH
X-Gm-Gg: AZFdTZcLuUFAYSix9vbRWTHyJ7xw4A/pQw+5a3GusDRsmDuZ6NYU49sKks3rwSOpUvX
	qBiad7YWCK7ScAfcLqdwWhWlfkdPuKW/lvq2bdnheuiJD6dLHdF3+THUG2VtEo1W+oMF9oAfLEX
	rkJcYLoQesyMh6Yqk9L3vAH5rlmgH0Hbpn89dcKak7D0148+f8yFpPwBWZgjnY2YPwYBKCRVHki
	bj4cP7Rem/9Kt+aAwsQGqg2JsSSWGYhx6W+DVNfWIXdNkyoVptINov82JpGloWpOU1TX8GHfG4L
	PGR+3tcDbi+kg3QrgdAF/qnnz7Pt/rOFLvicIlsXpwfK1nFOpA7ZiScwv8CsyWpEttX00NffKWZ
	JaKeWOPc+K3r4GeC8WotwmNNKzRZx/3b8hFrjAL6mGnTeunM2pm1sLvGkO+iDspX31CohFpKD/B
	P6IBBiBeDonPhvRMAop91oBJLbl2waZ8Bpla2wf6G9SIPZxCVQJQcz9EuhNWXY+fH5ev7NRhIJ1
	osjKEQtOF49r2S2W2O2Rh1uFX5Hd4SPYkx/GWTCFnflI6AlU8PKSPl0QiGxv2y1zA2qm7KJc32v
	lYl0KbP8qCQPBieDbcCBUxgVEgeXnQEFWqtQALJR3CxFCEsra1DezPM49teiStyy
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr244579905e9.25.1796686282808;
        Mon, 07 Dec 2026 15:31:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm25805548f8f.48.2026.12.07.15.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:31:22 -0800 (PST)
Date: Mon, 7 Dec 2026 23:31:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Steven Rostedt <rostedt@goodmis.org>, deduce@gmail.com, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261207233121.3be2a7f0@pumpkin>
In-Reply-To: <axcevklltJ7smt4e@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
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

On Mon, 7 Dec 2026 22:01:50 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:
> > On Mon, 7 Dec 2026 20:45:16 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> >   
> > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > functions to module code at build time. That would remove the need for this
> > > > patch set.    
> > > 
> > > One possible reason is the build-time overhead. It has to be done for
> > > any build module (or some program has to be run to filter modules
> > > without weak symbols).  
> > 
> > That wasn't the reason I had. It needs to do the work at runtime too
> > (sorting the tables). The overhead of this is really small for build time.
> >   
> > > 
> > > What I'm proposing is essentially like:
> > > 
> > > #define __weak		__attribute__((__weak__)) notrace  
> > 
> > Yeah, but this then does make it impossible to not trace weak functions
> > that are not overridden. It may not be a big deal for you, but it removes
> > the tracing scope.  
> 
> Yes, that would make them impossible to trace. But we are talking about
> only ~30 functions. All but four of them either return a default value
> or have an empty body. It might also be possible to make those four
> functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> that.

Aren't those the functions that are overridden my a real function (with the
same name).
The ones that aren't overridden still get called and you might want to
trace them..

I'm not sure whether you can use a weak symbol inside a loadable module
as a stub for one that may be in the kernel.
I'm pretty sure that works for userspace shared libraries.

David 


> 
> > There's already work to remove notrace from inline, we  
> 
> FWICT there are tens of thousands of inline functions, so that is
> indeed a big deal. But weak functions in modules, IMHO, are not.
> 
> > don't need to add it to something else if there's a better method.  
> 
> I hope that method will be simple and fast (no code is the simplest
> and fastest code ;-)
> 
> Regards
> Stanislaw
> 
> > > [But have to deal with possibility that __weak can be used on data,
> > > so introduce __weak_func define and use it for module weaks functions]
> > > 
> > > This should eliminate the need for handling of weak functions in 
> > > modules, both at build time and at module load time.  
> > 
> > -- Steve  

