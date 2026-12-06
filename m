Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564036;
	b=IqDxADXEwmI+1kh2Z8+Na3+c14ist3N7B3FlNzq0wQfrMniBsCYhYM3eUqljit21kFev
	 kIJoAWu7yWxOF07wzp8ARSBYmtBz1zfeIUr0nRq88ihi8zMYeA83HH/Uigs3GNKQDodlg
	 gPnT7aaW3p1Yz/UQdhdPfek4M9nyKZ86k0h5G50XYwO4MWqsjFNAJEp+ZNAzefrnTTTRa
	 yBBbiLd8lcwXNU8FI4eKl0ngvFzK0yA+8twBxHBan2O8vddz1j+bnI847hef83yO9+TAO
	 MZvsMLQAy/DzLOwdJC2lpglHMzcm9DBFnY9UZE8NOai19xCYB7xefm5puNl9RLFgM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
	b=cX59ERwQaXHbAnq5OZSCXkvsVyTO/K5Ep0PfhFytfs/JCla5QWZU/NaP3f9vmk1ZBGff
	 vVwwBxCxmvB9FSB3Drpv2QMSF1O7voN/pt7SbTkOvuKEIgCvjEPjsWdpRaT2VcnTWhZ7r
	 twFhO52Kkfa5zFsJ/WE3nzLRPa2OCiizShANlet6Lxwie7m/wGY7ibUaGGjo74kQtodkW
	 jevxfFk2KDgrJZXa+gJQcmuxDKkAAsP37vayr3qtQo1TO3DebUQ4xYT/27RUYboPA5CkV
	 jo/37w37H1239rkXNDJVVe4b/Ki9o+Di9Q1Xg2j/xYb1E3pmbzzjxxkVo6rZLNH5w8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9uP9kuK;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2C9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9uP9kuK
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2128051f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564035; x=1797168835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
        b=G9uP9kuKKRMl+xIF9ML9zfutyTnQH1FRfw+/iIG79buJVrdf5xc0RbfypJegPj/CN7
         1FMh30q9x2hlKh6cd7YrvNEXbjpn7TlrWshmDzqW4/7v9lKSzQwhSluL82qZD6jkd4FZ
         3WoO9hcwbwQBWAvaIvOmb16Vi7d1V3X8yKdwFZ6XqHA3+LWkejuX6A6uguC30LLCCTnx
         dfqyLrvBRR0IkBTe19mJv3RkRHTuUvtpJo15sTIoCDlHZiYXMZsrY7KSPpllSy00wnAj
         euq9FlMf4P3xL09PVPzH2AGVv2BKAtFA7P4dR+9YL8sqsYCmnO4rCyn+bI1DI0tBntY0
         Tv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564035; x=1797168835;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nou1La1zRCK67q+vwjKRXQdsalbliuqlq0rqPoe9Ep0=;
        b=0cqpKnDyc1qniq6dBPxmNiPi9NzthUvWWE8Vm/6NqJDpSvaZzliI7SsCL1Nt5KsULd
         IZI6sdnPvILVBrNu+KXcSe3GW19rr+xfVPjysc8WRstvmQIQrpdG/sxrqmruzsGNviUE
         dEW+vmpganByEjGdNoyii99hA5oBZBWhntkIlBZTUsgm65A1Vu+vEIHLAynslOyLkPyG
         UiXqialdRZNwOBBGrIeHUdzJnve0SQtkWa10JtobkgnnASStbnU3nKtd8DauqHoKumYj
         LiwqzbWg7HYnbthJnnpirOmT+OdrbCKTcexWPe4pn1bX8CFmn7EnsGdp0WM3vMQJBWT/
         iB+A==
X-Forwarded-Encrypted: i=1; AL+hErGe4/MkEth9aw82vJLvozb4VbqVVzuQr5b5jZpo3URxECE3xGQaTKALyhuUpHaBIxzLOUl/5UFgphUUJaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TlvZ2+MXHDzd8x4YmUqXDbnhaeSNh6/1nGOwmBe0goDR7vIS0
	vI2zS/C6kmPbbnCA7h8j2HI3hCekIM///JzRf7JmZEB66i9gqUG6C0wP
