Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289309;
	b=pTRPHLvG15BELB5BOBqCsBDBLx3MOagO6EeJRL4qHbB9GAWLlKVh1LxW5J0IH8x2zQYp
	 L2wi+Ib5paXudPZ1cTYiNiVgTApg5uuN/U8KWiGqnvlxS4VX/XbqgFxtNFkOwujjrBzld
	 TEvoqcuDb1J0Dt9Ge7dfKmkiv6Rd5XVn4YF4dThz1KDkjpprtKfDHdnZ+7Tnb0nmjdbtA
	 +QzYU7uJMeKAlzNv5X5alF2ojsva+dH9XVZINMFd/W24LrX6fty+x+w+G0fvM9esX3dhx
	 KqFrDOfsa4d0pdx6M7BdvUecqArq36NeTngjTL1wYTJ5tYOLHJxpSUC6GzhPPvaam2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289309;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
	b=3dxWz50O8aZ+PMOFgKVIb7AsFNROEn2k3hSnVUqjvd6z84CW6Zfg8hmyxG4fef8kITnJ
	 ZP7wmB+voL1u5JDb6PSuPARR1y4SGbyEaRUmFAQZsNcgA1Cp2faJst1qUNL9/Za8RUytG
	 UhlesF+jXaX+ojRiR01UKNw7/BMFLNxuOotveX25m6YOBG+FhZI7WInbSLqycH5ImEnmG
	 NXq6Bl95LGIxCEctbFKYoXKxD4IxPCrwaM+WEYe4ZvdNKNu66RoFRDs3B0hJuQ5rdu7Eg
	 XaDr231AwB//pkz+ujmg3pfefglAyGBRDGIoYAEgjsc3Ltnkwq3z3nNx8TXb4WBS6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XFNqnsYf;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D70960A2629
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D70960A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XFNqnsYf
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso7998383a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289309; x=1796894109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=C9tKQgbLvzl4X1XK+4ERf31FS+olORTuRA4D61VvhYlJIqhcO7rPiWESpnXtA5+c3y
         wVioHOAa/x0ICF+f7Y9naD5qIfVkQPU3batOWW9WfqlbU1VQE/D98EoD1PvLR8xl2+e1
         ERjWvlWokMMrqLETwTJKjxOXz9FnthVg/3Y3vatvzze2z7Ezph+Cidow76dPADxfyVGx
         8S7wKLAQ5uUG9saxSottKoDWwVaRIqpakb29//swhPLfHuZ34syfmI6k2mze5KGN5peP
         eepsKtLoG7V58crDZS9x/z745KMG6YEbjrnBUyvwUT7Rmm1vIbPdJuYZ4QQd0GBxDGI6
         hQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErE1wicODl80tme9PxJYhse9WX7yjdYe9MkJJ0TotNlsw4CIa55hwP0ofzBpiocwD36RJ2vxXSkQn6w/Fqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ekx64yR5KRt6RO3mGadwowezrLsZP1PXKDmI+wV2Z53MJWg7o
	tjQ1EmEJ9bxmWwudyivfz7oitkSfplEzPgNzp0mvu4M4fw11Dn7rzaNnS5wk29v/ovHDL1NlTz6
	6M0BkHHRkRkxZn7dPTKWrYYXe7ROJP7S39T6pt0Amai2v9MBVmJUkxV/fu/VOVYsrKrEE09Y/zr
	DP6roNZU1vjq8lkKh6H7Mhfe4BIZ/vC/xZp0pOIpnt7k0z5S0doHnPxGuSExeh1H6NP2C3Ye0Fo
	cpL+pnT4hmYqCm1Oy+woXFvLw==
X-Gm-Gg: AZFdTZeZQA3RKVs8X31bmOT01UtESa3zgNy3/zoJVfvljVajD1AQYG+GtlvHLuFGiux
	896N080GXiT9JJpsqqfsVsHOoiYq1H8DGHHh53rU998n6V/8XJ76n38pnL9Wd998z7jB+CmxnJg
	QA+x0mFPNp5ClTLfn1SolJBU4X9tXoSZgSthRKW6i3Zf+jD56vnqkxXHEeVnYiZFImsVZGqQoK9
	yHaDwNYKJSVdc7CYiGWpFoFTSYFhnAtNw2NclWfb+N8kII+FEMgtsu+uHafpoAVR+3fX6ujI/j7
	tJZIMID0iFnpNmCR/h+MhrpREs1msbJB3KEp6lzaOUJB034DQtXQAMsIQcXM26bBZwhdPf6LcUo
	3MFzvBf5N8SSCjHK++VHISEtwu1K6ncW1s03K7E+iRQW4Hl7RdtLyBky5smOuMVUF3ubRwZ2eo9
	4yrbmO5YPP87rhGE4OeY7BdxGRBmHib6lrrXHUsAiKiw==
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr47253330a91.4.1796289308540;
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7aa46e5sm1332168a91.3.2026.12.03.01.15.07
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso131259531cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289307; x=1796894107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9CcjgLG2m7a3XkZb6+Nk56q0parTaNCEntKrlUxvhg=;
        b=XFNqnsYf/jxCiFZGU2CVhV/7HrI/JSOWmgBjWQaI3Wdb8TrxzQRoT3QqFjoxnt6H6G
         1Bm+B66YJOQN7TtNjQgXRtbnjjiVOueDGTwj7LW3/saXa29QOL0Chume/TU+/038j5dG
         sADC8Xvj2MviLd6IfLudIERI4d4Ym1im8OVFg=
X-Forwarded-Encrypted: i=1; AL+hErE7SA5UFr+F8gYbnqi/gaZOSh/lK/zevA260aJV2+cvAdwRO1b4o/3p3YgyadVBmB5GSFM6G/bzZFMmqz4=@vger.kernel.org
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825851cf.35.1796289307005;
        Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Received: by 2002:a05:622a:248c:b0:55d:3350:d270 with SMTP id d75a77b69052e-55d769f5705mr875825331cf.35.1796289306427;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:05 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 07/11] wifi: brcmsmac: move the PLCP and frame timing helpers to rate.c
Date: Thu,  3 Dec 2026 10:14:42 +0100
Message-ID: <20261203091446.3360602-8-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-8-ragulbaby@gmail.com>
References: <20261127061147.506129-8-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:37 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the functions computing PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words, with the basic
> rate lookup they use, from main.c to rate.c, so that they move to
> brcmutil with the rate helpers. brcmu_rate_legacy_phyctl() is then only
> used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 487 ------------------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  13 -
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 471 ++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  50 +-
>  4 files changed, 518 insertions(+), 503 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
