Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002522;
	b=rqgFHX2ym/NWpRNRxv/+9QEB3FkKsgBfseo9MAnmHjwRNo6/Op23SnJcGQj5qSUmLUbb
	 4dh5JsnpW3lL54GbXNZSUUhFt17eoX0YrfPZFLYa3Igwf5oWjKpROBVdEUL/irxC7q/om
	 TJISqeqZyuTSwPNZfSaRIaAMxy2LWLH666H6UeeGn2HfxIDG5x5nL3HGIrS7NutE3T8Nk
	 fE+ykct88LEiGbMsigNLEhJKXUM1HIfRi5Idpljbvw+sDq8eL8zAavckUItfQzzLTva3W
	 hfZFcizlZE4RpEseknQv5RFEGWnSSRjq218UFt+MRbQLLWA5H/s0TVah1dMLE5dzJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
	b=yA2to42fsF/xAe68pWOVqAOmY+tC1x9pzwLtQNTzIZVGv+UAY1jNgMdYfqg5aVcekDf5
	 r7zkKI3ndVE+Yw6SExm+WqBvTHoMEf96h90esrmH4PZqMLRhjs6TpzQnBXffFkHm3FDA3
	 2mEfffByxqjdt07MgUMdsejVwbLlXn10OxGugizyikzEY4h4lx8Y+2tcCnt548iPq1X+B
	 TPJKyKdBqoDQDZIk8cdAgF4nyW6xbsp0tWaEMNmWw/d0AHkTn5vneORTGOyNPxWAO1xjJ
	 tF7LbSGw6UPl1ydDYz78gpQxlK35UUbDKbZhYHHqw6vGw6clT6Y6vTTtrp1AqjxEJwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=M74B4ZRl;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BA606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8BA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=M74B4ZRl
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so4348125a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796002521; x=1796607321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
        b=M74B4ZRldSfckh558dvsGEjO1/ftdKUYEnL4rNfw+HgqJ0McfgZDp+gYhNGP/5MaYk
         cqYRGJXT6y37aSj8Cw9578b/01ejVbrAmMJuIia7GwNIGygaGvt7pPK2PgpSCUH/pa9r
         TjzBHUd/bvuqoOp4tP2AkFDjNISH73o5zmbWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002521; x=1796607321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
        b=f5TMBjUWNl8CV1Z73kIarneqfYpyfrn+bNnFfuSJ8LzdeYzcfrynL+8W44hzVXY0XZ
         0ZG82g3Xh3NMXNFKmV65CsMFx6hqgN2b1f5DVXWDZprECoY/1Rbz+pagkMYy/0mUOtzI
         qxFCffMiN8SCSbvIMaO3qUiH/td92xJVOM9Xp6EyUXGXbgZwSfRRWktAPklWGsMpQ7gE
         O9P/kpvyItC4axOzZWZETMpmPpNmO3MlrJZBCo7ZFulYIhm8a/8DeQiQQsnbW/OewVic
         mVJ++1C0q5Np5KhP5OVQ+OmJF1xG80YAb9QrOC8tVBhmQL4kPRPWV/lhTrG7hgZtvfhe
         edOg==
X-Forwarded-Encrypted: i=1; AL+hErFjTQqYr6wGity1cQmah7IpHwG+nuwkPh5iT1SExjUGuagF6WKGv5al/KRE9O+zExc0udeRXQGkADYEDcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/NxkKf3vrlEBZ60B4hLo2FP6IczIvuU5t1P3LEAUmvyQceV1g
	+6bvSkDUTY+DhF5FJ2JJ8HTDTVyo8u2Kl7Z9+t5j7H5XagPyaAV7Xh57IbQnG7KzfkM=
X-Gm-Gg: AZFdTZfza8qV8QwEhbdnAKwHfE5K91xm27t8PtOB2ddvrjZG+FQbaRq5Qd/pal9oLph
	n3dMn0vOtc3uZdctz6FiVFXx3w50KMvwsixwRKmfBDb01T3xZbweq8JJ1JTyly39UJbn/CkJOQb
	oF3Wm7zZRwarval+QoA1/6U5abyUflbTJG7vBQtBg14/1YeIZ98eHzpXrLnkJbPcylQvwflCDoD
	6Vc6jYogr7nYpC16/IULbdCv7cBaUErFm4xXaPwRbNs3iuHnObqKY7Cs0T5mVql7VZktPVZj44O
	YEhNNW24k7vrUHpv6UROp9SoyFWGkwMf0nTBhyTlO2C1ByoZczouTIQ3e0MuupYmboTKRNpEI+V
	Z2XGK9M31QsLzhEKW0ypRtczix0+xmqN/sHYX+Nx537J6B0ILZFAopCJKCB3B2vCK5CNOcC3v0b
	Blyf6auXIdhdwhQszVEAezSad62mint20MzpHpfxz4a3m6GETyk/DfAE3i6kecqgKoXz5dd91Sf
	UddBdpruNSgarmlHdJO7O3YrAhOdw5+iiR0LnbI4xUhnF8+5yVq1a35839LXVmdvV1ifvPcyDF6
	CROhQfZt8GIt0HpYbTH7PwoDCYOj+VTo7agDrKqNaq0SFPVTH+4ZnbtEE0E/RHYlni3hFOJO4+7
	ev5mh0bSO4PEfalFmXuFCWKCbF1X/MnppK3P2jqiA7AXSfKgRPoU1LuRcsYYxpyEE
X-Received: by 2002:a17:90b:57cc:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b41c9b2d2emr33843700a91.10.1796002521194;
        Sun, 29 Nov 2026 17:35:21 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm8131884a12.20.2026.11.29.17.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:35:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] SUNRPC: name a listener socket before publishing its transport
Date: Mon, 30 Nov 2026 07:05:15 +0530
Message-Id: <20261130013515.1974209-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ca34f8c3-292c-4c6a-974d-0ff779c83bb1@slotpi15m67>
References: <20261128102940.733689-1-piyus@iiitd.ac.in> <ca34f8c3-292c-4c6a-974d-0ff779c83bb1@slotpi15m67>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chuck,

Thanks for the review. We have submitted three patches as suggested. Here are the links to each of them.

  the series: https://lore.kernel.org/linux-nfs/20261129175041.1907678-1-piyus@iiitd.ac.in/
  1/3 name a listener socket before publishing its transport:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-2-piyus@iiitd.ac.in/
  2/3 read a new listener's port before publishing its transport:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-3-piyus@iiitd.ac.in/
  3/3 refuse a stream socket that is not listening:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-4-piyus@iiitd.ac.in/

Kindly review and let us know if it is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani
