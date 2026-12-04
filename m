Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411152;
	b=BiSWGOJQtZSq9apO1JW7K4L+yA6+JI5qBh80qy81lbhF9ypieItom2le5LUMImN6Izli
	 1Cvmep5l4BXbt0Rbtbw8vDBfOomODnV+HIWkpJVbmNSXSKtFVq+0OVrFOdG+tRGRHcpD0
	 6Fy8Deoa0ZSzuBu5IzU27IKjf5+HA18aiVFH7OdpVFFl5FWnhhXxi3NihUX2ITPyo1V12
	 HYuwv0wd6EsRaE2WZLu5gJvpmLSE4MqgZOaUEjM1xbX+0YGdmc0JTJKCdY6kn//Mduugg
	 a9C4OMpwL4SwMr7rJbNUIKWQj12mNBaLHKoLDrgr/gzmHisY3DexOJjbTD9E+GDJr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
	b=vnF0yjYpBzKDRAInxLsFmWTSDsBRWjREGbdQeurKwKetWjoNhcBdXvbWTw9k1Z5jN1Qy
	 8USOANhQH36IoKv8aGfHIkuqQ4OMJugeo+UglOMcwUSxRVGkakcmoGapW1XSKAgNkcDbj
	 K090EN7qhI2lfE0W+1Z3IuLAyI5x1wL8FJWhpoOpQ1hLmysZJjxjG2zCPbkamitquMTA1
	 inJI+Sp8zL9MdBWnvyhKyvDPxkpq015G6yNuRNSUkAcueVCFH1DixdUd3oL9rXWWV8UQx
	 DZdbzPkGKb39RNEYODPyhYGqdZ5XzT19cqU6bNY7ACENzbnFBNkatsF/nndtECUPDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwh8BFoJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A6606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6A6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwh8BFoJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso1929871eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411151; x=1797015951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
        b=cwh8BFoJtywl8102gn15cZDHKKIQHBAS3tT5dblyG5tmJIa6w7HAn/SDpsZC15jHl/
         2C6yVaHqOGyFgvpqBYh1JOIxYsprETF1u0QNtzGRV01SulADkIg3H2CTg3HKhKWJPIGi
         00XD6iUq6S5hEWTgSL5KN9A2+Oq3fAqY4QEzavLhzJDjEQrX+8HTexR4qogIm4R5o9My
         GCk2+PmeOz/t0JEGtSHP1GlQOU/KYXh9eSVxFnDrfYKMiICSUxcT7kgstCXMmZo5xfL7
         eynY/asMC76NoiFEzPLhDHlhycB8+E0LiqWQt0MeeYMcivs2TSI+K5OuuESz09v4kUPp
         wyAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411151; x=1797015951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYcgubLpXPWDsxHQ2NTM+hK/m3Zm1z49ZBsGnX4VKgk=;
        b=OdpaHUxDwD82LaNITN30TXGyqay9LvO5EbwLfCMSI+jPT3Sj8UZWeUd+m/PN55CAVj
         GYjxvQxWbrQDdTY4zRWaNGrF+szDqpf3BCS6d1kDKyaUYAzqNPdPMAt9mwvbVV+2OwyU
         MqP9tZRN7xWG9jelaBJ4VThOiw6ujrZOD4+IFWPfLe3aCbC3ubDbV9hQnKyyKURq8sJm
         vYtDGftdpEb5ixikJZohLnR6Kj+wN6WL60GeCynIg9fd5OeYA8uOhBqCmdO8MnYoY5Jj
         H/09/IqM+HXhx/dEvWgyizufvr5zk7Y1MH10ervUAlgYv58EOCuJOyTwQ5QPKADon/IV
         06Yw==
X-Forwarded-Encrypted: i=1; AL+hErHR20Ke+96Ac/PAH0sf3MgayYUS9LRiE8yhaSdoQsVDhty5SiFLbPZdvQLVujh5OSjMKqzWMC6OHZczZF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmINhbLp6O057BucG8JQEssYWl0cSUo3q+/bydC3yrzSfIae/Q
	HwLeVekEzhruKGhv8q8B6NP5nhdjXFCN9NpWZJITJyiblRQTLI3LfCrSqCGsQutD
