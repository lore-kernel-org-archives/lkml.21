Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756351;
	b=OTNP0W4iwsWBlMqM7fqD0FKiSuSzsc0S+Z39tFezu9EOFnEiMb8ir17rW7Ng1aY1KCi0
	 JNYo3bJoL+VvPrn4brxrSvjdrTkN8/oJaEwS1nsrU/r5mwQQhmQMVjqUlctI8SOR8CZj0
	 KL6q/cQ3xuYGSfAV5jSg64FMhflV3AN1JWuh84q3nxij2rHgBHe3l9f0fJc1QeMbFrgmp
	 3wSGJQ+oWNJSPmz4YUA5BPx5lMYjo8fggfVyBuj/W5z0V59tq6iyIlFVGF/cVQgDHmq9c
	 MEY/YFYvXAdbc1+4F5kTmSF5IZNssYMVoGbTNikkDolF8C4CaE6Yzarb/dE4OlNK55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
	b=VgNYxkRkrcg4SkaM7belU7OqFrimiZMXAidg/feNvF3SvRg/OE9Qs95X00vaqGGFQXsC
	 vkIhm+c37ync6ydlHUsJtdZ9lm487vMjZBKmUUVNZ72Owv9cuEuLl6AqUhGNk4TE5ac9y
	 ORa4cka4jSe9aAxi+XzFj5HoIz/mS/RWGjjGd9PupoDKVNjCHY1SNXnhjAsnWCQPBZXFO
	 i9m7lUSY8CDSbVVTzPNy6NCLgcJV58wiQIj3GJtLysrxB7EuswHqoBZSK5qsxJRAlQmoT
	 vYmV9h1uAwak4fqHLSqQyinhJRTDoZ8otaZDxOISf6EI3HuGQGKSH3mUhais1hD4cgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14AE606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so6654591eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756350; x=1798361150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=ziNFkwquXdqMRUuRzcNRk40MS4TzM16MPc+Ywpm2oUdZoNaBL1mA35j8SbHqTZeU0g
         P5GGWNLcKH8VFbD3Tasc9g6JJ1Ephbf4aW3Y2qxMPbRYmLhl/KAJgctI4y7UQc7mQ1OL
         YR1fKA1E9HTkA9/5AHQ/YG1x8weqKyhsL8HgRFMaLccD84DeF+96sYaRlChYQ2LedENI
         qKTbEjs+rJqpRm7bHJEaIcz0Q1ZydrcOz2ow1Ne48TST3IFNm7ax7PKaSfCWq0al9in7
         UV5Y556e3IqbkyAofTcSTvwXe5YSFTAyyf2T9nlszC5ri0Xtbip626KZZDDcSUUidFE0
         yU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756350; x=1798361150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=Zs1s7gknaQ/4uZasPy1q466kchfTbAA3BFUopzFejer/2ktezJApNWjUTW5I4srWv/
         7nohNYcLz7ouDJwbsfXVqGOkmLbP4FcCol9Qaps7BCttTf4TQiwy/uod6Ub5UAas3CBW
         5cSQwTiqnhzXeabXUTdbIGSfzUGivtfHgrpy9oey9rkuv2i9QylU2sWEtBtEYSjN+g/C
         NgBugKbCrIbEbIVV9bMF3rdveBmX4W4PxGEKRB585+hiDwUr3tdB6+jJecrVocQTe2j5
         ZMvbv0BGbNWwzvWbnivmPOprT341gNAsRXfz6hkaHl5+t3Df1TU1rYuEMsusmjaOWu7Z
         gt1g==
X-Forwarded-Encrypted: i=1; AL+hErFViwi8WfVk3N7g2oFTgeQ0jcknxVImmR14+qo52P4BIbwvX0VDQw//FiMMHfiL7D7U3VzCA19V/tJDiA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWQiVpb+VmCu/Kl1y6N+qduEc/Z0cg3GfLQGPPOWV7MvfDb+Uu
	YBM0zx6VvoZmlJjnlETOVlYrSfdVkFEtzfEUzxPLpfviLoWL5TUNDqjH
