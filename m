Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546096;
	b=KD7C07Of7BENvZYxnKKLbe3k6JTHyY6+3N5lsXt7YLhsx4+ExvDnadFRBnnfJS5sBtGk
	 eHfkWHJ7KywV2r7vFjcMgmKCe2SRqk41RNzIu8lXXlS9ZbT87dDodrO70VEmxYf0i6ExS
	 Rx9ecUZuyUPZYEAxQI2vFk7nukWr57KoTWzeBGfVM9Xfxv9m/Jeg1P02kOv5WHBNheoT5
	 8iXngwv8lnXPXqS5+ijqXoWKoi0BW4+UQJFALoRzroAvdTRcdmTGyj1Ue7YZ36YLKcdow
	 8tW3jXfEOVyYzXPerQRfjsX5qbrWeAIiOugvb/yQM9+sY8OYSnpLhfvouXg0L2VgeTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
	b=bExqHQ7OKi44p2O2RNhASaAXm1rs5Hfjc/G6cU5T/8jd9lw06KjOTg0HLEpS8Hn8G/vA
	 ig1AqZLjjqFiJwycZ5dLJlQwfIJHb0FUTuNznkyV8pp7stxPKF2C9Ib/jctV+JSdx/Fsk
	 gVPeplRDe8M1+voZ4Fi32hPZ+ptzt1dAeLD1OliRS2Uu18i24JksAoUATDsRs6x9UQttP
	 4P2j4xyAuEC8ygH5FtF+sNLqBBohMO54Ef49Hd2X/M8Woqc9cNKmepzNgOxaPn7WXQSzx
	 VnSuL8t62gi/8Iu5J89YDZiF3bR3Nx5b+x1PRBSPndhNiLfNVP4dHz81ASKsDgG69+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XceHo+Kw;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27348606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27348606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XceHo+Kw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso51318f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546094; x=1798150894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
        b=XceHo+KwKup06NRx2S177PwNnn+13lbwtlCsASDPEA0jdD/9M+mElwcl2ALONoiehL
         bDL9AafEGD0Mlba0nuWKc7kpJB0SImdhr6UTZcbNlMKs7z0IQ5OxjGlWTxdilo1wcB+J
         ouCaEXpMVxt5Ju04moy+soFw2xJQ8HWEigFJ9WAOtL9qEV2sFkhYFDvT0cBTvspREaBg
         Xe8/cZhpa+oFeT7sdX7ojwndFsZfFa9YxRgxIYHlS8whYoa3atKqUEV+34TlCGqru4mY
         rzyFZ23/b9Fi59flUIxfSo04ejX/Tsg/4IEO3qyRpCN362GEZndprBTBr7nFTZNxt3sQ
         ZwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546094; x=1798150894;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
        b=dss3yPnrPAUSnWh3zffKOsZAwBkN1+rSHN9camovfuouuz/Mf64RvrPbClo9/LPb3Q
         +/cmoXYPBv0zjFpTDMfPMghWQsIm03ePn3UVj+VNnrXGL+0aBE6dKICmieHZV+MNIokl
         t1xXh3PJCGYRaSBH+iCMqJc/L6zo/s+dusxsmBu5XzcIOZsGW3cH8WEWuFbe8VKmtypd
         mpNSHSNzRtPQvu3qsWFq3/DgaiyjcKEECcBaiPJV6xIS8M8QglFtSf3VZ0JfA7VCxd71
         BIIMVjH9SZvKea2zD6wEibGhFg0NsqDIZ+VNvA9hqiZFSzu8pnaj6i4+fZZ07jkSoJrA
         6RBA==
X-Forwarded-Encrypted: i=1; AL+hErF6Cm+n8mfLLBgdKvsy49ZLTlmyfLmRzN3M0I0cF/5+i1i0Vl7IZ/mgZUwB3q/LI6ktZgW3KVpHYQtMmZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9SyekcY/uiYqHE3pejYKTVw+SqeI4Z5vwUwXg2NO74gxZT/bn
	FuFM5Z6/PlREJ2dvfGV52ZpPLi3kvCOrVXw8VBzQa617iEILKmTyJLPR
X-Gm-Gg: AZFdTZdhwhOOg/iSwA/4/azdEGoMoOiGpr9TmJpQ4fkBZ2Z9tinSYP2jtoA4V57bpNU
	gkfRafSOp0EjIFhcgeJ/+IEl4cs1pGL2aRV8Tjeo20e8lv5FLs36jqatAbm8Z52Yao2TQs2BgPQ
	49sEYtGS+EaiHsyhJ5I6ELzq8LLWWLXuqude7a/hfBXg/Vunrg3GFiBz74py1YueEA4A+lqBPCe
	PORFfy2iasUufLdoXGmZDf/qXc/sus1Kt+Yq353ipFzADfHXPFqGVD1GtdbAOGBF4mpdvt3iYkh
	culAjBAjUsbm8ws3jPz4XH7/wsEVwTTRu1g5TujgS9Ab09ia7QYycvXDsSm7YiDiLvCdk7W9jHv
	HtDgykGPHZQoolU2fWKQVRyTa3uFYIZOGJmsjHtJUAPsuGkF0PQl/SkK8s5KMcaxnqIV2pqvFj8
	GrqOnpKnxRYZWB77ZOqxeUonE2/+R23u1G7oGntEAdQuiHybg+NPAU9EiM2fsoMSkYw8Z+LNzTw
	09Nd6np7cp7oL/LM+HPAL/Zkev9p9SpQa2VHoYtPSe+PpTUfWyjEZPAWvQRSxIe87fRCWvyEPe0
	HybghYpCw2FZ5sY+N/fiuJRVIR4+uWntmQSw2KYdYZ4oxvboq8sBRW/Fg6czfhiqRcDK7Jm0Bvy
	aoNdKROuS3GI=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ec205e7a68mr5731643f8f.49.1797546094411;
        Thu, 17 Dec 2026 14:21:34 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm11274434f8f.15.2026.12.17.14.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:21:34 -0800 (PST)
Date: Thu, 17 Dec 2026 22:21:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Liu Zhenlong <dragonliu2018@gmail.com>, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261217222133.1dcd5a32@pumpkin>
In-Reply-To: <20261217091947.7e5aa026@gandalf.local.home>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
	<20261217105918.08bd82eb@pumpkin>
	<20261217091947.7e5aa026@gandalf.local.home>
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

On Thu, 17 Dec 2026 09:19:47 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Thu, 17 Dec 2026 10:59:18 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Wed, 16 Dec 2026 15:31:22 +0800
> > Liu Zhenlong <dragonliu2018@gmail.com> wrote:
> >   
> > > Pointer string filters (char * fields and .ustring) copy the string into
> > > a per-CPU buffer with strncpy_from_kernel_nofault() or
> > > strncpy_from_user_nofault(), and then call strlen() on the copy to get
> > > the length for the regex matcher.    
> > 
> > The comment above the call to filter_pred_fn_call() says the code is
> > protected by either SRCU() or preempt_disable.
> > 
> > I don't think the former isn't enough to let you use a per-cpu buffer.  
> 
> Thanks for spotting this. I believe the comment is wrong. Trace event
> callbacks are now called with preemption enabled, but the code that does
> filtering requires preemption disabled as the event it is working on is a
> per-cpu event, and needs to stay in on the CPU while the filter logic is
> happening.
> 
> I'll go fix that comment.

It is likely that is the problem...

If the code reading the list has preemption disabled then I think the
list update only needs normal rcu.
But I'm not expert on the rcu calls.

David

> 
> -- Steve

