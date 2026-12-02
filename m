Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207674;
	b=Yw9YX8GgQjcpz6TLduKciAM4B2EldIocTttEEMaYHNEy7BQS8L7bdSssjG60/qoeBK8z
	 cT3V84/LP2/cSsrcZjcBH3eBiZK95tOrfszHu+ptV8u2GwjyLY3AwMsFa4TIodMfJt0/r
	 yaApFfZq5kXSZ3oF2Hg+qBmZvuIzQGQkBwoK4Xa+zyfZWYDg8UuzQZqEe+73qVvu7YIzK
	 HqNda8G5tw7Yk5eJTp8JEXlQqbRgKZlHHc9bd5KY4seyGw1M4fYlkH/zdCD+tWanelBXb
	 yzlGEAcJTU6GLau+zH6J3eM720Wmj6+h/59KW1UwbugKoNUmdMB2xM8y2SvXvZqZpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 To:Cc:Subject:In-Reply-To:References:From:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
	b=OQ+Wv1W8su0g/dtvSzYUuW5zeOiw2X/+w/BzazKl2jwvKG9WlZNGoD+qT2Hnfg9W4+26
	 Gm4BN7ASkughgyNFHaOcYvSrVPdqPb9slwCsF9DAstIW+8xDhWUVcsWNjskcIK7cy0BTg
	 8agM7bYeMAldQXkcAIHq8jN0otTKs7zdfvsa/5ptALQIAuqk8s8i1PsXl+NSVs9GxmZZv
	 LbvEsPb+o7vdl8FZLnDvgqN0LZ2ZrS4DJHUcuJOlYYeZmvHcHlGyXleRpS0XZ8f+Gn06w
	 IOHLP8RQ/OoR9iZbRSUx5SPs6pIiFiSHRVSMhI8YrwyvLV23OMwfTHCaMKD/RekSqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46443606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46443606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7021419f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=m+vJKqKfvgDZ5HnTuhtyxjfvFlC2nG7OBvpKXBY39eZJxmdOI46kzmUi2tTa6P29k1
         HvVJRf8bnYAh+FHEcr0+PTJGUIo/l2RApTA12emGS/xFM6eLRg4/xPkzka8LpDxwFX60
         LrEZnHbUMNPUlYt14m0bGSNv0zfkAJmR4nsbo29qtE3VpMCqO3PZ2DpL1v3u/N67qas8
         ROrY+BlVekAMF9X3fdYFs7B8gjfR2VgxUc/KqHXrIet4YVQXbhJMCGORHsywXi/yKbp8
         8IP8k7vI2sKDYoB3Mcis7dtKXZaXchX56JgXzctjFnsLTXu2KRAWcCDXOs65O7E1zwR+
         BKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=k2sb9Gcatb9ryjTBm8/utcFT72IqMWssnZ7nZnsT1ttp5Y6RQKjxNvqIULeM4tLbGf
         GzsLUnj/1aWAuIFHzpY8f9fSpAekjhMXXCYuLXcdlr16/BRoMJEX1sH+nVqXHNksCtFT
         G4yJzZovMRDyx/2a2Fm5hRHIKU2GEpamHyHtrMX0EQfb5+CH0XG90wOBf6NmuvuNiqHI
         DCnl4lOq3z+9iP+Vurh2QArK/tu6zhXGlZ9kAlGDZpAAvX9xq3Lk27+/h+GWEW+WVi2/
         g3HqTfCscCX6UhXYWVA7e/gI2JUIep5vZpNvh/coJ6sB6ROPJ94f1a4S8R7XM49RPlUO
         GmrA==
X-Forwarded-Encrypted: i=1; AL+hErEXt49pvItU2GZb4b1dhSVZyZSQRJ6DD8qbAhdLLiDmuktbqHoBFJ9A/fRSMz9bGBjePXEfDJjGks7TxSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bEGraUpXCoQqO+BjohnttUaMxj7rIcWvm+83gJxnnK29FLKEI
	MRJG/7ei13lYAkfrf8xRdGBeN1qns9Kx7sGuSg+h1F4aQU2IqkNHmpGj
