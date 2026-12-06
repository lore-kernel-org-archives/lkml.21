Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534845;
	b=Ursty2aNDngT0NC5JUsrNnt5gScIB/e8VjbFgc87EcfdiXR0eingkYkzCrdLcr1eZjiT
	 EhuCp+fG/s34dc46ejdwXSiOMX4TYvLPVnLejk6TZZnV4d+z3c6IHuTOdvC1ogmPXe9Ne
	 xtXCENNW4DoCbhT7OKWM7IPVdxKnMkWFC8b6717DjRTIRRVQ0EY9aNMhc4lWc2sEoVlmB
	 7phD//QUY8H0dHaRaGuxIYebNR8ZHo/JPZkmRzFMGlPc8SdFVPBgRY7oC4Q8iLxcMSGCd
	 Tta1HN8jsLGw/wwBR1FH8wNzR8nSJcnHAjXRWtTvhLIkXJHWsdRh711+ngevkB4YrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
	b=n5WFg1Us9yxkEUByzddYdjw5MD7Asovqj4jP6bpFBPC6g1+/38aDODX6x28/HCIqcoqf
	 DPjbBBf7x27KrKtRqhbTWz3U8M3RxFqkG/knfGdYQ9J2vfVKi3oKV9758fZjtGPVvaX8q
	 mMYdB40iY64x/BJxtyxd3t7gRwk5YWqe194pOLyoyX5GTNa7wlT6wk4DMwAO8N3o5n2pv
	 dBVFhMU4Mc6lGtCTw8o+6EQB1R6at3+J2HOWxOOyVPR2oWKA0FxdzQa1mAl5eknc8tZeW
	 GnIbFCu4jGcexGgtVnoFADdSLPlGLh4xyFEpmnqQfh6e84VC+i7E7FTQa3f9sJuX/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vvw77yqb;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90155606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90155606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Vvw77yqb
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2519913c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796534845; x=1797139645; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=Vvw77yqbf361gThqpKitFzQF0otj7Kak7nNb6Na4AGsZ4TKOWpNc4QKMG82ZTD9tDN
         BpjMA6f26bDVzLePe+XWsXiVK9bYAuEndBUZ/GKeQFx263tZkQI+3tRvozqucWAQgEJl
         FaR0iZVYzRFVeRib87m3x4NjRbNywgeAQb4ig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534845; x=1797139645;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=PkknzSGG2TLIVjh+Q26BdlTHZzD0AfxGOfwehWKchMIpNz/MRVxnDLNUXMolirblX9
         LAZdFLwHFkw6wn6yynKexHgrs298iiEHDPg5i0JEvBvFDILU9JR/VeY4b2KTlIn/uips
         +diTMo/jGW6zMNhl8NW/pycgku33STLeFwgzmm/Otdhn4U5w2RdpiqnybjXH7dV11f+z
         DilawKQarJkNozkphE06zAlgjo1sGAdAKgXaTSUsJnsSy3V6FNY47T53IC1fHBb10oYF
         M0tXCr8qyx4mA5WbINLHYuAT/fm7SXO83PETi8vLLT4gYcUxLW1EcAUBcHZ4Fg7hOdWm
         lTtA==
X-Forwarded-Encrypted: i=1; AL+hErENG2dIiE89ykhc2YM0h25ClbeoafiW98EdhuVP0cwegLa+CmTupRRuLoH/WdpmDXIQ6ndhZ7UW4r+k1gs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yYHJd0vTzoYzezLJsq6DJ9ucIDPrrqqtjzDTfb27ss+d2MzG2
	0TyfRxQZPU1ba+az4Cn6kLzpMKEckJw4DPMlUouOlqBNyzq3uILrHHaO/e1AfWMRTO499i1fmVU
	04P8=
X-Gm-Gg: AZFdTZf3b0kn4aYlwPoZ6bX4l+maPpMl4VmMKsdaiFv1hY1HSDgxqtl6+HAf5q4ol/Y
	sghq/ynRn0XfS5PtauDu/ycnrBUtOBD05/jDaPlexiZQ2THhGC+jubNVC2z4EzitOA4x2GcgJPE
	m4pETQyuw4YZPqouVOjPPWMzFbbkibQXmb6IFxbETpOUA6X8FJocYUIv2YjF/rkeAaB2K/frxTZ
	IGRnv/qGjtw3sd9YzkNu7XeeaWaZBbkfgY9kJ9kQ35KMxPt630oLK6S9+2VxqDV3uSYIGL8XaEk
	KsW8fkrvcVawGtDMCzy76/PRMl8IrhGpBx04EiujjDMyIrJ4AZPizXOOn34VqcMNDaftL+obde9
	9dGtgOy1d7FtVa9Prmas7IZ/aF5ovqn97vvlFPX39gwn9EWszFSbcdp4gy0Avlxn4nUPmCPFwGp
	RmblC/Gp5BrAKafvkXJqDcZhKInHwno5FWdxKBhw8QOCmEgA63mWdbiN8tJb7fQYo+D24jwEXas
	jdO6uTGuhFCpjXRAzcS09NvuyTsZ9RKfHJJ23vP51VmctkG6VTLNKrl+zmnpe5qB8l6yU4bYcbJ
	7RQOspwjAGEpWvnWZ77ZHPDrZ3uOPJSXtCPtLS/05JaUft+tjPHlRe2Qbf2TxuOexKK+
X-Received: by 2002:a05:701b:260c:b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5d70ccb6fmr6115356c88.11.1796534844618;
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm23822229eec.16.2026.12.05.21.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Date: Sun, 6 Dec 2026 14:27:19 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTxmTgrBiVDMW0x@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>

On (26/12/06 12:58), Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/04 11:56), Hongfeng Chen wrote:
> > [..]
> > > @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> > >  }
> > >
> > > @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_sub(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> >
> > How about __local64_add() / __local64_sub()?
> 
> Makes sense to me, thanks!

It seems that on arm64 with LTO enabled __READ_ONCE emits ldapr/ldar +
"memory".  So I ended up doing s64, with u64_stats_sync, basically
what Hongfeng had in RFC patch.
