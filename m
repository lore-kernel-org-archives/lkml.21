Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289301;
	b=jWRKm5AT1EoKvndT5eadCX9PGsoKUoMy+jIAIZ2sILx1+mdfzxtn+xJj7cerV/6lO2NF
	 r3kA3LjMGBQnDtlWvFFWHDqoxo25gwcVKZf5F8edWCOUV+JCDdC3wl8vgLq0hEEjHiORy
	 89iSg4tbPMtD/fpMKhSpzftq11kFhxvACXNLmNpU02t/rtA6gqDPT663tfeZjgeF62UKT
	 pxTn6xO7CDVYG9CRxGmd/us+8wwegV+JbvnB7SRq8FQQ+jzlV5BDHt4wJWD18izAdSmua
	 VES11Ij6Zak3kf1Togvx0PbKQ/mP8oEc/HcoXgzWaXStjDhV/XlnsCdkekR8QIoCcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289301;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
	b=mJig3padkCuICNGs+rGSGuwRZ/ar8nWiT6bqILsooXASxkG2hSzfcAEv571ia2kvw5hj
	 jdIY92XriO8MhBE5LSmMwgF5jkPTUXRej93Hth4IEgE5mR1KxRUvBbvqyyjYColxO1r2s
	 ndYXROvVTpUJ7P6QJGaNesLicTTRUylewPuOl+lVkU/SrJ/UAT5h7O0h83c6L6fh+e6gP
	 6zP+W9oD46wAf5wI5JEKRHGG/wuwD1naYDSGcGQKtwnS9VpYVW5U9R8PBQdM46zJBrEst
	 7V7aPZHJuE3dSKd09NSCeirSXUmk6/j+XSpuMdE5UNDggYqhH7VX4OoK+W65+w4XmuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TCJtFay5;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80177606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80177606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TCJtFay5
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so6836041a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289301; x=1796894101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=SvEH++TiWYRR3nYnBeZYPGZzvAbgbaX3FlnKvh1qNNTDTDg5AEbveizAty6nC4iVda
         zUeCbzow/ZjKNdKzTRMHAxBYiuqVJpxSrWOC9yzPY+c6h37s+vYb8jTaTsMSREIeDfHO
         cMW3JNAnOp/2y9oO8teE1AlXcfTDCG9Cyt73keft+2iD6gSkEu/L1f1kkP7sD4WKcI/5
         JvDfLiPpJz8xp24Wf6TM05L1Z8Lwwcp5qUeX2mdWNwxAcAZC4bz6Ye25jpxVkoxjqSYE
         ZsKi4UFEWRjfI3j/c3ItRlbIzAY+dsOUg+WF1iSIXdZJwKUbjfb2OO2oDwkArdimAZ7L
         3qTA==
X-Forwarded-Encrypted: i=1; AL+hErFiDM86+f58xSi+TUQMgrGAAfyciuCOuZfOoeF1qLPZ9KvbIJAUAQwFGeOiOoQ9bjFwsTKLn+kPGOpepe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j3mcAW2CaBOTz2oQQdHGlytAjSVqE2wepDgj51UrUVoZ2+GEE
	xn54667jny1at4vHEgYuyfXem2PGkZZgmmbYfHoS3HgPXB8js2RgFafMsKhbYo5ig3k2GGOWxuy
	TCXpBWqtlWI6DlQo/gZ4NH1WeYT42W0PKDSgrzF7Xq52wFMZ/WGvijT9or8/lSOmEYu5JPyLOWr
	et2MyyTFzT1qL8l6QZtIMEOYQ0iQ///Q+Edo917eifSEUVr7zemKSuFXQupHiTKMWldkiHBQDBy
	golPQnyfZ6LUBPQ1V+yfLYHvQ==
