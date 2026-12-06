Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536670;
	b=XiJBcobKCfv99X8qxeNjVzPpVwrZEtZQNV7xlZeIN1DDraqAJB3dN62XBS5N80gt8eeh
	 r0cJL2dZ3w63P6D+PheFJGg312MR3fLxhmJBNQIqNJ5VVf8oH1KiB0a7wWq+8kafsbvvY
	 U8HZ+5iwrfON5J6k3LkcsxyN2n/qxB0zhfEgVM8/ljm0Ej8Aq4GsFj1Q654AyzbN+/ah2
	 Qv6a6iVmpETSN224V8Ger0xv5hOUQjTI1aI0LlVqmroTf55fnRSA5r3/02Xrhol+M/qaq
	 CEOT0ye4QIMaJrBftZS0D7mFUFuRIhd7fB+bTITtIS+P+Y7BTJJqMMRNyn8fbgY/5Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
	b=KJMScVbOzr2H+RCmNZpppgppvfrvC5BhavOKz2RO1jdqrCiwaEK73icki/c1pM7ULgNq
	 oPfP03QccCH1klsGFKnKx8rpgKTUitbvAONgbFzrstURaatoWnJNf/pE5173wsBojStSC
	 h2fwpgXBHF7U+RVwszcxrraGY1TCBektzp2XJte60+IEZuvIpXxW+21orZ3nRctziTOZB
	 555gDy1hIMNC5uQFsBMAeQ27OEOIERgqbK8MzmY3TVauEafK99ErRMrStLhA7u6bWqll4
	 oiYyLNx5SX3uVhMS/UwywucpW0M76z/6gh0ZaZ0nOME9fYNxecH3613ceH7evyvlWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjz09Hab;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EB7606B3DA
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EB7606B3DA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjz09Hab
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1502404a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536669; x=1797141469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=Jjz09HabWF+O3njNwXhr3eHbT+RiORDEMcgLoqL38dxYO7B1LvyKm8C4bfdlTWdXQA
         zzPpwF/Cy7/L7fOQ4x0hZSUlkj+/jRDbIssamsamK9I6O65nd8wnlkrine/T0tB85NNj
         uvEYekT1kHDoU4AiNr98CVtAPLSDgPp5JKjP9GYp95+wjG3XSHFtAuJgiZUNbz/7HXnM
         KKNR9ReGuE9+gQJ8fKDNZUvMxvI/wpNGxpAzTg44/vDc0lTHn2Eq74+rHX1VfevurMwu
         5nefx3FA7DrG0Hu8UdmNjH2cJuUUiDq2zxZhGh3enFAk+q0Z5egVenS+DtjADqRHk1Mt
         HAEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536669; x=1797141469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIvFBYcFGyLdMwkUelGujtWtOxzMYv+AWsC5T+NHGng=;
        b=kdDZ5GaHiWz0o3Tqeoowt4lPAqgnJzB6IH8i14Eok+TFj+lE7GBcYgYE3bSojd2Rcu
         P6Id4w6u/gSuK+XX0zAXuLX4Z18RtFbDzoGZJ4PaOnspLr1YiLVaK6CeSK0CyRUFZT51
         9kj0W9OCxfGjRZd6gXvOzCoCqAw8BucdEzzJLtfit5WQ5vQ7ES0FMxO7TLQxrEO6fs7a
         ld0KVzXn659+8VIOoOS1AXmo7OfIANG56OQyZ4gmiTdUUhu5uEFDqBzWkVpXjv9X9DJg
         RkeuVEb0CZjNQn5plzi6SN0Z9X3zvFw/we8iQSZhaSf8rK06h5PY7TXxWbgWH9I8Up2T
         BadA==
X-Forwarded-Encrypted: i=1; AL+hErG82gGRykGU8xKWvO2Vlua+/4a7cYj4ORqOtWDGiEGBa6Pm9rjKMTBEgMVTxorrKhFsb+4SpD+e6Fg7hIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uES11V4Nlky88W9SQLdDSpnoBF9TnDBfZLrlpvluQpmHk16GSgV
	AykJi1Buz7HKzEUOYnkHJ+fQjw71c3YMrywcLfQtmHZJrSb0dhzZnO3S
X-Gm-Gg: AZFdTZdiXp1w3XxmhGlWnFOF75ZAoo51EDEFUgJG8RVcXb85LonVAWkkDKLsncHZ0mK
	pM5YxYScn/+YlVfI230xWfSsAMA0LgYn2sSyS5vCsxA0ZP4ZSzFOMbQ8t7IfvapbiMNWERc3qFz
	aCUW9c3a9ywaIHYwHSQ+88raD98vSA3HB/WYTwrWpLCiRIKRexdhlhgRpWEkJ5vIJrKpd1H0i8F
	VfuZKdOMZAhUd/Tvlo/2pguiO47uKP8uyN1CshdEc2IJIdKxjcrUOpVbX217T91w8qjPkX4yJPR
	d7VJ/2XSO/SZWQTg4JIFbr6BEAsXImKYF+s+hnqrjLpj7AjIDJqCvIsu3fYJBpRYDYRKs9dHwk9
	UjjlJgQRF8cbTMkjAtJLeRLvCaMTKC1t+8EUznizYGNojDwLXBOWCUE8HaQHePrQ7QhZdrPWy7i
	deCqPWxMG4DppL6zIBDWtv1Ywl/ER4n5WGXOHgfx+hYu0GT50YUZqayTvINyrDhXTse1xEq710h
	w/jXvxtr3DkS/4vFMcf7ySwc/oGuRdpj3veGANoYiFHH7lsoovXF1cRzbLR5SzQaOpt3jVia49i
	oPghreC7q+a2smgyftvaZ7HMA8qJ20BXzHIF8Q==
X-Received: by 2002:a17:90b:1843:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b5e0553bf7mr6942700a91.9.1796536668985;
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
Received: from VM-0-14-ubuntu.. ([124.156.198.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm3604115a91.1.2026.12.05.21.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:57:48 -0800 (PST)
From: quzicheng315@gmail.com
To: peterz@infradead.org
Cc: arighi@nvidia.com,
	brho@google.com,
	bsegall@google.com,
	changwoo@igalia.com,
	dietmar.eggemann@arm.com,
	haoluo@google.com,
	joshdon@google.com,
	juri.lelli@redhat.co,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	mgorman@suse.de,
	mingo@redhat.com,
	quzicheng315@gmail.com,
	quzicheng@huawei.com,
	rostedt@goodmis.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	sched-ext@lists.linux.dev,
	tanghui20@huawei.com,
	tj@kernel.org,
	vincent.guittot@linaro.org,
	void@manifault.com,
	vschneid@redhat.com,
	zhangqiao22@huawei.com
Subject: Re: [PATCH v4 2/2] sched/fair: Keep load_avg in sync after reweighting
Date: Sun,  6 Dec 2026 13:57:39 +0800
Message-ID: <20261206055739.472932-1-quzicheng315@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
References: <20261204165115.GV2668804@noisy.programming.kicks-ass.net>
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

> Does it make sense to do something like so?

Yes, the helper makes sense to me. One small fix, though: reweight_eevdf()
should keep update_load_set(&se->h_load, weight), since the new helper updates
se->load.
