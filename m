Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762338;
	b=JRogaoq/+IBU+eNKJTiYPi00JIFIvfiwrAMrwZhbz082MZESu7KKdcMTfyoxTzi4VScD
	 2k8dLmefvEt9K02KGmH0d6VFkSark2XIx57iXbS7QpCVhOH/jM/CpdOUXiKqMpkmhzBdq
	 erww/vFcC2eSMW0+yGFHgIjcR5rC/g5jzq4VE8NnycfBAQ9D3+fiAhfl9F5R1yFGss8Ek
	 yBrj5BpxCQIY+KpJ9HqcJbtVu9sMbAZ13oyvY/H9h/BBpqj9pf7Y7aF8Mme3GdLhfZWqn
	 tdNT5dQ0QBsk0u3PBq5QZS6mTJJpYy7/lX7Wd7UTKaHJkhTATnthK/qJby63cS1HwsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
	b=u9vhEsiI+h08Jb8vTnxvtR5HhMPgZmMmekAaI9+wTCG8KlzroPMnM+tG0Rcs6Fs7glHu
	 Dyu3UTQD3dbPdaSjj8LjCqnKfEEBuRNrd0usDilW91h7hB+x9BmHvupjpXGxTIdVjpdNr
	 WITc9v+/d7jL2rk8Tlk2Cmvh9NBdMXR6QatNKVR90o8Vod5pQz2JGzKYdtupx9dB/wM2Y
	 pbsHb2QWv7p8S/CnjCrcY0C3zJUzLqoDZaAUK+MagdumCpaShN61Huh36b3QE2lkOeNq/
	 U+OmZJUG40afs/DPweKrR/T3f6bY8sqNdrlGirCDbT9W3d0u+q5PrgD7t+8mpUR1huA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21124606A699
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21124606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-5861c70ae7cso5370649b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762337; cv=none;
        d=google.com; s=arc-20260327;
        b=JRQHzUQVIup/hfl331SIlsR7uSlfv5tEz1cBw6xG4c+R4hspAvkB0Z+oSuPIkuIGI+
         Gg2eXF8wygLzw8J/7n3BQ2VbzsxADSB5nU4KSu7pigae9kst/4rcEzkxWOsrIpkBkH0l
         sCaJfC4Jxcz3wgNQNo9OKvIr2Yt9PXV/94q49ZwxAzwxyCK+osYi5mEwQ11aCEKjlEl7
         frzvst1/56OksFf/PQjuzQ8UM9cU6niSIefpAr/05L8Nhnd/q+mugeGUxMdEY4B9Vt5x
         b0a77c+ILoPIqQv/Inl8R8UuJ37/jVX/qLh8Y6V34kH/uDXFOCjUCocBdHMgEhEPAfKd
         Keiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        fh=frUPWVrXf5zSzkTwgJZlEWH/dZScQxJUHoCzKFAtYBA=;
        b=rAJVEVCpLRoy7UEtsOwG8flzXHADf0kN79oNSaJH6wDnmemMTLg3VZ1A2Fq7n6sjpM
         Se16F0OQB3w/uNvWND5S2P9ChQhISWhsFRrhBSSYbujZTRjSvgOfHw2GpSofgJr4gZis
         juZhFfnziD3GaKFIV6VvaItl7elPl61YLeqdslr4s1fDEUGD09q2Bf8+D3MA1XHTduM/
         mYmefqZNfu+eh76H6FpaEpJ+WDzNK1J6NMqWj7PHwIxkfFIE0JBFeKQDbycRCVfIdHta
         QL/LCJlCT/bAReRcvQLMjykq9eI5pA3OgAAxTrxpvGVbskjOz6b3zigkeqsp4gbwP8Wh
         O5Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762337; x=1799367137; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=HtxTutFwDqjP0CoQSeXX2MuBXioeh+UbUMW9ufZr0k6eJmE8w1hxnDcMjwciQsEj1F
         rl3yYtuY8mPGaj2lP/kyszHsrcyp22xgvrJEohrqSkNVqJoEUAmxCvs/2Kyrdlo/Rtlu
         v6rcRl5hVvlDIXrOFe/+GN3RS1kJVeULz/zo6QSzvYN5z3Zy8pSFOkjqewt7nLtzD1Vm
         Dnscd8y4jyYZo2oLSibaD8RxyNwj+5sOXiZhsDchvnC79fqhSiggGM3r6O6bG9ST4PXr
         KsIHNKG3iUnZkY5sMUVs6lAyIlGpPaRrYbCQmcVe4rdB5gw8wfP+kJFSGld4JwxMvbH0
         UcDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762337; x=1799367137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=OXeJFan3GC/lI29Rk5GQl+zMNEndFa2+nb/+4cnZGWLBmE8zkl2RK9lwqQ/aSE18Jb
         ZpWoNJwfqu2Mpen9SmAqyxpaygfHv9wSC29g0+nTR3DwLOI3WAQhttOcvIoOzYuIN124
         uVU+OTnb5RodsrsjcYNpT4LQ0YU2sQL+kgHV4xhkCytcQrRJX+Sq9dXO+vnBTrYhsNdO
         RkfKtQv6fa5HpUMuRBtDkcwHDHhKT19V9AtgkKfbga2XpNSC7ZXUt0cDgVUZr/KZOOHf
         FFWjFu34ZrtgvFDs9yLCnx8dTFmGnW1h3qPpiEVrH0I4NuhgY3qLjblrvxIPcWu/T5Sh
         zK5w==
