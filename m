Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369305;
	b=Z+kmJJhvX/T3dBd5wpgJ0Nyb7Rh49+2bJDJb9P+3SeMbjAycIkH7j81nTf6U4KKU3pRY
	 YAH+F/inkzj9O2yBEmPHAwbI7Q9bbJ+mvDehCagHN5DIp5JkiBasmRsiFNncfHE4r6Uaq
	 6oUlD696eltNmY5xavooLVDZV5zJeTix6SuztxjrH+lLXg50IoMGJjCxoqLdTe/aLvotJ
	 CI2VT9FKLUD2TaBBbBnpoe8nfLmCiZ++h/JbR0YuuFXTmygAjziaS8Bk1akHD5s0y+E14
	 P+6YfbV/sls86m5EDOMkYkyCs5WPRT3cDbwjeEhggBsAm78RCVtDhCBcJZnaPa1/d/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
	b=KHzLTurc1RF1hqu2poTGdqizRpJVGuEolAK/hhbgr4j291KOlNavXINabUihpQ3Bqv1u
	 8bBVze4hwYtH4q47gL/IlTjzqjjVkv2zoHXAw/WAEidQuNXMF/KUp62rsTbq7xSW3FT2E
	 ekysorh1yVAC3nQB0Pw8VwXi1QFy46nL603L7NUBCjwc160aXgMp+MakFiQ/wVDN76fj4
	 6tvGUq0G8pSPsmE+5mBwgOksD+0g4yiRA834g7GVUIVFeN1xF9bZXOdwqvEwq0qzwTJux
	 TQcwfi3YkgGl7neiOZPFuXFFIcuxYqcYun8MmO/igrx4Pcn8i+lpQmfrdIoeEzOiNlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3HAM0tf;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E305D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E305D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3HAM0tf
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2efddf749e5so8689795ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369304; x=1796974104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
        b=U3HAM0tfP/9qoWwsp67bOObl26LYecizEELb5Fb5C9PEsOZdc03cUUQyIqcU0WU4tK
         qzDPEBneW1kaXcmIWirpYDEQHtK6qtE3dBgeajIt75V8GVVaxVIyxaLPSwu9DlhdgMxh
         If1PnHAvDN0m1goVTamoZkPbWbbKCO9hHBJ+oKFI7N84vtl+LEbDcb0QbCxfcEDUTJYG
         EjZHYHEmcpaLMo4Cxube1v49LuowUVAP/L9kGoRMuz+KV+EY4eEBkh8XVf8nqkjHZpdu
         2VSThHLSBRLp0DDqEaUTngMtJETojTSx8q4Shp0XGvSaZ3DMSJeHCGPEnzaH+1ZFzREt
         AUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369304; x=1796974104;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SkrJQ3SXpJgSAHYGNwqvLZ6TBbwDNsltKmv0x9xkbw=;
        b=ybXN4Lwc/bC2fxM3dcGVDbMMMTgDfaEMc+advXK30fiLp+84B6wwiAhFBZWFJg7jqm
         y2wEctivYa1sGb5MqtMeZ5aA5uf9RV0YSiBABsJDs3WinSbklxseKsJn0lJ07Jk8G9vV
         k1gFYOszyh6K8a4Efrk0SD3qxMIbvaJ9p8AWFH3N7TxhiQo+bZGvSw3ki9pUoY0HmLSa
         nHC7lsncT03LUdG6aqp5pbwmNd9gyLo2H6FRKCh4ccN6j0q1xuZNk+DH2MjrjcMgiZe9
         XgSuC/NdObRjwudCDcqEvJFJLEbcnXRJTblINS1qqYw0i9Vkwth3dR42wlOu7YUjF4ke
         sIxw==
X-Forwarded-Encrypted: i=1; AL+hErHTwREJzftRKqCwuKnkJTU49YhIQx/yfufFNGsbKoYoBALRi2u8vLc2RP1Y22SsccMfBKlOy8AXeYyL718=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YrjOybSznr1kK5e5cGKiD3P9U45w03NfSfMXZitBwlqCFDkXo
	fAHQWSt53l8R4bp5WUUafmf8ackbRXZh6aJ3TaMu+0A72TPJc4g1mkfE
X-Gm-Gg: AZFdTZe+oAfZKmCa4Wi3okGjLwWKv0EenWSnwd1J/xnFK06ho7OgdNNOZS4a7X0WBzj
	1CHNqS8wF6YqzItXYMKi0x+WISuSSmPDRGnI9BauMskj/2MgK+FuAL9IPuTDo24W0QSguI61F9W
	yc0/dmpUSu71ePeXCA5y927up9NGNniPylYK3VcTYKloKXskyIrC+1I77xMKLDVl+I18EOErbjE
	YE7FumvJjc+4DzKVGxo4yc2ys6J1ysCExX7v/lhG8oTof4IU7oTxpgVTkft56r2ltFjrzq1yD3F
	Tuf17R9SZGYHwDTzHauMj1T5x+X0I48r0IdrTHkq88IrXuu8YKxSV8pPylOHxCDPoDXYpSpHBt3
	uB1mUo/RJv4ft8NnEJ+2gk6viK1RpWOQYduTLdHw1hAuH56KwZIBSDoOsaUCLg0cbeJrXiyy2RO
	zQWbAuYLfdf/M6n42SN2kmvUzCO7mLoNX7slywWmpKnfFbQrnD93VrqfqCT3xzNKcsO9YbGRc+w
	0uIG16X+m5F5nJzGgk2nOaAYwd3WXXB/z/lUuWaKSwYPC3B3zxKRDP/aAWnQhpIXzp3jWUI90P0
	Diq7YT0R93dH2duCf/HwIDBfazhhll72edlmXBAFPwbwJLReQlhxJAwzMGhTEfg=
X-Received: by 2002:a17:902:d511:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f1ba2a5e6fmr7591475ad.23.1796369304068;
        Thu, 03 Dec 2026 23:28:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm6541025ad.46.2026.12.03.23.28.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:28:23 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
Date: Fri,  4 Dec 2026 15:28:14 +0800
Message-ID: <179636926319.93850.4085352785429729792@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202084826.2131931-2-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com> <20261202084826.2131931-2-youngjun.park@lge.com>
Content-Type: text/plain; charset="us-ascii"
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

> +static inline short swap_tier(struct swap_info_struct *si)
> +{
> +	return si->prio;
> +}

LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
