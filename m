Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289314;
	b=fdJ69gdFN/EykXGGzlgBhy8pQNqCtjvDWxpTHhQ2Hd8RUX/j/wgOYbaBr8PRqTQ/ORYy
	 bAwRDTit3fIB/iOjiq45EaWgYtaWoz7GCglG8294JQ1cmAQCI654Gd9t6wvN4R2R1Ry0Y
	 1NvePZYJbTZm2gh4RzMC6YdLqpNNhH/t8kmYukr4r8oG0dSMEt6XcLha4yUxOhIZLbHsX
	 ctbJ3K2jVOl0EUCAUr7M3w5egrACxBa8qUs4lJDm7gA2MG0q3t++DcK3SxMVYFCC0IqmJ
	 zbSa1tP0SWahyMFxtc3Pai9fCyERhygl2xAbp6bj2g/H6D4AtJD7UJJdVtXIB4S9aHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289314;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
	b=3NRBiQY0UmlodmFrax1pUQf8Z+OfUogGBNgle+PH7+W8e/fthvJfgPev/HfLBHBFAbq9
	 kEQ5N8DAWXi/w+BAt9A1xkoA70fo8n10zJ5spDg10t9iZ57uEGE/AEA96ZFLA6VxOqSrV
	 5sTB3KAXML+UfBEY99f5/neHUlVdDjH+8VdMSrb+3OwvuPrnftM2he2fUx8AvkZbfXGzH
	 S+CQPoNCqnJ5pDLm4KKhrn/UjeoodyTEluD0oR1KZCPpsh64TrZYJyhq+kukPgkf2Wqts
	 5rkMxr15Zx/O1gkQ+g6eTLtuDoPWeBJT621mVyZYQcl6CzTTY3BllcU47b4v91rbVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cRBaOyAP;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C526260A6F69
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C526260A6F69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cRBaOyAP
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso8564077a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289310; x=1796894110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=FXKS/TmgSN9EMEH0y4L+jHGfkr8nWh+tWTV9+WywxMk+y6UQZq034Foweg8nCQreIT
         sVzR17bqiQqjc++PfkGzdwZvXVvr8CDc9hi82XZm3WmBjfTiMkxAPX3w+H/syex/lgJp
         hlK04TH85VuChpQwcEGU6dArciWDSqP71VYA1Vv/5+UvLlftLzg9IV5i+Kwd33MS5G6E
         RH90PVLN2/5zmxED65g/OUQHhPEjusLKQF4d6J5/K0VfTwNR7vY/+QXXlHna8iWLddUk
         A9mlOwnyq+kY1XA8SGA+j8jAc6aOV8US2NwzNTALEZM64Q/9psO/1uaBeZBqLu8YVPA4
         HGLg==
X-Forwarded-Encrypted: i=1; AL+hErFDDd876JX7Jm/kUAQUtak1r2VDeH9YiEIP2gFN00vH0m1yMrBJ4rKS1Ey4M9HPZzcg24PnVabOVyEw/FI=@vger.kernel.org
X-Gm-Message-State: APuU4Z96ZzDUkvWIvBmk3L3Kq9S3bwdClXSGXPSHzZcpl/SbIc47XFrJ
	VdIjV+vtoEixYfpC3Y3TS/YUw/hzLwYVkFjVitlG6poSbgEElXqi3tcSmXZPCezi/ji7EglzEOW
	5tynzZA85Sly/Q7lN+BvlNJKxbksPbRYFiW2ahnLu31LTS/jV5aavzQsLeiVNxYJV9AncpECgd0
	qpPOhHCljalDYaa675VEaM1cj1SjkQ6kmz20fD0Rn6kxWTjc2JrFvA7hus/nzF+oNy6D5SMu+19
	1XfnkaU6MWm+pbUzMvbspukhg==
X-Gm-Gg: AZFdTZf24L8n2M8NWvLHrEGfFV+g5aKlKfm8UlDu4zU4kK7i94BI5dnCaHnK6KwNqkp
	no4Ns7m0wB1jcfUbwIrWEucpcjGOtiRCD6kEPJFuAueHpOP6pCAnIJQ/SusRFDOj9577TOfnjoL
	bw138Mn/Tbkm9CMm2tKJyUpMifXu5iqRbu85+6d8g3OUI5F96VdadWY4ojGlZbK7mqQAzq0f4dl
	HAMyw0vZBZKhMw3yYbJMhM/Wf3lQbj4xLmt8FIm42NHVHDHsHc9VX5/LjhJw4hLue6Rmqq2aNlF
	cNC8f+yipnTLMz4rsmBpTOES23bhhB6TF6HRat3SGyuNwpEu4dnA2Wp02aNGgaA8MfkRCPQGBnD
	CtE2TcbhNkDKmU5A5lxiZ44UcATdklHO+Fy+Q37DPQlhDFzIEIdGGda8l1Pi3NJCYRAq2lJHWKY
	QD3X7X6yui3wCRtFiXYD9jRd6jxygQT7J1Jfvu9/JGtA==
X-Received: by 2002:a17:90b:5109:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b41c95ce8amr44575697a91.57.1796289310001;
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7853d63sm1483992a91.7.2026.12.03.01.15.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so154888611cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289309; x=1796894109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUWLCHBJ1gfLyywc8ErYH3PgHIJL78i4PQXb33ynV/s=;
        b=cRBaOyAPd1SQW23/Bgxve9W8iqGjdn6cffGMUFsdf+qlenmA0+LWpO9voMxZvX0vN3
         9n77/3JptLCxL3n0RYfnG4heAYtzTVmyGwvh3VOkTCDwyHKSRVK1RgasfCLEOAaKSOTE
         rMJt565/pZ/Y5XGRODiptk8gKgrT71vdG5wZA=
X-Forwarded-Encrypted: i=1; AL+hErHrzVUXojntSZ84wWmHTVpLBUU6U5gPeIl+WbSk+skgXNCXdeTAwMSuxnOTX2sQZj0BSJMvVRCVkeW2U30=@vger.kernel.org
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632441cf.37.1796289308807;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:2e93:ffad with SMTP id d75a77b69052e-55d76ac5898mr830632221cf.37.1796289308397;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 08/11] wifi: brcmsmac: move the RTS rate selection to rate.c
Date: Thu,  3 Dec 2026 10:14:43 +0100
Message-ID: <20261203091446.3360602-9-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-9-ragulbaby@gmail.com>
References: <20261127061147.506129-9-ragulbaby@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 14:11:38 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the RTS and CTS ratespec selection of
> brcms_c_rspec_to_rts_rspec() to rate.c as brcmu_rspec_to_rts_rspec(),
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 62 +++----------------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 49 +++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 10 +++
>  3 files changed, 68 insertions(+), 53 deletions(-)

The commit message ends with a comma and appears incomplete. Please finish
the sentence and mention that BRCMS_PHY_11N_CAP() becomes an explicit
PHY_TYPE_N/LCN/SSN test and that brcmu_frametype() moves to the header.

Regards,
Arend