X-Gm-Gg: AZFdTZf6LqSXbgVu+5Kw1a6sPQce3w8UCeBJI80BYLlJs6tF5CcPFjB2Wrrbh19IKEA
	XyYkcBIrFLm4bq/Rp6z14/YFn65KGciHcFqDZBNwWldKsasulfHNVHM92QckX2e1sYg28SyipX/
	i4yyJxfDyO5l14ZLzlcOomC7WFD0HApI/lJjCNi8B7ExQY1Gh648X6C1QZvi4Acs97Q6+gQfOiF
	OrbCnMAhTYLlBRilU9FD9br47M9ZqAgz/lxBMbXEBRUhBNoQVeEdST8vSqUtVaEGNRnLtFrzRUS
	AjcHbXSGuBqJpnWVvukCxf/5kuJnBxT8WQnf2Rp4OHNC9n62CJx3NqQT3cdyM4i3p7gNEpTktxU
	Zj370jOsOyD8e21f65kxO9huxn/3n89aB24VCwpCdMB8SOa3xRdSaMlzCtTSvy3XDV+FE9+gT9b
	gkx5qQv9otfaPnAefBs7klKt8hE6fG6OZ+VOS7l1BtOqHWo6DbMxgHUKKf0L0jo5GgzH/jBiGxS
	+xblOdGKIcqFvRZ3EATVDS+LZlbyx2/JupJfCrlTNI59Gh+signxuk6ik7xGPjwG47T/CJeGNJK
	90DdPj+RaImQr3OH7+sn47p1Y8hzje5mINp4IMHs5DAffFq5uE8aQ0GWqp31DNTGSogxmB5vRJ3
	6OC76Bk7JjwHpEuZn2nGYU/4MxhkB
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr2831310eec.14.1796411150839;
        Fri, 04 Dec 2026 11:05:50 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10400518eec.5.2026.12.04.11.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:05:50 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v10 0/2] tc: fq_pie: add per-flow class statistics support
Date: Sat,  5 Dec 2026 00:35:36 +0530
Message-Id: <20261204190538.642275-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE exposes no per-flow AQM state in userspace today. This series
adds tc support for printing per-flow statistics via
'tc -s class show', matching the kernel fq_pie class ops series.

The corresponding kernel series can be viewed here:
https://lore.kernel.org/netdev/20261204190143.633361-1-hemendranaik@gmail.com/

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats/
---
Changelog:

v10:
- No code changes since v9.
- Rebased and reposted patch since corresponding kernel series was reposted.

v9: https://lore.kernel.org/netdev/20261109071748.438946-1-hemendranaik@gmail.com/
- No code changes since v8.
- Rebased and reposted patch since corresponding kernel series was reposted.

v8: https://lore.kernel.org/netdev/20260928044020.8304-1-hemendranaik@gmail.com/
- No code changes since v7.
- Rebased and reposted patch since corresponding kernel series was reposted.

v7: https://lore.kernel.org/all/20260922211139.38570-1-hemendranaik@gmail.com/
- Removed UAPI header changes. The series now contains 2 commits.

v6: https://lore.kernel.org/netdev/20260919061254.39678-1-hemendranaik@gmail.com/
- No code changes since v5.
- Rebased over the latest iproute2-next tree and re-submitted patch.

v5: https://lore.kernel.org/netdev/20260902040221.83734-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments (folded into patch 1/3):
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is now a direct
   struct member in the UAPI header.

v4: https://lore.kernel.org/netdev/20260727165028.106817-1-hemendranaik@gmail.com/
- Split into 3 patches: fq_pie class stats, pie avg_dq_rate
  formatting, and tc_pie_xstats comment fixes.

v3: https://lore.kernel.org/netdev/20260630184453.171410-1-hemendranaik@gmail.com/
- Moved print_nl() into each xstats type block to preserve output
  formatting.

v2: https://lore.kernel.org/netdev/20260614130729.10076-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue.

v1: https://lore.kernel.org/netdev/20260531131411.28213-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (2):
  tc: fq_pie: add support for printing per-flow PIE statistics
  tc: pie: print avg_dq_rate in human-readable format

 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 man/man8/tc-pie.8    |  2 +-
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 tc/q_pie.c           |  4 +--
 4 files changed, 61 insertions(+), 22 deletions(-)

-- 
2.34.1

