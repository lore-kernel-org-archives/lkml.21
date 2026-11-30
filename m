Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014464;
	b=iXh3/EnhKml7egJsbHoO7gBgBB4S2fnHreoT7cLFjurBf6WMQQELyYwPpcX+3t8B/yRA
	 o2MgZAhNZf+gYh9j98S3H9pMfJaQZZV1+si/vjvDIGAPiKoOVfZ8M6nYlRnJvJDdJDOnz
	 3lft43CA23xB5vnHvMwoukBjtOHbFw6y4nZT8GY7VHADnVg9+7yiDX7dSslLtm7gsSNYW
	 pPLd7MvYYy3ydO0lUj25fexcZewfl5ShrpsGjh31gkMV7K2uzX8+BmRCE0qDOHr1ZzM9V
	 gNF8jdswg+kv6FVdd2yeNdLf3rMiveMoCMvPEgmbC/qp0EeoV7vJ3CaRwaC2K4IWYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
	b=G+FojNncpErgGW9wYEnctePi9zrsO0xRe02TtcVeJ7rOzkmphE3B6/cQoL5aD4Bt44BI
	 NtBZm0xFqVYJOHS9JRxFLu8ymYo+os4HsGqFfqXeMM2G6s2MLQWYBgolqweKOrhCcMEPW
	 QuwywM4zrESb1UVF3J1i6qXw25LAul7GkeyvxMQRSq96qJgB3PxzAxfl9lfU8SHL4Ek3U
	 Q9gL5KT/Kk1DKpZh+IXBMj+afd7BXDBM0ldzkAsEyfwSO9kJCOaGrjT2j72//lRIxzZBT
	 C05EE3qf/ZELq/Bh1zEUELgniKK7oXsFJqJjx9w8+vCYAEp4kUeUbj9YTyOnayvkRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Tu4dq3tR;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CE5606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CE5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Tu4dq3tR
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4387251a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014462; x=1796619262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=Tu4dq3tRoEdhp2GeyHeXG7WvN7AkJv88PP9e8ZMEyG6upinysQBGsH9TH95HEPqcxL
         outcibRtbXD37ymMmwPvUbHRnWrIAzArPseqP3bCZiP5dmxUZrEmycRu7esugosuxpGq
         GqAd/B/zTb8AAsE/QNWaUU3u8XfQKAHiDvils=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014462; x=1796619262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=wWXEfNk+TekXLIuFRuRkIwSw8iUjbBLN2kFNPqFmMLuLkgkFO5Kk3ZgnTwd6CrzUXM
         TtFgc8K9gOtMeIcmERz11zNDGmxFUrpnXR385qACE1ZepzOKmaYOYOav3JkCfnB9oHRI
         fNajGsBF8r9qkuvpjbWB0707dp4JEwpJ6O3LDNXCbTxNRb8fCm5kJgD8VXmaV9MumDrj
         h06Nccjhwk3CW0wmLt22UsQA94ffoI5wtJXEQwwD/WiBbcnhuoDF+6441eqRSCYCYRlo
         jUwBnwDD2KrJH2u8zkZP1odVnpMcJQvqw+bt87bHSdlBS3mj6wP3WmlD3a3fXbz/hGQr
         DdgQ==
X-Forwarded-Encrypted: i=1; AL+hErGDmgO0d3ijSzrxbRsWsRK5eJ7hWGXSW9IMJ1031B8Aodnt9KYlbQpRbI8DpwMdfD7ooZbPR3mxTIKwMzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uLM99loMzp0DJ6rBYe4yefKKmKAD8FG+G4dEEaR3DIg5vabZK
	dUDXgG/VEOCqbSAWu8+7GMsZnVuc/yN67sPQjGD1MqOCd2gZ8h811KztP1lCe8C2sQ==
X-Gm-Gg: AZFdTZcGO7uNhQBf11lOGLoduyLdPnG4Ubi2N+6U5ZRN+fGk5ELQq+sBVEGo+Eysz+x
	NwrVDQ9DZoWbf24fzOCm3b4g0Ma1KYJ/gySJZu8HK36vTYueTCYdnGirwNTkcbYwanD6u/xbenO
	OghGwc2MO/oqhPRRJnWeAOSe+WWOXvmjd1R7PVXFFhWd3kKg0uWNxXfyzlYuruOFngzXzEwz7yH
	xGLog7adS1LJPhJmfHqdSVLmAwUmrxpnMn0ixjo0xjXD3U/2JDmI6Y8+ot7Jc4fZBvrwALuZkl8
	EZmyfRA+eKOA3+dvc5f0oL4wAxr4FQXG4aGKzUZYyzEJwZZStp8t+J69uLaVrKpwyi8jcuAPKNm
	SNab+JeRrekoAwViqXMiX03t+QlDKcc2xjFmJvNUSpDmrD2CIvsU5+agJFrYXiFOoeSa5HueHdK
	LITob8BBEImHbNXhSqF7aGNMPSjvNRLvAveuqBReDnlPMwchB692Z745MaCSZ6fA5rS0GBi1Iv7
	mMt5HDM/8tmM0y+dsXbXoQk5DupIDSE8t6yiscHLL52lNvy+T9W+Eeuo5aOCiKACOudUFf39yLR
	0KIjivL0JmKAubtkFZE8KWc3098b1GH5/Hxetuia1cN3io3G7eC4Tg/anPaC3099ndgY5RvD0Zp
	vi6r8Vps5yoRGE6oUQ2NJ5gk+ruF/qKwT1p9S/wY=
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b4fd8969ffmr15992795a91.33.1796014462473;
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/2] zram: fix pCPU stream access vs CPU-hotplug races
Date: Mon, 30 Nov 2026 13:43:37 +0900
Message-ID: <20261130045410.68479-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Suren Baghdasaryan ran an internal model on zram and found a couple
of pre-existing issues with per-CPU stream access in zram.  Both
are very low risk, related to preemption and CPU-hotplug races,
and have existed since v6.15.  Because zcomp has been redesigned
since v6.15 (split into separate R/W streams), these patches do
not apply to stable trees as-is, thus stable+noautosel tag.

Sergey Senozhatsky (2):
  zram: avoid rollback UAF in zcomp_cpu_up_prepare()
  zram: publish streams under lock in zcomp_cpu_up_prepare()

 drivers/block/zram/zcomp.c | 109 ++++++++++++++++++++++++++-----------
 drivers/block/zram/zcomp.h |   4 +-
 2 files changed, 80 insertions(+), 33 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

