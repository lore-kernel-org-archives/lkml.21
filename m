Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287352;
	b=Q9eWMmRN0ByxUG1/u4rPVWdsu0Rsb0Knix1GG3JyxZsOAZ7rZj5ZOPHSES24EwK2SDzu
	 2aqUqMuSWuFuDEfJFMahvceJ6MJo6jUsv8qtkxAU2IfYu0Sy5n/DSjmIcaPA51iXM9jVQ
	 bVc3HmO6CrmeL5rhxh939Psk0hvZLylbWdYa7qSEahPYmzSgWrp1Zcad6zgLbgAoapYM+
	 Oef8z1wi0bFQwtR3qgLvyPs70dt9tkbPJLKxGqxs8JtSP9sIahV2YPyyFTokQjHB78J7c
	 82dmXbrV94eNUimpKME+AQbFpT93rLPjJTP6tk1wlIDzlY8yhnyaRROtguNFXSOC9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=qnJw+E1GDLS0Cdc/3miMkBmMQ+pDUCgdhyTvNwOhs5tKE3jVaaNn2JnHmJdAyTzJ9AHL
	 oetYEL4Et5LYHBZxEp5FgCPXNya7XC+f4p2rrRSP/Kl4po+zqlbA+vvLHG3FogTMWu+4C
	 OQHnQeB3peWuvSvwSn9hb4Yq4Fm+eLxN9jFszSAivKVTGqQ22O9XPoBdMJXUYbLZSBPf1
	 ntmtUoGTTkL+HdhddTJyR+cxeEQRet1Cyl++APusS/eqhWSYOz0kY/dD/aDEHkTLkckjg
	 H3sYXXVyBtcq6S8pDRv3Ggt2hzo1Lb0ASOx75dloOV/SeCH3IU5vnuH5BX4OXfmublw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbPj94RN;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDC0606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDC0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbPj94RN
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8644ca62919so19145a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287351; x=1797892151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=GbPj94RN9vhXDbB4fNmIWlxcLY4dLdEgf5OaesM46wxWIvyVgmR9tocDt/QhlN6qYV
         1NX1i5xmpnqQmYKxoJ+U5b8xSod3ntlqsF+HdvQxHm4g8jcrj/TCekYf4FKalVZhZ75g
         sazaKsmkfvOTc0Ofaxr0NyovCA7eE402QQfMmUTeceP7vZ+ErqkASnVwMzuvN/cWvDdr
         IQt8+xN+gbcTA+vab2xtV6+YEENiXc93e8QuoM6kYhdPAF6VLT+g04baR8MKSGstWTMr
         E+MuVa/Sd2SQwPGHBt085/flXR0KjFRu6DkCKhYfBY0m+61trJ/qDv4Hdqo9ImCnZGvt
         YRxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287351; x=1797892151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=Z53qV4nz3gPZ3ffpwhh77kZBsDDd42zRU7OIanxJiOtADzEYAy1TzCEj27VJOY4dhg
         CErl8YTzH9YpbEzbEoBXec14lLBzmiE2FWlNmF7SyRkZX3OqWKJDDRvnlV9PzZxcEDS1
         d0yOPDOqEaqhLCOe9pdDgHi3r3ilrQTNx6tKuDZkzP6Peh9M9pwsrjaipSGcbxWrAf18
         i8mq5gmCqx4u0l/1rkC+xkYmw9/vGy9FyY4vtEUrf14yUkQ+CPwaXA6L84/84iMSlj6S
         335dj2QjCe4aOnNNv0XzMkdJghWkNSF5n4FVetSo2p+uI08OALV88So8RKGP4Z9G934M
         6k6w==
X-Forwarded-Encrypted: i=1; AL+hErFL/2+BAsySUQW6Xu34MkHNpp10preja5sntYRT5diXV28r7AlvokNpTcuS20MPqEXu37BZ1VCf/cWwb60=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sr2RNwm9k89eyfRtPGd8/u7DhaK4Sg5Zuw9H1L3Q9VKEBUis9
	y/s4GzzOX8Mh1soi/RmCW9zn1Hv0YQfJ/wQrJDE7MUcDsqmy4+cXinJ8J6AnMGwKkMWMdAgZTAe
	dIQ==
X-Received: from otuj12.prod.google.com ([2002:a05:6830:270c:b0:83f:bbc2:b7fa])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:6411:b0:81c:37e2:2012
 with SMTP id 46e09a7af769-86474f935cbmr8276696a34.15.1797287351190; Mon, 14
 Dec 2026 14:29:11 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:09 +0000
In-Reply-To: <20261125221536.1417085-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125221536.1417085-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222909.2478813-1-elkin@google.com>
Subject: Re: [PATCH wireless] wifi: mac80211: fix use-after-free in ieee80211_rx_h_data()
From: Elkin Cruz <elkin@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Johannes,

Friendly ping on this patch from two weeks ago in case it slipped off
the radar. Please let me know if any changes or a rebase are needed.

Thanks,
Elkin
