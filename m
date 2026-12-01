Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150783;
	b=WFbPLV2HhMe5zq2MoycgUZR37HlfzF0LpmW23aFkPKKByxLvApx3McO+9MKyHBgwjEH4
	 cD6D/RbgGLTrts45XNwWW4SueJSejj5np1BDwZSIVtAELLpCKXLoRfs/4j1IlnP2QDnOW
	 D3W1Bp8OTBwolqDv4AzWkXjmGGYivGMgNSxBoFxS8yFBxqsKvS/ta2FzYV9RhxLS8qhrS
	 /1G8DrHTuJhvAlSLgUcDljZfiiwsdoqiVVlxUOGJRTh9F2QeUSbR+w74oTVFMYlLjPrtu
	 6tQLL3j8eFkd8xjG7A4IlZstvB72N5pbr3x8acSQCJDbE1l3A4MzWMjM+sx93VV+gZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
	b=VlsHG1m11IPRWMyN0nWqaGnIMKEIxyUlCC7oOe9+FODxO2xD/g6AEDr7yZ9gPZJNNYJX
	 ad6L+iVoVa6gySzCY/2NpG9zIYb/DBqY4Tz6J2WAOjPzvISVu7ZLUFmP8EGvqG/BipJce
	 tpkYOMUN44vSibcPyWb5SQkpI2mngbQqhxqxVnSgysAQZ1Rjea4BxcabAVf6jSPTKXiT1
	 Y7WyI8fm8YxrGfgjy8hiYYsO5AVFo6pkPqWbOCuHfLv9rdZXiWnPHMEzvQxGCcoTZPa2r
	 cDWU43Rrt1UWc4EIK4ZzBSqsyCbcsHX02qTNBvFCUcPtkzBjV8kF2hetpejAZlCybeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMEFRXgD;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B7A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMEFRXgD
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-492b5408dedso3067484f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150782; x=1796755582; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=KMEFRXgD2p7x/Fq6Qe5mYWJKK/1GrM9iQTmKiEro5OpRK1smWlfqIrc6EszaSxEALd
         BesDXsT8YNUjyKVvgegMGEP3KNoraDSquQFug2pt6kZPfDs5qhLwbVywmXkN7njIhlLx
         ZX32j2659kL/tVe57NQjaq2rLeX/QcjY3t5TNAdKxXUU0d+ptjf98ZnbeGYjjAoDW/ea
         XeNx1PlbNw+gACeXolT/6THW3V3W4IW88VS4EGQfl+iDJtdT4M7xgp+ow5Ew1FWAVSrD
         cRrAj26TaQaxuGjV2jtqqSwOZFTpD8pQ0vTVqcR29rQql/qHUHMYTAYC5jsHWl6IxtJl
         uIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150782; x=1796755582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=qFvuyLCyciFDk/4s+gk7I6vG0b+s8YW6G0G1hgY6rM6/KlmLMiyqcvfbGLShJk+tvG
         DQXgS4OaavfkG2dg7gX6Vd4X7XQdYJstld1iAKgS6+G5P0yX7B1Yy5K1jFsjQQtCFqwk
         prLiy69OIoqGu2wOeLnMPT4v/f/cB3xNXj3LDwuwbbZD1n9oZHF9jLCH3yVAgU8c5iHp
         JRdxf/Q/+x+SSI0RVOwCEJgKDtV5fntlTw86RCkelxku/pozkC350wClgOW3OzDp5HqA
         thD/aAqut/HSHUssW9q7lX3B+RmXQmrhaI3ucVftrcwvoEtoSvesG8B+CVNn5Nprwmx4
         qchQ==
X-Forwarded-Encrypted: i=1; AL+hErGhvg/hLuwNkbT8uz+sgssiaWYjZstGQVwk8iJcRweHzwD4QXZOHylZquizRjLwC28X1N2FmuPwXSNqIwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d1PXH9PQWVvEu8AhM2QyDeNlxj2hlcuxuHSQ19HfnObAAU2Tr
	/VUo7ueuzy5iAn8HWUIOBUa+E8daEPSlUM4JubEyNH+YLleg6rEh5KiqGiXmtX87+75iSWxJzKG
	Q8hxgCDN4vTTx6g==
X-Received: from wmbiv17.prod.google.com ([2002:a05:600c:5491:b0:4b6:5d12:e070])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr736528145e9.16.1796150781783;
 Tue, 01 Dec 2026 10:46:21 -0800 (PST)
Date: Tue, 01 Dec 2026 18:46:21 +0000
In-Reply-To: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
Message-ID: <DN9MAIZ8BM6F.CG91AXVHERNO@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: Kuba Piecuch <jpiecuch@google.com>, <stable@vger.kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, <sched-ext@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Do not apply this patch, Sashiko found a legitimate issue that
requires backporting two other prerequisite commits before this one:

https://lore.kernel.org/all/sashiko-outbox-243916@kernel.org/

Thanks,
Kuba
