Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591819;
	b=qmcwymAD0ZCIYZH8zydmRtxJFISbcdMS94XXy/TeSXdp657VwJsqgukoYQlj8Te/gCkP
	 eW+hRmhorklp0vgWyutetOizuCuv5+UN/tGDwFl7Xbg7QiYkH4uA0eDB5Il9wQPpxxmxR
	 2pxoSXITTp0NpoKcFtcL80E3AqLH4/+7W6u27/UL2Zk6SEq9lp2PXEdTQVD0lh2VLQtCX
	 3qgXTbG7Ocr7uDjszCcNk9ayXlf6YVX1Paj8kLPOLBs9jwRPhUXv9bsm8b+ChuxJVbIIX
	 0RTe04uqBbennJDWBRAH5wrbHf9EbJDi4lXzcQuWCVS2EwTb4mVE+fcZ7seC1/o1waA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591819;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
	b=KQXtPdkgvnRRsVkIeAbEVZen9lFPiIFQmdnQlBdvCIxalhno7CzIrDFsrvtxJm5ZsxLD
	 yuUbNxy0VTkfJPzgrsKD0P5lxe9ATUA/VqEq9v5Etls0PWmlZACK2RTq+bb5S7/Z97yeB
	 ZfEWuisAWcUmE4ouElVvATDvuOyRuVgXqd82ke7VLAQRhFvioKxqvC6vo11xLj2W/zPhs
	 XayIVdqxNM4HsMQfosGO4iA0WN6iKR9taRW5jm8PKvN/YgdKbahtSm25sn04Q4K7nsL+p
	 GOD+PWdHqiPZv0oUT8fKu9uQ3f20GRBtrLWNsSSwVbfG0kBIdw+CZ/RcWo5Xr3BeaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ONZWZYFo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zmf5zP1o;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D18A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D18A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ONZWZYFo;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zmf5zP1o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797591817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
	b=ONZWZYFoEzbh4d8s3pB+SZjA20nTu3kfc3tYGsEuhFt1QqjfVNYxMl2eF1Y+oov7fFgxVn
	zMgccbeTr2qIlPda+XsKaDaqNi+/fYg+KFUWY8LFkhcUSluUI/EbEjHQKtYpPpLq3AJeB7
	CvFfniA/6CCLi/DU7g9jTLddiKb+2qI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-434-QE-mW_T-PlGyKwKRqITx0w-1; Fri, 18 Dec 2026 11:03:35 +0000
X-MC-Unique: QE-mW_T-PlGyKwKRqITx0w-1
X-Mimecast-MFC-AGG-ID: QE-mW_T-PlGyKwKRqITx0w_1797591814
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso1634024f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797591814; x=1798196614; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
        b=Zmf5zP1oAL6wm0kk/s1Pd55hc6ZYngLnv8d1zi/5+5JgzpxHVw1XFViuF0Dzs0UsYb
         ZJ2N+WF/kJVQppCxbkwrS/Vf4bxEKphgXNCcN0IbN5++Uyp5pWTcD+C1DDWYbH/oaW47
         K65RW3yOfId2do/bvLS5cy7IpL0SW7RZGSzuT5Dp62swfSBhwLcU6UvFrmcd/lCqG7Vz
         7+abVwwch7WlEeqiuWXpkCFQqlvVJOX8vDuClK7DFHD63Fd5xv6gX/OYjDlgLGl3lfqI
         9iA7lIazgdnk685hqeLJeaFUPwVDt/IU+mq4SlVf4zOlX7HIfXhLO8DbF0gULIMQwnKH
         L0Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591814; x=1798196614;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
        b=P6MHw5hQpxnjBCdHnObOgvOx2zJpNyRgrhpmH44iIWOp4ULSfI2lc+b3JAaYLUqMWL
         KLmR9oEuIN2rliTzWyamtkiosEh4Z6onBEl9u8kwHkh9cjqDuXjcYkI8j2+xY447RaAC
         TIIHV1JWagI9iz7ERmTW22LXyWEIW81kC3VG84UuGUGP2VYbxUo3PdJI4z7fRxMwv3RD
         EcOSW0xbI013RsaWXiozvUms8uXvTdUBYacp6orrPPOf+6okVg3DOPK4Ol0tL1etrZIB
         Jw3MsJowIDO25+8Ripyp8AlF7D3wJ60nt+fbzhwf7TB98vV0nEcxj6o5NMLTCht/qexs
         rUaA==
