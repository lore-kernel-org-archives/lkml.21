Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348258;
	b=S1vEi3LYxkhvJnvfXHNuR/u/5UuJvl8hCwvNfSmVZfjLMC60fGT1Ro0ZWvKl5QSh3pfV
	 4fpHT7xhcb7rHNhJRAP6EOqMDQDlnzLhDnXWeyx1CPm+/fa5AKbNhTxg3HX7CAoDwfvxL
	 nXLFvFLvRjjG5tmKmtH6f2GsniK63I1hHdglJtuBtFBDJ9ZoQvN3lOniv2tmZVcxreyZ3
	 +L1KO1I2cYa2trnSQCuglsk6nmcSqA6qzOmo1CZjzuna49GJ9VmMfm5zkfeHU4hWI5Xnw
	 HL6k/pZuyXvqzLDoW9RMsTXmwFx0Jq+0u0zT33Vs8cwRyh0gtkVgZXDK11JO0H8kr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
	b=XAr2H+DAhD2iX0eaqAcQr046SDDlrE6wecdabT6ZpDnDQDQDlCAfi+2DHxORY6RVIe5P
	 rMYHYTWWvr/zzVBQBITzEfl9Dn5MqAty6iUSUgQOkEOr44cvjgTLJWqpkaxuXWx2D5Lxg
	 Qf4ag+CPme2jMkCZgxgHcaB3qckEm2/p0Yzohz/PgherDnA5zUmER4jvOHavkiME3GdRi
	 MIxVIzcDDmkOWiEzHw1KjUMu55tf273tQnGNyB/Mn3Ph4bmU5g6vsu2h0PhC4Sp8qZSss
	 cZ9QPCm93EU8OWTFTjEW5sBUJ3Cwpbqmmi6vG/6pg2JMWsgrreKs06DXLc334ZTw6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R250V/sn";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03E9606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R250V/sn
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so4426030c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348257; x=1798953057; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
        b=R250V/sn6vOnGetSfbu0y/ocCiplE+veK0PXt7sLWD4P5v8xLQlKm29A4Qx6m/xe47
         2avAYcwXoeHPXzZIbJYRBmIhYo56OZprTC7RcYtD3e1FT4LPiskGRdFEOVkGWGaFpd0O
         zmycXHWJZbKSiFIwWENoqrjZMxDBN3YY/P6VwWTIzCiwwkZb2HorRmVPujmD7kFjIi3y
         z4bQ7b3hL3twPlleY1FyEyznjU1td5r47DHAInjaxK30I+7H3DB1CYiX0fFhP9d7bbaj
         f7Wc3WJc2vuj27DYWoQkRxnIh78YvPhN63KY5IGZtx6u8zzMpLYmMDpNl6m7OKElKg+X
         boOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348257; x=1798953057;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
        b=S5mPFWYF4ykPzWioiO89LQ8UCgOVWEHJp5TJVZzMdSzvkTTp2PoIAAuTZ1QDIDZOWL
         dRCI9X9qkiNcnPV+vx+QyBCgd5Y4Yea5XdLPDhqeIy44Oz/67jA3q9TgxYczh14IeJQt
         Gqc6TE+s0l+bBB42DQJF/Nf14rfF4QHLd6dnMzrFgRNS8ePe7RuE4X3dgR5AHKxFB9v1
         M7E33Yv16Uqer/TZ4ApW6h7fg1zrWdvIMhkuXwfw5FIchV6B0HZgJ5MLpn2L9cfCvF6k
         5lh8YHSHNohf8dNwm41n7LsQA7+smx6cx5Beq2+1/Rt8jQ3dO7qlYEytVBVi2gBUa9wZ
         g5LQ==
X-Forwarded-Encrypted: i=1; AL+hErE1Ck30QtEWvlKGg2lsvIqjp0ROnaGXf58PMX8K6ptV4Nv2D8+5RKXp+3IO12KV1MB1jQI/Fl0wuuYNntE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf0YzVqiLRSUeHO9+CImXHTPQ6DQYJm6kEXrbUu2JFfV8RwzXc
	LAioERzhKc1owD+0THIA3pj3zIdpVHdwqRtfPsTYqEcH4EgUcyt4pBMW
X-Gm-Gg: AZFdTZdzk/ZcnIB9Y6ZAPuh39QWQ9mX9nhgj8x74RTLpkKGZA2YN1Ig0iqtKWTt10FQ
	iSdA8DR27WXqC+h0yM8v8YQVHXUAQBiQ1jr3jKipqDGOJ5QpvZbnhGQKM7auRsMP97iPnXRUcdi
	ojPwIEwJynsAWtEUFxGo9zj5oO9s6qvkuGD5sUa2BjYGvxN/OfirvjujuMGpRs/bwhNfvh7aA94
	GVJesOK9bucPpiajndhvoTyOTmojwM765qqdIZj6RZTY7Ls34yiQZyNByRbEUCV0iJ8TYlHBoeL
	A5pFnE+FG/VMt4SXkdiXM5n/nQgciiGwGcR/OlB3c+niw2FJlsYGzHQt1S5XF/OCIevKhXD4wfG
	ipOUh/JCIZ8LrTEy2vh3eHj4PXIRnC+8Z0BzA64CePSDIz9AqGXj0QEMdBGzrAJF2tZlBx/u9lD
	EnC9yfsZmOcHRyeBFrj1nhS14RnAfebIsJ1fbex8qR7fyxu2gemBJEliRlSXYc6XAeWOD22yHDE
	HBF21sYu7vHzPOnQy2kpMkX9c3Z5GHQNLxfJBs7Y2mhLNVrivI31Dkcc8hMFgvXMiivZ7iQcvuj
	sMlxp79TuvFv1PQWbIxB2at7J0fRi7EhnzVIaPEapmV5Do5X+ed4AL2f8offOi3FfdFlaPTCgKZ
	Q1fyEtTnaNnYfiyQ=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr25500349eec.14.1798348256878;
        Sat, 26 Dec 2026 21:10:56 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm28590333eec.7.2026.12.26.21.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:10:55 -0800 (PST)
Date: Sat, 26 Dec 2026 21:10:55 -0800
Message-ID: <004e9fe972cf0264540827cde65b988c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Murilo Scolari <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - stop output URB on probe error path
In-Reply-To: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
References: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Murilo,

On Sat, Dec 26, 2026 at 11:30:30PM -0300, Murilo Scolari wrote:
> If xpad_init_input() fails after xpad_led_probe() has run (for instance,
> when input_register_device() or xpad_start_input() fails),
> xpad_led_probe() and xpad_led_disconnect() may have submitted
> xpad->irq_out to configure or turn off the controller LED.
>
> However, the err_deinit_output error path in xpad_probe() jumps directly
> to xpad_deinit_output() without calling xpad_stop_output() first, freeing
> xpad->irq_out, xpad->odata, and xpad while the output URB can still be in
> flight.
>
> Call xpad_stop_output(xpad) before xpad_deinit_output(xpad) in
> xpad_probe()'s error path, matching xpad_disconnect().
>
> Fixes: 4220f7db1e42 ("Input: xpad - workaround dead irq_out after suspend/ resume")
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

I dropped the now-redundant xpad_stop_output() call from the
XTYPE_XBOX360W error branch, adjusted the changelog and Fixes tag to
point to 4994cd8dadcf, added Cc: stable, and applied.

Thanks.

-- 
Dmitry
