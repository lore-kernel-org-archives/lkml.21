Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797091745;
	b=LL4kceRHy7CAk6+++83+HJnJGklR7B6sr60rAd+Ud4kCIHhLvSs3m9kUvltAC65GHlqs
	 9C4MnREQCL7R1iLx+tXz4XAV1BnJcL7gaHV1aPMJzbCkUusf7pc8IT2uCR+79ALARxOAE
	 ANCcjGi4tSorzCVtEzxpMAjA2v28IhbA6eKsMJbWSZhGpt7NXDIXlqrjl0/BkaNhGkYKH
	 ZqPdTKCbWLsHVgCNuTE38LRsxg4fm53IDXs5Uf35px5aLlqQCpBCW09Nfc3aQgTinUDoP
	 /0SyFbr+C3aO8XzeF3AlMFqiVLLLxhcY3A8kjNgqUlPOsrRVf5ijvg5kAyiJe5ynuTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
	b=c1a8uV7VRiQ2+0all7Dkh1wzl250ldGNB1TJLU8M5PCozz5pPGUcsxybFIitAr4/V0YL
	 A3079TtqPfnQ0R2jEwmoB6MYGzw76NKFE2rrV+JbcoLl8+avUW0CcIqbS3uT7+mlvqVH7
	 cBYamDEkjMgpPxHMW8N4nWnYqGFjyzpzx5Zyeq2Pc/KygJ1VNenivk/eD2xrrcCab4L+b
	 OUTZV79YtNvMVg5IPcjdfZ2aUM7PqBQzfG5iv/R03gMO5XMclQK6oK4KR3nCWYYN63OIx
	 Mn8eB5gl4k6qi0ZS8t7kwsBB501fj56h0ipwhRRUFazK4mAiqP4HjMO0eBMD/kYtTpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAJe6YpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF85606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAJe6YpZ
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-998bf544bfeso47412241.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091744; cv=none;
        d=google.com; s=arc-20260327;
        b=i3SSxe/G+BhypRsH5qTn3JJQql9txlVGixqE0o6wxkohVQ9N6VeJfLFpBVs1kR2IU0
         6TanNQfttH/K2ldVVOUQnAfr5Keb/o7znVd3gZdaRe0KmoZa20r52ZciwcSMNYm7Z3yt
         HXgJuZ1/u8i1JLyS/ry8j3EjEewESeDGhaihwwF/YUY8+h21l7HsvyD4x82Xw+3C024/
         Xt8DCN53Zjh6dvjehNphsBnsNL/Oiuq/nmlu1JDL7zpOwWJEiEEHwajyAUfrcYyPKsiz
         ZOyZ9VQmWX7mR0GH2QmsDV/eBUl8ZDz4iq/w9lbjVnL1uJivcqtPRlQD61ViHBOlm4Cq
         uhhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        fh=labccOKSDX3jmfV82KtkaajQh83jcMwu8pqEPpkweGE=;
        b=BbjRQgwmdjBe8i50laSUcUb6DZoNTu+vCp+50RMEkoFwIr6bC0dTmKV4Qrxh5Chm4t
         h4p1ZZHSn+w9BmvsIJAXrq3p3YMJl6ESb6pYhLTFII9u5+BbDjkpJlsZxlX7JjQ/V/Pe
         hT602L5rFAiP1RfgEhQ2JqUsgBLt7WplTurO7LqF6NmfnoSBZuGUeZ7KmrXw7BTbZH26
         hHuA1/cR93zHXP7zQ5YYbmTLg/2TRx4S7czyp8fsu7WghOaw5cRwHD8AToIS7UC0dr1/
         /k09lZeLSRZ9Zw3zcekziEKE/qt7vFZK40fD5l+3Fn+TclWl/4suunujjhEP5waZTzRe
         9LjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091744; x=1797696544; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        b=hAJe6YpZGsyMqjW9G6wbEjJu2KK+kHAg8aUSmGWv9LeNvo12GPGqI2WE37dZtnZxzc
         b8olc8cJn8qZ+60pG/bMz4lAPxw+XcbY5d9wcnm6mXmUa0QSu9KyqRF7j6dl7lTNCazZ
         Frl+fMPoKjEOArwJ4p9l0a/dxG+bKjkipGFbHvuBrOxTDK1pLPQ4qYgadqeVS2fP6jed
         8F/8VtKhOv9R2yfMkqO3ih7XKkoOT3NgPXhh+1Ye3XeCM08YGLwzU8OJmLBorB/knSiI
         kWqg6V4rwq7uiuGob4HEPJT+TYGmR5EmHK2PYK+tiFfO1eSCCKQousC0bCHpabUNLr9A
         B/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091744; x=1797696544;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fnHWvTCGeP43ksNvytLm3apX+UOU+xz4hq+mXmm7Bh0=;
        b=PtaBNJNLO50FE4+XHfqUI8udxs527SV7Xlfsw8i6XZTfhwz88AuGvQgl8UX+ZKJeNz
         PjcIX+45EmQO4FG1mcewg0wQEOnl/PFviMb11CqVQHO/2VunZExgJCw58MFJBJ5naiTp
         y3NDIjtfSQ92/Vwqv+qlSt7YCTBHZT7Ov9M6j7l5Ep/YhqEf43hr54NgajihtCNpaGil
         WC/AKva6cVRshmO037jbHTBNJNt5O2kt+QuDPf6qCy1O+CmSV7pWkr5M+cYcMg+PR9g0
         aygzNUATzq2OYNGQEWGlxqlt5/4B+dDV0viGw6aWKuWvFQIRTklVq5Vtyn/TZzHezxSq
         QJKw==
