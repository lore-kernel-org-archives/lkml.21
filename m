Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912625;
	b=Eniye333Ny1IdElXhIPFX6Czxc4jynyf7MlTGKoKUkV+ACYzpbw5VaSYL/9V/gY5Gn8A
	 HPg6fH6Z3Xq0Eo3yhQGXMcSVca+yTOiMBAbxsMUGc81Ruep/B1SMa8UFQn/eh5eneI0yU
	 7jeMrcJkZeUGdyLZnsZofJaE0D9agsTKrS/Bc4gPtWn4LoHv8FHvMvC4Xc/1qLhnZ6v/8
	 u9VmXkjMszEh1jTPMq1nSxAfmZp95AJuIQAXcQyCOn8jVPi+BUNTVg0eTFKnXec9/0oMs
	 COzVKc3NiAXYDjEBJ/OsmrF/DhjgmkMBt/lRRaaNR2HV9pGuBh7225NLfdmxImrreOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
	b=dZfm3ZQBCejjyFVbuUHBCBvtsC4lVRuIJ0eKvNJwTSKkHwWLmcIWoORgDb4Ooi9Cf522
	 PlUROEK9Ns63Keplo47IbYGI8ZArgkW3HZj7ObLTWxEBbQ1I7hsW55Gv8D2FAjRgF8JV+
	 9uutFPzwKfoojIX4OMnGrpCbQXkzY/20oWa5/y311qZj8aUfDxd0aZPtMW7QoKnzmBDlx
	 zXLOCEEpSdRGoTVAEsGINCm/encW+BNZi3X6gEMRSQ9D1RQWvZ5usCAHCCxN7vXV9SU4n
	 CA1LWq0icAsYtLzAqJ4S2azIXxsPGb4TmHeUpxUvy6tod3//5UzeHDZec+W00HxGNdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IRuR9rSn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CAE606A693
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CAE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IRuR9rSn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso763392eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797912624; x=1798517424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=IRuR9rSntXt7vhnCiIcs783bbKLzL7NYyM/OutgFqJAtyb6lQtfwpBpJPGRgoi/uJs
         5czqR/O0PU2x5NTEl73GvH0kMUwWcLv5BNEu7Otta6xbtZcpz3nB/ERgeS3BFcAgt1UD
         b0s3ew5b4z7zfPTyETtTvLa+TVn9yH9sr6XNcZWLvO/fjtjIHyWIqS4QHGe3d6U0K+Ev
         qWjJmgHVoA1GdEwoyK96b/Ciz9znmOb9IFn2UEKoPfjjcfF+rhOmFevPuOYh5LR1PZAX
         80pR8CSqZOVAExVAhEZkrgzXUn2v3vjTS9uNx9AFg4FhryEbHfIEm0FDYfW/aCjnpL5n
         6n/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912624; x=1798517424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=yXE/hxoFJH3zG/qH1wh1ohzB+qX7s3nHInK+qt1abB5F7MJ+XEKPaGovj+KtjEjWEK
         E/iPk7zREuC2oZ1GW7VMiZ+W/3STxI5x6203TCQDPzffzUj/UREbQfXhD5m+8VHWpHKB
         U3SHj+kc2WsyABNMrF/qApPYSpuALGkhjYOlN8JdpbhewAP7NnKZRSC77gqEXUIA2Mv7
         jCdLjbLGW9sOQzr2IClB9a4uZ1ZvtFdHIgwMgqr2EaSj8HPOaHE4zvSCtjiYqUgKXNpo
         FyDwuEwqiEcIPbwlwBOMjoKiFMbSy/aeZ2hTVVa5lxFMeaWobb5agpOhvHwaACxHSqDi
         x/QA==
X-Forwarded-Encrypted: i=1; AL+hErH4YmtRiKwZ3a5fMvJ/FL4HSb7KfYkS2vKFydpgdKFMd8FT5VVprrgUXlqxn6HfFNdiZXCkFhujOyvakOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF1O4hGRzRSzC4S6nm16mcOLA7uBqjR0TrKnjcDBgAcGV1kaSj
	TxhHMhvACOtHYHjqnDYCa8BCw4ECqQ73nIttsikrnV11bDs2u1RcQCriXPYGW7D3GQ4=
X-Gm-Gg: AZFdTZc9leVmNh7JAzsHLEa7Ivb86OH4cMX0r9uRt3jDrQ9AOagYINhUbTQs7eRl/6T
	AnRaggz5myvtsJTBUhYtVj/zRWcQGjMjhs3T5dSoRn1FJxNREf6wIUTYjRb8DAFN58Uot5LWBwn
	lkm5IhBfwn6siCx2jec2JDkigejslPo1ik2oaxgzsPpgWP5GHomj0gVUproTQnbh+9Bp95MTWbn
	u2Mx2M81VK3yvkB5Lv9zixPvStSkyMn81kPBvZIROb3FPxcSY/Xbwo/nxn/X0dCQE2cHy2iuTOz
	Ei8dRcDeG/BonksxxX0XfUdJhO/64Gz2ZjsTnAG1KDbI52sl0wME2J5PsPcEVHth3xAJ6/oz/KL
	YbAnjj88oj0ZpZ1VtfpCXW1HpQ13jHg/Bk5HgGKBp7pZ2jQBgMJJv7MDQwVxlpY4U7B6FNRWaSM
	5dPScEARar2uhMc/XsZocgui1QCEepPHW/EK8Vw2bgabnHwiom4IH/TXPqmIfNxdS9dO3ftSYHn
	VNF4VBbczUk1QgAsOTEMi//VMxa3R6P9F32f2b5+eexBqfGp+/aAKfwg1C0JfJm8BEz3G7eEhmq
	8T4zRUhoxDtW5TEIWl9yxWWjf4Um/3YUf1xMZCebaTKTiSn8Ljg=
X-Received: by 2002:a05:7301:3f18:b0:38a:532d:86ac with SMTP id 5a478bee46e88-38b181e6bfdmr1295503eec.1.1797912623450;
        Mon, 21 Dec 2026 20:10:23 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm31927476eec.12.2026.12.21.20.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:10:22 -0800 (PST)
Date: Tue, 22 Dec 2026 09:40:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
Message-ID: <ayn4K86UWi0lwbuk@vireshk-B250M-D3H>
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
 <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>

On 21-12-26, 11:37, AngeloGioacchino Del Regno wrote:
> I have some doubts, because you're talking about something that is not upstream,
> and that needs a wrong devicetree in order to actually crash the system... this
> looks like being defensive programming and nothing else, and this is really then
> a nested loop that goers through all OPPs for each CPU...
> 
> I'm a bit undecided honestly, but still...

The problem doesn't exist in upstream and we shouldn't be trying to fix it here.

-- 
viresh
