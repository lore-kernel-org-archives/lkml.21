Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066409;
	b=VrVkKOv6hPag+F5zKIFKvdi5IRE2dCx2A6d6CD6Aml2y+1gOQJufqdS4qmxi0thjLAXl
	 lT9JiAWt0imAntBWdFkFvbbaMHEXQ3BS+OBT025BtN/ZdmnWCkYHdIQz7fw4JA3sOeaAY
	 Pv2rTPseqUWAODi0aNf41qpzTQrPGOHDfMVli6DUhY1wFeZYvu5RTDrWOcXS4AHkSpyfr
	 YN2znzrREoejTHOzIBgzcK+ZW/Fp/y8w1A2lJLTtf8EqkNRfK20U8+gy87m4RD5w128mj
	 2WDe9CZ/6EbqutrCZIv9F8PBbiTLzca57z9P4KTVPbZU4VwViAUKgiQ3fT7cebrAznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
	b=eOlGG8g1Jg2MnElJx1GYoepXDi2ox3XCdznuB6doowy8tAGhLlL6j+UXB+TOKP0PhHn9
	 QVeYHVO/qYXLj15UYgb3PJtcmlwu9E+nlWOF2Eiaj8PInSEjfp4UwcouqFioJQqO+ZRwq
	 lggH6OVYwgx8jigI7WGOUYQ+pi0zbOp2oUSq9yjz+Dvi1j2ufEOO2m/77dKq1ruDnYXo0
	 FDh61BEKdK/NB5strujo2AWPK+B11K81phu/pUL2lc0hygu+6GtSM/co16fMtsYl+eH27
	 rUF1ypJ9qAxCdGFAmN7m7i70RIosIFTloRVb00cdQKOe5Aq/TrLP1RcCFp2Iyfc/m3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2CiT7XY;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E72606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2CiT7XY
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15307915e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066407; x=1797671207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
        b=y2CiT7XYQKLGsXCYgqIAHFZhjwUj7lxZ6xEfZRn+1awBTkYC5BupI/aa5FAawglHZk
         LX6oAL3a/nBdpJrW76pR7sycU0kQIJcUCW+pwvFHL8wKhKVlo9paam1+3GFVo8QEeS0v
         B1jF00vn6rTaqyKCC5KOtryQjIwoASaYitZybEzVUjK7oQhv7jiiTbUdGKeQxQXhdrpJ
         OJjelGFcxzC9wQmkeVysoyeaSFWTqt+Pj4hwZUEWSc5/xTtt6txJsjjRUAQCNXDGxTIs
         HYTx/8g1aJo6gIuRP4qWgMkt7cPDrctxem3h0JkMHDvB5ebW1gNkD7aggcgiLfOLj/oc
         KMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066407; x=1797671207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1S1AuIVkbXfrrrmQcwDYiBmT9ojnEOi/X1I6IPRtSY=;
        b=zrIp4dgAEvlHviFQlxGfeabTeCkDYyrR1nxn5xmm9qZGummVFn/2cqUubWLmkqGtcR
         Xq6o14T0Z+rKu/wbRqbFmakPzgmQtdNdzmRjFMjYYnh3NVIXDzcoi/mngpl4jOEbzUGB
         EsjcrHpHe1ZWOFsFLS+GykQEGPy2C0hf6cSdPE2iaj9tlzBzPDT2MQsb000mDfPxtXfN
         dyQZ+avcMeRseZ21TzP5MdoH9f6fHTxwO8n6X/848oQ3/SnPeXyh+n6DqRPeWV9xbRwP
         JU7pJucFMcTbsxUd9lquVa83PYvROJoJpRRW+VsCZFiG7EX4QXi0TDl6GAQa2nnGpCeU
         0L0Q==
X-Forwarded-Encrypted: i=1; AL+hErF4L9/w7jc/JTlPzCuZy27RsJvM5YnvE7rs5kOfL+yFlAq8Rv40S/jFQWpzbKQ/ka7wJdiaWEJO0AsX4AI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yFcpdJPGTJj+FmBBNOGMNMq0jZ86onhQpkSyl6bO3dHr3a06o
	jm1lPLgNN+SMP98NTUw7N/Tz5G0wgPYyB2R8yyr590yiAAatyWEVt8TK