X-Gm-Gg: AZFdTZeRd0BJVpEcCSjAaueoqlqD3dS221Kck9QeiisUtew5t8sK1/pR683Ru2nJbpm
	V9sRM7z0Z8VjKapkmB44T+cXdHMLuPc5PaRU98c+gFVs8XKGd/aSnIwN84wboYsn2xgVfaM8rsO
	0r9h90LYDeM1TTrGeD6ThnEkgnsRpKdWokNfPeph3PIA5Ct/asNYk9UVXrEsj/n/TBVBV3121Tt
	mtftOsxtc790bXMAbPc1KRbCnRXbRDRHgTeb51csRlt9SuPQ4tZEKvBoWgtH62LzJFp2iNzY5bx
	fXBIX29s5FoZElBpAab0GREMHcGr2GG9wXWu7VzS0KFBAyExVahkemvCbfZnF6FAQGezWo8TOks
	t7ralmGkJnNYM5LIoGdKrZyN1qA18xYmTHqJw8st0TlGD+L2wI3KaVTgHJ+muMy8fiowydyFyQW
	9AxC4h7Hs4SEPtetWk9AxLRtZ96rmNG7J1gZpwt2QYH7BEBs+V5o/81/at4WSn8LtNZhMTcA4Kw
	DL8KA6jD7Jxa5kzrIuMg6vaMsCvi+HugF7yrUcGCPatU778nLawPhtVLQVazrcEdir07FA25XZX
	ofcyvVdR1LqkgEsfz3AjPslE6gYPmZfdfd9wnAgjMIAt3+Bpo1HF45CMRtUBbX4/FSEzBp7b9xJ
	BUqA=
X-Received: by 2002:a05:7300:1496:b0:387:6822:49c with SMTP id 5a478bee46e88-38a9a4c7798mr6228995eec.31.1797756349581;
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm13944976eec.13.2026.12.20.00.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: shawn.lin@rock-chips.com
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sun, 20 Dec 2026 14:15:32 +0530
Message-Id: <20261220084532.5637-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
References: <20261219092008.18685-1-prachodaysutar7@gmail.com> <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Shawn,

On 12/19/26 18:13, Shawn Lin wrote:
> The reason dw_mci_prep_stop_abort() prepares a stop command even for
> non-multiple-block data commands (single-block read/write, tuning,
> GEN_CMD, etc.) is a controller workaround, not a strict SD/eMMC protocol
> requirement.  On the dw mmc IP, after a data error the controller
> may not generate the Data Transfer Over (DTO) interrupt if there is data
> left in the FIFO/data path; issuing a stop/abort command with
> SDMMC_CMD_STOP flushes the data path and guarantees the transfer can be
> completed and cleaned up.
>
> Given that this is already a controller-level workaround rather than
> protocol-mandated behavior, why not prepare a CMD12 stop for all
> non-CMD53 data commands in dw_mci_prep_stop_abort()?  That keeps
> stop_cmdr non-zero for every data command (so we never send CMD0),
> leaves the state machine in dw_mci_work_func() untouched, and only
> requires changing dw_mci_prep_stop_abort() to default to CMD12 instead
> of returning 0.  It is also consistent with the existing handling of
> single-block READ/WRITE, tuning and MMC_GEN_CMD.
>
> What do you think about it?

Thanks for the review and the explanation. I agree, that is the better
fix: it is smaller, it leaves the state machine alone, and it still
flushes the data path after a data error, which my version skipped for
these commands.

If the card has already gone back to the transfer state, it may reject
the CMD12, but that can already happen after a failed single-block read,
and the stop command's error is not reported there, so I don't see a
problem with it.

I'll send a v2 that makes CMD12 the default in dw_mci_prep_stop_abort(),
with a Suggested-by tag for you.

Thanks,
Prachoday
