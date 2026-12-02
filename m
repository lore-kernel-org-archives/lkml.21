Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186849;
	b=hSBmkQo01CAQCrswueHQKHjizgzE/PbUO/9OLCF1kd6GaO2E+xOm22tBU8scaJKMNU4U
	 Tvbv9xAfaRoPibXSRhk9Iva1mBIqVvPfUmdmwWFJZKMY5eAt+zF/lbSX3ZQStS92Y+qi2
	 0SSgkbfWt9Pn6LCrMJqY0I0FrLaby+5WiRwGyZz0KwZOK/fkjrtASE0eE2LLHkPy9lBnH
	 lJ/dyj8Ffg+aC1Rlk2PfOUgOxQoRRP46Pfx/RbC3qkuDVHr8/qdZKLwBkbQ/HmZNNi2yU
	 RnCOi/pmpze98GPWFn8vn1waJCEK/Eo9c3MJh1cvD/xxGi15rT0pbitJJIVdR14hVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
	b=hVybBGB7k+vDUggYq5QgV+78EwpwfR2YcXgukzagJlvj97rIgMOIrAeeZthO614YYw73
	 Fi9wCwjrYUR6Ddg2L5DtcBeBf148ClI2CRwkQQ4qeAUIY8VGP4wsA5Nw5Hn6973e0Rb2A
	 mFQFEWUocjGgBGHTjp3UqZ8HAx1hcT4lpdm8WfZmXdGuGC0UmvtFe3SI04mZ8yLnlnojp
	 wQhUHJO9QeowFdJoq3wxTny54Vl9/4fu8o8MJuwACQT8lMsIuFKFTgGoLV9cGuJu3RVpX
	 sVaM5oY5iIS3UbvzHmZKD6e9E8Rem25N+PfPMBmmF1Kdku64NEz87ePDDLZk9+j7z4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jZeSinqG;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5624606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5624606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jZeSinqG
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89f84753b43so10022939b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186848; x=1796791648; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=jZeSinqGCSPFiizBHeWfoqvuSIWAIlLZaSWKULCv08DM9JdvKju3oG830NMN3mL7oH
         LNDg8zczEmUhBJ44NBI2k/Fgf+aqw8E9N2MA0Ee8iFBJXK3ievhetcC4F9MUD3F69e0a
         UPolgJq/e8tIzQkuFHkuWvJjLNhdR/BwfuvAb+bH6vKDQSByE5ZcyMCVEeKjZErkUAy+
         jMD3e4qjE/JqySWuS+9xiDiUwCbV6xVqFIsLLEM5j/Ojgpx/IIqkpOTGnEfI7zWxtTS8
         095VgyiPXDj90vdVLq2jt1zXc1boSmaXiNS0+5+Uviwb+KX2ev/VMqBgNTwddIm5sTEz
         Fq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186848; x=1796791648;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=lUMGs4UBCMGswUXAgimDVUT+clZ/jI/sWa7kQysS/wSY55CTxZpDuKxZsfWx8711GC
         Ed/ERPS3pBRuAq8YLCoAy9Ee4INvC9bWR3BxubCFOwORJfNTy8o1/D6XTUCkRSTAeLzl
         r/BGeZFA+pqIzb7m7V7Fz1Dnj4ITg5LxTw64erw2ElupfXXaDPcHcyyvOUmAy1UUL1dd
         Jm+RSIaxWMdmTVjiNI4QCjtMdW4OYfMs9NI4DN/kTYX/cpq8SNVK5cHjFmi7Ed/eCod8
         rGvQTLsJ48rlQxGaPn8lADHNNEgs3vj5sVNOs8BHUXBSbyNdyy5M/9LHxq3WxhUlAk4N
         OxAQ==
X-Forwarded-Encrypted: i=1; AL+hErHms1N4GUhTBNqkjQgUlJaLNZdaCpjdpU5jyylRCQzA6lInVBmdc0ldzka1Ym6p/k3dmZiwSwkA4pLoU78=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N9AcTTH3LGxic0v+zi1408jWsNGJ6Ms82SdeeyKh2vwQfTBMy
	Yh1MUYix5rct8fkbe4FDtrJMLoHBvKTxSlvYw8ACvQeTdKuP0Xou5FFv1NVbScq6yDBaWfI2ngH
	Y48WYF8Fxy43DQKLeh+07Sg==
X-Received: from pgdd5.prod.google.com ([2002:a63:1d05:0:b0:cdb:50d8:3e07])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3983:b0:3f8:9fb1:211d with SMTP id adf61e73a8af0-4014e6576d2mr40729389637.91.1796186847740;
 Tue, 01 Dec 2026 20:47:27 -0800 (PST)
Date: Wed,  2 Dec 2026 04:47:25 +0000
In-Reply-To: <aw5YY-eCSn94l3QW@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261030121700.260975-1-jenhaochen@google.com>
 <auwR7gnuLsF0lpmG@google.com> <20261105103947.7521-1-jenhaochen@google.com>
 <auxjJapQ4j8518aH@google.com> <20261106011233.3270937-1-jenhaochen@google.com>
 <aw5YY-eCSn94l3QW@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202044725.2609216-1-jenhaochen@google.com>
Subject: Re: [PATCH] mm/zsmalloc: inline obj_malloc() and obj_free()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"

On (26/12/01 14:18), Sergey Senozhatsky wrote:
> So I think we stabilized all the zsmalloc patches, should be in
> linux-next by now.

Thanks for the ping! I rebased onto next-20261201 and posted v2 as a
2-patch series here:

  https://lore.kernel.org/r/20261202043911.2556266-1-jenhaochen@google.com/

Best,
Jenhao
