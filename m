Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499612;
	b=HgLVcUvEdURnhLYMAqN0d7llSIbwx7/GNVyTSFIzoP7LxHW5b/eK9loR8++5mxLzA3Dh
	 IGVkzhze9+CwDGtAD8lgwpBjvKaxXIyDCIWFLyusDW+C9q0frlg7j3LCkT6ltFiuszfTv
	 sEykGRRp8aaIBL6T6TOKMO5rffj2gar+TdQv7GuBb7YIa6TJY4nrfhw7g8rXEsCMQ54xJ
	 NiQCB0wdAJFXGKpanKkGxVKrvF+0f1WZCTxUICDhZ5MWumPRYM/iMkjS5PTPHB3d8Bf9e
	 c2Xq1Qe1b2nDh+/fHePg0HhI84WCNOTdzYibggxyVoar3ohvcsumnLXZdkhq0kY0m6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
	b=E1s2KeUgEB7dmWxdOVoCk9tg7y9gEziY8u106n55kHwS+fo31uLB+40T0Tky7E/kkdP3
	 C3xCE1mBASar1m/MplPRm7ontLYEJ0/g6fKk6im6S3ztTZoQDAN+fmGIerw0GlTdyZ9Rp
	 Al4vFIgn3ypGYyJz2MfK9+t3YeqAhAvmjpbjoUdQCW0MEitDD5rTECPHfoadAXE9tzacn
	 UbkUnLXmWi2QoDqVUAlYZAYDICHWUNQVfx9GkiE0hNIHC3t1cKYkaG4+Jjl0a0bTsTDam
	 MyUqqmasvSOgfeGr8jU7g3m38/AtRdI9iRs/gF2OM+5l6kwPBEX3s/j693oPsuxyYjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9OoRNQA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9B4606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9OoRNQA
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso24201086d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 11:40:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796499611; cv=none;
        d=google.com; s=arc-20260327;
        b=kYGXdUDkg8M/xKDlby8dk5/SdeFooBrcwGgRu3JvqghGGMmxgTBHPOM4fYwu/wxeX4
         GXsgKZlovYbUDaSZI4mKPE7zdNzJod2vyaR5KgGXsZYV0r1RMUJmrV5fFBuNR2jV1Xed
         tSe42rU3KzU2S1FVIofQb4we/coJXMqwkg1SEkPwXlv6vSBLZTxQh9lgXjmHkY70FVgz
         AHiH92x7FGRAKiY01wmKB6lZG5k8qHODigzSnJzXn56hUvQ0gd3lX6YwpzT7LQDHl8Vh
         p/KA03crBUHoeZINnWbQE1XAJkyLjslgeskrfCMwtpTExWdPZD8IWTIzabsmgXb3Wcbs
         8mKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        fh=NwNe5a5mMOufsl64wdGVFe2mi8Vue9/4i1cmDNiH758=;
        b=mDC9mwzGImSr8bTzplMu3BhUxJHJRAs1YJmlpmVQi/IMZqDTnJjBQbQVF5dHe5AQmu
         dgPgojbUKS1zByQYbesKY6VB7Ktg/WwFlXel0+LdeWVCsclOZ4OJIxuD5Q7r4mc13nZA
         3pnKxWjOAoCXup/K/2offhDbZi4VY43XioAl5rNKPaOUwAEKxTUkWQfkd0V8bHL9SP5t
         2uW9xLgA5jvbvd4jT+kXUY4AbjaftQTfR/xNAqYwUYRKOPqcMNXB7yVbc/n7dNEE4QyM
         m4aFTrv9H6spr8lgkFhf+IYRCLP3nNjlDutNHpA5ViniNORvz2HoV5/b3qesKMtcsA6K
         Ns9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499611; x=1797104411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        b=A9OoRNQALcC+wWzM/fQTVS2IepKnWAMnSlk5OQb9cEXfLEd1ZADiO8I+BY6IgXMax2
         qxFu17ykJPElKl+TlRzowO65/Ydfdp4VP23NQB9VlblDhsmsXpZ1spqUvBWEzgBEOLt1
         T9YvzRG8mxkeseThRS3UigwqUJ5BuUpW5B/yckGskMfHT1NtcSI9mR+WHXY7dtEhRLtP
         q7mQWNHU0LtlylGfxXZyE6qLQXjR5FfksNvt1RtF2doJCqgGWf884TxWs88OiITN9ZMt
         dWOytomDFEbZ+NeMPhhQc/bwFzwGIVoeb8QAgSttHln0Vk+3i7z1JveyFlt7Me5J77ks
         SDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499611; x=1797104411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        b=llHXoybbzVGNw/L1/DLDpGsMZPd5LGa4/dyz8AI9rrOGEW87cHFv5DlI2xfLogoRsp
         R1yN/qKzUyeVEPqpthgarVjHjAOYhBuLVymRq1HfNwIpAgkZecRpzA0vkV/zGoIxN0ya
         K98/ZyB6xuUyMRE27j2N6vraidXYKhH31BQpAWBtOHtxWPzPP2BBD3AH+6b7UZL00u2x
         C4LJ2RBC46vd5MXmlRC0m+M9u7du/aE1857ZWPo4XerLQJzczOPE3nR208+IJzDeQdvm
         CnqaXetQTO6ny+eob8qLGEILwX01qE1pfSTF0UururDXGW9MyqPqLoi5xkc4nyL1d9D8
         Fiig==
