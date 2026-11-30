Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052319;
	b=BR9vBixjXdS/Ng3ftE5SP/F6+u6pijsUDRHVTG7WB/Knq/wvJAe0IfFMY32DxwgGAgRB
	 sf5+4jQOPxHThIAqRBKer1atTF9o6C2/b75vuUA5YVZHIhbB3UM0tYJ6QSpT9Q3cFj/oz
	 2+OPMYPIyHhB5yBD3EE5X3jHMizY9zQCJ4AviCCzSfYB1b8zwezt5/7OiVqyKxmlSyuY/
	 FVSdpsMV7Z08lQ20dAmHISn/Tkyo5zLvZbEThAP9VPBvh/mQNp6K90qxDe36vPBg5cXL8
	 wvYlpHrRhMhvgdNrlXb5RpkP4xnyvV+mL6Re/BrLFG64a2eRM3S2kzdg0EdUlehH7ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
	b=1IWzSzfFVn3MKqFgS2YJnye5U+he7yUNP7aUBeJ0JcwrYj0fUyULQAUw+vzNHw7kiMD8
	 WclxxYli5bTPO2hevwO/uf7dJTUvB8hk1itoMOo42D3egiwj8P5+/aJuK+TOKi73DQQ7r
	 EXQTZr03udUZenUncGswR0qeTauicQDtb4/qdXMFSQZ2vVut5W6t2mp8Nhvo42u0nHcRX
	 9GO55c9LeLCRk8hQRZNt0m6Ymamr6B0bF0aM/kHPwI5CNXoDcd8YxtOndIRRMx/fKkrF3
	 uSH4iPamObKWD/q3rnqbD1CPuPFiAzjgrvUoRH+hLLPD+pIlYZ2ZJR0fABuGW0TMWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJ1xDjmA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61667606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61667606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nJ1xDjmA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7228873f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052318; x=1796657118; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
        b=nJ1xDjmAu3CqNpdHC6Gr03dzOuWqDqYq8r1Zl+1PKx0W1p0S6JLrIUXAJHEJWU0hRF
         Q0hwcTHqgjW4PdQLa7421J97cPNXvfKLSqu3vpsfMn0ov3sgvhEtdV9HgSpm9vNm/xEZ
         GRzfbxjPpxBBhCbk7jKAUN7jY++qnJ5/ejKaBOtXCAjVBJ//aT2+edSaiLyxnguODRGA
         5CeJa3KqsopDrwpxVtk7NwzpJCofplB7S0U4Y/3mzSr5Cs1YiToOi4FgXkdDZDhpeQ1W
         K3yB8fjmUB5a9m3RWsK3TmIKXQ7AetXQ5qptx72rF4LCspNTL28MpNMWBPjYimFwmAm/
         dpeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052318; x=1796657118;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08d1B28kVb1nbD35/J4NwkYDiDItX8IhibUf/ztMo2g=;
        b=0XKRqR1zz3aPq8GQlRJPo4lqvJSQb+SJcsHb9M8xxeAW3LDHwHIRu/qq7mOgqFxIUA
         5Jbi8DH+GTOg5QepKnjESdTPRgaJdVGYSprPLC7ZNGNj1KiNIpsDi5TGQKZJsficdn6k
         mraMGjqgTPly4m6KIAIxOkH+QL5I1ab+qDviIjCM5QE3/GlPKAEFgu4/lmNpENfLUI4c
         blW09UmRFjzywq9YT1Mn4DHgogV2STpwpZrnuxJpmDzt76a6+zSrGqrPP4E0HiXxEn5L
         zO+JZ8eiyoiwIY1lezL3ejzcWskaYiPnLk/dUWymtTR7X7EDKNBsFAWszi2JccTFMXSK
         GzVg==
X-Forwarded-Encrypted: i=1; AL+hErFNYloinUMi/tR2sT3fK+XCbGiSQ0tB9NflEBdlQDazi32tLRpIhoxFoROIxwPjBSQ6nD5BIVmu8a2J/5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z94Rf5SrmWydpK3Wq1iStXHX1JljjXSgAyrM4xhoD3HF+zu6TIr
	FYf0swgpv5qWTl1SzmpUwp1Pu5/QAu7tIXS713SiIXqIvBB1oZxeIhLJSrSMXM7z0eKyPUmryDI
	WRdb+4g==
