Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387075;
	b=2bLup1/8lP6tnmFNtgB6jQLmjK9mCJJe3suqdD2tHsknUb/IPdt7m2QwhWAMcWijW3MW
	 ewyr+c9N24roX0o3NSkL6a6vNrb37mCJYD5t+C3wivFbZ0Bn77irgkG4Nbznf0qvrVDAS
	 jZVy28q5I/pShHY1uAkZoeZFc3Ao4s7T5QQtEA0m2Ssxdv+USNkma2NAumM6f6blXe7GL
	 DZCVniY9L9j5K9Vo2p56DpKlNP3Cznv3E6aFB0vx0gzEUXihf0Ey5N6cUCtpeGZTZJepE
	 dthZXkadBlR6HgC/fatASj/pHQAgjlGOHquvRR1zfTWeEt8z+k26ZsczkJTOwP3aaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
	b=A4c3/Ch2oIVJcdX+2zNe4NiBRhwm6QEbueSuqhj3eE/Pm07dXIFXfy44IQBo89NMx2AQ
	 fUYloKx6PQgf3qbLVc7THZVsjtED7841ltMZlG2DT6xVz3H/gY419yZv72KPPIzm7MVoD
	 ZBuFXxYsktb8Yp56gXnJO/xTe7mNkUoaKXY5jbsnAOrqinllC9pkeMLpZUybIuh7AsKZd
	 q14+07n2BLdorMx1nfjeUkOagLXXD+NRWSaehe7fsbyf7aSCKErY0wI/LhHuAktOAnnFG
	 7FdJPzAFPs3Rdos/IMnBcEXzQswBJTYabVH7QcEOs8CivRMRye+PbMP+MSp2F5JMEZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DD7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso768469a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797387073; x=1797991873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=KirMXxGa2omIIgKAS610at0x2uU522UpCquGC+c6fiP7MIPxzkwipIXDV2LP0DwRwe
         Y+ekEr5vRmamXLNyx7jIlSx21vbXhXIHZy5Wy9VVWfK9RlahVJngcOqiP5fufDbtz1BF
         3l2WZ0nY2MKamrjB6Scfsn0E9C5cJr6Tfil3YGzYaX3+YVI6F7e4N/NDIi7vgUypSnn2
         UiT9N2qER+SCa/oR9RANGHsb2B2Ut24YHldVTCJXUBJj/GWaqxkPBLn3RdTBGNCs4t+O
         yDVbGj9IcZO8msIsV+RKfR4a+sEDX9KoKGqT6UnwOlHfHiBCqR6TfQ8UaqD29IfU5bUm
         K7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387073; x=1797991873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=aK3fuXaC22e7QyMZtwymUl7VJbLgC12qREXlZT7vRojMFX7Js3N2bUMnul7AMRdhAn
         WAtV6pr+7U8/invxUmP43jsJrjwCWILzD3r51aM/oTT1wE4VO1FQOHPxxC4VTMw91izt
         aHpl0GJv8Gc4l6vrfksVlI53QE8SZf8lsrYeCM51pFKwx6p28ceO8ZOnKRgekOePA7km
         N5B8eJX+vRQyGRxg0jplr1ZqDZcNz+8yqN6yxXxxmT3OxcNHsgFQKsUq8X6oi8HUCXAw
         0kzyTqH10vBNWrBtDOJguDJYgWFN3K9QqhpDQLDBIB+UQzwdxCn5EBAl1a3BPD4SKBVj
         5fnw==
X-Forwarded-Encrypted: i=1; AL+hErFeKK2ypzTq66lhkY4kChO16MCItZK9uiS5xDmDDokATVhIJjMQxhhkBkaR9sGsg0FQF3An8qAUFlE+Fdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjeQfnj3Yhrcf3Nf38cQ/iw9KgV1n+4YIMd/9IV8dlwq8pAE2W
	Qw167gfmeYzOr+PrdaVGzMx2BMoh5En9s4F9C9pladwOoZ4wrbseIcW5/aII4GQsWrliA7/f0Vi
	byC8Pnw8=
X-Gm-Gg: AZFdTZc1mOBjC/WnkXbC+Yszf4Qqlqpjmz7zCbihbLMCHgQwnAIW5m1/Kgt07VB5rKB
	I8ih9PzlaX+Ns4yQXJXS7HOlil3A0c6BepXlqG9wT2l1D2QM5xUNfWj5WNoJmDOb+xfD0SoJOod
	+jzE3SqQIG/f1M3K49lI+07Mc64GpIUnjj55zbvcVeYkeas5C5WVBenHBv1jbOww7EutHyVU5ae
	huru7RhYrIPjbI5JIQ1wq9h5nwFFXrN6/md1iborTsf4onDuYnFEbXpoToMcM0IaDYr5fWbgSms
	kT5don4T1ZyGgNgIGEi3nlnubm8k91MmcyuXJNlJQGcMVqNMNZXgfQ6tSw7oSfCNqi4zv/87Mfy
	yWfxmq0Z8y7GI7Xcc4tW2LuirxLQnSjgR+AsQifgqEZPw0QOlYB8bOo7PQakR++A29U07yRt9TT
	uEsIXPjPPHYING0sWhbStEj7gq4ibnzMZpznsU7zeT7BbJ2vvwrtMVyYPE0kw5xUch/8T8rgynQ
	mAd9nPRnikLYrlJZjoY7Re/MyFiW/H//V3KQTsO4DMI++fV/MLrdUidjNqw8e97JhoO6affYuGL
	mf1mFHTKXchyz2IcX1SDLcDKJikQIvufpmdY3K2TFDA/SmOodqZ+nfLBoVYWR7sqckMbC5uY4Up
	dNjULDWq+ZEqLO88pjbPW3TS4/4hWI290Ym8SFnzPHhBFBFGze45SaCrButxdF2MD8FI5sQ==
X-Received: by 2002:a17:90b:2709:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b94ca1508amr450658a91.49.1797387072553;
        Tue, 15 Dec 2026 18:11:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm6889913a91.2.2026.12.15.18.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:11:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
References: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
Subject: Re: [PATCH v4] io_uring: add support for copy_file_range
Message-Id: <179738707153.229277.16793728288773354883.b4-ty@b4>
Date: Tue, 15 Dec 2026 19:11:11 -0700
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

On Wed, 16 Dec 2026 01:06:22 +0100, Henrik Ma Johansson wrote:
> copy_file_range(2) lets the filesystem decide how to copy: XFS, Btrfs and
> OCFS2 share extents instead of copying data (reflink), and NFS, CIFS and
> Ceph can have the server copy without data crossing the network. Neither
> is reachable through io_uring today. IORING_OP_SPLICE requires one end to
> be a pipe, so the only io_uring alternative is two linked splices through
> a pipe, which always copies bytes.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring: add support for copy_file_range
      commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730

Best regards,
-- 
Jens Axboe