X-Forwarded-Encrypted: i=1; AL+hErFljdZUOH/LBXwlt7sSwNJu9U6ENihack+gNL1x6HopH74FwG36YyeSSUxb1F/JXQVMYo/41epaY0Gkal4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI5WBp+klnlx6/KeGupZPNeK79X3ctIEMDNNvPvf69Cmcn02VG
	Du9vvJlt8BA0RxOqm6bm+UFgNsrsEpwErNBT2MQkAeoeme5OlOsXLUBRE2aTj97B862VAiFoCTG
	Y5EYhP5B7y67xuFzxEn7bidyUxH5USv1LTKdjMVrQ7A==
X-Gm-Gg: AZFdTZcIftXbxO9du8j6IQRcQGN5eJOqWFolLrzIvmUOQgXgvvW5nNuM7pEkaDDrckN
	yVQuLn9Ls/JNlJAwnTltk8i43OMcE9bwj8PNrL6GJfR6LGolK0M4EzCuPs2kgfS5t3xMNq9NBPv
	UnW8d2MNhAS87odigKQOI6dpT6yrhXpQa7r8whX5MYAHjbEDwbhTw0V+Ak50KmHMB1bDUjj5M2x
	dv8iVR6rg12Moc1HPuCGkRH3ObVjrXY9covH3axzFH/+G3auyQabanCctXUp+/iWb6cxYmFgBiF
	TJN6cIi5LiDoDUgQ5WCIUhYG/uE10E5fTwcQy7WCtACiMVLaZ1SeH6HQDCw/BbLYECsF0gyIwCZ
	gyqNR5b1ibBqDAa3RWr27rV67E85nyfmW8Vw3dMOM25Fo2NxCCEuwndqBeg+vBZBVIwjVXK+e4n
	eQoZUPYcb05WoCTTN5KU6MCqUaujqVkm6VybP2HZOA4v3jxe6KfZbudcvpGm9Pfh6d3FyVou8JY
	Fb22W+L5perW+cgBPPEjnWh8CdUvdrrNEeG/mwrmQIcIpG0WLV5hRyU6AIa1o3sADNpTzg3V2b9
	Gtw8VhZ5sc8toKNQ5W8yPDM=
X-Received: by 2002:a05:6808:178b:b0:4d6:9283:1dec with SMTP id
 5614622812f47-589a3972706mr27358758b6e.58.1798762337107; Thu, 31 Dec 2026
 16:12:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net> <ayybDtiCCcc2OATv@intel.com>
In-Reply-To: <ayybDtiCCcc2OATv@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:12:06 +0000
X-Gm-Features: Aa3M54rQQaTVePcCKqQSvNb1xfu1bg4OI1Xvl5WKKtCfTWCa3duwOUjG-pOfOK8
Message-ID: <CAKV3HMO0E=svZLoL7PTVHNzMkmyna6nXG_RTNNNLh5XjBhOeOQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFvwn5qoZXh0XSBSZTogW1BBVENIIHY0IDEvMl0gdmlydDogdGR4LWd1ZXN0OiBGaQ==?=
	=?UTF-8?B?eCB0aW1lb3V0IGRldGVjdGlvbiBpbiB3YWl0X2Zvcl9xdW90ZV9jb21wbGV0aW9uKCk=?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:09 -0800, Peter Fang wrote:
> This describes the problem by literally walking through the code and
> requires the reader to dive right into the source code. I wonder if this
> could be described more on a high level?

Yes. Is this better?

  The driver waits up to 30 seconds for a Quote. It returns the wrong
  result in two cases at the end of that wait:

  - The Quote is not ready after 30 seconds. The driver returns -EIO
    instead of -ETIMEDOUT. Before commit 0f409eaea53e ("virt: tdx-guest:
    Return error for GetQuote failures") it returned success with an
    empty Quote.

  - The Quote becomes ready during the last second. The driver returns
    -ETIMEDOUT and discards the Quote.

  The driver uses its loop counter to decide if the request timed out.
  Use the status of the request instead. If the request is still in
  flight when the wait ends, it timed out.
