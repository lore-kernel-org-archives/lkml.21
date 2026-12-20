Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772566;
	b=vGzgxGM3PIGrEvL3nMVipMP3k3kFRQkwuqXKmLyIAuToLZRJpXZ0xNiAH/itmlTGp9iL
	 d4bLHsGYeRSA/i1aXlQGyeqLsQi1Sf1OfpuuAJH/BuMKTplFf5DNSbWMY7mYWbhvJxo9Y
	 OP1xuXsUFI/pXTkUVmpnt7qlsxB/pRO9wtCRJClbqSRD4C/KRnmxWiPNJnJBtJCDkF6uu
	 zE/PTWO3R5d+OiEnRVBL+aEI7dX9T702HlJjjzUhQpG+j3MRJv1DItoNqs4BXDPR0t4cB
	 u9ojJoGVB/YfIPJxiwkQCLZOUXljVgAk+VYpeI3E95HAnpWgdm14+GYpYc1UzI32Rrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=;
	b=5EJaS6ePMqdKbaeIZC6AK2yq1iebq5ImIcKdEDEZ97bVokAuKaOq0M9W9wEtrmKQgcnm
	 iJLfhSrIYu6RHE/RHhzRChpruVeUVeD7yMihp7mKTO5tqe93Krg/7A42FRbNEVwRkYJcX
	 BYvJtJWd9jNcYONEXCrF52iW7rk6QaZ6Op1rZYOBlKeDhAmQ+k4Yq+czkm9iHQH4YZGM3
	 5bKWQzM/7wId10EOTJqYymbPAiC3uZJzHS9qVAffdIPc00UM2CeXBqJctIJjoQVxgAF5S
	 pc4LP4CIdu2obIQjgC0rYQL/76OhQ/oIbkXEokg5zDZOnXkbPmSPByuF1FoBimqoz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=gcDSYaE+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC69F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC69F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=gcDSYaE+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2180356f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797772564; x=1798377364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=;
        b=gcDSYaE+M5o143OCiJMrZeKJyRgApVl2WgKMelzEcxNJHbn5kUdWFBOFNWT+/qFjwS
         rIL/yx+XKk2l4rXaagw/iPKcceJs6GH5G5K4XGT0L461z3EExdIWZJrGr+fGMp1Zbam+
         a2z9GiWWWA4DmD1Q+kgVvbyTer04aN8X7lJZiM+1I6nua7cCRigdbxOsok8aQv7risgj
         vibVu4/ZIolWnppkwqfMTBl3x5WNUZ+CVGAkPlWx+BT1xIIPnY5j9MXxZSfW2dZRlo6E
         WJyr2TgDvOtqPNhAY71RZ/2BADOYRYeuDAtpPzwCpuY73JcU/pGfVZ/H2x0qgu+mUggY
         Hs5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772564; x=1798377364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=;
        b=UBJ5CfVnFk0ML7efWGnqcznACbgET8pMtUkb6Mw8MJwkPey9/ci11F1NQn+XFycctG
         ryqzk7yOTqa0eokWLUv3QwiAw7B/03rsbRvB9XgBx19nvSFpHAQZksHF5c3OCo+Plfnu
         a7CbA9ank11Pc+cEeBfUmOeBZjRgQw5qppxIWIaRb+YsFvL+aK4qcwBBe8LTk9H7pOAZ
         VJTDxi+8uYutV46NcM93nTezL5+NbSl7nqxuIWSlhVFf5zhoqRDDwGgRi5aCvv9+4XAI
         k5VkHE0GpFwHtxTe6kKQILFgO5RUz4F714OAdS2RYAh3XpgKQoab+ERSRGfRak1D5XI7
         qf+A==
X-Forwarded-Encrypted: i=1; AL+hErFmhhOa3pOtKoKIex+xzZrb/L1IDQSNUAKeT9XI/VTlkIKJ3/nGrA53X+uSDtyf0FIbCi61k6kjKNlq9gY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOcrlqhqUlOl2lfG2w1gwzARW2pfZAuwrHRbzXj6E93Wt+RiPn
	vyxa2pxODg0cE+g96j7beDk67NdqybRCi4RXJli/6i4ZwSW30y0eoRQ4+mmO64htPz8iHtix3M1
	F0Ak=
