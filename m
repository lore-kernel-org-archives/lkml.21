Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711255;
	b=sCrGxaKPSB7+AptFoY4M/oPg5DVCFaOaFdn6vDeszDeBasUbvMAu2WR6UPVxAUyjVRI4
	 QqByKR6Fts4oMQnVXKMzHq2/6Tc3O5rX9dsQ+IQyI6Bsp569a7d2hS6ToOkdz7FOU+uDQ
	 /N2e2UXpekPiFvvH/BgkQMLn1+5Kzjz+H4c/eq2zNOaiz0uQvOcQzRZFTw2220JGH4ZYu
	 U6u51Mh1UU4QRwWMWM5nZsu6DWO2gpSX6yYuNlCb6kyPf6kIA/hJojBsGVkXjG8P6UUZt
	 vofhhjWeBf7Wk+s2XsYvcfV+oN964L1uYOE/AjGnMZtgnZgoeohrYOtKqHouuZB6boA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711255;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EpYMZahDrQM+Hrnvnx+G0yTzhv2k+EFISUiQDAQMzYA=;
	b=QF3G1KQaTh3f+2gEaKzM73bPgAD70z5w9vViW7b1hGg1mbqf71czG+NQNRNeElJWM1Qs
	 0Uy5TYEO5DWfje7oXm/Fotno0jnZ2Ff4HFPYbM46FcYoiPZ+hEu4ss/Q/Rf9h8s9DLaKP
	 L/FakcFM142li5ROzrlFnuB5eDMuXZegzp/4BAUdDmvz0M0Srw/P4SOg6egbb2h6C7IKp
	 JAKFpfseqOufvlG34ZcNhafdiS0mqXcUaM4npgo5nFO1FQ51dw4yqq/AWfj52K7QZ54qG
	 j3Xi0zte61k+Xs07Gk3SmouJ1LHDkcJFsAd58rna9WPPRx7ZJuswkY7pufH7LFpW4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="PY/w1d0J";
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0A8606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0A8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PY/w1d0J
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KDcV1v9mLBHmzxyXIojLJgXkWzUB2a9JoLGWF8znEVA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711252; v=1; x=1797316052;
 b=PY/w1d0JudQ8N/FJBtPk98QA11Y8w4Omxbidpg0Qsv3DsXrsTyHi2RKwuVkjwySTzQOevvu2
 J/8Qrq78Xj6B8x9rpk4CvAgkhnDllJqPc/s4YbhV9emCorFyLDoEU2tztMZQXwUxWxxxcR1pY/G
 wyWLRBHxtqMYOs0Ij6oyUj7k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6342c6a83f6e4853;
	Tue, 08 Dec 2026 06:27:32 +0000
X-Mizu-Trace-ID: 6342c6a83f6e4853
X-Migadu-Flow: FLOW_OUT
Date: Tue, 08 Dec 2026 07:27:26 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Augusto Carneiro <gutoohk@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
In-Reply-To: <20261207224755.76296-1-gutoohk@gmail.com>
References: <20261207224755.76296-1-gutoohk@gmail.com>
Message-ID: <22DAC835-DD14-4CE9-BC18-1F6B47BD7495@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 7, 2026 11:47:55 PM GMT+01:00, Augusto Carneiro
<gutoohk@gmail.com> wrote:
>On the HP Laptop 17-by4xxx (board 881B) with an RTL8821CE, the firmware
>repeatedly fails to leave deep LPS, logging the following every 2-4
>seconds:
>
>  rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state
>
>Each failure can briefly stall traffic, which hurts real-time traffic
>such as video calls. On the affected machine about 19,000 of these
>messages were logged in 24 hours, with good signal (-37 dBm on 5 GHz).
>
>Setting rtw88_core.disable_lps_deep=y alone makes the errors stop;
>disabling ASPM is not needed. Add a DMI quirk that disables deep LPS on
>this model, matching on the board name as well so that other SKUs on
>the same board are covered.
>
>Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, board 881B,
>RTL8821CE, firmware 24.11.0) running 7.2.11:
> - default settings: about 288 messages per hour
> - stock driver with rtw88_core.disable_lps_deep=y: no messages in
>   60 minutes of active use
> - this patch with no module options: disable_lps_deep reads Y and
>   disable_aspm reads N after probe, and no messages in 20 minutes
>
>The problem was diagnosed and this patch prepared with the help of an
>AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
>reviewed and tested it.
>
>Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
>---
>

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
