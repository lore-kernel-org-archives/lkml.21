Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376680;
	b=zZUizcXA3K4HZrHqC14KAKSbwl74O9tWN7SvVq6c3rzVX+ep3eFQFKN2wrnd2PeSKESf
	 gC4HIpQEkJdu9w8NfO61rP/T/r/WMWH/NW1uhZcB+p9rZCEDafGmXRe6DbLMWIHz6tNhZ
	 y1k6H+XKAvxYqq8qlpchriklV8hHC3mvHXDFdLCxPtx4dTGjFQ66wuSa3Z7hUhvq7SHk7
	 jtXLFfmi/wkuRAWZUbFy2pcMiOcioxPHZAvK8g9m6eIe1DmJIoZiAemufSLLBb0Irj/BG
	 z5KFJhE3GUAHjBSmpeR3RI4730j4FIqhJE4N3CcN1ZEVUMftm9iXJnvMAaQtwvg5HXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
	b=TY1qFqN/zAJLo2FsBPU6n92nXl11gRJhc5qQkh765La1QCZqhYRAH9BLSgKPtPbTV05W
	 SHVL6M+6PV7w2N4zMoXADjeNhcBE9J/wX4YuiaHSwQjL/FhLchLn6oj25xZyUt8JCWhiL
	 lY17FWbKhE3D/lXexGGUBQoHpTM4xyz6ZuRkfXg/xP6wZksv4pTtkWWyM7DmNnza1sb4h
	 jRcS/tdkhMYrI9oI67bxXALz28f3H9TCcnnPKPlCKQl8hPLacFo3eEB1lZcMxAYdypVLG
	 LwjALyhXQk9FNJOPi90nn05hZ+WebzM+MwbYk3pTDwwXc1Iu2nMksEHihgJHCQsR7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G18CRXzR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6C4606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6C4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G18CRXzR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so5912375e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376672; x=1796981472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=G18CRXzRjspRDc0jzMWku4Ii8v8P67AR1qa+HQgSvI03FLDCtQAqWsffx6wbi0rpgL
         yFXkqRKT0U+ysEOMbG2KTlnV7uxhMc7i6uKtAcFGacJr24sv1K9LS04B1Rn50DA3jIVn
         hx4Hy26raBy+8ikQlc9uMm2WnR3+0szlyL1Cy5t8d7dQFWCSmKQ3x4ByorPqi4GTXGmU
         MoJtsguqpy1aEaCkGbQiIJ+MgkZtmyUqlbnOEuzP6dhKQbIwpgf0m1h2fa2kyeU5zxeQ
         LzVZhYp6VGLJcZi8JnPEBdLIw5/CcAjwYmSh9H+tajTuY0D4qShV49L392MUO9lsvejK
         ytxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376672; x=1796981472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=j4EW6d83L2QxjZC2dmS43P6Uj1YtObTUvyCEjMLiyN2b9t73FiJh3bex75d/UZvSET
         5ipo958AVbn6v0pEn9+9QmTXyQgB2toMxPnTCMC3+bfW8DK5urH90F8805t80bIO4e14
         n4nlMwXjQk2hwTP/ruNBFScY/ZC3ZRfo41+I/wdFLWqn+FBKizg+t+1B+Yh6D47gkmMO
         OAk+LmZ5dw+hUAFPfRtYiWNhV4logMmrXLrLgp99Oi3Mv//Kvd7ddOJkfGW/A5mX2H8u
         fwfBgKxBlM7B93kcy6AEiRl57wj1Y3uZDIjhc9YhtNEKopHGxgp0hKKBJ8oCUDJHVF2U
         2N3g==
X-Forwarded-Encrypted: i=1; AL+hErGhcWr8O6XVqDr30dFNZEje95+PQX1rG7okIjikzPJVnrrTpc2LwH58IyMj1aSQTEr49wBXAZ43dp9ovf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BEyH//4ZmLjdaMUiYiDb59cA/ZcmgASCEH8cSF0+xqNP+htkX
	nl6/dJ7gg8gt7K1Mq9Uf3Yp019fKgChT1xq8UbMxQ2paCCDtlhWN93HJ
X-Gm-Gg: AZFdTZfTCtVrn+B5y7QopGSCmkZeDsN+1mL2KyYdUVq8B4WVAoNlnLpSmAtwtyXOVl0
	OS+hGF7CT9USk/o5aJcGhvJIoUfTIfV3WSSmD2fsLdDiXAuPotVRBB7IRHPy6bbWNlXa9QDl7VZ
	pzck7+c2Z2rhDe6J1+wg0SdhOoyAtO8NJFbzo+hSLWllh3FQLoOn07SNJUjzpW9Mdim4KX9tApc
	BHFc5Vo9bzB1L3PibdXDh5/9Jl+OMYT68w3fxPpKtksTdKu+bfpGb5ayFLeMTpGNhKK67nWNZzW
	kzNlemMZwih4DROEYoaYGzL0yoiDXVuJGdYmfkZZ5BJ7AMw2txzSk/LRL2P50fENozvpd5hHR5f
	ZvcKKgGgqfgt+eE/59tvhSPay5ZDF5CpnUKQWCuaFXba+8n3g4b4z3LCNYh4IcI3PgLSp7zaEfH
	5+GaORQcVGQcGsa0OpjCwcFqD1hQVfLi7k6QHV/KtLxtg2Pe7zkyQHdT+AWRe86ov6Lnow4j6AQ
	y1iEfosBMHvZR9/vInC+avbyk8LNil6U0o68HFWlOJNHGYIPx4qPm6POi2w/2SBW7/cDb6SZ3X9
	mVbRYV1mDMa6aUYPDQ2nwvqOMLpQjeqVW3tmR/OKVvWIixWrjSoYlfg=
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr23786325e9.25.1796376672195;
        Fri, 04 Dec 2026 01:31:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm135537725e9.1.2026.12.04.01.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:31:11 -0800 (PST)
Message-ID: <f29dc862-c902-4da2-a2b0-34c7b51f3b1c@gmail.com>
Date: Fri, 4 Dec 2026 10:31:10 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
> present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
> PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
> the move.
> 
> It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
> marked soft-dirty.
> 
> Mark the moved zero page PTE soft-dirty as well.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
