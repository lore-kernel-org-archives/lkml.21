Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173696;
	b=1jTYxtVlLJafjgspxyZ09o9QcyLVoOyRzPxL26KaJRdQTuMBw2MDtpFFv20aaGXOkvAR
	 0BbRagNMvWtOyG6MYY3w65K3Cc55eccvMPn7NF8KBpCvq9rZvBJH5PJT0V/AW6GmYj0N+
	 ByuMFmGm2Nqn2+skx0Lu7y64qjrd3BwK+ONb+Qbkj+VISnHR78i83SYGh37Ag9TauD0yp
	 7bwKDK4Nf4S0p2oTbXsfhmARCJaTqZUJJFfc6eTLNBKUs0hu/LNVUlVxnAv+Bi85d7cEF
	 fmQWhT5VDiJMrReTMKg5oiEpy6OBYyEgVWve9OARWNZWOsG2QTpqq4K0y51QO1TfqGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
	b=dmKNoWh8XSNQhtUZ7XqWe28K0LAOrpNSB8jN2JMury9mePpk0KCOVWdcs5jO6vHwrC2u
	 Y18YvDxLPYth0LKGBbBWa3BKkTGfCLjG99V9fwvo59ohmt9XB7BvlqrOFK8qKnRO28my6
	 s2RUaSC+04QmICDe7k+PS/gernqT5OssHMB1TOro11ouxTa0uf+vagfd9dpnNCnWGRqDo
	 K49InICoCjZvkr3dEgROSIzlEvACLbu6XsD9SyMJOEoe4CTrrNQbWXSysdcsZRylIZFRR
	 7m/EEgz64e0d0BkCRUgm+hFTr3n12K2+A/uu+MPAycqzipcs3saFu5/zBP6Gc1v96VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2lfcEIm;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38485606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38485606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2lfcEIm
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527383d51eso370522966b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173694; x=1797778494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
        b=m2lfcEImuskqBol2241hKPpDQ9I8CLNAhlT29OSqH2+tvNorlLMVz4D2Fy3j3DMaBp
         vM+rG4WPWFiOdqL3Hm61HCYssTv1dyZuveGjBz/W9E+BFEM/fdyrf5Qa/MbYqeQoI546
         HUKO4o5L3fwLfsDqHxf0yc2ZhtgO6KGRb+wasf7qh4c1fLYVx432yagVr/NkcyFiHr4X
         h6VLMUvTKNe97nbxAY2O9HFc2uZlDozOxILJmgHQXQ8CkDFM2oAzIds60+CUQ9RAVEts
         DgzQyOnkfvBo8BWVKjKtLZAjuUtKSt6xlE4Jk/Ze+lLE2Ffiq0jfNOQlalzdF9X1PAlQ
         ujNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173694; x=1797778494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
        b=DVGzDTHD8qBMP0XFuhynWegoNaPDMjGWv7hza0959rv2yG6IEQf78K9Y13CF6VCHcx
         Sup+VLMIQVj11fAgcTJmYsAh+ttF1uiXuit57bCdLt0/Z7KrTh721vHFS2fUTwy10tie
         09QlV/rhuIuJfoJpqbnXB3w0qLUjxTbKwebQT4LLNeFku2Fy2LhDg/JWzLCWoygI9xbP
         m9dIghMjqSQTT15qt6u6lRo+nWsqawEaCD54orSsPRgiWfkpnpKd19og9W9lpL6T7y1O
         ZK+pTSFt6A0Ph9++AHuzTsXUHfUZtlo2BEmR1LMgyuCDLcMVGQeNirIsCBODdziQ2EaR
         KWAQ==
X-Forwarded-Encrypted: i=1; AL+hErFm8XCSeg4dn3+YJJrSfycs/Ginl5WLUuKHB176yU/oITmoWO2VvZAYz4H7C2lY6Jz+Xhad38UdID4gNr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF18y3amGxENlNDIedS642yApTAmee108UV8SxsZ/AeKa7KzFP8
	2+uZUUiGwPC2fc5t6EvldUn98ZDQPB/DgClZhNbJQ0sHANDdZjPr/MeJ
X-Gm-Gg: AZFdTZeOG3OhfNZgj5GkKGmY7XA2O7DJSbMYTWRhjtQ69PgldO5RX9ouTHl4NipBAZY
	odpth5Is0nNaRlYGlsTC4HkYdA+T5MclMSsHET525s1TkKEZMUo0EYgQ4n/xSzHkJy4xhsAqf7Y
	NERQ2lcrFhnIFqM6VAqQBbYUlCcgM1C7GiD5dayEGWz2bI3DR+q9+A6z+Wp7AxKdcZhBfihuXIZ
	psS3+MRU6QaAM7rUol3gFyIndxctU8x9JazDNVHMQvuJ+x914q81xowyzK9slYEHyfjQD3Xs0FN
	BpN6cp5/7CIngQJNPxRYJukVqQxoqgAkKKuvVM31WgDfH8Unli6/h4pGU62/cEeRvv6akUJz50S
	6zd6z63FKOGEh5Sk7YyVz/re+oJ4d2gK4iZi5b9YnNfYt8o5vaCdeY67QBw6PD7SZFnXhU9Sy5B
	0q6B9fufRJH2x8UxLdMV4U/KuXXZbyee91hDs83dlsEnJJMoPVTuk2mdjsX7nwNZ2JI8yXH6AmE
	OjmqrnbV8tUsROc0X7eFrEojcX1hNbiOvkXgjJ7VKBRRmi8tCzYl2JnDmRBhuitRqS7cuF7XqT4
	M3urUn1LwIVCTR3KRegpBkFux410Rg1knyxTHVfnb8IQdxrh+agAUSaw
X-Received: by 2002:a17:907:3ea0:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c55e936c18cmr312330166b.2.1797173694331;
        Sun, 13 Dec 2026 06:54:54 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:1ac5:9242:19d2:5bae])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017892c4sm70413766b.23.2026.12.13.06.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:54:53 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] btrfs: fix NULL end_io call when submitting a repair read fails
Date: Sun, 13 Dec 2026 15:54:42 +0100
Message-ID: <20261213145449.1104512-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123175633.2058431-1-mc@raidlab.org>
References: <20261123175633.2058431-1-mc@raidlab.org>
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

Tested on v7.4-rc6 (13781efe819f) with generic/475 and
MKFS_OPTIONS="-d dup -m dup", 3 iterations: no oops, hang or warning.
This is the btrfs_lookup_bio_sums() failure path in a repair read.
Without the patch, the same test oopses at address 0 in the first
iteration.

Tested-by: Torstein Eide <torsteine+linux@gmail.com>
