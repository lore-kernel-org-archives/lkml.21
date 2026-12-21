Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852839;
	b=oYlr5nfBdlyVUmIU2RomIBGArzQ+mKf8ZJHsb0LNTDdYQ2dPjEu+Am0TcomoS6HVSPnq
	 iclVexbAg2cunHhOVH2Y/rLXpPRPhSbdBmUhGMEEGTFL7/FAphSHsYBq5sj8ZjJvsgIY6
	 61gBJW8AvSZjP2AkKRk3JnjCeUtqgz0yfraoeAAwFZfvAx2APLg1JQpjeIZJFJOrsjn0j
	 JRBXiLuWGooY6oc6EWwQGSeLIrGvFUsxrntE5W52A6dW6V70V2hU+cT5CENUWSa/w5Txn
	 vRE/BP1+Xol0govE9qXcTu9+O8gXaE0v/jFF5pWRoifA4ITbfOmrXb0S23bOn51kaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852839;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
	b=QwoAOEan0w45DL7OtSQIsCaiHsHOhGdxpPwbdrK6OHrywW5qBKiQUIySSO+3pFUuhIkH
	 12etpNueQv4EIzvtUrMrwnoOFzDnwkdPWMJqsAND2WLd5+Qok5KfVqrBGWei06xX05lht
	 BudF2s/SpUQitvzb+15OqOjbh/h8hteE540JzQPZBU3+QDvF2IDFocXWTVbEnZQYjzsA4
	 ved34SdSIJQsjI+OaioqOkd5lsjdGAGYUo64s1eDS0qSupP2+c1D62Kv5iYBba+VecNKm
	 8uiMzA+5ackprCRgJrzX9UHxiP2xeFnyJkBpdeqkTAsuUhoRPjetR448HwPEN3Ahckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ED85+ZSI;
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1070606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1070606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ED85+ZSI
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-681e5bf3614so1112457d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852838; x=1798457638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=uU/1UTBErEoYqV5Bfk83VMgqWI0L3ttJjEem9utUOunGZORwnrie+nS07ndw4DImVY
         jv6naa4rqhub5snVebDqqm+2Qy0rIsbQPyp8iSjMPoOClqSBbjR26BqJutzmBTaAgGsP
         3Un+cw2IfxDF+BoUCgKF5Zz2mS4sHlrKp1XKdmT2LiqxHg2Xe4onh3krc8iMlb633GT/
         H+B3DuCa/RIgXVE1JmdRgR7rnndxx7XsEVZjyfqLItkby0XiYibtpDbBJiy9biIryHH2
         K17+O6GGqmjBtfHfRHBrPAjyDLXKSD62ZWgGwMlX9GHgVwMm5h1/ZzjjO1WxNsZveCMJ
         wPhg==
X-Forwarded-Encrypted: i=1; AL+hErFho1Ttk1HZ0pGXoEsj0J2RZjrOBTtCtZt8n+3uJg/jGRJDBL+BNS2/EbvV1WoK3R8F4Wiu790i44K6xj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjw5wh8iknL0x6IYItkSYhpbyvr54Xuw+0DPl8Foo1xZj2LIOq
	jsZut6q/nFx519y/gap1/n7HS/lHYm96Ehtayspuk5WEjgcLVy7MMk7VpPPD9pCAzzBE7C0s2zR
	EBghp+HBJgO1N8weKIt0USpvBjlV7jfN++lD0bLkDD+LRkevZs05chZJ44iJWiryMcIKdbrRqNH
	JUcGj7RDxxAtUn7EsGWsU1SGCvBo7Gf0Kjlbwv6RMvvkUWyZP/rz01H12jOAZXh2f/9/zNe4mxU
	DmYQsQgyqP1jGLWvhAGMEc9uA==
X-Gm-Gg: AZFdTZeu2ctLrV/aGHK21vJEFVAe8jdNB4to2/MIUvPIRc7nfSjt/9jSiio0L2enRO1
	/kgzXB0TF/eFRkzyWb909XztixorVr9Vh27dqFO/FJPvthb8KO2ahAWIZIlRu+cOYLbFRQJKdOh
	dZf+Un6hqzz6yAI3jjdYViCjSkFZYisEiXdiLhRIEQ1hFVqJhZmaPql2/fk2nCtnEfEDwcy2KnX
	31gjNj8ZDWpxHBTk4ChIzUXxPp2RycBzITsJuTJeMO1Vt+MG22Zf5G2JTiBkrKl9SHh3BHMmD/f
	Ig6dDfZtpGtGwMaQ8eXHggQRgA9Pr86pDSHNjNLpvk+88pYt67qnnGsqW/MgzGVmHX5LdlLITmq
	VG5awFHsORrHo2ooc7Bd+psTDVmHSy/mYriSQPxAW7R5HKd84nudQN/LqeSkB87lrmgGIOW2fll
	OeAZW9UuH8PvYD0T+ea6UqGkqtT46siapBa/8gwCDry86GuzK59g==
X-Received: by 2002:a05:690e:a4a:b0:67d:bbf9:11d6 with SMTP id 956f58d0204a3-681d9f22e7amr2133538d50.60.1797852837710;
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94a80e6sm204078d50.17.2026.12.21.03.33.56
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so995646685a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852836; x=1798457636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWurR2olstzPPPtcIMeZakbvtr9hyWuYy4Sdz7YsJrU=;
        b=ED85+ZSIXJsanzO41e5jgJIK3mzHJkwiRLKsrlUNGRRz2yJNhTvX5krfhOi57SFm2s
         ZrgJqTkSVXUEUnAM7rQy0cSOXMFXqIAOF61g2hDCvCYeJ8mc5VzGquUJJ4Zd6rpS5fwq
         82qGW3k+rolFh2LIGaUwJKP0sUwZgLSuwVW10=
X-Forwarded-Encrypted: i=1; AL+hErGsq9alwGwyYamIT9GzV3WFwiwD4mqJkRFlIWGK/lUOlxTwU/LqG7NwIUpjmISvzjKTAFqsgKJIlKlwTQw=@vger.kernel.org
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888659885a.64.1797852836162;
        Mon, 21 Dec 2026 03:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:a8cb:10b0:94e:49e3:9fdb with SMTP id af79cd13be357-951ddbaef77mr888657085a.64.1797852835732;
        Mon, 21 Dec 2026 03:33:55 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:54 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 4/5] wifi: brcmfmac: msgbuf: do not wait for tx status on the BCM4377
Date: Mon, 21 Dec 2026 12:33:44 +0100
Message-ID: <20261221113346.3527575-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-5-dev@deq.rocks>
References: <20261127173549.29335-5-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:48 +0100, Andre Eikmeyer wrote:
> Send the delete right away on the BCM4377. Its tx status still comes
> before the delete response, so pend_8021x_cnt drains as before. Other
> chips keep the wait.
>
> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
