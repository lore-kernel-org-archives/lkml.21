Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713629;
	b=fp/82tVeR+XJ0zo8M9eA1FBT4bXKKr4C6CHkLxrcpNwrAaVL2CWHFDNkd9xo/0fqH5zv
	 G2xkYAeDJ5t5B8Ci6iHaN9WxdvLqhD5aE24gNYXCBzlTUiskE1GQO+Yukwh67+qRuKdLc
	 JzrKNmE206OCjSDA7C6cZN47ma/2jLCLTjmGYvJWc3WRoeaM+BQsW6RvQFZfL3p1Q0cBx
	 qn3mf+FNQKqYdmjSSnkOXaNaGk6WsNfo0defJyaShUhv3cDFKaMYK+/BDBaqJBhYWTvfi
	 ycTs+QlOZ8on+zEFOCbqkiLrNeREy19slHcIp47RmYHtXIXRDD2cK+c8hjsUzu4ki8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=;
	b=pvkZR12HRGHNZjbnYtju+OeBdYncFj1LYCRplyANrmKPJybUq/prtXTugZi/0uzkkZDm
	 1+wgQ3o171ajFvWu3w5KTb7xD6aQj6vqX/YmmTu5EetP72l2nRmfR2DO7Z4X5QOFsDoXn
	 RT62i8koZQU1OvMAgG8EpAGSjchUg/OUJ8uyAns4IKfuYoc7gbyLMnA+9wNAAwwaRvgNN
	 BnJC72aRIEd5s1XzHo/A8MkxeJDi+yaa0DiNp+WbCFIZKzwxgQwbRhhf6M4XRdGluNTnP
	 OwJC4RQyeJN/R7UpBRdmnVb1ufmEuM7+9wEZulNWX9grdKzbpmw/hQ9fJNrnfUpymMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y162iUPs;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DCE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y162iUPs
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f052ae3c86so26123935ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713628; x=1797318428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=;
        b=y162iUPsnOAXGfwOcG0vT0ItdB1l6MlTPNZ0Joq2eAwkMt0+QasRjnEd+TInmmwwa6
         LFZTT7KgLgv75J8mvx/fhrnylBsHmUEmZUg+DxzRVbTXZ/yulEFgh4k2CtFmRfPzt7hQ
         logtbZCICvwJb4GPvV41Hw8HIJ2EcnLsvu6rxXJgj6MvFmuA4Fkxe5bwqQk9pGzMCOSF
         jnaC8dDsamZsI3pzIjbEB19GvVTaWH99ox8STIt9cCjcXMy8PN1klpdnKTEa2UyEsKoV
         0NPE+HaGOoU4zHBxMZrHZYWr9vCuyvoUrU3kVRSpKDKIL4cRsB5sqlgRBC2kEHusRqA/
         1vNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713628; x=1797318428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=;
        b=gyOy2px+WFWnjYnDW6jhuXhupBmICASEG/jpqNXG8X8vYAMqlEgmTHDRdSBZtJ3bSY
         p2XAhNgq2LQiIxjo2M/xiojVBSYTkh/8XCo/A1Sz6WxUPvnF7CLTgyoQKh/HqjJ7Ppum
         Qgn3C7YGbuyAbGdXkTsekZ/voY9MfpFWBvtA7hWfzlru97qJlWHLMRpgMwLPXSf3Iw93
         pCq13W5O55hsy02IDbOlhbesFgEDi+jMJJT2IdnjMkuCVL/1W6S+X0UzncuhFIejyEM/
         EkPOsQHIDMSdwY47eTMLRJwSrvYh7QYllFZm8Pc0uTbFG/yuW+wNxHz96rFd9jrhLJOj
         cVpg==
X-Forwarded-Encrypted: i=1; AL+hErHYtrxDTgcQDvLu4wxBg665NWnqZGEioWx+XXP+1ZzVWBszBpUdqkYmRm0EUaQcUB0S60YQvQr7JtU6fJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFberOTUh6o0pmlelaCOcyQD6bz1+dWGctDQOaOJFZ4vK2Q3Jbe
	UQuQtB8rCCzsJnUjSlxTGDromkicXEynnsxrAqiOHtFVbj0PF+fYHxjn
X-Gm-Gg: AZFdTZc7ocdia6x05C1KWVrWNX514UMF5ekUewYRSu1R4zgtbmWS3I+YVBg68eekaXs
	FEm/JTNwBJTQmT4hdYMU1FGHWhtaASuI4ldGMnf4Xh9zJeE87ZCoRvGHLNR7pA5e3DrYsCG4jIJ
	CWRMQeP9cE5P9VeETRUihBN1nFc8d2h/0G1pvqz01xft1FtVJZWFRCj1b+rqGNkaGK+N7Py1Vh8
	Pxoy17oSA8uhHzCC5KjnaRAhSVKfoTm3Ca6QgQur2FHFIuuNTFn6RULLVRspsyOZddjfAQIcPvI
	dyXaEVyKm6THeHH8yK5jCJqY1DZ0s8cnouP2qIn8HVAEzaQ96fAo74VRR016UVP9FKBAoZoxAzV
	UP6TFld5B01hWDLcXRMCEon0vYNryJQ65JDQVIoBKK3J3juRzaLxmosBdj3fB2bQuciYzXg+Oru
	9HmHiS7K2Qz2xdNHm8avP7BVgccxifabR+o4lXXjJQA4/Qg47vftdaKirkERNjK89XEdCcHR040
	rwAv98VaQQ8n29pIhA00l7GQIE9OzcOrn8RG4d17mzxGgNtyXicQebtKuQw2jIA/c1o81ldq3wM
	rD65eIQJP6WW/0NoZvqWadaYJC7uKXJq59AOroQV2WVY74U9OjHlSgjHaDuot6cUzmxqsA==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f1b9ffe9ebmr124936995ad.3.1796713628365;
        Mon, 07 Dec 2026 23:07:08 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3bdbc4a8esm27081395ad.28.2026.12.07.23.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:07:06 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] mtd: spi-nor: macronix: Improve general support
Date: Tue,  8 Dec 2026 15:06:27 +0800
Message-ID: <20261208070627.3238067-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
References: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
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

Tested on an ASPEED AST2600 board with two Macronix MX66L1G45G
(JEDEC c2201b, BFPT QER 010: QE in SR1 bit 6) on the FMC
(spi-aspeed-smc), spi-rx/tx-bus-width 2, read op 1S-1S-2S (0x3c).
The series applied cleanly to v7.4-rc6 (not on its base-commit); I
compared v7.4-rc6 with it against v7.4-rc6 without it. Read-only: no
erase, program or status register write was issued, and spi-mem
tracing shows zero write-class opcodes.

Without the series the probe issues 9f, 5a (x5) and 05 per chip and no
configuration register read. With the series:
- both chips probe
- debugfs params add "SR2 read 0x15"
- the trace adds one 0x15 read per chip at probe; both return 0x0f
  (not checked against the datasheet default)
- jedec_id and the SFDP hash are unchanged
- /proc/mtd is identical (13 partitions)
- md5 of both whole chips matches the same reads without the series

So this covers the RDCR read path (patch 3, and the RDCR opcode part
of patch 1) on this part only. Not covered: the quad-enable path (the
board does not use quad mode), the 2-byte SR write change in patch 1,
patch 2 (MX25L3255E) and patch 4 (MX25L51245G locking).

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # patch 3/4, MX66L1G45G read path

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
