Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877102;
	b=bUuZLlHDnz84bBZZD5lvfTQJqiErey7NkNCfaPtYNSuksynr81D+qGkFTFn+m6hv0CQY
	 9aqNNWzu7SlCnVh43MS+FVEuUosieaXLU6yVqaRXnujheiYOz6G6ibKlNUAmOlXynA3s4
	 LKKTEr3BGw0h7VWQPWxyLVI1mfQZxjz0xZ2nTuo04kaU+0OBEIqJZ/phclMCWJt0tv3Os
	 IJhRX6ugDbIg/NKxe3MT941n5h7SZR5kZGINPijA7Kx7VmF0+AUzBT7irjb2q3/s/DPow
	 EvRgmH1jBlrTrOtKySkBKsV9rf/jUtnRa1O8Rc2aQyK2rvJ0rZwL3iYBG82ILSXrCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
	b=Ov8ek6pNj6pR38D21LUrHEbltH8ZFM33NTWL9sUXos/iRZmfdi+hXxbPw0XPRkrnK5ZK
	 iaYf2eFWVqtAhGTYAy5Zd6RTWWkefFJELevEnzoePH1KZ+/q9X1i+I1W6BMB+OlHLX+XS
	 /GN9+m23ar6y08dUVFssQEbiMCxD/AVv85OSm2D7fQE6RLiPnSo2SLAPOGlEC/6NfnJoJ
	 nLFrPusw132PuuwNH6RimrE2apJkacwEXORS4TBhcjytAg/AEYnaK9wdvuYW8gGRc29cI
	 YduleWKy1GeTA+1zqgT5vvA9zu5cDpr5WhkTu47LHPgOSuEqdBoom9cR9hrYo51lw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AF4606F165
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1AF4606F165
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so3955eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877101; x=1798481901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=zEwqkm7aGvAt9cWDn4li7ayo+iWayrkwn9nPWDXlIKRByuSQd18c1kqGBlQ2gfzEwu
         5McxttT89c+K3U9MTLrlc4rnpNwHNEETlsJmh2+vtxSOGoEfan+WdA03ArPgarKyyFoQ
         Joct3Zab9a4xe4S3Zg4NQv0cbHYNEkBb2e6T3d/LmfXAat7ulTwNgC7k0FBCVhQYrc4Q
         gMyAH1j2s0jYc2rTUXuxNH49q54gcRhb2ocVfWVFPOAJ9Qrz8Dvgv5yhr68HBQ7UJrKT
         vVfAdOq/kqjF8rXG7TqRnw3FYLRPvHNE2B6JY/GiGXcdFeIqDbC6izGv+z4FPWL/bwp9
         0Spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877101; x=1798481901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=PMlTF0N0vaN0xmBIks3a8Yjwix3lTg/SH8onGQqqfux+a+175pmhyUwTcg5YivDsze
         ASbuWQ6Nt5PACZDqXUgRM76rHcC7QcAo6++zJRdiHAulvj3dm/dKP5DQ0As8pwz8K4LZ
         VWM3am1/KahycDSsN8TXl2aBi51WGjKACwMeppxokGYiryuSKooaIbZinnz4tBAj+oiT
         LD6AHtY0eqDen/v+rPRma3pN9o29HgogHkwhnoQmCyWwwXWoJKxd5M6cs2FOXwiwqfNi
         B1x+f5lp7jqJU2KeZ+rsn72zBHH9mfizBj3ea2gOD4WpnQmvgB5NIy0Cg/vQGn1vx/yV
         0vcg==
X-Forwarded-Encrypted: i=1; AL+hErE1UomN22v0c0qQRK5h+LLYu3M5ZjjnCycfOikcZFdooIVJ0tQZva1R0rCG1SvjxRiIgdFsn74/xYlU96Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeBP1mjgW3SKjYHa2O7bFqKM5E8S365Ar/QL1ZHBhQ8N72K5LT
	ImoaHolFdqob3/V9tS7BZbq5CW2KAv2UbtH0Q2eCZS+ME1S1sbOnnmQ7
X-Gm-Gg: AZFdTZdQink8V5LcMuOg3MIh83fe06AXif1b3eQ0Ix6ylu/dLQMutXTTalvufuB+UYH
	XEAQBbKktd2ITo8jaHhG9LWqMdYv0JXCE+rG7eOEQiPATv245/hK/Vuo32KqZZjcjtf5pN2Zke4
	872d9u0I0M4zZM8CkfgMHTW6EOaFzRc9gNC+4Og0n++/cb5ILrvErhfhg9cTaZz7JmzxaD+YOYY
	PdCz/QZ/34eamjbxpaxl9sJ2unJi1IMSYRVIvO598HhznvayHOBxscHZ4oMsW6LdljzGZrR48Jf
	mYee1tMdUE12smX5F+O+5BApZsApQhKB9vTkSwciIKAVKKMoGoN0E5bOR66FVtfIjkUvH/d9Se5
	KZb1qicvBlMcQpnYNBVOzPo6qhYPa/FqdfD9r3UFC1p0PPu1VWhHEjCI/d59YT3BaBBr+oawkR1
	/wG/QkwVcxD7XvO2P7+FZVaVwS0xrQL7xfm6c4lO25EM8BNrdkPZ10kGquESR20eHIY/aM084mk
	ePFBeMgvobW+uwhcopGM+gBSOtLufxpdijGOpYBrsS2Xyo6/1AlWFOrYVI8Mk+xNnKm1RgNdPeK
	4aC7PV0gg79JfLRy4jr9ODTMrKukyBn6lKV7Ew2wiHv73z5SEYB1fj49ah2KT4GzdmIMq3sFIVP
	DT/oGR+bh3vRyVA2y
X-Received: by 2002:a05:7022:e886:b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c1506b6a39mr9523529c88.20.1797877100838;
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm25273426c88.12.2026.12.21.10.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jonathan Corbet <corbet@lwn.net>, usbb2k-api-dev@nongnu.org, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording,
 quotation and typo
Message-ID: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-359-sashal@kernel.org>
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
In-Reply-To: <20261221171316.1184659-359-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:54:34AM -0500, Sasha Levin wrote:
> From: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> [ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]
> 
> Improve readability.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
> v7.3.6** tree.

Yes, that will undoubtedly be the most important stable fix ever.

Sasha, you may pull whatever you want into stable trees you run, but can
I be please left out and not CC-ed on this crap? It is not good for my
blood pressure.

Thanks.

-- 
Dmitry
