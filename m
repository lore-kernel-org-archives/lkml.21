Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289300;
	b=JbAHPHrOryX4X/RsppDiaiqSDADWX0DwT3AFz6Vs6UQ0pQILYbsI91n15zNM99clz1Nb
	 sDfHxHvO8mSBOXlHw+ghJ44QJdgdktHAdtvPLOyx3+4Qx9bX2CU1Ra94Dl9r02rXyqmkA
	 M3xLd5C9Jw34hUuGOsR2iXnNvSmXHk66GKmQydwouFjI2ob4XX9CSSxJSaNjHt4siRGqc
	 eBbNzX+X3i0ldkAOUz++THeQWf6GIgjVSNVeH5b03QQmSdeNjfvXvq2pn00qa8akVO3H/
	 MtKyoJVsh5TFN0zrXW4N6Psc7FrLwV9qPV3hCN4nQ/B00wXlsUOoYU6sk8ERU0gNyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289300;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
	b=V1aTsnTY4SmmlfiSIjYNqNv/7t6JjwSSSQIsvvPW7uy/Ed8Prt83qBituuYsnOAI3ru2
	 3jxkxep0rcrDBSyBpaxhiHNmK50+nV5QJ9Awvvl11iADcXdLM0wtq3f92R3vMYyo+16q4
	 bPO74SCmAbLr/GoCTFNQBBK1smuuyOiQ+CAVlVsWIyeQnKnBZgKrkLpFulI4E6NbKbd2i
	 nlV0pmzxfjCxZ2YHRJLqJcZS4sRharNjV7mR+wSvxl6abG//dwCfzEP51sCoelOT3y/Mu
	 VAVkYzry5M/LooNrZ9FQVTNc2B4eLyLJndDl8J3QlJWD/2UbneSQ0Abw598FWQ8AS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="FtOH4/T4";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9734F606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9734F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FtOH4/T4
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so4155642a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289299; x=1796894099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=Pd8zxmZSXUEcqyhdHj6204u+CXTaKP90jeyaMscVUlJNgcHtnIee+VsxHottEUUuAr
         7x19duH0MRG+k+WOcvd9VvDzc0C1Ln1hH9TRMY86juunkoPqoOCCR9fummiy9tS7axp+
         BzlVr48L/M6I+nLGcFoSbUs6pbga+dSIUf2VMzfyvGEM585GWViw5vZjN4vR/BsD6Cs6
         P5HY44g+HyTlPhO4DFSvQP9ecpvUeS91iRu9ig6Yft8E1krgEJpVok19zUL37DdhmKAo
         JCNHuEKko4lJOGgGXRFxMdvNIUEg+jDzsVipM6CNv7X7pqryIwQ9gaT2/ssUg9sBtQmu
         WmIw==
X-Forwarded-Encrypted: i=1; AL+hErFxry2xWJIjEqxMHHlR5jrCN4+m/d+c+kyZrYxxx0RJbmmu42uAnWvqH4GzE0I7x1feMjgb1q1G+GoxsWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iiswPFbo6rvJfAMK1OnfJbBSxymUp9aZuKSXtyAH5ZOQQhi+j
	RjAMcr9y6inR3CMWcSksDs6SubWtDqiSaRNO66fZYZdBkdE/bRuoDVInTjjr9dWh0ZII1erqSw8
	dAYHo+zJtQVLUFD0bo+HfCdqNP8pp71CnxsXDyIsqQvFZI1zXTV1YikG617LrLB/bqUf9lO6+oi
	vokzm6X+I/uF0Rh4/ffGAE7wKucdMvVB0XwvqdAAxCR0wF+SpyHUMs48EFoDDefUJtgGdzwlH2b
	bcWXvK4iUyiVDJ5jdwSA1NfIA==
X-Gm-Gg: AZFdTZebMo+EHNMFQlnjMXnKU6HKEa3n+oXXlEGDiL1IuddupGv4HA5cg41N1lASvfo
	VZCFTJIrW4CMRmO8QDJ0QwYLDqgWATowfQsitMVqbZgGLjfIJf8Pksrrb4K/9gQmdefXRKlhyHh
	m8JE8rCIWqi72IT2NzkFyUGWfLb2ZyLbOLrbLZHdZGGFON2vicA+MEx25ggvBQOLKfrHFRZT6CD
	l22GJA6sl4PCACOxfemgfTbuwB1QVqdMuRlJ49BjT0mbsdl3FVQgdMJbx4WjFa/hTMowKMxLD1z
	/JehYmO4iqw80tKQVCYTrsrrBmYww64MdqkbvwxSEAVyvP0SI+wYfGaRAnWDxid+fua4DcVlTuM
	WioMd6FAz7w8z+OUWCuTWvN2MT5kRcBRXLU7BaLy8LqFI7u/JAT8ZUFqu3N+kZ799Dy21VRFtpq
	FMNQccVd2Yw5DyF6Ds3itpzvP/3GZeqfaH3jGBkcsApQ==
X-Received: by 2002:a17:90b:2701:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b41c7d5cbbmr36271582a91.6.1796289298766;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420093e30sm13761871a91.5.2026.12.03.01.14.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c13273dso246358381cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289297; x=1796894097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v84D7cjZviQ5gYLgfjqgjKTWvnhse/XAtsTxpBPcOdI=;
        b=FtOH4/T4GCq6Z3ZtcutzhWnvOBQZeN9Kl2Mboy1UJYOOzR7HRF1Ve5rWNh5FXVj2cu
         Z8BM05RTrofokQEgk6SObnKhZL8QPRnl98T8Boot+K2TuDEkQtOOHErUYJFnurLBt4jE
         j7nuWl4mU2H82v8rNsZm1D+WFb8DeCNIdg3L0=
X-Forwarded-Encrypted: i=1; AL+hErHZmkR6NkFJ3Xlbqz7AfEl6lFaOH2hz4r2qodpP2tcXedmAleskX9ynbuwTl/Ix0e+XrxFtWly4TQD0JAg=@vger.kernel.org
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820494141cf.72.1796289297040;
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
X-Received: by 2002:a05:622a:453:b0:535:a5fb:644e with SMTP id d75a77b69052e-55d76a98e6emr820493911cf.72.1796289296537;
        Thu, 03 Dec 2026 01:14:56 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 02/11] wifi: brcm80211: move d11.h to the shared include directory
Date: Thu,  3 Dec 2026 10:14:37 +0100
Message-ID: <20261203091446.3360602-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-3-ragulbaby@gmail.com>
References: <20261127061147.506129-3-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:32 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the header to brcm80211/include, where the other hardware
> definitions shared between the brcm80211 drivers live, and include it
> as <d11.h> in brcmsmac.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/mac80211_if.c  | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/main.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.c         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/rate.h         | 2 +-
>  drivers/net/wireless/broadcom/brcm80211/brcmsmac/stf.c          | 2 +-
>  .../net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h | 0
>  6 files changed, 5 insertions(+), 5 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => include}/d11.h (100%)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
