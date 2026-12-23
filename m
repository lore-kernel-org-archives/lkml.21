Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021597;
	b=LqlOZQks8/RMnjT0leDOT1rT4Ko3nh3w57im55qqvXztoj6WmR1TsrmPTRlUeaPWm38+
	 uCxNV/wbqG+h06Z9Pp4sBzcyjble23GLtd0kTLeXNOp0w8VZqzwiuGSXfgFYlexPIU3w7
	 NKPYIytQGX4qgLP/sqSlMnt5m4MY1o1HRRoN9aPgrl1v8Iz2iYQxlwLtp2vVM2p+BQ99f
	 Ckj0LAPaFzqlv9+0PvEryDG/qUXBXxfyIZ3puBQHHJJsHoowGR3hiFBgiZ3zzrTiHI3ZO
	 VhMtGvxmPaxEY0Ho4ZzO2EY/LA2NcMG/7+EVKP/UEja+xrr26B22JOeeOHzccWNaeXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
	b=QUnratWv1QG+OurXI5a4xHGkFFLES1vMjZ6LGtTQP9egBhB6X/ZjbUafioDi4In6zo6y
	 QnsmPTbgt79zQ+I102ugMAndN/rQCIt7Gr1q7ZEODEZG2JqapmDBSln8avs7liCG9vsT1
	 yaC77i552J03EHIifl/FZMuv5fuxPOzKp+oPuqULM3hjGl7C4ZuK24MDR15T4rGUUgs6k
	 Ku2Unr+yvBPEcGg7a9prLrSUA2KHXQjzJnS4j07cnGUKSpdPhaKLUqt0Jauan3wz1clzb
	 lFl7RsICAKKAFcbaS8au+umUmdimKa17grq4Pl7t/3RZ+JqcIw5j2RY8KnkaJf2XoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byB+L7h2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142BB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byB+L7h2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so12683615e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798021594; x=1798626394; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
        b=byB+L7h2UwKylakTgE6GZg749BVL4FMOjRs0bBP143f/xcZi47G9tZTXXuSHFqNnJn
         428S7gnuasWBcfaJoYlLG1nAsKc/lcEfB3yBtTSh7x4ASXFtpY/gFX9WJHn8Fex0qrmq
         WlClS721LaA/ucfbVNV1RaWJKDr1gqWZwcnKoP20ym5CleEbSgKYkX51HSm7CBEvdf4V
         HnMVQQgXmur1XqRkFk3NBNS7Z2IQP2rYkbhlBHuZDO8EUoGhcpvqFgflwxdwD4O9YYxa
         ckjAnWnIILVSs69UPwBti8Do/N4oln7/r28N4635A9Cyrj8DztcIcgQX3iilP6wtWTcJ
         gQ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021594; x=1798626394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIx/uZkwDFkXyud8m30bzYa5T68sAJ3dnFVvm0GXhlI=;
        b=qQKdTu4XuCbF67+b1SX0OvEGc/SRwZHdhs0bqroV9vY6/s/H+YhcApeNK/r4LeONY2
         9a3NlfqIgen4cmYfH7H8Pl/lYPmXPjPdDWnf4m33CXYXtrfjtLzuFiZJbGIzK7R9JpVY
         ETFNfpk+dIrDu2jX8KPfgKYOe1V4a+7XAr3FTTveQ4soMFYsQglUGbJ0MMrkL3HLdymX
         ldlad+8L+OKA/MkTgm8bT7OursuTLdxFrvvae1GW+MbMfF0R+YglzZsby7krAw65j71w
         7LSiR/ZbuNtFOYq7iuZ6u/6/mejkYgk8SkouLTvYI5ySpBhdFNfLJxTVUC/hXwpN5Fgb
         G3+w==
X-Forwarded-Encrypted: i=1; AL+hErG0GRYD826mkafOK9rsatxmac1oOIsMU5MpOiGokt9cU7UMftRFmnPhRuBPc5+hLpcmYK4Hq6deigXyX8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2EZg5cXxBNNO9iRPRbw+kqGWRNM7yuSdGCe1pYJPdUiE/eXUD
	rf9KdQek930HdMyI6KRGD5c5tnpNDGgrreZoWdA3GyFqz1rs5Xil7GuLw2CZsAmubQ==