X-Forwarded-Encrypted: i=1; AL+hErFSWRfaP23mT0Li0bsKBvH7b6NjM58Fii2Fc7djEbBE6/052ABvXuIMfM/Ylm1mPCdr17KBiemAqAnKt1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRVKLEimc8IC/tkGHpSVZKNXuEfFBvCq5QxCI2N6XDA8yKrUSu
	91DzbJxpXzvq1W3X8WHDBVMmsgFC1jCzOnJ+7t6rLcCKmq7UI+q+GrdZc8Faf1EJmUvQpXI+S/E
	Z4jv28R/lY19FPsz5CJ/ORAKD6r3UHlE=
X-Gm-Gg: AZFdTZdneJn7IQOyp9fPkgNS14iHz0ungyIzAUDwN+afZiZBU8ZjNtMGxSl8qQq7I6N
	UVah83G6XOJjTMiTjWYnP0h45/woCGHHeCnO5oywWEk6rRMegyNQWqpVfJgyQys1ydJxLij5IsS
	BKLOmRt87RNC3GJ5uIbrwAJwFSHai1yHIo0seka3//OPzNyr6t/id5tMHEamu9t8c0tQv9Pqf4V
	2Dq7JSFotZ+OC+9HcbOnYS2iMDfblzietoW50v/GDL2mByLnOslvzL8kag+GsScY62GnOWKXgda
	rgHGxQO5bK6M1kxL+Q05qNpZzOu3JuiMWcBM36+v+g5To1UT0iten1Q7y3g1uJ121urUl9K7XV9
	y8GTQ8xf4sQRdzH5Hmd6BO46DMGZtPM2ziNOV/3hCRG9RfCv3d1iHOv8pQhKWXzt0SC6BcgytbM
	wYBwqddmgFAtJmxhVyZFkMBF+7pzYAJIQyCeA1ZnNHaBlkMmnYSeg3j4AopoY3F1PnVBMycApIp
	KMHtD1XL3b168ybFaZUJyS1CT+5jZ4+OzeSJ2RJE5iLeXmtn7BQMkY=
X-Received: by 2002:a05:6214:458b:b0:921:7f26:97a1 with SMTP id
 6a1803df08f44-921e24538f9mr97139496d6.16.1796499611465; Sat, 05 Dec 2026
 11:40:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119041009.63651-1-danielmaraboo@gmail.com> <87tskvbhsp.fsf@trenco.lwn.net>
In-Reply-To: <87tskvbhsp.fsf@trenco.lwn.net>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 16:39:58 -0300
X-Gm-Features: Aa3M54penHeCdZPrkAHTRtWSwiU_CrSnTBJ5Nuz41_MgNuFEyJouErKZIsetGRU
Message-ID: <CAMAsx6dMO+NA3uKK74ckEtnG2yfwQAWcwvMC6q8krhfMNRPtxw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] docs: add a guide for translators
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, 
	Dongliang Mu <dzm91@hust.edu.cn>, Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, 
	Federico Vaga <federico.vaga@vaga.pv.it>, Akira Yokosawa <akiyks@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Jani Nikula <jani.nikula@linux.intel.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em qua., 2 de dez. de 2026 =C3=A0s 16:31, Jonathan Corbet <corbet@lwn.net> =
escreveu:
> So, finally, I have read through all of this stuff.  Apologies for being
> so slow...life has been complicated...
>
> I could make various quibbles with it.  Some of what's there duplicates
> the process documentation that we really want people to be reading
> anyway.  But there's nothing that merits sending it for another round,
> so I have applied the patches.  Thanks for doing this.
>
> jon

Thanks, Jon. Happy to send follow-ups if needed.

Daniel