X-Gm-Gg: AZFdTZffXGMxkO72pn0hA/mbb+zsViK059eatza6wERT5Z5HJGJPNnlibZ0LwjX3puT
	UXJAMHQqeR52932X7ZUaC62xYGFVPeFHawWGxBLvVYcUxGWlA1WQl4v/Ak42FGkwwNAc5JOYhQ3
	bT22JF3ZvzQjMgbA4bxG31BlkYUPvKNmOUc8S7j4Covn2YOlb6bxg1ZChFkPYA4EhJAfx02ib34
	ZIo3vJk+v2i2GH7sOr1f3QtudQZatML9iMZ5/5nazbalUD3eZNybyfs5xDe1Gzcf85fxyRe1QqM
	LIulp22tdHKcb4y+w1Flev4q9nEYvdqR4Xr40dz7iihBEFxxVTd4sz6kiu+2WxNd3vzpmPZkkKO
	qi4//1sd1iLuq15q6c8GOQWiDTV+NJjtwXu6x2SamCYMm8RZKqQTG/WB+gdg4vhYfdDbr8Ir+Rd
	EnfLUfWcpaus3LvUwXmfULeLQO1wOBpEetaAXVB0jJfzd/nw1s0sjpZtcxMUF8EXHrloiozr1eK
	UPLx530Ke+BG+51tPBLZC6CmmRgNG2bxf3nwlsn9IFaf6VjbwmgSjKbge9OgEZKY+Nl+Tu+oEa6
	2Q4fZkOoCQRVQ53GV9ETPKCvSgD5IiJVsS0mStdhrkN/vVg0T1aBQ6M+sbkILx8V9iGBWk+eL+t
	oiHpFX6KWuD5Di61YJQ==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr7156465e9.22.1796207672426;
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
Received: from [192.168.1.86] (93-51-0-189.ip298.fastwebnet.it. [93.51.0.189])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1454688125e9.13.2026.12.02.02.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:31 -0800 (PST)
To: Andreas Haerter <ah@foundata.com>, Gris Ge <cnfourt@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
 Devin Wittmayer <lucid_duck@justthetip.ca>,
 Stella Liu <yu-ching.liu@mediatek.com>, Leon Yen <leon.yen@mediatek.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
In-Reply-To: <20261106055710.222567-1-ah@foundata.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
From: Mattia Rombi <mattyro96@gmail.com>
Date: Wed, 02 Dec 2026 11:34:30 +0100
Message-ID: <179620767096.34185.3417221790955648382@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
> It has happened once. Two earlier channel switches on this machine
> completed normally, and the log does not show what tore the context
> down.

I hit the same oops in normal use on a ThinkPad with MT7925 (14c3:7925),
running Bazzite's 7.3.5-ogc3.1.fc45 kernel (tainted G S OE; its
mt7925_csa_work() disassembles to the upstream v7.3.5 code):

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  RIP: 0010:mt7925_csa_work+0x83/0x160 [mt7925_common]
  RAX: 0000000000000000 RCX: 0000000000000fa0

In my log a disconnect falls in the middle of a channel switch, and a
second switch follows the reconnect:

  10:27:28.49 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5500 (80 MHz)
  10:27:30.08 CTRL-EVENT-DISCONNECTED reason=3 locally_generated=1
  10:27:32.84 CTRL-EVENT-CONNECTED, same BSS on 5500 MHz
  10:27:34.12 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5180 (80 MHz)
  10:27:34.24 oops

The aftermath was the same as yours: WiFi never came back, the reboot
hung on services that ignored SIGKILL, and the machine needed a forced
power-off.

I have no reproducer and have not run the patch, so no Tested-by.

Thanks,
Mattia Rombi
