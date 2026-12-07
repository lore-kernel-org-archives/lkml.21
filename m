Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663600;
	b=Cb+az5vYiARijgpJF8zNPPqJy1JX1RdzwnLhICqcouRnK5EwFjGWZU/+rF4ZWvnGsB80
	 e90MNkrpBSW/AKDSm1bYBFyg3ooi8jb8wMtmVEnJa3GBCKtLtZapaMqvLCoG47UxD4564
	 KO2bR/qaS5dWjjjiBHPUgwSTIGT7lstzOBeML69jp4o2Ty2JMpMAIk+TfP9JTjC9LEaAS
	 kZfyp/d9glOoMZN+LqwUrSjigEvzTpvqLYGOQSoVW5h/Bn+VFpUYhaN8pWLPnsWzpKBmP
	 zGNTu/pxHOREv0RZSCYhsMToaPRgt8pqbAMdIgCl8xYtdSUtmw7SgEFvk54iSYeyFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
	b=Jdjzc8F+SBnRxBDtXILo6+56TQBleEe721+MiEdJ2eibpYcvG/zcdZFC8LbW+DrcaFhf
	 QlQ9xJClACT3t6S355/jurP5sp9a6iuL4vvOF2NBhh9QT/SEZPAqK1kNbcxW9/z0+iDdd
	 dj+q5LJihLE+DyQ/Qb/GPLGCPbPGdBEuqWiBrczrRAf1XBan14w+uv4NjnWypnADLo8iL
	 aQWv1KH2basurkHF5CX9YitjW0bMp+J2RUaPdvOJi8JFUdND9GbN8jYm+CxoEYwrse4oo
	 z3aelScWqdQl5ngSkJgCLPt6iEyhChfRmMckZohNppFNdehrBNAwRFiBOV3yaVWrpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WYNPH2x/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE6606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYNPH2x/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24458935e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663598; x=1797268398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=WYNPH2x/m8mCgqGvkDOgoiC2HDcvdt8eMJ9yw3zhwQK3hGldsJVRZztZ6FhncAKBrM
         OjR7N0vb0iwU645L0j+z7BrLgCqgEOBRZRwvIGZIPdarnHrU7Sx5GXzxgsAg0p2bAp3X
         PL6gYe0JTobLOcjfx3KKsi3H2mqivzFdugw+fdBNYiySq4k6tFRtLgMtvHJLcvXNT66u
         41qAR0y+dX99Bw9NM4c7hOlfPdCkr0WGorXHmY7BR873BP758Vp434UCZgI01uJgfym+
         1YXzILDv8iMmJwQuyQMj4BrCeUAw1sRuv1iTAfsTYPPUEXixC8f6Z5dn1nE1RD78d1IP
         JYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663598; x=1797268398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=OWCHQmwpLupXYmAPUVE2xwYX0SA3UbvXhHU+paNqsEiw2XKw2hf2+Ekyu5Lr3/docO
         iADePpdnl4sy9zDAWa76FUoF4DIAAb8dMDvEIXVoZm/qp4+gqd8QhhUMwR7V7UmfedSZ
         lI4sAxA6nk6xy8MQAYgLq1ip+5wB7HkESBbWdhO9gPpgPhWehLe2+j1AErCa23uvGu55
         DqtEoRO7Qs45ETE4dWyi7tMjPhdu3eKEVRmQZ6RRA3AywvI0/0bBrP2PIVlsf/7+LJsh
         YHtsZGayiLsqlWm6VauJWEKFUrC+UH1fCIEWr/RSQtSDgju0UanDcDQnbaAj398YQktX
         RTyQ==
X-Forwarded-Encrypted: i=1; AL+hErFrfOmWrCe/Me+h8LlwCchoJvZ+b1qLKPR/lhKooGVik3OizER7MqnKjPe8BtIjrNxZwE1wyUmljkb02IY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r3L6cE9y6q+ioJjggzDEeMfc1mSwu6Au1DbyXPgkg+owlzxaY
	7Dy8K3iYcmxil96A7lWtB8xe3RL+wa0i8HeNHpc7//HmkJsgWO6XSVz5
X-Gm-Gg: AZFdTZej6FuqgqoDtYmAifPTFrLOpjJy0yrgy7A28onLeg9vu/ZYZQ0i7YKZNDqggwf
	AUo//009ObuOaXU1anndZ7ZH/+EbPu/1LNphZHVlJDQowJAc2deCbwSUQiozu5oifc2Ez3c9FKg
	kKBGiPspeNfJl6IXDJWFnOectZRE03Gxy33ayWYm21XtTc3A6HGR63D2AxHOBHEnNhbTm8MmOAJ
	+zgz8D/efWDOUHigai6/gy6HOats4w1gZ1DxzyBTPsehiazb7uuXogdGxjMtzryahtYhx2yZNju
	BBZKXurm9gXiENTsIICfLqpzKN1elBQD84rbKQxpajfjR/+bEZLky9qnom0C6eeLqIPNfaSTjYP
	mh0RRQI6mTdQ2pTYp3R7Vb2esarRD/Nudbp1+sVvqVQeIBvP5UvOxQLsBwsJ6C2DpqHRZwxaQ5P
	605NFEplpFBRmHSui/Nw3tDBkcZIV5Z82zWhO60vU0222P83eANz0MiruimMiv2ydwpuKtLyPjU
	MBSaGyxINzikpquZKmJo7AR1uMd+guRUDOAMUdok0lGb6FZgEqi6w+YYaEPC4MranZUw2rOB/Ui
	4wRC0Acpo00rmboUDn/wVNHwsR3YHvZe2Ao=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bbeb8c9438mr235120675e9.17.1796663598117;
        Mon, 07 Dec 2026 09:13:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm25048756f8f.54.2026.12.07.09.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:13:16 +0100
Message-ID: <20261207171316.3607343-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axbfBYgaTqIhRzrX@SMW015318>
References: 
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

Frank Li <Frank.Li@oss.nxp.com> writes:

> Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
> to avoid duplicate code.
>
> the second part to move dma_unmap_single() to these helper funcition.
>
> Please use two patch to do that

Will do in v3.

Mehmet
