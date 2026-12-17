Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498344;
	b=GC18Wbz4irMwExjGtDDMi0hU9OJ2UZhB2pYIwRYmEVvCOc7JsMnckgSQL8DyX04AW/jF
	 5IVVt80bgw+hRBjhLSthkZEDqsP6pXWpq+20E8nHjJsoTgDGuoorujYP2SbCsHgx9JuZ5
	 IxOlkoIeORisdtbP+bylybUhHhzeCh3TPtfvg6AoekdsraP7zlZqNxh2WHivUa6WetBCW
	 LwDnkW9RRVrJl6EZb88YnYg0K0DsdTKCdaOA4Kan5kIi00Am7mwrAOoJViWQHlz7dYFwa
	 F/YYVunutmWAtQFxdfWEUrmppt5svFPvZ1/hU1Z59xYm3GFH52sgHYFcUTxcG66khbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
	b=oIyNAmk1ww+bd7jmezqprXMQjjJsrRdriK8bclajb5r+ld9k2dgb9xq/Oswjwkg7cug8
	 PZp36Mu9ZxKfZLx4fpOEatqLeojlZeImiJ4ni9dASadWW+Cl9Re3KjRRdFuOEiPxeBj69
	 vlLkq15C9X6MjFkb/velpHZF9RBFYZAM3Hb+D7nGZXYcTMV2t4MCeraVqWcmv5Wf7+PXG
	 dTIGRtqsKBINVQznK9uvkCF3GtXge0hk1RHZx3fVyeaG7cqg0Fg9ear4dlBXmBmpfqM8w
	 pNXm+hqhQcp1vy4bgWlrYCVpvVUExZWxab9oxeSZGNN6l+onyqU3TYnAtuzaMcfG84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6860E606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6860E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso705798eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498343; x=1798103143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=wafWdOU1IvGQvrYIAJS173iP8I242Oq8OovWY0YYtC3cm9t+4JBl5kGczpOP3W4Ym8
         q72eFtsKcLslF4RIIT1UtC8CYGkiQ/WxLPqNoQ+bP8B4B8dFjoU9rH1IBVsPqeFiNXsY
         cfW4a/L0ie2TSY4anlO5/M7vlR0mmufdOkqUZTxbQbXMDNf9EBQrmWorGhDaZ0+/QUZs
         DpHOjQwV5b5FrpQRQZh+Lux1tPoq2tzHgpCVUhwbWMOOajcvqqHydIuzQJ4Mt6sfHp6s
         8rV0rW5MeQlUnkZR/1AxyxpHj6z+TDcmVTmcSctIMxatCnDy+KtQFaLM8Pq37d4yHsBr
         kZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498343; x=1798103143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=qvb68+y7qY9Ohooco5LbYZQfAYkwglyLsycaY1sArPX3fqaU6vkuQpcTwE0ux/kdBz
         R+RDRaOLWEvMBii5NODOR1rDKXPDCc3ds8AcQ4whstvwGCtpZLG5B7sdSYuqMiOHQef+
         WIVS57rZ4JFrPNYRyKdUlQ1KoU+7GsMCq3Qk96Lzr7/b9IikPJT+quDttczH79m+MDfb
         8b+M/ZI7tjbv2vT97CWOrZFt0mItFxbHJuh0T92BJstZFh4+XRnVk+MAtuI2M2W7gknJ
         sEqLWAbfHIjdB2XbE8wB4dtBVnaw39miq5Rv2hZ9MMT5fzjG+utXz20sTQqd7UZEJYXK
         Befg==
X-Forwarded-Encrypted: i=1; AL+hErEGel6GgoYGu15P6ElN58IlJy92TjVqotH0bJ3AV24AC1yjLvdkVakCSCw3HTQ31z11eOQi4TP/Nf5B4Wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzXVex/4vl7OQexrO4eQRw2QV5jXgDx+/PAlILVlqOmxA/gTtn
	vP5t/ccGhBOpHN5Od9CCKvWe2Eqe70jbwZcEBlUCKDC33iZ3Cq+BkL5Y
X-Gm-Gg: AZFdTZcqXzq2xkUYJ8qTEsRY6NoHyTViYHP6S0lIeua6XuTNZyO6mr0VjE0aLCXmAHe
	+oJMa0/tfajMTKBGlcrIz8quwGGleRUd6gPC4RoqdBEwHzA/Rc2aOVWvkqyvpNjHab+Mo31/Z0l
	wQoGHbWGU84KiDR/pp6pTZ78r4/la2i1hZTtzfEvVXS7Wma4ZHWR+UIqwkRPUaq4VRM+aYNPcW3
	9bGUnMhnAEIQFhhrOglKYsrQfoq4ItNKXCoDcyDN98Omyrr0YftmNTUChu0//VMY0nMK8eICEtk
	RBAKU/XKkurH3A7NlAPkGATTHuFLWZjbuc+TsgP8Mxg1ONg1rVpGxVLoXBUxfaYlJo11al6Jr4P
	TMf+inZDw8h0ExCJCYhJWDMJtsu1cTyKcSzEygIAeLlqvVfP0krf3w/jaLOTnrzyC9AWMtlPiFI
	fx7Vq7yL17DXaQuUDVNX3BkrG0Rczp0br51mZq+5fd83hlXJbWKCCznTt8S4rV7elL3Z82nZecf
	cKWjnYuHAGI/x8RwKlQOMlMMhyi2H5+IVpUofDb0Cp3d+DW8eSoJ3UwEfn2AiHSAic8SfhbwVYs
	lOpjDbDLTiGyUztwq4pTX4/fAWWwRTPAFxKeAKGWBKiKqJuwfA7S8FcsUiqviHeEzCxHjN9/ysX
	Y324=
X-Received: by 2002:a05:7300:6c2b:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a72622cc8mr1559117eec.24.1797498343413;
        Thu, 17 Dec 2026 01:05:43 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:05:42 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Norbert Szetei <norbert@doyensec.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] ppp: fix the stats ioctls racing with state changes
Date: Thu, 17 Dec 2026 09:05:26 +0000
Message-ID: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The two PPP stats ioctls read compression state that other ioctls can
free at the same time. Norbert Szetei reported both races in June with
one patch that took the transmit and receive locks in the stats paths:
https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/

Paolo Abeni did not want statistics to block those paths, suggested
RCU, and asked for two separate patches:
https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/

Patch 1 fixes SIOCGPPPCSTATS. Besides the use-after-free, this ioctl
can call the stats function of the old compressor on the state of the
new one. The compressor and its state must be read as a pair, so a
separate mutex orders the stats read against compressor changes.

Patch 2 fixes SIOCGPPPSTATS with RCU. The old VJ state is freed after
a grace period, and the stats read runs under the RCU read lock. This
also covers the receive error path, which touches the VJ state under
rcu_read_lock_bh() only.

Neither patch adds a lock to the transmit or receive path. Both stats
races reproduce with KASAN within seconds on current mainline. With
the patches applied, neither shows up in 300 s.

Jiayi Zhang (2):
  ppp: serialize SIOCGPPPCSTATS with compressor changes
  ppp: free the old VJ state after an RCU grace period

 drivers/net/ppp/ppp_generic.c | 51 ++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 15 deletions(-)

-- 
2.53.0

