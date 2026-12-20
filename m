Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773118;
	b=nhASnPztf2xfeMa6oxNCLzDxmTICfj+nWhjxm6hGmb5kQlqXaUwGYYuhczGXXRQQVPEC
	 ewGxuiYmmZrlHeGtD2HPyMkX/CL0ehCTO6tO11YVPDixDHCvTqty5s2JAcJdjU1xMjggS
	 TxNx+XJ0B1YfC4LLKmrrC4UVMYEXhwCMu8sDkRxcg3OOr1ehYOWeP76BLbGRvr4ojrY9Q
	 KnwMgoBceKqR5YK5tqzRGk5EOLW0J6WsOY+1daZJEm8xDAMoFTd7UzbIX5pBT7+yh9Ubp
	 NbF5n4kOwfnXldjkx5pvEeQ2luAXBjAJQctw2ob5I9sBP6CifD/Yv3MfiWt9Zbu8DKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ujswnqtGF3T/m3lZkFIFPu0+hxm3cVhpcSSwcaApQlE=;
	b=ptNCnkYI6a1BvfBKinvAQ57xWUnko3sFuHiNR+nXiBu7SyHX/dz6ue5HN+a3wdTPATJm
	 PCvXhnRwBg11C96eSlWKmJjLmf5G4sXu7oUeU9ePfV/JSLTxq68G9h1Ciq8wdT7S8lvqP
	 TZbOpeE/0r8Fgb+0zMGZZd9UcsFOVXtPp1gzg6lGMmTQhqRd9DcR5Ic0jKPHkGfm/S3n3
	 zwhgIW+mNPpeYVuEHJiWLr+SpV9mcZkoGTc/IvNdxVxYciolAInoYbODgWUDvIHKLsO5/
	 Xg4D1geq3LyHYtgDeYEQ3mlAkbf/rljkV765ylHfeHJ5+43aJotapmLP5EgpPgBV0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7xz.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B260F606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B260F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7xz.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681e52d248bso404935d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773117; x=1798377917;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ujswnqtGF3T/m3lZkFIFPu0+hxm3cVhpcSSwcaApQlE=;
        b=eWYt6sSy+NPJULDRpF18RgUqgHtxnEZWRt5XIK0sf+JkXI7LaIAnNxc4+xVsl8esDA
         jhZ4MXxLJz8IdXRUz7V25G3APMDSs4wx224cgU33iatMqWAnFYlKsReNP+VWzJLkDD0x
         izW/YGA0J7lh68xkDGEguGKLNOaPP+J3YPVMj5AbDifm/Axmfswe8n2Q9xQC+JLav57p
         rFr768oSyn2iLDtzR2EUHs+Pin9q+HirGM1Sq5cafMpC/Y7y2OUq4TmbjTTBO7WUIROZ
         BXonOAix3fL+NJlCcfy3UZAoMsqy5Ud8gPucmVyeJfZgVEi+QAbov8KIi0bkCGnnQBsG
         0FQQ==
X-Forwarded-Encrypted: i=1; AL+hErH+/3SYwN6ls9bpObdBhlgBARHMsv198VxZvSYusoSGwvH9ir9Z3pbhYfT8P4entTLkA0fQkuWZ4mIB9uU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERCMOd2XU5OMDSkfnwQvgl7rYrU1kcsutx1ep+6XfSGe0ANxlt
	XVHidBh3qu83HONjutzfllkaTZ50vV/seXRZgmFVrIbRjGF/W9YxRIdaPfq14IumUo8=
