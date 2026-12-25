Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189525;
	b=JDLeXiBH+2/efP9JQaftCs0Awd/7lvmHW7AK0KG1eIV146Ifacqhnqq4Fdl9jO02KiKe
	 /v+HFNvV0Y5h+P3AdM37oqOGta/IY6lCaZEFj70FJYorca020AaXNiBhnF0mnkF5QoaIH
	 O+b2fVg4ErE/HJfonsbcxf3YE3dJKnf3s+M6i7ccsPK+KxxZv+3VTW/fD2v/6F/8gAbNn
	 8ZcIkTFnaGVgOT0j4TOMdx2IUA3oXy+EoZ4Lb5of4FAzx18Uh5vkEFeaVE8Y0F640mUnS
	 pFItGUY3+B5pmChSTma8T6yTdDcRixbmz1nF1A3bo5s457ong02B/bfflc2hCX75V3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
	b=F6MbohiC71JQoILdpfkv301bSkDIjQZLZs3p0XtPLTJlOO04GSCGbSBCHu5vJJvUN/ML
	 Ru/oU1rLgVpPfco9b2gdNcjbythkkLkR/+5Lwrh882WqM+tr09p0dXo1A4CTfN/byoT/o
	 9d2YDn2LZnoCYtk5Lgy/5acz3DOM56PQPynOm6TPdF9DsrFAO+iQ8o8ETebh5wYvGkp5g
	 JD9mO+0AIPeg4ALF9KcfTsxHUFCoCLsxYYFlBvFFxsd3V1fhMXFYEy3ffocFW5DzC4K2/
	 bJO98zu+vsHQZoL7/XK3P+mUFM/3PnHdbYR4U4GuleuGhU7eqYalXeb70TCoFQLt5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asMbReT6;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA9E606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asMbReT6
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso2175298b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189524; x=1798794324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
        b=asMbReT6DY76fQGiD5SPWzNyblgOCslmpnjpKlz2s+d4EGR6zfgR/owAToXfLBXG3Z
         xFiv8Zfp5+qbDTOA7Y1gWwJb25V7+IqCEg0L9ZcTl03ahTZYW19mFtMClUyU9F9ak468
         hWS9khHMNRQxYi9pDgOILMoaZ17jeh6aiNH4csr0HGjIYjRWmyuq3D9N0UN/Zf1Hw3z+
         n1O8ew4Is3h13LMXU87tFWCGwKpSjKzQt0fCWteURIz2TdzPViBuqltHcRtmUWCnqk6w
         ZLw+bzGYPO9KhCgUbTyzWhjCeivmNsOoz7ou5HVRfzm+Ev0pFRcoNGTeAupxdM8T8A0h
         yjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189524; x=1798794324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYLcv3CRLVi1Rk91tPuMr9ylDFglHW+O1qOdCoRfULQ=;
        b=oxbJrx2CqxbB8hxsHJxdQgY9ePtUzNM7MfyampnwQDfKDmXt4CFAKiwJgP05W4W4eA
         cP4JXuXHassmsoCOa6uOaD4w4CpYXhsbFQHbb0AfrVIHlefWQJTlJVYrQxl701IRX/0z
         FApcc+VpRc8xtSH3jbdJujBsoa7hERLFM2DgeA8ax/sC/7CoWvIQFS9qbgYnvdrDMfz0
         rU4Fh34/2i+osFKUE+qFdfUGBegxwANTdMcP/ms9iLGWZ9ACbZbqglzAHo/fMVEZajo7
         Ka+f9Fnh/ZKK8g7H8hMNi51LHXhVJ3mYBlqa9623U7LACqquUnWArJpddZexOEX31msL
         4kzA==
X-Forwarded-Encrypted: i=1; AL+hErFAMDJ+pgtMLq/FN6c4+vedN0uBi1nOY9blovCTXZKvUUg/cjM/SKlPMiqRUhXPZZg3jhwp3Y521Wwca4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+WZLMBFudyxl00XMqoXKaSPtp6B7xYD+wEcFxsfeSfO4e90RL
	0etIRC0roX7DuJbU89hQ7S2tmIMLkpTasoxwrBLxPPgS0ef/YDKxqFwyCE6KRE+5
X-Gm-Gg: AZFdTZei+oTVvk/111LDzf2ktBvJPYhUZzohZL3O+iuHUcrsek1JpaZ+vkxQpm+O659
	zzi25+KOoa1bVPU4yi3WUM1FZm6c2GL5eTTRkKbt6BAeho1pxKAOVvN1qdT/7nqAtW9B5KN6qg+
	eZ49ORqWwXOHpXLfY4MmwRCgPoac3fgechmMZpC1FZDIGnTZ39j6wJTEbCpRIaq8zINeow4jg4y
	cgvXGCTGMOt/yqCSP8Im8venBuimbcDmwX1qfbXV4DRLV6R+2dvTZjS65C0vBsWAOwA6nujHUxJ
	HGZ7HCyVJLwIFgk3+RQ8PGJJ1oBlJD/nno6OBNOrOze0eZsOURBZYDo1x4XFcyxfa3L8VjILAOE
	r1lO0CEK9UeDFq7M+DJECv8whupdlsR7tDmUvCZXLww/kKQ3y9AXtQeOFHIsIAPgVSVRAkzhQzm
	+XP2QfKjw+37jmtbiYzZd2IEKXHmi06qq5HujtAkhwJp0hlZbMzAj50ywfLHKTerAN+BgODBE1e
	6hdFfmxpCAljOqswppLjPJt/AgepOxnR3CNS205ypfTGYNUq7YRXiLEjPeJTOy9ao4JNQclROlu
	UvGnP9TqXmytUweZTvuH2zinNzyH5HTcmxjfRsKvIHFc8A==
X-Received: by 2002:a05:6a00:950b:b0:8f1:470a:d46e with SMTP id d2e1a72fcca58-8f274e20d64mr6560346b3a.27.1798189524176;
        Fri, 25 Dec 2026 01:05:24 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm13978550b3a.14.2026.12.25.01.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] wifi: mac80211: per-link TX status_stats in debugfs
Date: Fri, 25 Dec 2026 16:05:18 +0700
Message-Id: <20261225090518.468414-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Johannes,

net/mac80211/debugfs_sta.c has a TODO about per-link stats, and TX
status_stats in net/mac80211/status.c are currently recorded on deflink
only.

Is converting status_stats to per-link something you want, or is it
intentionally left on deflink? If wanted, I can look into threading the
TX link into the status path and testing it with mac80211_hwsim.

Thanks,
Cong