X-Forwarded-Encrypted: i=1; AL+hErFRF3/fXQImGpHu8ubftO5wX+vUmuZEdYaB0iRZpyVThqGwj5YcBmsU5xjiJMZXRURFCbJqjXa6kGcu7/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQoR5pznb+qwlEnMoY3X4TXzZMk7nC0uvtsNjiiat/zq7/IZIJ
	OLhXMd4Nuieh173LMZCCjRU5Drbm5lyTsFZRnZWL81Nse1Rp4X6cs2UiY74tU1on8p/Ppfs2tPX
	oNh9ueIBiMfGLLwFZO5qSSPOrcgNv/1Y=
X-Gm-Gg: AZFdTZf7B8pFfvF0X3akOWP0rVgjBlgmK4zamOY+jW1z7PG4RSiSacocZ5CnLV1NJfV
	VcZG74TrC+WILzIT2dBzoSzt8sNhWn4dfJnM+oazfMirc9+OwQQpLviU/TCJWeocAIC6o9hgzsw
	Nb8ZqDCQfFBz0jla5IoQh8HiR6hZ8Y1yxtsbQc887MHLoREs+uT0wIorqndvUuZuUC9f+aNhxcQ
	RrVSRXuVBpz1oo6+U4vc7unIPkpHrZP2WwFlsMEY+MK7+iulJgz38TjXjF0uZ9Ar68TOlIjqZqV
	xa7WPLfjazJEtnrhNdir0XAiMjUiUXVBy+YATU/nEdTMgXIrhkZyJT6GXyvBCEFkdEj4L4Rw4c4
	yw01N7ewkbMLi5Njx4997TC6XNNr/e4e9Hqt5d0DAS1Og1dlzL3DeXFaWLOIp+0IuJe9aaevbtT
	bCy8eyRmI6f9IHf3hWWQR/6uB6ZAscLCLPdmMVvP5ujfuUbN0qe5kTldJcHhllK2vBWnP2cmHE/
	YHqLw1c
X-Received: by 2002:a05:6102:a1db:20b0:7cc:174b:f7ca with SMTP id
 ada2fe7eead31-7db869ece45mr1270575137.0.1797091743487; Sat, 12 Dec 2026
 08:09:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com> <20261212005020.214e101e@jic23-hlaptop>
In-Reply-To: <20261212005020.214e101e@jic23-hlaptop>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:38:52 +0530
X-Gm-Features: Aa3M54qCTASW6eU7brUydHY1hcI9rV0bWbd2s8UU3S_vU5YpmrMsRFhjVWnlKRk
Message-ID: <CANGTaSrTmP9D70d6R-wj=+jtCM2XrZdtYUFbNt7Fc5=tQSOj2g@mail.gmail.com>
Subject: Re: [PATCH] iio: magnetometer: hmc5843: fix out-of-bounds read of sampling_frequency
To: Jonathan Cameron <jic23@kernel.org>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 06:20, Jonathan Cameron wrote:
> More relevant perhaps is this is the second fix for this bug this week and
> I've just review the other one.

Thanks, then I will drop this one in favour of the other fix.