X-Gm-Gg: AZFdTZdp4pyWwudjs+L7yxlMvwcydsAq3n62jQO2J/0DOV9ljbcFwUdXZf3Ns1atfks
	Kr+P1Pw1UHxpzTw5iVqUwNJFnteadXPpiPPWKu9aZL0RgnORuTrpDsZTcCcm7QooznTse7nIdNG
	5TwfbpXXwWrm1DuER1fWoMUdOBzzvUXNYwOECB2BuQ+I8FiIlceIJpJ8zPO9Ky8WML15G7vM0t3
	wwU70sU1FjneZIjen+BHPg0Cvy5Ojc8+ulRKKemZ5ikz9OTUOF3DYkeyvmQiQWonuGGgRkdm9Af
	TKrm/KLlBM0SLTQG/UVE8Ru6F/yNGeKhOludOyEyEMzzVWWifKPSuui3BWsBoGjisG/FZAjQFOk
	VXR6wRozaXx22HxraPo2t7SQhkGfTWqZ9+MOnZ1gE4PF+8EVTzZRNCRaMuiN6UNeGQ48q8yMrGV
	eV5/2s7TYfQTcLxuWhFKQm9eyLdfoUWIlQ0zSllw8SFQQ0ArQdKoEp4daIAjBgi/QOCB/KZVAYH
	zFbf94dl5PTJQrVDrRjPuroOSUzjwCl50Gi+Pi5oH9BQKnp8GzasFZfLEtOs2nyaGWqDhtCROCJ
	ozbj/bvEeO+PkIih/decGTrAUd6+0znXSuq3dOq0hg/+3ma8XV7x89/Q9Lz9
X-Received: by 2002:a05:6000:455a:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4eede7b7b30mr5417192f8f.2.1797772564147;
        Sun, 20 Dec 2026 05:16:04 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm10620412f8f.56.2026.12.20.05.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:16:03 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Sihyeon Park <me@7xz.dev>
Cc: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
Date: Sun, 20 Dec 2026 14:15:57 +0100
Message-ID: <20261220131557.297574-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 09:13:22PM -0800, Sihyeon Park wrote:
> Record the admin queue's TLS PSK in the controller and accept an I/O
> queue Connect only over a connection using the same PSK, or using no TLS
> when the admin queue did not use TLS.

I tested v2 on nvme-7.5 (c39d0347ad6e) with KASAN and lockdep, NVMe/TCP,
host and target in one VM. A Linux host connects with 16 I/O queues. A
second client that does not have the host's DH-HMAC-CHAP key then sends
the Connect of I/O queue 20 for the host's controller and tries one
read and one write:

                                    unpatched  this patch
  plain TCP, in-band auth             R/W        refused
  plain TCP, TLS controller           R/W        refused
  TLS, another host's PSK,
    in-band auth controller           R/W        refused
  TLS, another host's PSK,
    TLS controller                    R/W        refused

This is more correct than Josef's patch [1], which makes the same auth
change but leaves the TLS cases open.

The last row matters without DH-HMAC-CHAP too: today any peer with a
PSK the port accepts can attach queues to another host's TLS
controller. Your check closes that as well; it may be worth a line in
the changelog.

Hosts work as before under fio, with DH-HMAC-CHAP, configured-PSK TLS
and secure concatenation, including re-authentication and PSK
replacement, without I/O errors. blktests gives the same results as the
unpatched target, test by test. No KASAN or lockdep report.

Tested-by: Mykola Marzhan <mykola@meshstor.io>

Please don't hold v3 for Lee Seong Hyeon's series. Since v6.16,
DH-HMAC-CHAP without TLS no longer protects the data: any peer that can
reach the port can read and write an authenticated host's namespaces.
Every release since v6.16 has this, stable trees included. Lee's races
are not new, as you wrote, so his series can go on top.

Cost: only connect and re-authentication get slower, since every
queue runs DH-HMAC-CHAP again. Reads and writes cost the same: per
command the target only checks a per-queue flag, no crypto. With 16
I/O queues and ffdhe3072, connect goes from 41 to 57 ms on nvme-7.5
(parallel queue setup) and from 41 to 151 ms on Ubuntu's 7.0 kernel
(sequential).

The tests were scripted and run with an AI coding assistant (Claude
Code).

[1] https://lore.kernel.org/linux-block/20261028164415.1262013-62-axboe@kernel.dk/

Thanks,
Mykola