X-Gm-Gg: AZFdTZfIgwNFKbSJqVmyYNH834+bnVNgWr5nbw/textbXIsnoYt06bdMTlEN8N4wWq7
	4Nq9bSBwfY7/obh6MuRAklDIHncHiBE6KPwsGT3/nIsvQKZBYEnRtQ4B4SteRBP3yrq0Nx1r3Uz
	J6jRztIzky5XvxNucu7PA667CehP8ftnHcqbTOEhXDSekqY9YRtx0Orrg2Xzg1hm+v0zccOip98
	x1SOK+Lb+XheYffc5aG1tMmsw4IczjzP+3qhBsTbHSzms2zryBUp7qpTskRrUyw3etqVxfyRu0O
	JI5dIpMHA63Fi3BZ7l3gQPEQM6BVtb5DP1yIi7iUJcRadGCyOVgeDWDZSRk+i6vlz1CvMs3HDSK
	sJqLwWifqzBC3P5JR7imvcN5vV5deXZMPjjWN8KenH3lbJDlEvMK9G+LvcaIxU2ynbkFjTilS/e
	JjEAPs6jyo2/Nn5DJCFCVGsVgjWPlm9twBXGUdjCmbJJfx/tDTQVxmsE3uBbGO2AMPQggxuK/OJ
	lobGz0EkOUIdY5S00EEOaUeL3+3/3h/tyE3gaGa0TQ2o04NMKgoa6uI6DBUbChPE1GSQmeUILi/
	QBnP7eU6XkmNnl9b65kWDIYpL09nMTU2PT0Erhwdu+VZgnZbsgij7OEn49W3DZ8p4II5aJHMFho
	Q47SXa3AgHw==
X-Received: by 2002:a05:600c:3f0f:b0:4a3:12fb:1ee7 with SMTP id 5b1f17b1804b1-4bbeb8bb3e2mr137920945e9.25.1796564034727;
        Sun, 06 Dec 2026 05:33:54 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm96174235e9.0.2026.12.06.05.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:33:54 -0800 (PST)
Date: Sun, 6 Dec 2026 13:33:53 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jack Wang <163wangjack@gmail.com>
Cc: andriy.shevchenko@linux.intel.com, vinicius.gomes@intel.com,
 jhs@mojatatu.com, xiyou.wangcong@gmail.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com,
 mhm.dawod@gmail.com, esalomatkina@ispras.ru, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
Message-ID: <20261206133353.7315f255@pumpkin>
In-Reply-To: <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
	<20261205073304.86227-3-163wangjack@gmail.com>
	<axPz7kAf0hEBQa-v@ashevche-desk.local>
	<B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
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

On Sat, 5 Dec 2026 21:08:39 +0800
Jack Wang <163wangjack@gmail.com> wrote:

> On Sat, 5 Dec 2026 13:22:22 +0200, Andy Shevchenko wrote:
> 
> > So, what's wrong with combining these two now?
> > 
> > 		credits = q->credits + timediff_to_credits(now - q->last, idleslope);
> > 
> > ...  
> 
> Agree with that. 
> 
> >   
> >> -	credits = credits_from_len(len, q->sendslope,
> >> +	credits = credits_from_len(len, atomic64_read(&q->sendslope),
> >> 				   atomic64_read(&q->port_rate));  
> > 
> > And how does this help? Any value read by atomic APIs immediately becomes
> > outdated (yes, by luck if not synchronised, it may keep the same value
> > for a while).  
> 
> This change is not meant for synchronization. The intent is to
> prevent 64-bit load/store tearing on 32-bit architectures during
> concurrent updates from cbs_change().

Does that actually work?
32bit x86 would have to use cmpxchg to do a 64bit read in a single instruction.
IIRC it mostly (look at READ_ONCE() just does two reads and hopes...

	David

> 
> Thanks,
> JW
> 

