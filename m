Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612221;
	b=qYFYCEZM34mi5y+CfYwZVAFBYERh58xkcTkFyScAQOG5pyFR6E4U+ecwzHrWIrvioIWG
	 28Q/9donVGXr7iPGYYvTd7L1nTUQ/WpPOhsQ2Ffl/vGkVtxAdUiCEBLFzf5UcSFRaqprA
	 DClkiwz0r8W9dP5UU/egMgm4l4OF35FNoNQT34uJFpahXS7UEdnqnELOa5s3ltJheIJeZ
	 /oRM7oE97go3qKcFaWnSF4X/G9pQ6E2w9XQnDOSO5p+us+sfgQ/oO1J87Vm4CMfHIRJab
	 VXa98+1INdy3e5oZy8k/R4VkUx1yE6hyLZFB9jOWc6DHr+fCJZhO8lEVw1PaMZVnA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612221;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
	b=mC1ApXiCoKBEZ0q8SMOy3HO35G2HPkQx62zEdE3jdbSYEjw5g8UUm0f05IFCn0KH9mCP
	 zXZ9oOid7ZYiOFkX4AqYjICjDiJSFh746kOGTZ46mL+1YLDwbtx1k0YwbEZH2pK2fRB5v
	 sqipLnBdXuVBK7b7FlqO0a7z2XnHO4ImoBjWyF9Prpb8k4cZ7FsNzCdcOXwRe/1ToXnLR
	 KTvLBUuizGIZRBshe1J62jhMP4BJaTwfhEupyP6e9grSAnNxrPG9zQkLvjoB70hPd+OLP
	 PgE3fvhawLodPEpuugEg6Ewe2Nn0woTRYLEnS/sCuZtTZMv1UbWaf+ksC5dGmnlPFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jakejoyner.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2FF606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jakejoyner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d822a548so205321eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:57:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612220; x=1797217020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
        b=c7fnxazo8jQmM2nJG/iwWP6KXLXHkYhfSyHOV2qU895A3lO0nW1Lbqs8szSbQctKGE
         ZDC1H0WhZ3Z4xlj9kgobk2bkNB2bLfSqPVA5AAinO0YuxVbTypYtV/d5Zw6Q1Z//nSmS
         wPT+5qwgKyblsc15y5fuARO2NmOZxVALCpKp9qde3hT6nHWTguTiVmBjYpkxz0PnUNXm
         N3qrgVhGNJt/23KYZz172mK/M4JnbFFp/hss8Uh/AAsDrnCieMj9BPZpYEoOe3dAsvu7
         28MW1VSlREePwQF0o+qFm9cNMzW87yddKJ23Aw+Mr7mUx1vDhyrk4z6a+qbh+weYeaPx
         B90Q==
X-Forwarded-Encrypted: i=1; AL+hErFx3qghyk+hz+VsLiW5gA+vNTWpFf3Y+2gK8aSIHIL6Y3J9FrKG7rC8rkK/QnRUJUijVjS6i03U5V3gpg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiQrY6/tDH8sqbxh7WoJLMgKlqk4Q3FbBZe1F07XUOPurZjsva
	MPCCq33pssjh1DPfdnpzcgOfKFQKxbz1ilVjs8ZXewhB3Mg773lj/3VG
X-Gm-Gg: AZFdTZeUz/VXm5s0+t2Bmqk+CVYL7eyh0ZcjRbsz5reYkck2tOYq/OCfjnmxgn0dgLn
	gk3rJTYGgDvd0PwIXWprmIoMyts6y1G36LnllUBdQzPZ+HdU9lBac3Bur61hUNkW1B+MQJngd1O
	MfumTr1rTRWzqQxqjkfSy6S4t7RG7XnOFJUFhmMllhgDglO9Qz3rGZ++Mnlkl5TQyRwQfhwpQZr
	1XoWIebJDSRjGhNUN/pMoMt3VM/0fsUNyxGFoPPZTxHY4HYI9pGkaKmCvt+rmHLgZ1501+O6uLh
	y+QuIbA7WPSTtHy+XF9hG+cLiTv2PgSpyM+DhB5xqTx7tanpazNCgKqNdwZwRS1kuy69VRcdkjW
	MvLRWb+9f25HPmUw5L10f0FXGtlPzR6VnIr/ZWXcgfzyqCSlh6ulRvTk7HWQhQFFddIuhQLl1gg
	BkyXfj07fzHz4m1cmJZw4tANr+Z2pZYr/CKycDPYwIaHGOu37tMh90Bk/E+znr+eDb8rLb0wGzV
	GSzt5zxwy8YFdLCu8DGvWDqiKnMDpqQ7dmMBBDO55pFC+eyo3M/5PaATyco2G3LUNAmQ1vLvpL0
	s55onfUs474ZIUomiVSIqIpOzkQeoF4n3aGRvuTSHtYbFXWsorxJ7ZE4mg==
X-Received: by 2002:a05:693c:41c2:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-387606e248bmr10897988eec.1.1796612220467;
        Sun, 06 Dec 2026 18:57:00 -0800 (PST)
Received: from localhost ([47.156.153.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm40544464eec.19.2026.12.06.18.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:56:59 -0800 (PST)
From: Jake Joyner <jake@jakejoyner.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 syzbot+3f8f5b65af8de862dcec@syzkaller.appspotmail.com,
 stable@vger.kernel.org, Jake Joyner <jake@jakejoyner.com>
Subject: Re: [PATCH v2] dm-verity: fix shift-out-of-bounds and overflow in
 hash level sizes
Date: Sun, 06 Dec 2026 18:56:58 -0800
Message-ID: <20261206185658.83253.reply-1-jake@jakejoyner.com>
In-Reply-To: <20261129233042.GD2118@sol>
References: <20261123210544.196717-1-jake@jakejoyner.com>
 <20261129233042.GD2118@sol>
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
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026 at 03:30:42PM -0800, Eric Biggers wrote:
> The commit message is awfully verbose, but this looks correct.  It would
> be a bit simpler to write it as the following, though:
>
>     s = (verity_position_at_level(v, v->data_blocks - 1, i) >>
>         v->hash_per_block_bits) + 1;

Thanks. Mikulas had already applied v2, so I sent this as a follow-up on
top of for-next:

https://lore.kernel.org/r/20261207024157.75198-1-jake@jakejoyner.com
