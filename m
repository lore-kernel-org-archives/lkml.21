Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798446646;
	b=Gv4cXHJ9nDnAYAocaLhKkI2UMrrzsjVOT26jIdSLkgJ3tCzB1y2lugvZJI5y6ALTu3uR
	 xuUufPvqgueyIENHj1p7DrXIx5yapg3ADSRTwYXzulb2JUBl8fovVe7Wc1CpHIrZf4kpK
	 jfeBr/6jwGGdYRkVwdPaaYLld9GpNutQBIdL56S39LQsQzaZ/by0O7CBH17K+Hf7N6kIs
	 nuwXLQXWjl9ucB9Kg7MjYznVBO+VMBZU+UPIFtmHnvry4WcQuwzVlSDTEelR+HFGfQuhh
	 vfe8f2OfBG73BhitcE8EgWD8TtUA/bpraqvejZIJDqs32znxL8nb/pXw8iP52yYqZhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
	b=YfvttOe+NRDoNzCBZmEmk3HXB9jqWNtiDPtyjVgEs7WsvxfCsE19xD6cOH/bYtmc65UR
	 1lwy2xazg3Xw+UdXDW1FNmaO7BNgxpyS5WVOEAMngxcirULs4IOfTYE2UnGZGXk/MuUDs
	 jwCxOPPi84kkl3dyH9282H5N/BZPytfYrWe1oxb98HZsWsAY96ducNhpq6hs+pNLsXL4P
	 fkcNBaEJ9f80UxBr9jXezplgSaKgXuzYY7/ixnA0PPlXQuNuS8+vqfLHRxkJL5QHikBsV
	 Qc3fdPXPwhzCOR1TFMQS49U8mZcHywdLPYBJwr8yE8ibDmjnjOo5lqO7q0CuhI/m0aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt5yFbIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23335606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23335606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt5yFbIC
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so6721956eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:30:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798446645; cv=none;
        d=google.com; s=arc-20260327;
        b=pjS8Ck5XTHRf/ILiEUzLQsLiWv3h40Lg2PNxydp7T5+E/BwEo0VdXMdC9xL0UzylKT
         ejxID2skNfDGUuoYDZStudiVNnhfhnY/AjOX97vbwM5s09sJhwhL8jF+UvzGgnOAJvEt
         PP0OEdcAypjEknWFv3XlB59Qc2FzHpdOYAki0PYZN8udZXhQgWLQt554SiZYkVz+f5nr
         IioRKsWri5N89PpRLN7fdfcD0HUba/VKGhJkOpPVBv9gRoDhLD4cvoXeFTxJdDE1nJHH
         insJaq0XIxAj7KlidzAHTyTnf8EWyKQTVuyXRyCcRvvecdecmShhktWphh5t+cklrK/c
         ZbYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        fh=qBWUpPF8Tv4FgykrPmQbqTUKtiblStpjm/4jrrjn2LY=;
        b=Vvx19akXympA+V7vJIRU6XES70GD4ChJu5cuwQuAh1PVZC68QxWlLB+KiQaHSFt+Ti
         NrEIogRLvlHomcYBwcIvLctOIbT1qDIh1HkDdtl3KWPhubRMnHQrN63V43OBS2QTP4Np
         l27ghburEXeLaiw8BYARMGiO82NIsuLyHhqP/+pe7d3Ym9bIVbbOcUjP+xAaRSmqLLqe
         3R1L2q0afhKm69ugesIcU4/zGBl/FwOYuXhxxGJTI4c8ssfHo/pCo+i5YILFtnbtQjFt
         WHDwlgBGAkvMFT+pAZXnA5X286qPD+AVvLYQdGC/Z7I6B6Wcv0OEUqtl5KyKW8FJH9PI
         ajlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446645; x=1799051445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        b=Qt5yFbIC8Cpidiuojni0nBcEse34zp5s9tX6kM5QxNQrVgS1HqpXHbInbGlsSZix2m
         13NuiBnyN3jW8xkfjxq//Fsaji7fHdrgyRGvcIGe/+YNiJQ+K0/R7JKqeCTw+BW03PQf
         b/gGM2Z+H0UG6KxGOl1oOeIu8dWYrhfN6xU3jtCVFhD4RpVNMX8B0dHU79/4jToqO3NF
         /xygDdxY0+W56sTFTrfa6vsVCJDE3559rLB6RPgpxsSKX0NjcKXHdRAMmDW5DCZQ303W
         CPNunzAmG9IouCb3ja4W0OU3SbnqCTAID1OajDfzUjs/AvuNyPvRypZlLFwlDcpcJ3/F
         oGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446645; x=1799051445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        b=iIMoLVAxvIhx7KonTUEfprNaRdyoAOi1SdaZqe2Iuiw28TBX1Sxgb7e26b1kM6OVM6
         CS0wvNkFcgNGW/wWVSL43wqIdiXEkkkVMnGVOvgS3Vzg9OjDynNaHsqWzu5UZp4pD337
         nm5YQ7kmSMbA3/hxg54sYBBqq3PF+s0YO2MmCs3Jz8o8sZucWMnEdoUSs9QB2rBBmkYc
         yaB18G+9nHOMFeqm4ZfTfxuLtSocxmz1DTN38UONZP9E6KWdPSzwqmSlR+1icYQglhXc
         SLHMaNDManCAnRBcBVn5kxcHT0SHl7055zJV8NwAmp13qRacsZq+aSkL7QtUlL8+yF5u
         C67Q==
