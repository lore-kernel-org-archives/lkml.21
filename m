Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289308;
	b=cNqIy0gj9opVYey/9VGps2+BXwd7NjEkU2RBBj5vmo+q56X3S2pM+X3ADNRPMj6pn8Yj
	 NpCs0EATG66SoUrkuPs1ruIaZUO/dlHsTZ216imqhqmiyBLhrmKQ7kah8JB7VgyFgG1w7
	 lnpp6G41g+aJrJqGJBaVWpoL2EbKvMgm1bMkVUG42V66QfDpM9htsV6cvYUzZp63DdQPW
	 oBFeKm0IkHEN1fVcgXh1UPPE2cA5dETgGPC7pYeFxkyICgA+PKjVxLpOZcUoPy2/bDnwT
	 LsOANBBB6zUrOnjVoWcl5Cg6C4CCX75ak6mFKUQH3f21FFVr2/tZ7ue11wET/gNunKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289308;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
	b=GwVsvRJBZh49NWx6NuF3SPJmA+rXd++DNNmVjcCaJQound+S+9fDATb5AKFT8YjNXp3/
	 FkMS1Yrj0ZRJZvBURzyZ2rURQJLzdY0oDBaHXR6MzI0oRSST1hqB0uA5ynnxXpShVN9AP
	 32sHJZ/uOeElQlM3TaDP0pNPY61GG+F2K4UblckjOmsxxGOSg2EYyDe+ndo0oyPcMdnTd
	 7TbgmApzLCsYNndKkQqPeZLeIMxwlQHMKBODxZWrReE01fUdfSngYidAfpRiLO2MWIJLi
	 +1Gm/X0mqSs8eZFDjJoeqP6HB9AwuNebTelborkkCYj9/SsnuiMzhCYO3oM4y6xPF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aiyuw7Ym;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635B060A3829
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635B060A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aiyuw7Ym
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso3140361a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289307; x=1796894107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=o+cU9IfuxMeJShH3DOj0gOQMWpUexxs2HYus0L7wktUK8tN57YvH7aUs8J/LRJURfN
         jaC7lqEpcP/BXr3E9Vjnb+Wufo6iCsyB3kGWB3nvTWKNgFU+09FQX9WjWu92LhTtmfT0
         kF0AvwXTIN5NVjILQ8P944RPebJwGEa97BqlmcldpeeJvxwcudllcNYlAjD4WeobDNm8
         uEt9sDyjY3Vni1EzKbFY6ofkCBkff+GwaVytEWPI1Zq1sGrOPkigsru9b5tqFZkMuqEG
         naYr5mOEkFWSYbJ4InYSjCsHvt9SxEu2uCmaYFpLHAXbjixH2sBVSPCgZkEVpCJvdPmQ
         Qr1g==
X-Forwarded-Encrypted: i=1; AL+hErEF/+pDS6nZCuZnLV0ZSflzJCsXM9ooPTycz2pW0uxkhcdTM3bPt41bftJqqKk5PHKM8/1DMzU7FMiyUZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BOhf/DGH06U2TzpZ3ZS8twpfUaYGIdusxcZZAwO9VsPiH4oRN
	IZxplaRkgXV8TqkEtrZuTZG/L9aWzrWN//KNFAMFOdoDMlYCQk38D649t+S0W98A0su4G37Mg9F
	yNb821HUQVI4vnROHEWqF7tCHkO17GVWX0Aoog/W5v5JdlVToEhEm1lhhs7x3vY77w/g8IwdnKY
	Dr3+A0YTUaT6wuOWoivuRYVzpao9aFeIN/ctv6HY0NitaHFGvWLS4NQXNajgDE0Auu3tCrCFUMH
	HTQrEa3pQZdaIUK5Zv2i6G6+Q==
X-Gm-Gg: AZFdTZcSstBckyCZxo/3Z5yp0XFv0jN6RPUR8AOzfu8rB9Y1cU13lJV2lAYLwrnH3fn
	Flio+GYh6kMctfRKdmfHD7yhSADeDk24q8bj1+VzB0xUHPdmbxk83XvLQue/40u4MnEIAl8R6Bm
	fCQmYdAJdlQGtpPCbuiGQ9NHcMfy9ScMN4mVK1iv3/pYfqzE2OLg6Na5sd9LbS3pqqykPAHmdDE
	kin1Oalj9SxXJRvXXzJvYv9G4RwLe8LtGZrLywRgGMO0jzaxnS8brAjQC+h/poR7Zj/q46vtAer
	lSV1CRox4EbmLTVXGYj0C9jK2dYGkI5QDy31tARPaeeTNyXPFele1Ayb1kjC05hPK/M0VAlk9fw
	Za1CtO8VqnUAn4E/7pe9sCmlxtYzz7DCxOYsb1SJYJaiVONnztKqc+Wce4b1XEBc6tUppGxQZC6
	UFqOCrpWA6BEqr7dZCVLxx7miCXoVkePhrkzfn+Go=
X-Received: by 2002:a17:90b:554d:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b41c9b361fmr42973077a91.65.1796289306564;
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783dee9sm1456567a91.6.2026.12.03.01.15.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383d650f2dso247920531cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289305; x=1796894105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRQjH0wnOcwwX4UADFY4Jih5hs7evLOWon3O/QVftf0=;
        b=Aiyuw7Ymu75nLIYiyQINq/lNEu0+nq3eD36rc1tVj/tjuUWclL3SDNY5ZLfKYMXb3n
         i6p4r86+95viB1dP8z/iR5rXsyyQI4AJCyMeKs7npSzuCHQHN1HexhrVCXnK2IEgUgpH
         4P2+FRTHiWHapguOHO5U8xNq5qyQ768dXPu6s=
X-Forwarded-Encrypted: i=1; AL+hErHHOtz4JLF49YSzBwP24YC+IfrVF4IXwt3PdVG8th0X/g/PQotqi23vLV3aXUL64EdlTeHeJvyL7MQVPik=@vger.kernel.org
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809595151cf.76.1796289304949;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
X-Received: by 2002:ac8:5f85:0:b0:55d:32ed:38bc with SMTP id d75a77b69052e-55d76aac74fmr809594891cf.76.1796289304544;
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:04 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 06/11] wifi: brcmsmac: pass the band to the PLCP and frame timing helpers
Date: Thu,  3 Dec 2026 10:14:41 +0100
Message-ID: <20261203091446.3360602-7-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-7-ragulbaby@gmail.com>
References: <20261127061147.506129-7-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:36 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The functions computing the PLCP headers, frame and response times,
> RTS/CTS durations, L-SIG lengths and PHY control words take the driver
> state, but only use the band type, PHY type and basic rate table of the
> current band from it.  Pass those instead and give the functions the
> brcmu_ prefix, so that they can move to brcmutil for other drivers of
> the d11 core.
>
> Their error messages lose the device name, and BRCMS_ISLCNPHY() and
> BRCMS_ISSSLPNPHY() become plain PHY type tests, which they are for the
> PHY types brcmsmac supports.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  31 ++-
>  .../broadcom/brcm80211/brcmsmac/main.c        | 249 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/main.h        |  10 +-
>  3 files changed, 150 insertions(+), 140 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
