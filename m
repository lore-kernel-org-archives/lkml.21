Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104974;
	b=uz2zVVtXBYmEfUFew+Am/DgbjEhWmryQ3QrSdzCZ3MhLdGE0YLV7JsdPTUhuSzC+1Idj
	 1BLh0AHv2qF6xBct20ZMLutysvhmUAvK7ux8qn4AoQGuR/n4pnGCg2aIZ+YH+quzGghgJ
	 YvNm+XdDz7eHWX32cRESEQUnLyxtv5HOhSPZRqLSTE/6PIQsLjqs3mZkHORNdM+uizmcw
	 m5PPUBb5oGoIW2dvAiBAdEq7sP8P8/ZudKSJ4XMAiAb5ETCVZ2CRS7WuH0g0HBCTG27ni
	 iN6Ys/LBhxz9ndnRagguNLxhEnPp1Cxe2jtoHVZwqb+m1Y1ym2yedgJ467GOBR7ezHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104974;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGm4B050ugHhDsDT47b0Qjn8UWUCitQcGytdYP/wPyw=;
	b=Xs06N41syMeqwd9wvKZIpZNDhH9riQMQmYqV+qsVSWmbdjV4h2RIxRel/vgyAZLoEViw
	 agw9XuM75sB78zHT2eqf6eRgQAXeYR260EyUrrczl7loCSKvqjcx0+cZGhrq3MN7cphqq
	 3HDutx2V3p0hSeofj8EgmBrYsYBYk83OTqTkHGlRvnwADoNXrpjUMGH3gKGwZH3qJBb4+
	 LCeXBCTBuR14IinyUab+abCTlGE4WcS40VAAV9k6JUO4Y3jKZDQT3iNrk3poH4S7Ub/dp
	 EmNCryttrAlxTsrSsvnfHhU6tzNapQbbibn87n6ggnnlkaIXUUkepSbQQ7vkPEwhysw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QHzLFozm;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C51C606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C51C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QHzLFozm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RJpTtvDFc3ZRuaQpFaJCI3zy7rhbrJ59ptQcVLI0T9E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796104971; v=1; x=1796709771;
 b=QHzLFozmXheEd6LXLKrsfTlnl+GKR7r8H75+fO2fMlHp1v8bq2y9nbFYDEL5JVKy/ZUqpSKi
 bv5XEQSID+99BSeyLmbeb9G9Mwa4odZ+Km8o9R+YuPJaS8bGtzxiiryepzFOBq1Frly/GO2GHYF
 PWqGkkotLnkaarEkF7B3qCAE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 64700b6510cfe4bd;
	Tue, 01 Dec 2026 06:02:51 +0000
X-Mizu-Trace-ID: 64700b6510cfe4bd
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Date: Tue,  1 Dec 2026 07:02:49 +0100
Message-ID: <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
Content-Type: text/plain; charset="us-ascii"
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

Hi Ahmet,

Thanks for the update. One comment below.

On November 30, 2026 11:35:58 PM GMT+03:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> -			rtw_tx_report_tx_status(rtwdev, cur, st == 0);
> +			rtw_tx_report_tx_status(rtwdev, cur, st == 0,
> +						st == 0 || retry_over);

Martin's receiver saw no one stream MCS8 frames at 80 MHz with the
retry limit set to zero, even though CCX reported retry over each
time. With retries enabled the receiver saw most first attempts.
https://lore.kernel.org/r/524b527f0ee4499a8819e0f63849eebe@realtek.com/

As far as I can see, this reports a NO_ACK frame as sent on retry over,
and NO_ACK also sets the retry limit to zero. Do we know whether that
status guarantees that the data frame went out? The receiver result
could also mean the frames went out and it couldn't decode them.

Best regards,
Luka Gejak
