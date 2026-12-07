Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646862;
	b=bGcw9urRLT8x3B0Ga6AdwtFY++t0EZDg1TyPANKzQwgVr4W4nA40g69WmrYqd5TKf8tz
	 RiZTU8sbyWm2qZVd26UZts4+hz4wlmUpYoa1pQF/h7gcRQqFHhxA0lK+iJzkskJxCaRpu
	 aPIjFRQZX3yqus0GFpjxEefi7I/s8v26hW15/vDc2PQ4syDUnLinnLFLwk/OxhO/+t8c9
	 +d+Pys45XNR0X9LzoGWqdRDA+PwGRGBTh9DR5bzmEByhxjQg3/dXYVR7DueHMVIJsDSOZ
	 hZt5MYKQD4Fdl6ESdSehl7KiC3SKOBMgVOia5xUH9T7ilR07fPPKr05PwA5+I3ViYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
	b=zvHQRb5+8w4LhbCbXFM6Hjc1I/7na7WcXuUvYi4ule2mrTSGBn3pXr2EvAfdVTMZ8hat
	 1OzPOemSHsDvuCecWRwgRabUJMqDmxiyEtLT+fkkoH4GglhbbG0qDivH/olpxt0pUkk/E
	 1NtbY3IOlMgADhY6a/ajnOgkFFrFgtvitOzHE4labXU81O6OU3opCNFYdy+OhIkULzxVk
	 lUTtxGcpGlLdum/bK/L+RfNSCvy7RmHD193jZ0Az5z87BBWTpCKOmwIUcGsEBITe8cW3W
	 60Un4GLcDf2XpGVkZqFeGELYoEexfGcwMdPKulC2YNqQJoaTtLXe5lIxLzkCbTcvxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD48C606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD48C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so6850839eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646861; x=1797251661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=XDe3KLvdaoXu9ubY4O8A4PGVgNrM1fZvBCrLlTtQ/Iyg4+XWM5V0QL93UKAmxknD+O
         vROMM1OMfU5AjAxpdP12fJD653UWPpUhQkYwvyoYmw9waZsA2QT/6wBDZzZzH/j/Z60W
         J/mIb9FyAEpo09BjuZw1mYfVWwQdeBehDv58MtA1l/waQXuloWhv5uDkrKkZz5izDgOs
         HshrWlKOectv7XNaD5loTpcGfC9mGUlq2ZIjocWAcpcmiO4yfYi+25FY7ibhcBtGgsnZ
         PszFRowlXJ39qsbGX+e5leRMoSX48MZqroxuKu6kNnBJlZh9erYlzX3+kGyN08+CPjcn
         dj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646861; x=1797251661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=o8HWfj2FcmKqYzmZ+3rM0vCF/pVCIYXj6TxwxAv9F8unb02dNWSfL8Xgml10yUtBnB
         TgANEIoDyfzzTl4jIR/sDVpmdgSesoYS9pfAKVW78bl/F1SvVmXlZmAe/rI6liXaiDRB
         IOVAOwB4+EK73131NSsAhJnmYgxR4WWKeLSaVoS0kfTVT0Vyt7qYkOTIpvy06udqZ4U9
         COUvFXzCA/AXqJE6Q47X/r9Xbp3Fv08QAT+MzU4md3vw+Zhfxf4PCJIh+Ap3TzSspW5a
         J/dLP0JPS9argNC+YgC1EtxSj84b0EmNVQlty8xVssgAlZDuWc3yUr00vQvf9WT7ilGO
         DTDA==
X-Forwarded-Encrypted: i=1; AL+hErHK1aGRDKRnTlr+S7Qjl1/TE/oZQjRw26VPPZMUikEppdMgVDicEHbErfuyDsF5nPH9+fvKItNfS6uERPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOrL8fzkLaw4SuookiHGEwEKTr6yILFvTzXzCR5ht1Z4zdhK2d
	njNqQ/Mb4LK0EuejAsrhF5PWq3Z7wb0S0cV8uEf+YLsVLHN0BVJBX3hl
X-Gm-Gg: AZFdTZeqfNrAKm6rub/eSIluzG3ob4H0QkD3wCqM/Siiz+c8tu5Q9A+V/TjwtDTKPG2
	4lH2EQWe+NTf6kCSwXde+wDz317PEIl8zJJDFLNMe24bhb0sPRjJWRdTESYm/vK8OeLrVgmdTvi
	xKrHtvLoSDsd6fRpcHs5UKfe5/jDT5qqCDKb3LIwaCGBRrvBpEpPZs4/pTOhVZxnMcgAkmndhNl
	w2fNpyvRu+SUL+BZaBGZbEeFMLWTawL3Bw5hOm/Oz7ii94ibFANThcL3G+yMyOTGlEKb6G0h4t0
	fJ4UGomqqbVYZkhyQuqGJIv07UhZuWU+g979pkwEtJuqsdephHvFy+2bAYQ7W985MQeW3bJsXzp
	G08BVv/puY78V2lVwt4lPGsRI6uRaoMv+qh5tYW4Jphqp/lQSA+G0CQRjYp6nKE0adnjv4HzHih
	iB8ADGoyz230pNOdDBbjQxIpi4CX9yoADDiGtp7BbETbWi3w2ik+Hnj/JVFUtTvzd094LavyfOP
	mcF+OozYdzsgM1CHKHvF9zY8eXEan6KxSw1/QkkbVW6STSpZ/ihhKh7ugK9E7qR54tWdWeGTQPV
	A+f4WDw9IAPr+tTp1qC3BPO2H2DUUDsiMbnsh+Wb7R6EmZfoH6Vh/SAiVHeE77g9E0OPJdzsN9a
	qq1CCd3XSLajxWWvhu1ocGg==
X-Received: by 2002:a05:7300:d0b0:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-3875219a763mr11358384eec.20.1796646860752;
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm39373451eec.29.2026.12.07.04.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
From: pg.radadia@gmail.com
To: Greg KH <greg@kroah.com>
Cc: pragnesh <pg.radadia@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:01:54 +0530
Message-ID: <20261207123343.9766-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120750-dock-shuffling-8305@gregkh>
References: <20261207035220.15620-1-pg.radadia@gmail.com> <2026120750-dock-shuffling-8305@gregkh>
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

From: pragnesh <pg.radadia@gmail.com>

Hi Greg,

Sasha requested that I resend this as a partial backport of ec963d04ca86,
taking only the linux/gpio/driver.h include hunk:

https://lore.kernel.org/r/2026-12-06-1-daily-reply-0016@kernel.org

Sorry, I rewrote the commit message and used a nonstandard upstream
marker. Should I resend preserving the original upstream message and
adding a bracketed explanation that only the include hunk is backported?

Thanks,
pragnesh
