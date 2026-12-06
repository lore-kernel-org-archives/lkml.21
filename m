Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796529339;
	b=o3uQpFynUIS6CeFDg68h3amNx0bAjUjCxYjDeC5ETKrean50y8iPq+I/RL7+CYtSxVDr
	 weAxzRK0ZEhc4QEUQYTIrro92IyYtyYStfUX/tn3ahd0RMGm8bR8ZBiTbnyLVspYDO/l7
	 jPZcuB+weC2fLolUPEhp1w1/ceXIK3+5BIzh7rlIIWTOY7/YZLUE+p1vxtWRwT0WcDDHn
	 3nEiKi73pC1+cnx/kw8h0FvAGn2Qk3HaY8DaO63bTqxKuRSjEgsfS9ZImGfMLeV29UxIj
	 GLRTIxGnYwCz0S56Vfu34b35eslANQu1GwgxxMOTbOIV13uFeTgjImYXbt0kaDjkW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
	b=R030BBfZDXP7t99qXKY2D9SQXTJU6UtbGysNeTVIN14g51gUKc0R/pJLsrFPBmvzPYmr
	 G4GaU4z8NP3q3RaOxVBeVcbVSIUqq8ojGGNL+cJjbgRhKMS7QOUnNz5nVCEGbKY6qxpLS
	 k+kt4wMnX+VSpy/s+Kji2ANZ6KXbjmjRIrKbf18dVHtrYdqZhREXg5c0Y8MxgfRPH2qkJ
	 IzWRMLFoFIxsj0CwQVHIbiLcXRIniSAjgAojJiUjHFE1UH/EBpBGFH6X8UgjftGuOjtIH
	 Rf7QIaqR5DqpAfdMH+d9LKegEWV/oKhKDdoLzvw16WxURj7SYaGRQu0Or2SxP9xTodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="gVbo/V21";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B8A606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gVbo/V21
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2576303c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796529338; x=1797134138; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=gVbo/V21g0S2wF+g1yC/bT3yhbr1GEzhKImdkmRassVC65JBXk60kPLgdBObDr94qB
         FQV8in2c/3xAJ2x72mfW6iN4EukXnEnNT1pZ4Kgzy2HedriGk+4wC4c2sF+fOZaDBxeD
         1UU1dn7Veo7iXUuwlxX9p30y9qAxKtGvQD0b0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796529338; x=1797134138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=2XX04TCB6v38vFIle8hfKVwki0KHDyVut4syz1S1iefgQdeMIdNdSPeMoABv/t7Y3I
         sbfTgGAWxhGNW6aXCnnR68M5cZRbOiFeLKf5awf0hjYuunXChn/NEjLI8cYweB2HZ//6
         NMn7UWQ9sdNFLVd83zkNlkZbyJPFBY9M+2ofe1kFt31c2wz9KTA39m0kBp47mnOeROCg
         8PLKzA7sCv+HmNZ5ytvw2K9j1a6KooulBzdu0V7LCoIn7r2p2YTKv4vDEnpMIj4wTvQf
         4FcKIRAUeqS/PZEfo6ncG9ZzDgM9WCwIm7DpMk9mQ304n4ji/ck5EJzn8BUt0mjZbULK
         JwYA==
X-Forwarded-Encrypted: i=1; AL+hErHLNQ3fRjVYW+vehoKj95Y8WFtcwi8DwRwHFpsW0/qLRzTTipiPAPupAofzdDo0pEfGsNIzlMevnJnNIMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W5mqGJFAEBUiMtvG+EuD9qLK2QsY4rjTF148jJIytN1c4nLFm
	Snh4YGmkhh41yJynl2J1z7bdZtUR/JjkqwNJgKWQLmR9EDtDSEjiis6KZ3VM0rwUAw==
X-Gm-Gg: AZFdTZc2sctBsRnTCa8tVQvPcsfCMup7yVqPb6oGLezMDi4n2OroEgTTpoU7OKz92Zn
	XcaBDs0TQv+g1ZhEBJQqxlH4PSnUUOVUEz42u+byGrD2PoDwSIhSlLsIjkeGsrDYlEUk9gRwOw1
	YS3bOvh1JNTliYv6ISn3GdXhsz3MoWDcVSkQSbMpNTm+LFckDq/Xb4bUQmswPxuhOrext/JRSzw
	NKDjJPW0mKKjq3Y2FOglr4oVfLn2xO5zNEdZt1999jLEMiQPnkyItt4oY4jwdi1+owi+9iCA6C9
	kUBLhEyP5a30rF6XHAxVDKEs/blo8qJOQXJVf2VBzE1br9einc84krF9WGil9l4Ocwf+j/E/iT8
	cGpjgVn1aLwaYSBQmZTe2V8/mAN5U+Jv5syw0i4wLeFsw4cUf9cnH+9Mv2Sybrc6MxyGx2Jt90N
	PMaonxNKQDilt+KOsJbisCT0mf/PVnLvvambd8exglAGP2PuoVfEhRI5LSoo1bMeEDbrOVzYn8P
	OX7E+e5CAplp8ri8SWW/oUbvWGd6heFxIdZHsCLUEULUeJ7rpo4W934Mg56gsTSDUXTsvyxFsXV
	/8ryryeTORzvaSHppuozphSFqdCoSuSZsE/dTH2rw/ko8Rn8+7S3ezk6QdRRbm94D9do
X-Received: by 2002:a05:701b:418e:10b0:1b5:b911:d048 with SMTP id a92af1059eb24-1b5d713a70fmr6819401c88.34.1796529338163;
        Sat, 05 Dec 2026 19:55:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm21870463c88.2.2026.12.05.19.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:55:37 -0800 (PST)
Date: Sun, 6 Dec 2026 12:55:33 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Barry Song <baohua@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTcYGKlBli05jpe@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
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
In-Reply-To: <20261204035642.582133-1-chenhongfeng0212@gmail.com>

On (26/12/04 11:56), Hongfeng Chen wrote:
[..]
> @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
>  	put_cpu_ptr(zram->pcpu_stats);
>  }
>  
> @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_sub(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
>  	put_cpu_ptr(zram->pcpu_stats);

How about __local64_add() / __local64_sub()?

>  struct zram_pcpu_stats {
> -	local64_t stat[NR_ZRAM_PCPU_STATS];
> +	s64 stat[NR_ZRAM_PCPU_STATS];
>  };

Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
