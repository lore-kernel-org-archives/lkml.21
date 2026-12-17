Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489060;
	b=UaALX0hZi1HodcLX6Sik3VzRgIv8Y7GYqT+EF1NBK1r/o3XlAUFamBzdOdQjsHnFIFBN
	 JlrYVWjNpnCH6wFJKFa9mI0gRFRz+Np+H0bSc9kn/hXdNu4QyYbKaeSggDH19pr6+1xdm
	 Pt0wI7PdJRoTip8mE37opcocyYwy18OY6qx4cmHAb3cuzVfunhYnkwEjNC/Pc0yuQn6cy
	 akjy/HIY3AfVXFWYihH/YfFAKz9H1VxtpI4zX4HajETfiLCGeb6nQfy3QAAO2lcv/yQT1
	 DueRY0S8VrlDiKFWmj7SupfL3eKhwYZ278AJEl0KbidkEZbMdSFXfdyGKaTXbnm1yYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
	b=A2sPCG+40dvG3HO3ARBMbbbqyDuDfS4gi2z6evzt+dcK+fNQShEMHdqxsLQA2FqZTnOx
	 cQP43qm7HmuGmPiRvVN1G6eyzTVaWfNcjwTC+pmqRktjt/HpegLsm13U7roqIVIc7cNjp
	 +g+jfoPmtlbs47eWgIvlsFfNQmwHiy3QwHdOkipeJOaYLrI/3h0fHmO9b717E8borOilB
	 3sxCpZ5u+7N8oDPOWROy7RmGMlo0QFs4veLfySMkMQRFU9yJusDMMPlzk8N+YOrqtzwY6
	 dbYSR8EUiZRDnPChF+3mWz2A4IChcEB7t+ecVF4WqzpTafw1GGLlXNz7PE2pPe21A2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAF3606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso439787b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489058; x=1798093858; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=Kpx3KxLJjcKGxDCGXwcWBNMGe0/ufTk8C6jQuHHPBEXn/xpjPDrN5A+movZ15PTaz9
         Kz8el3vO1D2QAEh1LWQ2TwyYpLgOgJDchpTcKrFHSMwknhdJQdUQ0QQyJYQcLmnOuNY6
         qZpiGXg+Cv3QnSI7P5cbCzPFlomKNSoMPHI5UStV1BfWar/T+Y598m4Z8igZKBBitX0G
         MKE0NFQVgajzOaVm+3YXdPYPS1KA5kpu3Dt94c6xWxzXa/V3hxEhsTydKpXqbYnj4OZ1
         iH9BmjmXJT9x83DdExkcFKsq3YYFXrSdkPJHR18+aMpjUipNGX5sqAlxekcCVvjltBC8
         56GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489058; x=1798093858;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=AgG9B9Cwtgrz6vJeMdHrVnlwL1wlrhLsTUOuSdURN7gOFsC/athi4T7d23JcrJcxmf
         Ie6ztpK7LvmK/0LmfWUnQKEJe5FW+RAtoWjfzim9qw0skSKkY1rBsDhsd6fLy/ge9oZl
         9FZ4+hLVja/lU21PddBgAFeMhHYiD1/dxb+g1v+KhxVpPkTvILYn32+N2xwhVv4D6j2f
         OdMM0gDMqW4V3WlMqKsosnO3jxudK+Hk0wY04Bh18asi42Qt0y11PL3ODMm6MkOzLHWK
         gMClRLsrq+iAeRXLjOsrWf4Vqunth6x2oyw349Unz+WhP26PQ+x5ahgndbexH9gWjQVR
         XLZw==
X-Forwarded-Encrypted: i=1; AL+hErFga1OiNye2L3L8BZWhr/7txPbfGmD6j7MNIc0J5DnHNj+pOMOHjZ4DfWb3HpQOc1xtxsQ5fgQ0yW4Zex8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0wsKUxNV8kjfL0nOJd5zPoaLcZpk/tROQtFCT19g3q7LzwCjq
	VFBCgUZs8SZA+dxYI7VlTy/mnqWMHxj3xfgZuSjKM0ShJjmuibi0CoTyK0yJCeh1NPbUuS8a8sv
	l/ES8neYSvJpFwKKxTA==
X-Received: from pffj4-n1.prod.google.com ([2002:a05:6a00:c2c4:10b0:8b6:29f9:ce4c])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4198:b0:8e0:e442:687a with SMTP id d2e1a72fcca58-8f212b9f2b0mr623789b3a.38.1797489058115;
 Wed, 16 Dec 2026 22:30:58 -0800 (PST)
Date: Thu, 17 Dec 2026 06:30:55 +0000
In-Reply-To: <179731075149.3136.8756434883537302489@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211021618.3608436-2-starchang@google.com> <179731075149.3136.8756434883537302489@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063055.1117134-1-starchang@google.com>
Subject: Re: [PATCH net-next v8 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	corbet@lwn.net, rdunlap@infradead.org, skhan@linuxfoundation.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All four points are valid; v9 addresses them:

1/2 [Medium]: Agreed. The drop accounting did not cover requests for
local and proxied addresses, and it ignored NUD_PERMANENT/NUD_NOARP.
Learning is suppressed on every path, so v9 consumes these packets and
no longer reports SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST for them; the
commit message is updated accordingly.

1/2 [Low]: v9 adds arp-no-learn-l2-multicast to the ipv4-devconf enum in
Documentation/netlink/specs/rt-link.yaml.

2/2 [Medium]: v9 clears conf/{all,default} arp_no_learn_l2_multicast,
drop_gratuitous_arp, arp_ignore and arp_filter in both namespaces
before creating the veth pair, so the results do not depend on the
host settings.

2/2 [Low]: No longer applies, since the drop reason is gone.

pw-bot: cr