X-Gm-Gg: AZFdTZfdD9y/C2DG8vaZRJYr5WTBtHZHEDB15nEm50QDh2bYPbm+GSpvNoshqEHe3y5
	G0ZaM95cLaZAxhvP1aDoiTUg5pxCQrMt5uiu1NkZbOL6IBGrDytVfZNaM0g++WtxezOl81BtDMn
	tPsNCEFt474cAML5jmYI8URbnmikMKrHxHIqJ+f1wnF2lMPrnHTbGlSDobTYRUvsq+NoVtqUqF9
	DvNvX0prIgaNkPS3vu6Ja8A+4kcJtlhWgefngWylQNGzeICrhqBKanoVjveNr3UT1BGv7Clfx97
	H9qsnY6PT+pnxiGklq4Cfdf5YqgaOd4rljhQwv0E82mVKequzsAqqztzjLS/EGEEqHWJeVjnCVS
	mNNrEyuXLiFQFOnm2puqNj82XagEYdpQFzZ9VCCXxn68D3+pyNGMQpDn6X/T0LVJh6IrsO/FEe1
	ukNCyUddmWay3qrAeWuTxbdaX+6pmRwihY/8sB8YlcsCjAXwpSaEs33umSR9n0uqa49F/xy0oSh
	m8RoIUaqPgW0MeijnEx9DzMD1TyDRbHvIm5TdS75wZYJBSll/Ij2o46Pg1w0EcjQY0Dw//t8LJ6
	STErrUSf0UiippWz7o/KOrzUGPxMNP9Br1zK6STkFAmv8ChXF4raRTWqUji1XnhILrE=
X-Received: by 2002:a05:600c:3508:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc3507d308mr17740355e9.34.1797066406845;
        Sat, 12 Dec 2026 01:06:46 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm10644763f8f.18.2026.12.12.01.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:06:46 -0800 (PST)
Date: Sat, 12 Dec 2026 09:06:45 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>, Petr Pavlu <petr.pavlu@suse.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261212090645.7087d6d2@pumpkin>
In-Reply-To: <20261211170315.3a0fc351@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
	<20261211093604.7a207671@pumpkin>
	<20261211170315.3a0fc351@gandalf.local.home>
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

On Fri, 11 Dec 2026 17:03:15 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Fri, 11 Dec 2026 09:36:04 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Thu, 10 Dec 2026 11:08:45 -0600
> > Lawrence Lin <deduce@gmail.com> wrote:
> >   
> > > They differ on a module whose local symbols were stripped. After
> > > "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> > > ftrace locations:
> > > 
> > > - for-next disables those 8234 records and lists them as
> > >   __ftrace_invalid_address___.
> > > - v3 zeroes them along with the weak ones, leaving 7723 records. This
> > >   is what the sashiko review of v3 pointed out.
> > > - The build-time kernel keeps all 15957 records, as the weak ones were
> > >   decided before the strip (kvm.ko still loses exactly its 18). But
> > >   with the check gone the 8234 are no longer disabled, and reading
> > >   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> > > 
> > > So deciding at build time is the only one of the three that tells a
> > > weak function from a stripped static one, but ftrace_module_enable()
> > > then still needs some answer for records without a symbol. If it keeps
> > > the check for them, it is back to what for-next costs at enable time,
> > > and the build step only removes the placeholders.    
> > 
> > Just zapping the reloc type a build time doesn't work.  
> 
> Why? If they are unused weak functions that code will never be executed.
> Why do we care if it's updated or not? We just don't want them in the
> ftrace tables.
> 
> Or am I misunderstanding something here?

It doesn't matter for weak symbols (they should never get called).
But you don't want to leave in the calls to mcount in functions that get
removed from the symbol table by 'strip --strip-unneeded'.
(Whether strip-unneeded is a sensible think to do is another matter...)

David

> 
> -- Steve
> 
> 
> > The full list of relocated mcount_loc addresses is needed to patch out
> > the calls to mcount.
> > For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
> > (both are 5 bytes) in the .ko file at build time.
> > But that won't work for calls that aren't in .text or for architectures
> > that have absolute addresses in call instructions (nios2 at least).
> > 
> > I wonder if some of the work could be done by the module loader?
> > It has access to the entire .ko file.
> > (I've not looked at the module loader code.)
> > 
> > David  
> 

