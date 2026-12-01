Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146639;
	b=pnZoSJARb718+n0PAUSfBrL0104antMhHh5YXxOdyZmP7bg20bXc4ewV9fwbkiHTWstm
	 lcyPsMVdz9fEtue/g1n5W3pS0QoTTzBFKk6kvrwjbJEuKbYDRRov6xNrfTb4yVZiV6wSC
	 yX6sLM8yvlon9Plgo1vLFP09LeuyOCcvv828ttNODH0fyTuqcTmpRiG3HUm8DiX5y3DKG
	 hfFyI/Mhvfx2MMlDTwi/DVKvZHPKNs7UggYcSBDiJZRPzaLspPNTpJcw5OmwHiop52MRM
	 WW910yOBsxXM2E5/5GLDCUOTA1w86A01Dn+ceCP7pwlP1XUrkX7SQQko7FRiuiOMyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
	b=i+BlXk6+H6+prZWNNX+tguQ6mslsl6/OSio5lKuqEhTO+tYu9wpMt1cZTYD/LgCAhSJV
	 53zpS5YvUDThl0r3NEfVsDLWjTKlpKZ1WNPnm/sg7A85QHb8gUcp/4kjzKF37JZuZoOgn
	 qoaVjw5r7rze2sOYoQ3NPuwRYitF5d6dsVFccERC2uDE3pNm+uLJt3mXqtw9tfYLuoUj4
	 27lm9rGHoXAzr+/HPZrCT8aZUMUqr1ru5IYb078wynEobs0XXWPuBrNFoWgfAWqoe8pGR
	 6Why97vfD9cmO6tPccLNKaOOwFbAKNNhkydloXsBSS5bbk80afRfobn6kNTAYzi0GqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgqTa00f;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC5C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgqTa00f
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbedcdafso3471041c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146638; x=1796751438; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=ZgqTa00ftSteLPRegVsiR7VWfoWzYyOB5bb1crgDLwTASZXSz0xnMv0UOZ+LNU3XMU
         bFpTEjuAS1aoS4geWyHlFiBYsbJjuIlrfo/mSHC49sd/Tst0M3kGZfYMULSwP1NdwDVl
         GZWzx17MXrOkSOpIInTUcs17kt2DfslnQ5Pl+1CmJ0EOg2FCW5ltmGU3PDB2nsJA26UJ
         rkTriFTvxV6mXvOtqFaTNjmAI6JM+WnmSO9rnIDvEW3XDbqPJMO7eeW3BkrVvWeFNH0q
         lBYLL0kqHmrXHdS5IL3fTCMnp4UOkuDFnuDVCt6Uu0Z5fU2hU7TBDwjSrD8J407YyEZI
         c++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146638; x=1796751438;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=0x2h7UYdbE9RSdvoiZhp638jwzpl5+uTqmd7wfxB+T1u2IH30hbFNLfGNk+aNlSnq3
         /wiSd1YfcOSDGJbz9CnMzOvln4CVXn1G5lNObxbVq4GtbXIPmrr4v7dT+sa2s7zJmvrX
         EaOWlHtQKs5FzlDg5xF/CPLsrO/slfZG58itU3y9IqDkUZt6kidm6dq9XD7L+fyqE6uF
         iwNqWTIFdNw8k/oKv74DpgI2OLWxBa3HmEMPOGCZMwEdVgYDPQ8zfUKjOeZ6/UQ226kH
         S8KFQvf2APx4N8fvNqbYbKJNKkWdGsKhnu3CD30/LgZri7+nqA9yVucThi5EwOTsEo/Y
         wg9w==
X-Forwarded-Encrypted: i=1; AL+hErHO4HA4h+O/tkKY6aSBJBlqvQpqZYsgtGRv8Sjs7HqorX6heKfvXMOgHSdBYsdB5hUMDQfw2ixt4JMqiDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hwsWgVhWAIvF+spzbMbXI40TllZcgHxNNXuy6U6zphTwy2m74
	e75eSJzBMUXJAvzibEPyo8nQBzXKBAU+2FPkDd08Ij7OnFPUXw0E/fSmSylKGXVBnaV2s0onp92
	nw/qJxq4hUg==
X-Received: from dldyr19-n1.prod.google.com ([2002:a05:701b:4513:10b0:1b2:375c:827])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f12:b0:1b5:b713:5e09
 with SMTP id a92af1059eb24-1b5b7135fccmr5028194c88.26.1796146637733; Tue, 01
 Dec 2026 09:37:17 -0800 (PST)
Date: Tue,  1 Dec 2026 09:37:16 -0800
In-Reply-To: <179591373694.3135.13755573347057829013@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125004231.1007868-1-irogers@google.com> <179591373694.3135.13755573347057829013@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173716.1421652-1-irogers@google.com>
Subject: Re: [PATCH net-next v3] tg3: Avoid writing uninitialized MII_CTRL1000
 in tg3_phy_reset_5703_4_5()
From: Ian Rogers <irogers@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: pavan.chebbi@broadcom.com, michael.chan@broadcom.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, elkin@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 12:55 AM <netdev-bot+sashiko@kernel.org> wrote:
>
> [Severity: Medium]
> Can this still write 0 to MII_CTRL1000 when phy9_orig_set is true?
>
> Once phy9_orig_set is set it stays set. But every pass of the retry loop
> reads MII_CTRL1000 straight into phy9_orig. __tg3_readphy() clears the
> output before the MDIO transaction and only fills it in on success:

Good catch -- __tg3_readphy() clears *val before the MDIO read, so a
later timeout would overwrite phy9_orig with 0.

Since this is 20-year-old BCM5703/5704/5705 PHY reset code that I don't
have hardware to test, and it has already taken three revisions without
a clean fix, I'm going to drop this patch rather than add further churn.

Thanks,
Ian

pw-bot: cr
