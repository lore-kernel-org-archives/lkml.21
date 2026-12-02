Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209319;
	b=VuCg/HUyf1jWDvlR988/AmUl1pyhuvY0gWoUBK9xuD8iij/yjV4Rn4SL6kkzg4Gzd4y4
	 kkRXEdUfa/QCETFJIx4l5Gnser9IexXBaKWlvih6tVHCq0RlBpi+nHztlKiIGXyB22lzf
	 E6GXCiovtrGozt5LqOwMSuhbf/jvYv7uyQ1EVnVs5qs36L7vRsiwGOnoEkYJoHFuPWRXU
	 6++Y+ed10VzYM2KP2WGNQpcQzWEqol/ywE84L6QxEoBVAkOSusL0bE4SlHzmP0irCCRtj
	 pfAzWXi/0rT5f1sCDEPHgfa6IAhQk3uNvYNU3zRURIPCEnfbKQexGGZxqnLfAnaIIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
	b=U81CAah7/R3XTzPvbgyd80lISHu9wEdGyNcYTMzMgtArjY7IAhR6WO/vw/afYsxd5oj7
	 NSJdMywHTrovSNG2WUx8GSU4Hvbi4eDIH4jWqFE/dtshcxbAISmmeqYJpYFV0TLZcJq8F
	 zDNucGUiCtkVaRgxeorSwXX9XD5QRkPdGRY+KM9gMkK6IYCjaovKtx3StInAL2sMe1wxi
	 i4h8FZdCiOp7OfN20Td+mIyhGXkuqTp0LNIg/96aHlTSJO7ng/w8IbGtdS7UebGSRPXNc
	 aM9vmB2G7X+5f7cX8QPmg+zLsFCQwSR6fyTnMXPUW5ho/Rg3AmCx0LFHgfmpyDRPL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLVqhzNI;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6E7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLVqhzNI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so14252976a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209317; x=1796814117; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
        b=tLVqhzNI5fvVgproxYe4ZSf/Mzvv2oz1EDYZA3uebHtUt2Y2dg08XGX5+SZPI2LmPk
         kn440sEzZ9bHkTAVrymYnVUi8VPw9kw6sOGXbmE2UtqIr5zgOvtfKr0SCX6UBSjh1TUd
         pLkrKRKg/STkJNP8FHqdSeXrm/bCWoVc3Ha2YRgYV4Wh/xpAHmhUVqiBPPCnam9cPnZl
         DiNZINKi1sVsyraBTjLiqz3S4ZYvOPNYfpAXwpw44iAx+KNi0tNVagVPYa3mC0gMnw5p
         It9l4lJ7QUwhNiHAzHnFAi66jpzaiOWybTAq8RUbTEYOIfutqBzNl8IoCZr5q8MycaBc
         TMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209317; x=1796814117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJeZmoVUussiRmHH9HgmTgfE5e/gUpqfPVo+1EWjpPY=;
        b=EatzA7UCaPXbYZFu3GG8jpTPfTbs/Y0fGHhKdCWw6LgBSiPTcTvvu7vXY+0ojaNUTV
         J40KQR0MsgVO0fPzH5S2OQM3enfGfe/5iBqjVgIyqvmETeq1MufG8lMoWFM2zyJ4ZRYX
         sxgovmc7v7gNhtabcpI60iSdb3FRb1DLbHd1N4pK/RBY7AYo1jQTFHG39xTdT9uFGWKW
         GdmljHgCCPtLCnygu++TWiZD3DEka7RqFuzQ3VyPsHPwkVYWdhRSoJhsfGjJzQ0mVzqG
         dJlszZnF0YQm/+5vvLkZUAVWi1F8B1JokhxoOskXzpubqdKO+L09zOnusNsx+9+bHVNC
         JGtQ==
X-Gm-Message-State: APuU4Z/Ig8yGiyo1Bj7dIKq5WycJei8rvb1eUCTk5YKKpKkMzy3iIlit
	2ulzoBBgAGQr0sWQsb0VoyF0Ak7SoezWHs6/05LHf9Vl261cILnWSBl/
X-Gm-Gg: AZFdTZdN+GqHm9tCx7EtcEDq7fTt6AxTbES71E2UlhTVZZESl8NOR+rDD6FdjvSt92N
	upS62/D7TNqOs13fMVP8IUwbHNDVJyLV4zXqSS4B+EQ+H/3HRSs3mbhB//n46NTEmngd5QjhlVG
	T8qBgoeOoDlLz8XI13sZBO5we3cme+m9QIQeSImfAARyPfsT4Ib3JgZ6Oxdj/BChWIMxdgdq8Te
	jv0Wyk9jxO6SCuHl/l3/sdNCI3eCGgDUVcToukO7YWm+iEtmlKP43/TB2j3F+6FEHxuIfuSiwun
	5b86st/YzKQPs2MPvjb4WYxNmBAXcYTWiTvwAMybWdFWn4z4/rRAcPyfozX0sguusXWB1nspcSS
	fvcg9D5IqWVlO9juA9lNIYqpr5ihteZHdwEYYUU8gtlrGRNEUfIA89xTvrEffhNzXtLZi117Us9
	7UMp6NvsCNlLArYnGC6MOkvzDwN6V0TRkh3f2n/Cb/x2WM/Df0aQQ717ro70w6dVJvLXcjSCm9W
	7QyPs+7PY6VEShne9wHiFyU09ENta1tqb0nBKMCUF/bw8Q6FXlz5O7DyP+68y8FHg3sRtbC6K+g
	iReiY/HrQ41y5nzQeZsw8MqmpaU/GK9MER+E02fi0U6euD9a
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:7885 with SMTP id 4fb4d7f45d1cf-6ba7b468283mr23852342a12.11.1796209317073;
        Wed, 02 Dec 2026 03:01:57 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm16490184a12.31.2026.12.02.03.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:01:56 -0800 (PST)
Date: Wed, 2 Dec 2026 12:01:55 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, kees@kernel.org, yun.zhou@windriver.com, 
	syzkaller-bugs@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH v2] jfs: reject inconsistent aggregate metadata
Message-ID: <drq5tv3maqdjly55hqvplvog4ig4l3o3j4q5krvatpilwbh4dy@geao3tgkmvcb>
References: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>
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
Content-Disposition: inline
In-Reply-To: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>

Hi Dave,

I am following up on the JFS txLock fix. 
The issue is easily reproducible on the latest mainline.
With [PATCH v2] its not.
Details in Testing section in PATCH v2 diff description.

[PATCH v2] is rebased onto current mainline and tested after it got really old (31 days).
Could you please take a look?

Kind Regards,
BART CHRONOWSKI