X-Forwarded-Encrypted: i=1; AL+hErEISh417Ch0YtEcTtVcs5BrFzWEZBy+A4wDi5LqvmlaumFSDhFBmpdmYR7HTFSCfm07n8QvUc6GTa78+Hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgsLXYSzDLAY6h/ZWybeAnJZzYRjm9cPq/NoQz1/FnnmdWoCuP
	tcEDCZZ8Ycp08tAwcFq+OBkupys5quMzjXQtaRMKQTIoJI8o6M/lIrIwL9wgW401IcEXZwwn2k1
	OQTBfvAP65fV0TsfY6U8BKhsw5AI+s1k=
X-Gm-Gg: AZFdTZd2hnLsGovpfujcub+smbiP7M9ynOXFoHZ+FG1AOMJH9MELqbq0undkag7qkkr
	Y98HHrtXL7Lh6Nd+fKU5EgNu2RKEKffQgwAIB89nnprTxy/cQXuqM1SmWuIOWLGJEuWuXyiiaoO
	W3ZcWCxQ+Z0dD2J9E8/txDmdhxPlgC7/WuZaGIjpjF5P8lyHDVyB8L59wUsh7/9B7gUmUEve1I1
	vu/bofslMExB6Y2+haLWA0d1de9MKnjkotOvvl05l40Rt+Jr1Sosk5n3o90VftoRotg7vtNaz+V
	l4pMcAiyedsMDjmtiJ2V7q6mbAxRgYDu1AmQF7q2rA1WphYbNc7RU6DVWNXJ6sm6oPOavnOD0t9
	+6u52brZkQOMW1xGtu5B0x5pSQLPd58AO7H1tzOA1/xcR0NcrHzTVqwBg+BWGG3zcapKKFoowN8
	UoHggnXok8o7VJOjlxMd3QuRsEeKFWk9Grx5PlpVl0Rm6xleEJrjp/OQp+PpVNF5/tGSIOxwep+
	G5ZPV/5AIQQKD/dw1fX04I=
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id
 5a478bee46e88-38b148103e0mr32094148eec.4.1798446645064; Mon, 28 Dec 2026
 00:30:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227204019.830523-1-alan241093@gmail.com> <1d88a02a00a64f9aa3204a92aaa0612b@realtek.com>
In-Reply-To: <1d88a02a00a64f9aa3204a92aaa0612b@realtek.com>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 14:00:34 +0530
X-Gm-Features: Aa3M54qzewudjYZ_YYPwDDsFREgeqyxomO3QrzGtGhqwCszCYSLm6fNIiAnM4EQ
Message-ID: <CACfKefBM_x95t+ghn7kJyseMvNvqaEL-Oyt9P3KpC3ELjrLZiA@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Martin Kaistra <martin.kaistra@linutronix.de>, 
	=?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>, 
	Mehmet Fide <mehmet.fide@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping-Ke Shih <pkshih@realtek.com> wrote:
> The [2] doesn't present. What is wrong?
> Also, prefer lore.kernel.org links.

The link was wrong: I used the patchwork ID, but the URL needs the
message ID. This is the patch:
https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@=
gmail.com/

I sent a v2 with the notes, lore links and LLM disclosure changed as you as=
ked.

On Mon, Dec 28, 2026 at 1:01=E2=80=AFPM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Alan Almeida <alan241093@gmail.com> wrote:
> > In AP mode, broadcast and multicast frames are sent with the security C=
AM
> > entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
> > group key. DISABLE_KEY resets it for every key, so removing the pairwis=
e
> > key of a station that leaves also drops the group key entry. From then =
on
> > group addressed frames are sent without a valid entry, and the remainin=
g
> > stations receive none of them until a new group key is installed.
> >
> > Only reset hw_key_idx when the key being removed is the one it refers t=
o.
> >
> > Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series
> > [1] and group key fix [2] applied. A station joins, leaves and joins
> > again, then the AP sends 40 broadcast frames: 0 of 40 are received befo=
re
> > this change, 40 of 40 after it.
> >
> > [1] https://patchwork.kernel.org/project/linux-wireless/list/?series=3D=
1244196
> > [2] https://patchwork.kernel.org/project/linux-wireless/patch/15113361/
>
> Put these as notes after your s-o-b with --- delimiter.
>
> The [2] doesn't present. What is wrong?
> Also, prefer lore.kernel.org links.
>
> >
> > Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode=
")
> > Assisted-by: Claude:claude-opus-5-6
>
> No need this tag.
>
> To disclose LLM, add to commit message, or just add them to notes (I pref=
er this).
>
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
> pw-bot: cr
>