X-Gm-Gg: AZFdTZfsUw4vujtfIqj0M4zddb4sasF3PxQwA0b2kdwWWXegZccYIqNXVP7Vwrg+/qj
	BAFVPwZ8odDW6Hmui9YB67jQn5j6wWf/qjdX5YhYLQsXM6yyIJt261xc4nX0p/hgjIHJvH3fDcQ
	poFxKsSogsbRTEszYE3suGiPTHdVAWtKoiQrc1p8IiAa7u3ny/oD2uXP2T2AGn4NBsWvGtCIG9T
	VzPGGX/sGgfX8K2dPbBHzYyFCfJrY1+1VHaegUlZBv2nBSm2q/hiKssfgnYazd2TGqdlWd2DQ9L
	bFX03JZ7o6FnO582najyi79+KbV6XvlvQz8OLSaYx7uiAXVQsNd6VxFnHL9gZ/dC3taNhue6XIR
	yj3iNVfZQSr+PZpyJ7KYy26ghSr/PWFhrYjm21KwJ9zdyMmxqe0xJ/UL4Gw9xCZjD389BQobEfk
	cnsuUOwItSEuFAnvSEJq1ksabEVu0UEp2xy/yHuE0=
X-Received: by 2002:a17:90b:5543:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b41caeca54mr42249536a91.36.1796289300809;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420058a4csm13533802a91.4.2026.12.03.01.15.00
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so318094201cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289299; x=1796894099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3QKjhrteBbUdRME9A2a988y90PDm7uCf0BeyqKmMUI=;
        b=TCJtFay5MB2Ob/46uk28Iw05Gn36jWMFJ24ZIDbeoeEHZowx5Isav8NseL3QVq4qtZ
         Gc8t1EduZNbL6SfMPoeHbx2K9g+xpZ4oF8znlZxq+gq18Fj9R/xwVFTUom53HuVt5FE2
         WVSO/eS4g81fxXqkKo0BDTFHzbYH4Zh0SY76Y=
X-Forwarded-Encrypted: i=1; AL+hErGsSzjVVg6+6Jjj9EBWDBJxmqmeNuzFUIJSgby74FV/F1ayosh67zBy8DfV/X+WgXxF6t11IZByR+Lehfc=@vger.kernel.org
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934681cf.70.1796289298983;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
X-Received: by 2002:ac8:5c95:0:b0:55c:8dc9:401c with SMTP id d75a77b69052e-55d76ade97dmr896934411cf.70.1796289298614;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 03/11] wifi: brcmsmac: look up OFDM rates in rate.c
Date: Thu,  3 Dec 2026 10:14:38 +0100
Message-ID: <20261203091446.3360602-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-4-ragulbaby@gmail.com>
References: <20261127061147.506129-4-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:33 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move the OFDM rate table next to its only user, ofdm_phy2mac_rate(),
> which leaves rate.c independent of the PHY code. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/phy/phy_cmn.c | 17 -----------------
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  2 --
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 19 +++++++++++++++++++
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  7 -------
>  4 files changed, 19 insertions(+), 26 deletions(-)

[...]

> @@ -266,6 +266,25 @@ const struct brcms_c_rateset cck_rates = {
>  	  0x00, 0x00, 0x00, 0x00, 0x00}
>  };
>  
> +static const u8 ofdm_rate_lookup[] = {
> +
> +	BRCM_RATE_48M,
> +	BRCM_RATE_24M,
> +	BRCM_RATE_12M,
> +	BRCM_RATE_6M,
> +	BRCM_RATE_54M,
> +	BRCM_RATE_36M,
> +	BRCM_RATE_18M,
> +	BRCM_RATE_9M
> +};
> +
> +/* Convert encoded rate value in plcp header to numerical rates in 500 KHz
> + * increments */
> +static inline u8 ofdm_phy2mac_rate(u8 rlpt)
> +{
> +	return ofdm_rate_lookup[rlpt & 0x7];
> +}
> +
>  /* check if rateset is valid.
>   * if check_brate is true, rateset without a basic rate is considered NOT valid.
>   */

Now that this helper lives in a C file, please drop the explicit
inline and let the compiler decide. This resolves the reported
wifibot source_inline failure.

When fixed you may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