X-Gm-Gg: AZFdTZf4gnt6RToKARSx4w/v9fGLnRry5Bb775Kgd6cXJD5VeKqMPoL3tWbwUrs6Vc4
	edojErOV5YtOYfWGE8yFJR0ETB7mGqHLtWNS8ty7joknPQweBKt/lqthUmsxFCIVQoZp2B4/CmF
	b4O1yv9/pfoKxBz8FpTnF13bfZQbAKChfAV9+9voIbhj6bLrKNrYXKTfMtVATyy+LViFPfoqfp+
	8kVq6XdmxfK24e0xU/RWNmk38/kPgVRlEasXJj9ETgruGctxhDBj83C1tBrn6e0wDQPmXgZ3Y6P
	wirtFmGtuVHnIxeuBvszAdQ2F1Y0uu2iPPoR36J69Rl/AWPmDKs76dXIrUTeCoAe3qn7+IJTGOY
	5hy8YCMqgiLCmb62sd3bzVU7OaiIjJ6ml1Aons94KoES90+O+ulRdiwX3oCvyDzf417DrIpnLFp
	CsjQuAIDSZxnrtkLH/7s5o/c2e9QJWqsL2RL+iRNWDi4m7w+yXtl0QJE6HDV3lJk1L/x3KXLiQ0
	ohtWzaNfed2zuQJmyz70NdiXLl3wmio/6FTG5/pezblssIPlM6vBE+bEZGf0dNlKCc4xM0KRBpZ
	pOhft22EYJUVea9mXp/IpgeyAI3lwJ006AxeEJeX8R9UpR5hxrOkKbw1+UDABwgTEtunBsTGsIj
	v9wfdFgMlYos5LsP36wx1kg==
X-Received: by 2002:a05:6000:47d4:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4abb4b849fbmr46450385f8f.40.1796052317135;
        Mon, 30 Nov 2026 07:25:17 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm62328777f8f.22.2026.11.30.07.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:16 -0800 (PST)
Date: Mon, 30 Nov 2026 15:25:12 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
	mathieu.desnoyers@efficios.com, kernel-team@android.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 00/21] tracing/remotes: Add printk, dump_on_panic and
 boot parameters
Message-ID: <aw2VWByW1hJel7MC@google.com>
References: <20261124152845.2233401-1-vdonnefort@google.com>
 <20261125160106.01c468e2@gandalf.local.home>
 <awiSEPZdfQog3o-k@google.com>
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
In-Reply-To: <awiSEPZdfQog3o-k@google.com>

On Thu, Nov 26, 2026 at 08:09:52PM +0000, Vincent Donnefort wrote:
> On Wed, Nov 25, 2026 at 04:01:06PM -0500, Steven Rostedt wrote:
> > On Tue, 24 Nov 2026 15:28:24 +0000
> > Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > > Vincent Donnefort (21):
> > >   tracing/remotes: Gate tracefs files opening on trace remote
> > >     registration
> > >   tracing/remotes: Release tracefs,eventfs on registration failure
> > >   tracing/remotes: Use kstrtobool for boolean tracefs files
> > >   tracing/remotes: Initialise pos in trace_start()
> > >   tracing/remotes: Annotate remote shared fields with
> > >     READ_ONCE/WRITE_ONCE
> > >   tracing/remotes: Use a single per-remote polling work
> > >   tracing/simple_ring_buffer: Add support for compressed length
> > >   tracing/remotes: Add dmesg tracefs file
> > >   tracing/remotes: selftests: Add a test for the dmesg tracefs file
> > >   tracing/remotes: selftests: Prefix hypervisor folder
> > 
> > 
> > >   ring-buffer: Use irqsave for the reader lock in
> > >     ring_buffer_poll_remote
> > >   ring-buffer: Avoid reader_lock deadlock during panic
> > >   ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
> > >   ring-buffer: Add kerneldoc for ring_buffer_poll_remote
> > 
> > Do the ring-buffer specific changes need to be part of this remote patch series?
> > 
> > They probably should be separate.
> > 
> > -- Steve
> 
> I could separate
> 
>    ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
>    ring-buffer: Avoid reader_lock deadlock during panic
>    ring-buffer: Add kerneldoc for ring_buffer_poll_remote
> 
> They are into this series because those issues came out while working on this
> series and I thought they weren't important enough to be on their own, but I can
> surely send them separately.
> 
>    ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
> 
> This one however is only useful with that series.
> 
> -- 
> Vincent

I have sent the fixes separately [1]

[1] lore.kernel.org/all/20261130152335.2304881-1-vdonnefort@google.com/

-- 
Vincent

> 
> > 
> > 
> > >   tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
> > >   tracing/remotes: Add dump_on_panic tracefs file
> > >   tracing/remotes: selftests: Add a test for the dump_on_panic tracefs
> > >     file
> > >   tracing/remotes: Add poll_ms tracefs file
> > >   tracing/remotes: Add trace_remote cmdline options
> > >   Documentation: tracing/remotes: Add detailed tracefs layout
> > >   Documentation/kernel-parameters: Add trace_remote
> > 
