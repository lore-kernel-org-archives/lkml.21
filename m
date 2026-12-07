Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603672;
	b=l/AwJbbV/YHMTNIxsfEQ73eioALNkDQhkcwpcLp50pDMuAira1rbfJsVixp37eD7P2AV
	 uSkAoK3KXG4TxE66fqz/FuKJ5FCIYkTWCvEEf0hkHUz5+wwE4XeF6w29LpUu+GeB5863X
	 vfrVm9F25d5dt6iMcUCiAflCJ5vBMs8gzB5oOjnC7RHBLasQJPgzdfqWlvjGDE6Jq4br5
	 oDdWEJNNRWtAJhc5ASQO2H6ueL/qoeS4JYSJ0V4lw2P0tGNAWkwIHqtWlb9Lxvo2/qhtB
	 YSIBMoo8WoWAODfHuLzw2zT1vkDlUuTw4nhgXaV2Jaikp/azUBkX0J8wt8CefUo2biQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
	b=Rs99I7ysjGjnAy0+SqmCYQu12Nk3eMXNtK4+SnV7Ohb0MncqD1S9eIBGIDshGy+bh/ll
	 jCP5ahWCU1xS/ueK7zhZ5NuJ61Zy372vS3ixLbmP3HKwRUM1c1fKjRcx3giuobWtF6CHl
	 L0o4KcW4v5nCLgc/pEFxHvnUx1VBQrqtsGx5iJlWDz+1Zab8ynoaHU9pl0VXGOmJIMVEf
	 Z1uuDqKb5A4XDCIYxT2I61Tf/6p40FS6uVKMXlbeUhB0DZuPefNGUNkSoGHzaQ+n9jmy8
	 B5NSUiSCbzBYKKqskqoeiUDHLAjJIXx57v2qM2xjopBTbv3hcVg+Z/FzTOn+grh6Q7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ix11tOUp;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87305606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87305606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ix11tOUp
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so7960593eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603671; x=1797208471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=Ix11tOUpqSITyh46QU0QNBX+nTINYSceaYiNK0+9P3PmW2JmbJKOd3QaR43b43Fph3
         EndtwS8j+FENCxjs95GXMu4dEjz83VJY4wt5NAjFGNLGIVGpn0gkuCscEtoiClILhMb0
         eUNdAh4DlZCAgR+qv3ksQ9F8KRQj4DgKGFYOTAa9wti5CQ6L1v8+AgFost5+9F5v16mM
         AxwGacAyhihShvfVJ9WCw58OE7s7ZSPE2GNyV8DaHHOESf/UmPNeZx6bXwQe3UxiTfVt
         NwGbHCw8bGAj2C3uWL+11pW64bijbio5oyDk0txzqiS9riHo75jfUJW4fFo6sRnvnMDG
         8WsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603671; x=1797208471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=jsCctnR3vd7E8Spn8OPAlAkqocb+P53O5UbPsK013DsOBcMnbn89Sn7xl6l8kUp+Sm
         AvBblYcMH121FvkKC6KELJJRbVXHKJggcJHTevZYIduF+eXNa8v/Gp9VWH35yXbAu4eG
         8Ei0Tf7tG8Rvx1dNCc7JQi/7n6OmmO/HOmOyNj6zJJ3CzZl4w51LucFOs9mWfSlzMU5l
         r211V4NuLNxFpylx2bcRs3cF9AJwQFj4EHwtIw6KN4bk57fba6mcEu1FsBm16TyoAKDr
         +yJ1sneJYNgqwKKQoXxQeX09k5LPU+78SSqt+tMT/ErcFgF9x2EJntgSso7R5OS+BkGN
         i0lQ==
X-Forwarded-Encrypted: i=1; AL+hErGZKPs5h5QKzBjQIneu3Id+PluCHiA8WJUxoFpQGLk+5FF5ePVe45fgydX8kB63qjEJLlxym45tJdWc5Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgu8BjpXOuIBOms0y0IMiA47yaCwgR3GjUh0X3PCd7uZ710vY3
	xYMR1eYgVrP9k8axKex9xz1p4mST8FBkZomXLqs46pvF5OFyQFILbSMLHA4SqzmcyohCZQ0419l
	UFjbSK4JOSQ==
X-Received: from dybho21.prod.google.com ([2002:a05:7300:c695:b0:384:e0d0:f88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:7183:b0:386:b6e2:9fa1
 with SMTP id 5a478bee46e88-387521ff696mr9960630eec.34.1796603671252; Sun, 06
 Dec 2026 16:34:31 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:26 -0800
In-Reply-To: <20261206172225.3911047-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172225.3911047-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003426.551341-1-irogers@google.com>
Subject: Re: [PATCH] soc: hisilicon: kunpeng_hccs: Wait for kobject release on unregister
From: Ian Rogers <irogers@google.com>
To: Huisong Li <lihuisong@huawei.com>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. As Greg pointed out on a sibling patch [1],
using a completion in a module's kobject release callback has a
module-unload race under CONFIG_DEBUG_KOBJECT_RELEASE, and these
kobj_type::release follow-ups should wait until after v7.5-rc1 anyway.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