X-Gm-Gg: AZFdTZdtds2i94PbgaXQEA1kTsri+/Mn4q7znxSwXrtPXiWp1+NdZlJO6ZwFuOID/MN
	qF6sWnUJBNDLVzKbEHid4AWBqOoiQeZPHBIKvfiqRiVuTkKJBlpw/D2sXmWX+uu1O2amatTDaiy
	hdHkMnFr6wf7sfwb1X7tpVl0zn1X47m/41HAqL56diS1qckfXZf2jfQbARlnj8jP+xJz9pfp2Rs
	VGEanF+nqgTzrVi8vclTUvqV2d3OZzh/FiXtTkwBwu8XG/NrRMQkv8UjhJZyQQUIXqbDEBmVt26
	mig/YKwagpg2V0VQ2T923wluEr5hy4iy2Beu5b9ZTys6Um91PUfTfc2QQTkLOzmtmnG5UHV8NAz
	oi/7kPGP5veYuTgf77B6yiLYfjqa1nkCNzUoNYMwbqY6dECTPyyjIB8/LOHwGxWwtvyYKOJtfvl
	FjcYKB5SPJ1qKPyfgBuozQMaJq7smoFuCCqdk9OJsgbVcp8UVTAagVR0kOyhmRe+4pvTt9IWJL2
	8ZQTxCYCm1iKSeJdihcnrrjcB4inEiDPi3+uZ6HEdcT9MakrLT7rQXwZWr9Zeb0BE+ap3gi8LC4
	GG4/ZAOophStByuKea/k1SqsbkvPe7o7fvnJnnv0U7TBCzqAwTMxMKQHekrq1R7zocUHDTc92Px
	zeAXpiX/Lz8naHiXNQ8t2ImIjAP4H5uGU71tcwFyYOwanl80EK4fv
X-Received: by 2002:a05:690e:b48:b0:679:ba40:efab with SMTP id 956f58d0204a3-681d9e81110mr1226547d50.29.1797773116721;
        Sun, 20 Dec 2026 05:25:16 -0800 (PST)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com. [74.125.224.45])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e00facc4sm1301507d50.22.2026.12.20.05.25.16
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:25:16 -0800 (PST)
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db763cec7so2793063d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:25:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnSnGEV6pmTQGzhmqSV/cboMJfH32IBC09ssyX5foEtv2UMfsLwPRZ9itVWCrpmVABAaYh+86YUkJtXHQ=@vger.kernel.org
X-Received: by 2002:a05:690e:1509:b0:680:b907:9e38 with SMTP id
 956f58d0204a3-681d9ee4cd7mr817164d50.99.1797773115871; Sun, 20 Dec 2026
 05:25:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev> <20261220131557.297574-1-mykola@meshstor.io>
In-Reply-To: <20261220131557.297574-1-mykola@meshstor.io>
From: Sihyeon Park <me@7xz.dev>
Date: Sun, 20 Dec 2026 22:25:03 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeHE1LwTz1U_t=pwo_8xENTCF-3DAGAm=pwxmMf88A7BA@mail.gmail.com>
X-Gm-Features: Aa3M54rI0exMUeur-dr8R0Cut5Cd7-dbVV3_aTAuqX1yf30OKzIjpC6TpL_cYmc
Message-ID: <CAD6jxUeHE1LwTz1U_t=pwo_8xENTCF-3DAGAm=pwxmMf88A7BA@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
To: Mykola Marzhan <mykola@meshstor.io>
Cc: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
	Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Josef Bacik <josef@toxicpanda.com>, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 Mykola Marzhan wrote:
> Tested-by: Mykola Marzhan <mykola@meshstor.io>

Thanks a lot for testing all of these.

> This is more correct than Josef's patch [1], which makes the same auth
> change but leaves the TLS cases open.

I had missed that one, thanks for the pointer.

> The last row matters without DH-HMAC-CHAP too: today any peer with a
> PSK the port accepts can attach queues to another host's TLS
> controller. Your check closes that as well; it may be worth a line in
> the changelog.

Agreed, I will add that.

> Please don't hold v3 for Lee Seong Hyeon's series.

Fair point. Unless Hannes or Keith prefer otherwise, I will send v3
with the nvmet_setup_auth() change Sashiko asked for, without waiting
for that series. Since v3 changes nvmet_alloc_ctrl(), I will leave
your Tested-by off unless you retest it.
