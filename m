Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637864;
	b=BbX4t0EpGKvOarclaxgjGTAcCqFpXqrvFZjyroQlvxsYFjR+enpNP1/18dW5jxMjVcAE
	 dCW9qXCqaYRuMMDG8Ka2Ui3462bAjKXBIkFuT+IVhOrPJfshPAaPy0aRuwAxr/Fvj/Lj1
	 S6XAtExDB8sBmroXvFzwOnYYlv1RROgqk6xm1bQYY+Uj0c8ITpJMDpthvitGPBzM/EJQS
	 if8lREED7MrW/snyY0YXkUlkVxvBLDJ2r2GET/uFEEng3eM13nrPuPgSp2+NA5P6/I+wO
	 fQFtiEXQLKXoW3c7QH1/Of+tMh5pyWs9TN0lduUuquTC6X+aLkdKdZ4w86m/EOG3Row==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
	b=4Yobx8Ri2YG44rcAJ795/vLG+Qx53bxrH1JYvHfCKpC+tBg6sRWT6sBK7b1FfPYlee5P
	 WEG4nnbg+r0giVUbR6Pk6rkXA6ipbZ4ZmeSoK/zI9mf0r4nglbQsZuS9OIXjWHFuLrHOg
	 crt5tbSXxHmE/aFk9tmzjeJZbdA9ZJ5GTPMHqxgVkn0ZkH2/Iza5OFzqYHqoEqSX+TYQC
	 wwwA+FruWKlK3+G3ydgxMXCK8jRBfxDcwb27vfnTR7j42BvkrGMsw1WWkG+w7EXxwM3Ge
	 DW+9gNQNK+lLud2vdwm9IinZUrBNyS5oS1Z3lIKBBHoMSrvSYWF08cK5f4FLhPB/KLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CF4606A69C
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CF4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc95so4552853c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637863; x=1799242663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=UG4YrdVNmU8Grhao40YLYTTWSnbo7znbN6ZIixiTBr7t8T/XVzMH7bOx6zwVvErEu2
         itKUiwmWWJVFIxvYC5FJ5bc16lebnYOM247Ila4zuOlcbRA7fQVaQU4KkjiG5pPZrN6k
         shKZEP1AuINlVXmKeV4qLTkMFaIbJ6WbYmulDdOIwOOi3TBQVMpodlpyT6SUfowUl8D0
         4Ly0I1LIwCl+urwokMaWYoDNziPJFx43I4XTI1NVeio6gEPPEn8gHkua94M3HMLn7Iw/
         SWxSkPndvMtWjmy/hPpd9gNbHEKE62E5Xv0F/rHh6FoOCN+GPULELR5Kabaw/jjUsLYF
         lauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637863; x=1799242663;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=Ixog+UMdqwCsCuUWoETNFvefzXZNZmAXww4ANy+XVbGx7pXgZnZokC6GsflWlElBUZ
         W730KVxRRwoFzzhJZ3/mNwQG0psD3IiyZtNY9oAeou8bwvG1ZK0Z46wbnLfdauPzQG7U
         DIjFCzjuZz0bdDXJP5VC/aC6pdLr0YH3ok1ivVYiPO0fD0eWOr1+qU0dzNf5BjMmxRc4
         msSxvNU5EllNNwiurpwqTx+2YTKPgmB4paEyGo3bsCY8iERhQR4LJVAtnYufJ3o56IPl
         SGdK8g/HQOjGUp1eYib7s/Yw8onMmRxFCdTMCFMUb7dlHpLe0+alF84oNbuhXaLHyMR0
         soIA==
X-Forwarded-Encrypted: i=1; AL+hErE36dDEoQ32scGopVkc+rYWkJGDI0f24zFX6heK06uYGAYnG/3azkcd/BRfIhvuam8JiwZNssfSHIUStsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHILXBkmpS7C52p6mVXkJHSfKAhMl24eR3hUFXk3RefqJ4i4YS
	w0BiLkn2cZ5fNGZH80cvvJK1+IYg7+/+G4sokNqw9QG6VQyo8T+g2n7NJRAYVIlUiWw=
X-Gm-Gg: AZFdTZfQCGjo1gOGbnAH5fs4FaeIeARiFnC+hxPYBBXcrzqAi7XBPhsMNRuVO+fMurW
	aCdpLdVA74sTdhWAM0zOMm56fRaNbwttc+7TEKrWeHb8pyNxBP/GTShVzDD6Y6KU0jIdv6lWPGK
	lD2LU+GaXEc6yukTGCgC87n6TRQU1pzGwfLKc7nEO4QtI6jH3SipDdH+nN6ezBh37RoKN+eUS2H
	sntb1PSqNzvJjoZ+jvQEmshopmIsdFwkt69bYn14JfrSjqlbS1ygxwUKOmX+AzsAnI40bZK6ZvC
	LdZuck6TqlYUIS6X+u36r669FElaN2qAlmLiptwH7e0JMT1ThGl8UmIPczQn8FrpAOQwd0lPbSC
	H6EQ+vCfNw1nAjCeeigKXb+H/XziT9I3zb4qoF2x8wglHnaJC4qhBCrivj619Zf9tF9eAEUyHq6
	JR5NaZCiC/4tfYVxuQ3IWLlc51wvjhaDi0IuQgGAaHQEsc7JhbbGecVxSoKCjnAB0UPS52PNXYZ
	3JuyzkUEVS/aawFo0Ac8mun7x13DOvBFO04J9h9KwQ+3I0k7C/te2AAsJC1YcaUGGa6f/T9Jza7
	KgTqB3YDyq5rbWoqTSXBij+TTyWWdCufdDxpjNetBi7AQl3nig6aF9/AtgFjuO2+ICL8X1MrybZ
	mEmYivPH9SMTHkxahfOw2jkRAlicFPr1NWXV4bkInTjvNxCnFiq+jExlviPRGD21DxhquwG0+
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr27609521c88.3.1798637862753;
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm98735641c88.14.2026.12.30.05.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bin Luo <luob87709@gmail.com>
Cc: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
References: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
Subject: Re: [PATCH v2] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
Message-Id: <179863786193.30787.3263716314845426966.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:41 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 26 Dec 2026 18:50:35 +0800, Bin Luo wrote:
> Each page tracked in a memory-backed null_blk device's cache and data
> xarrays is a single order-0 page (PAGE_SIZE). Since commit 47dd67532303
> ("block/bdev: lift block size restrictions to 64k") allows logical block
> sizes up to 64K when CONFIG_TRANSPARENT_HUGEPAGE is enabled, dev->blocksize
> can exceed PAGE_SIZE.
> 
> While copy_to_nullb() and copy_from_nullb() clamp each chunk to PAGE_SIZE
> via null_block_span(), two paths still assume dev->blocksize <= PAGE_SIZE:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: clamp cache flush and discard chunks to PAGE_SIZE
      commit: 29979962f7b2a6cfeb7bcfc13f2b9cadbc8d8b88

Best regards,
-- 
Jens Axboe