X-Gm-Gg: AZFdTZeAWqhbtaVAHXUdQs1t8DRC91GjPa6eTWVnnSNNAMj4WvD9RZrph8jhU/B7AYn
	AD5NCbQ3Cx4wIp/+2j1iMGj9EzMX9ToNXgpAaSCMB2PVD9pHXyIvAciAF6jPsHg3Zek5fLhQiYs
	X+BbLk6hM032khKNm342yt4tf40K9s8e3qE3rHiGqLbBdSsZFOlQExRyfas0ESr925azZgLYsrv
	6M066BaAIstbb5o8xIODKcYUZkj7FQGB6l7Si0vnW94ai9XJ1wR99Cu3msLH/GWakmbg7kHRPhG
	WgaBgkphPJ4Q+eW/AmI/mxgfys5X8JIZz2YrSzE70Gob4gIfcOP+Ciy8gYvGKpeB7lghkbgiu+P
	0Qo0X9Kjy1QPMaI5cMrP1k4QkvSFBjYlI7+eZtUnXfCkB6cStbh4UmpjPA+K91yeGhcOuOrPda9
	dwxLoRGlzZikoJMWS02ozdvLM1mE6eK6QmdcFOn1dpZ/K2DGI4geQP5N6nFOkRblOx5XieR3pNq
	YGy1nKufV5mC/d4QN74K4Pv/8gMBrStXoQ1gz8hinAMOtfiGtvXGUiH4zh9ah4l/Kh85+pbi4/Q
	vizA1fm8KRrB7lM7no7LKg/jiuKyW3h1AnVHCMag1SWkuU15e/PtcCGk2U65Jy3ZCA3oRxe0aLL
	Qu+v0doVPeQrb7mp/mo3qh93Xfsm0QDJmp6rHaB/BAok=
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr79554785e9.8.1798021593928;
        Wed, 23 Dec 2026 02:26:33 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm10398134f8f.41.2026.12.23.02.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 10:26:29 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] tracing: Reset ring buffers with a single grace
 period
Message-ID: <ayuh1f5zz0PoH7pY@google.com>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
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
In-Reply-To: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>

On Tue, Dec 22, 2026 at 09:35:43PM -0500, Qiliang Yuan wrote:
> Resetting a trace buffer waits for two grace periods back to back, one in
> trace.c and one in the ring buffer reset helpers.
> 
> The outer one also waits for a ring_buffer_swap_cpu() that has already
> passed its checks, which the helpers do not handle on their own. Patch 1
> makes the helpers safe against such a swap, and patch 2 drops the outer
> grace period.
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> V2 -> V3:
> - Add patch 1: without the outer grace period, a concurrent
>   ring_buffer_swap_cpu() could leave a per-CPU buffer with recording and
>   resizing disabled, or get the wrong buffer reset (Sashiko review)
> 
> V1 -> V2:
> - Read time_start after the reset so events left on a CPU that went
>   offline mid-reset stay filtered (Vincent Donnefort, Sashiko review)
> - Name the tracing tools that reset the buffer on every session
>   (Vincent Donnefort)
> 
> v2: https://lore.kernel.org/r/20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev
> v1: https://lore.kernel.org/r/20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev
> 
> ---
> Qiliang Yuan (2):
>       ring-buffer: Look up per-CPU buffers after the reset grace period
>       tracing: Drop the grace period before resetting a ring buffer
> 
>  kernel/trace/ring_buffer.c | 104 ++++++++++++++-------------------------------
>  kernel/trace/trace.c       |  13 +-----
>  2 files changed, 34 insertions(+), 83 deletions(-)
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-trace-reset-gp-9fce43750b6d
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 

While this looks better and the list is quiet at this time of year, please
rate-limit your posting to the list. Once a week is considered good practice.
This isn't exactly an urgent bug.

-- 
Vincent
