Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394638;
	b=bjYPvF0xyhCAzX1uYI1sDaUQRxwVmEuDQX1pbVM/OLq9bNVnGo3VNEeK38PCFmP9Hvfd
	 7zERaErV0urY3yx8eLnKM10pyUgu5FVIHaZoFzgVnfj2UxUfMzonQDDCz/SW4QmSSizQh
	 xVYqylIIy3ZbW5+fSgAWG7a3T7aukJkCdKX+AW7HTPY+uz7pDGkvXs+zZ4AjEGR7SqklR
	 CYamuuT3SCQWCPZqQ9AG3e0npzbkpCJIxcbgvChKNwIL3UTyT7y4iUuJKJdEGn8RqKKDq
	 w52fA2iWaFY90RpumG/FyDlHT4/M1EGbSIh+9LOarrN+JSvSi9rLzsbMs616x2fH1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
	b=pMEbx+5b4h9/SqV1GdNTb0iujRbXhChZcwD5inahy+csgcyS3EgmbWsU+4wW/oPeFslx
	 8R6JgFHMkqJhiLcpmifI/L1iS4OFxGC9P3kNwwXw4KaQZHwuiyWTAqmdYORIaP1Tq1Doi
	 SJqaTe8c8O9Ayy5FNyihmfh0hb6eUp+HdR9XIyQsbOjLdtEpwKzF0zpP9crm9qihy69mu
	 xG+6FMfheWIhPX5bDxxCTllIAvZv7g4k+4rV+4C9zfR8GhIQbCjyENvn9Dy2LLnkX8xwA
	 8mdiOj9GgTDFV/dmMDzlQoK0Xu87aKeS+mq3oFj+0mx59zz1thxpRdPukofGw8Xz3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6779606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6779606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso18085405e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796394636; x=1796999436; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=cYFZmq9w1INQCwdMvkeTeqXADxw2wGiITsv98ck9oBLcfFCs/c6UwseUlSFrQWSStj
         UvNtNhysoIsMy8lYeZEvQe6KV5DqDx2i1+T/hjBi2rmo92Yclcs4pbjUkwTlmXHZs3mN
         Se0fgx3uMEuA3AtyTTsu88JZwiY85oHb9eH85Zh9v9SVSlTYMYeguAS+RXlq+dGtj2bh
         iqdLrkaitMZfatLUq5jDa00vuQ80FtyXPN7cuBhKpkTel92oxTZixZls2q+0Me1a52ED
         7aai73xqtWxVNYdMzNfqC0klGI/LU5T6msZIlpsAwNiikNLnfUWJFKr+LvoYy/iixKzt
         rhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394636; x=1796999436;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=HMyiVQr/wkbIC3sLmJi8IN9SJ8tPOpZtK9BGHzcPvNVAFl+/I3V9E+g2bdhM9SlqP4
         bJc+0Pd/QMPmy2HvvvsWHJ4XjTaYEOPbkXdJXUWD37EumQxuNYREo71jNFcrD3cP4Gh5
         udpGOx950dpFmrmhSwKJJbOE8KvIYPmB0CJxrjyLUc6fZvKbIhlrkgPx0qR0DA3fzUvf
         2Wnwqn9Q1dyhigkS/uLFHayhDHn9HySVjZAJlE7G0cIHZghO7pstSHWbWN4e2t+1SK1H
         Lg4cm1b19v+AfGGHJGjjKOpUq0ylINzZ8Myz1Wnk+zLbmYcKNRHfwnBLR4Chzybzqlrh
         uKUw==
X-Forwarded-Encrypted: i=1; AL+hErHj9PbVCFc4lhiwxZrMQOOxMYk/QyFHkyQwNrRrwaCjDoA+sicv4lgmclLyZ7EGOOQngcZpQ+H4No2xHs4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G5GfcgatWDZbqMo/nraozGQ3gSV1z5clU+8YlLNLMFJyQmJV9
	8CPbG60JOUwpRqMxyLatmg/UqGad8HKGkOKKj2k0D0O75b5fXNQq6qd8VGIcYyhqR/jN7RQmku8
	9MHXz
X-Gm-Gg: AZFdTZdJugZF+zUZE6l1k5ch26PC+HGsMAXnKdHA6X+Qx+WBGcFJwSejiblvLPLnbU2
	DJsscBD5VjVVaG8gbUifIjz6AX0/R/NBGKSH9OmH/BDmq7wiqBbYTD++zx8BAnqE9mI4oIF1PSX
	wO1TB3YNtaHjvBTcgxiqC/q56k3D7Ycw7GLX52aO0nqd/ohtg0UV5J1VlZPE90VQkeYNOkKO4m8
	6SC8H9qpKFeTnqEgWumCBP1QPSFou2fUxuvxIurJ5XZ9Q2mzThYXOnRLkyFRazk6pHFV4jkUu1f
	njttnqH8ZwBR7T4mFaEASfUF1zAaeyLhl9mvdhAG49YsLkhgR+AtXENTWEdvHJMyzuJlfM22EmW
	oKn9/zDsLxsUL8TfMG8Nh26dxNnQWHHyqaAtIcOhD4VSn3RLndKkj6KECtVwS4tCXY9iMAyPPEq
	YItEU5J3EGhD1fM9b8rijaxDGkSdj7epQ3v0X5yCz8H0byjAJkq+MJzuC90p5sBmOYoymPA6fJt
	x7+/1hllh6dJFLNbVgkq7H+oZ2WU73kZz58i2ZC0tbQLS0mbLBK7IUitM9f6/1IkH7GmXmZgLy4
	LU0sgzjUyrMgpzHtOtlxoR94zgwXxO5gmgFZfYA3+IWEw0KT+Q==
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr47963035e9.10.1796394636158;
        Fri, 04 Dec 2026 06:30:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm152800635e9.15.2026.12.04.06.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:30:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister
 on provider failure
From: Jerome Brunet <jbrunet@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Rosen Penev <rosenp@gmail.com>, 
 linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <axK0ZvI1fnH-XuBL@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org> <axK0ZvI1fnH-XuBL@orome>
Date: Fri, 04 Dec 2026 15:30:34 +0100
Message-Id: <179639463448.3916230.786064231456402771.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1397; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tkwp4Qic/ZQCAg9aNkqmuMgteLajRnB5AwWqCdn4Srg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlC57oMXO4uu2V59++cs+nW+7d9PvLHTGvmrImp/MY1z
 4/N+Kw1paOUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQAT2ZrK8M/c6XjKqXMu6S1/
 s91W70n5UmEz59JVZSV/ueMbE/nW8yxg+Mm46fiRN3UhHIc/z14m1fNC7uGO5KUX2HcqVp6deUb
 f7zQ3AA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-04 13:41 +0100, Thierry Reding wrote:
> On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> > tegra_bpmp_clk_register() registers every clock with
> > devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> > ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails to
> > register.  If of_clk_add_hw_provider() fails,
> > tegra_bpmp_unregister_clocks() unconditionally dereferences
> > bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> > pointer and double-unregistering clocks when devres subsequently unwinds
> > on probe failure.
> > 
> > Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> > the clocks cleanly.
> > 
> > Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")
> 
> Not sure it's really worth porting this back to 10 years worth of stable
> trees since there's not been a single report of this ever happening. But
> it's also not a very big patch, so might as well leave it here.
> 
> Brian, do you want me to take this via the Tegra tree? I already have
> that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
> tree, and while I don't think it's going to cause any conflicts, seems
> reasonable to keep them all together.

Hi Thierry,

I already applied it. Send what you have. I'd deal with the conflict if
there is one.

-- 
Jerome

