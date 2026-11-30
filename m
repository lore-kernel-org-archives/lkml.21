Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016639;
	b=s0rzbLdGVHcJ1YYr3IRQ1OZtjVTOdCUaZQTeGVD+dO4ntmYDFxQ2QRjsA90kswjuYXvE
	 av/rd/blLCe8p7EmMyq13G/bddTV0Ce47OUhzng803WOLP5IEzfalUYK5Aup2RSHATRGs
	 s+j9ZsVXdcNSbLxa6byVQW9PFdVpXM1pHnkIuAqvdgjNjNUwtKi13vUoqPAyFl1rND6c4
	 ucQlaOk+92lTo3UjYCNJ6nY55+VeyfWhSpFXZL/zoWycslx9aiFxudtho003UrFKllOys
	 pFTLACaCY/t3FkucqB7SwSlgfppRPSNHVEqnySMW/rzD34hg6W6A2oi7qEytEX8Oz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
	b=4E3fd4yViBlEbN9NL7DrPVP4mbaV93FbxvWlM1ke7fcKvUMZc6TZnsay6VF63m6nv1bn
	 T2MJtw6+YWMrRc+5ucN0d+CIqhDjhi24jW9/1ox9mnHyVpDTXbTfqG3MgKfUp1BodrY6g
	 WXeWIGZr0FQ3F9YAevxiILdQv1QAt1aSGb7tAEVwp82n2aQtF2Nk0iJXxooxO8BFm+gQn
	 7nkAjbCMe0es6JhxWOUK/4WcLn8tLZueK4Tu1oI5FEOXyvmtgKzPIY8/Tiqi77TMNHiFd
	 F+Spz6B7KrRIuDJNaTWkqOW1j6Dbb3TRzr/wCF5k2xnC4V4CiOsV+a3Nnk7OKjZS+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMQrECtJ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335FE606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335FE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMQrECtJ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2efe591a1f6so31669875ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796016638; x=1796621438; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
        b=AMQrECtJe4O5QmpFMO65irPd5qszUdcN6DgbDGw2UPgXS7sMEOmSZ2eK9HU1ly6+2x
         eFW9SAgHUFHqPL29gIsf8XF3BlmTHEY0dG2xk4IsA/3NRpzCs0Yg9+/0MI3RzTPN1Fno
         QKDkHfA2TE7RXmSk/jxw6kgmAJxXXOud5fjqLmSRvkXLWreIKqFTg7OtGPiNBLjVkuXn
         nYpiPjlcUlupO8p9rhEe8FruOnYdLRTnNwzgU8M79u4y3LMGXcLp/Dtf15EbqIF83EH2
         V+AoSpd+nrySTpppLTJfnOw/LEsDDeh2vMInz+z/7COBmPfZBbLjOJc5ZaGeN2jWuSbz
         DmLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016638; x=1796621438;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
        b=VxZUabAmWO1jVFB+O87mBmpsOYRHHkg+9oJ6Uvh+f4kIY79UpixB5BdkK7NBeEjhOx
         gybQ3Q+N7jWfMGDDCvGPOLLVeue5Z4mGBbwSySZ4PHvISmLqF7WUWrbMPOsTs957k9w0
         QBcgz/bWS6s4JqJ9oG/YDeyZnr/ixUNljQnSfgo0zoXdHGGNL4/9qMyTjpXATBrVpVBE
         s4IJqqCfNvo6iksJkVWjjPdxiMmOPOfYrEfvkk4GvWcxmGLa3XousAVBS+rnSKf6OX9C
         nw3wo0C/PJzmDHOkRuTvG75BDLsKqtHiHIOi0bhrtb9be8NXTbHy6+qihOYaId/PFHm9
         nqHQ==
X-Forwarded-Encrypted: i=1; AL+hErGpU20EuFJtMsLhpotkfiHxTOu+CspNnjljp4V0N/nYiP0vEJAY6kCKoAxVVcN83FHc6+aT9tecdIK+rF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BUo26C5gg2yZ10tTuqjwAfLj692o7EuxeBeYPpyXGXT2e10hG
	mZLPKSaSdMliXSWEuKGkju3H9cTuQmm8J76QYybRDdvAZKvE0m1ZE2rc
X-Gm-Gg: AZFdTZc6/jz/AqrlygCU9vCOJJUMjSM/pNHF4JH38JHKDn3D08YoBvQJVZ5Pxz8DKbR
	JpXq14MtH6x8EmMWnssJRdSlFmJABGQpakAwyPsJfDwqLBeZbzZ+KK7LA39RNBLtqzASDLUMe+L
	V4Fyo8/t2EhLqxPypU1OD9Rcjjm7n8nlTMGE6DzHp48n9pvwxGpyFiPSWhvYPMfvH23bnIT9eEQ
	Bmwzcq8fiYIyxSdBGCXiNvur2O43zfUK+1EJmn/jYDN/w4ELnMLiHV7TsBvwjW8vy7Kehfg7TOE
	C+KyYZuCtgItC6srySEsQOJZ4X8D2C2pTRf12Dxsl0AuOigPIKpAZ28QZo5eEuM7R7dC4jYZRIm
	FtvM5Hc6yaFgD+nHigN5I9TBGXbxzXqc+XO4sT2op1xb9+HP2u4oUqsw67v8tRhgeOIrFMmI/mx
	7Kjo9MW+oNwCd56q/wiwerUPpvYJXpX/NjDylmfDu1xSz4wcP/41prlL8soljHiaM+fGp1KLbbw
	vyQrz1xiy7d6HKpMOnJWmpe/nQzHOr3knfFIs4q90u2wyJE1KoD85lQCIcPAKUTNGXXo3hzbmap
	Nk8aLrB9z6yY4T68LqZSVpQG7z+WAZd+/p0k4FUDyczTmXqgAzms4kdpXwXeH0ddRa4CbV9c880
	BjErE+PiLExbR6pk4c9nUW24LBl6NbhaiV6Q=
X-Received: by 2002:a17:903:41cc:b0:2ee:1a20:2276 with SMTP id d9443c01a7336-2f03ef870ffmr339094655ad.8.1796016638303;
        Sun, 29 Nov 2026 21:30:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f10c9casm159853045ad.52.2026.11.29.21.30.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:30:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 05:30:37 +0000
Message-Id: <DN8ARGULOD13.2ES34FRWS1M2B@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] lib/buildid: Prevent overflow when aligning ELF note
 sizes
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Thorsten Blum" <blum@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shakeel Butt" <shakeel.butt@linux.dev>
In-Reply-To: <20261123142510.51241-2-blum@kernel.org>
References: <20261123142510.51241-2-blum@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 23, 2026 at 06:25 AM Thorsten Blum <blum@kernel.org> wrote:
> Commit de3ec364c3c3 ("lib/buildid: add single folio-based file reader
> abstraction") changed name_sz and desc_sz from u64 to u32. As a result,
> ALIGN() could wrap malformed sizes near U32_MAX to 0, which would allow
> such values to bypass the overflow checks and parsing to continue with
> an incorrect note offset.

That's not a fix. Nothing is broken.
Only 0xfffffffd, 0xfffffffe and 0xffffffff wrap. They act like size 0.
Size 0 is valid in n_namesz and n_descsz and gives the same new_off.
new_off still moves by 12 bytes or more and stays within note_end.
Such a note never matches: that needs name_sz == 4 and desc_sz <= 20.

pw-bot: cr
