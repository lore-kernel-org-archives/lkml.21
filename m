Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864101;
	b=b0OefpXqwmDxJmo6e4wRT2t9Rz43a2R21HJ9tJnwTQFU2052KYo26we4Ljh7HfJos5qH
	 R0oe4w7n8ugEC7P+utj/Cb6f5ApApt3VlAysua/HaB57LxE1m4YOQ8KOF2fFPvb7wRo4o
	 ISwuEnYOf0AHRNCBRFWwIOR4HMIbVoEDNOhftGlqUYodDSw5Zb3KVJFfCFqvd+npdJlSy
	 F2aFqu95GlrfJ1PgrkKUAm+bGplrbqlkqVqjJAkMNJLmRpexJLZsz/7d37hDmkDUF3u0n
	 Eyi+xaaznENpOhMpFyx4+KzXI4WLvgiyrEsoNxrlQ1/ECyu62TEklXyKBncBrKe5+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
	b=Zq8SIKgrtBiLWcxDC1JR30HUEI0XLsoqlIUrAcC5BC1h6+gKbbn1R573Utg5WjNbN7XK
	 OcOBX18kuzeAgcrws6uAuYwIA48KwV6GLBudIAKVOziLlgqw4CENYrw50zmYTeqDMGRf5
	 FfMmccpRlBrpkJ8dLeBb74DDCYGRXYNDNQGOLvf4pa7CmoBSK7MkbK+iG10hoq+ckSnjV
	 HYK/re4yCdxHqIav6Fjns7nE5SVZgVBBdJ5Z/DMubUOUBb/GIR3kANOzmPpf0+AkTObRo
	 NyPCWETdrUVW0FVeyH3tuFRJdaOA7PhoL2oulUiFyLiABx6wiKLa2SsV405eh3wWUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1661C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1661C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so37397675e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864099; x=1798468899; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=cedxlAFPiRXOA7iLuMVYuc2tUVkwnSpJY88QLNHnU3L8z7c13emhjyydU86fF+jlAJ
         yaU8thOljHgdXA9ku+RCJC/MCP1GUQfNG3jirqmVqRpEhctYDaS0UTP3sFH5rlFsjQJO
         SAy7LruiFXNydeHZkQhaTXqQ7RcmuWK0lt+nCP5MCIjcP5u3ZCdsZB4SsvD8opwOHYpl
         mS3ctqsLuhvwveZqxTa3fscwr4U48sfGGMqUDoaA3PCbdo8lmE3KO4Tde6A0+V+kdPJ7
         ff5fsA8BoTSVj/3Rc9hyXGF1oysuOgY70jWu3orl9F0qJegni5LCVJjdj9qrdcrqx+0l
         6i/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864099; x=1798468899;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=JdoWwSaIiUo2Z5sNKchNj7DDWjq5qLVy1bw0b+VWjLEIZ8Z6CqP9VE7kA+d/hipGZD
         Xwp76fTtopDW0WEFl/K6H8kDqDm6WG6Q2t/bJW6iYEXkrdc+ZAJHFh35e+uOoYf2e5E5
         lwmmBHgiESku631p81ZY/lDebM4ZdueF96aRXFuaBXeUhYXLGYtzL7s4uiXXSEggiPxK
         M4PrNB4PZWpUoAXxGyhM79V37TE+MPhVd0Lx/aj0VWsZ4B04u/UVk/AtAvmFNiq5HxvD
         GsH5BoCVEbP3uTo3UeUV3bBwWslG84iuzS4u3U51gd0IqUWQ6aAT/RVoOEHnZ9iySUuq
         V47A==
X-Forwarded-Encrypted: i=1; AL+hErFJbvtSUZE6+QGHYo42U6uRK8RlR0V/zdmlupT09/8j1v3hn7MpS5ReBRziIgXaY75yrc4EDjl2g9z1g0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uETMUo5m2CaK4hVxt+cWutNmk125jmt80Hdmk358L1zqiQx9jDJ
	pCUhb7oSJjJv9piFR0KmjptY+sE9iVuynOIEcFIsrSlJK1+/0U1rmQae4PTjLsbH
X-Gm-Gg: AZFdTZfg0fS0cViQ1PXhGVORD1PZWoRaVADOJt5McHyDWA2JDOCMQABpnEWK3emHFZH
	N426n9xgg1gMngFK8j/f3GsKGKZsLfKGntQwtJaALNY+hBAHAWzkRg2nVPvfLJJhJw8wkt+yAv9
	vWmHvk4Q7V7/w9AsRjSUrCw2Xmwe9dHDpQH/qOQG8rya9O/9JaF8t5Bw/fUXnzFwWJA2DNJbxDE
	CUM2tju924L42Jnmb0g42k4Zht1NZHCvj596nG3HKhf0hHgdDlx+Z/ETsGHVeOSPriqGX6bReS6
	rX2t4RMe20u0ZK/w+9GmU9kZK0OuE+giUZKJ51cpYWabeNvBpfYkveEnGZf5GrsSi0sxGgiH1SE
	14IeLk42RwUh1/mfafaLngT+J5DXpMd0ocfIG3B24YOP2MSp7FlSlGZq86j12BAataa0vOY570u
	xm7vISLTXDMGpIq3X/FPG9mKuvDmkLrfhZdzP5jDYQXQC5/LGAj9+71mhI0N/NTLU3t2elkaA1A
	ipNNTC0EK60iP4E897arzlAP2Epb0+kl+sMq3EVuOM7vGVrqiU/lz2/3M2IRnojsD+9SWuChsMx
	DfgwEAlzRhssqIwBsovqaFarcPLDd5g3lqqlgpkb+if4xHVSiZhwAENiMn2PNoJZKRpV9XTRxEo
	=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr107646085e9.7.1797864099118;
        Mon, 21 Dec 2026 06:41:39 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm167936985e9.12.2026.12.21.06.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:41:38 -0800 (PST)
Date: Mon, 21 Dec 2026 15:41:22 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/27] selftests/landlock: Assert
 audit_count_records() before using its result
Message-ID: <20261221.8018a8a25339@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-12-c52f23f7ce33@gmail.com>
 <20261204.Eem7IuNg8Tha@digikod.net>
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
In-Reply-To: <20261204.Eem7IuNg8Tha@digikod.net>

On Fri, Dec 04, 2026 at 06:07:44PM +0100, Mickaël Salaün wrote:
> In audit_exec.signal_and_open, the helper is still waiting on a pipe
> when we count the records. If the count fails, can we skip checking the
> counts but still close the pipes and wait for the helper?

Good point; I'll change these places to:

  err = audit_count_records(...);
  EXPECT_EQ(0, err);
  if (!err) {
      /* use the results of audit_count_records() */
  }


> It shouldn't
> inherit the audit socket across exec either.

Adding that one as a separate commit to keep it separated.

–Günther