X-Forwarded-Encrypted: i=1; AL+hErFRmwOWFJkeJ6qaO+dc5SoJcpjw5A4SH+3lZBW88zVLGYo4gvzweLPqnK1ST7B1HbZrYlcYSpLgwZEIKgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKZ0kZw2urNg0Dby05/by2LzwyUYTgl2dU0xstxTsXhacSZMQE
	l/Vr6Krh+dt5lAXkJLGG2WrrxdS/XUErJQ7ZkoBmM4GpphytdCz6J4OfNfv/kwaNCcMrRceS+ty
	2blsItszc2b8YnmtEHj8T7G9Qj52gKA5V4fLCxKz/xgx7ZtsgX5tswtlNLeuEM/HvHw==
X-Gm-Gg: AZFdTZeUo551X9xlOOxF/Wc+Cke/q3udpvoyEe/UxCTr4Xb3l6QfzOnkRsPdOI6JxUB
	2fBNXNH38Oh/ylHnq0woWUvUOE+XWc3NBwuvZqAJRU+HZh92OL7mF8+0pweBcCpOXcVEUTQDi52
	TQMzI1cY4K5h16W6uZ80AoJ7NaZUR7QU3yJl3uxgSLqa95mYyruq7O34Sc+1cH2j8MqBRTr036p
	aeNSOWIZpQIJePEsd5Ow2HHNsWyjoEYTzZFCQF0kIsKP2DCLOG7COvfcDJ00JATBaoqiuJGPalI
	fGrA4XDUs1cBWMRQv6+ZnrJC/adg80ZRg+1JSWGPXZ/Jo94DAbR9i40b6hNeHpVvqkSMn41KNP5
	hA64fBNikpq1hBOSSCPq4Ep1hfxSnKc6suCk1eEzQOIkAnfbeppY9/zwAHtnnrZ4nUME3stzyho
	DyMsG/gwCfdz1qGKnyv9a8aKNrJzIDybb+zMuK7447U3BS
X-Received: by 2002:a5d:5d0d:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4ec1ecd4c6cmr7456389f8f.28.1797591813851;
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
X-Received: by 2002:a5d:5d0d:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4ec1ecd4c6cmr7456350f8f.28.1797591813444;
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm17991796f8f.27.2026.12.18.03.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>, Ron Economos <re@w6rz.net>
Cc: Ruidong Tian <tianruidong@linux.alibaba.com>, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 oliver.yang@linux.alibaba.com, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>,
 linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2] sched: move stack_canary to the start of the
 randomizable region
In-Reply-To: <20261112153427.GV1779021@noisy.programming.kicks-ass.net>
References: <20260509035014.2220372-1-tianruidong@linux.alibaba.com>
 <20261106160730.GJ1779021@noisy.programming.kicks-ass.net>
 <xhsmhy0b2ntmh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <34f2ff11-8156-4c32-91dc-e4576807cf3b@w6rz.net>
 <20261112153427.GV1779021@noisy.programming.kicks-ass.net>
Date: Fri, 18 Dec 2026 12:03:32 +0100
Message-ID: <xhsmh4icaonp7.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 12/11/26 16:34, Peter Zijlstra wrote:
> On Thu, Nov 12, 2026 at 05:33:16AM -0800, Ron Economos wrote:
>
>> > 
>> > Not-signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
>
> Signed-off-by: Peter Zijlstra <peterz@infradead.org>
>
>> > Signed-off-by: Valentin Schneider <vschneid@redhat.com>
>> > ---
>
>> 
>> I'm seeing this build failure on RISC-V with gcc 16 and
>> CONFIG_SCHED_CLASS_EXT=y. The build does not fail with gcc 14. I've tested
>> the proposed patch with gcc 16 and it builds and boots (on real hardware)
>> just fine. So for what it's worth:
>> 
>> Tested-by: Ron Economos <re@w6rz.net>
>> 
>> Also re-adding the RISC-V folks.
>
> Hmm, they went walk-about? Do they need a re-sent? I'm thinking this out
> to perhaps go through their tree, given they're actually seeing the
> problem.

I stumbled on this going through my todolist; Ruidong, would you mind
submitting this as v3? Or if you're OK with giving your signed-off-by for
the changelog, I can go do that.
