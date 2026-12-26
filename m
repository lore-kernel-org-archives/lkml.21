Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317983;
	b=wvVT5wGBcjLdQajmbexs1Mg/DWZGX3Pn3oBFV3o9E+EbnD3eOS7EtcPepfTJTgAhLSsA
	 wy9RMA9bGLYsO7E5fynpdcSvywhBXvp/ACp829Fw+r/QB+Zv6TyTMFYptuxuajmvBrl3y
	 yAds36v63drwy79FXT2hGJE2MV0zsfATgu0lfNPgyt9e5IcTz5Zgo7NS8/8Rkjx3zNdTj
	 xbNcxzGlJlDJraUc6fosGsw/BzCCFOPBXktZCoG5kdDD+0V6tkIn+OV4qNbc4uOuy2hSG
	 5KKC4bQEU3rMH5rmRCQAF2pRFxcZQs3ylrwMAnX6qCu4q9VYsXWaCDhH+JDkKa7DNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
	b=X1cSM11CpgjytKwAxcjHTQmD1ZU+wTsVxmbsC/hmlP+lrG1iKuViTMHZJZv+94vcaC28
	 gUz1ND5uqtB4Gb3ItzOPErEjT4S0tqkv5RBBWkgnsd4TymV6hbNxX0ahk/QmxAhs37pjA
	 VY/lLQXVUwJ1pKU4KrOVsaabqyhReBlu7wysbpIDcG8FGj/yBEPQUrOpSDd36LWjGqY5d
	 Nunt4K7/VZwgxxCBRnvvPZQjMurrdX3AJZemBSOKWpZymkW8P1CoLPfDvpREvt/lUMoUp
	 fH41CjUD46BkIjsprQqPWOgubXY8SwwUQiVtImbLnANMS81TbVmjr510ylvvn2a/y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dR4PiF/2";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D8606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dR4PiF/2
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681ed7a1f78so2954555d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317981; x=1798922781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
        b=dR4PiF/2U9f8DsJxFi+bVEfBQaMPFgIQAHgRdHxlOgxMUCv0zNDZ1mFZPSictIwRzg
         HGZ7tIqtwHNlbP2hAsoitZGjwjgvCK4p4lShb5u0kFUj6iDfBpTPFg6+1bN6B2pUfXX1
         aAur8cAycgmh55hqz7NC1MQdgRggygZSe6j3NeMEGVgr38Hm3A9Y+FB87OxxkjpJkEjb
         Dml5YPlajQZcZkC7q5BnUKBSdPPRHK3bs+sh+wrn85gW/aH/deRwsU9BFIg3ioHLZY6L
         THHzgFwb0ClmbkDlJmlP4reAJvOohMoH0MqGzAEGYy+gw28Fm2qDzlgrHuvpwuoWl130
         8e1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317981; x=1798922781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
        b=VhQJcLhaIx4thhxYXuwftzAyex7Z3y3yeXWjw4PKhBkE3WyhJSy/z1+h0uj8cy/7vr
         hPQJXK3BcC46WGKSXvfLkwatSMqNDsjrOjmcl6SG4E3luj5AWSMAJticnIVdJy7FPqd/
         ysAj2US2ugcYp8uEV5TjUTetnKfvH1u4QVirNtCD8+JJgpvJ6MGWrZR4nXduJ3Xvd6W0
         yR5CaKvMliAYkrZ7JlwebM/LfO0gR/d+XyrpGANQEHYuheb3yO/fWRUCJZCEAp/+AQqp
         bfJSjXjvBITvdL/qcLSvSgu/v/EB6CXjibkkk48pSguz6ztgMFjlLlAPrlgDnoYYLGIJ
         vuRA==
X-Forwarded-Encrypted: i=1; AL+hErFr6xSBG3I+0VXJQsFyh927nKP9Bua89IYxzPSb7+enY3E2TTbQJUxD18pDv81RsLPVhSBSKMhj02oijoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcALtMSmvpusEi91dOQoam6XMLhbIaqJP6wka+9asc/svaHSFe
	AGb6PWEaTkU+TvKLAX/1A/II4AjXmT6bqqrsFqgOdDBca+v0No+uVibf+aCmE1rIgcg=
X-Gm-Gg: AZFdTZeGHZizD9Kokowg5ICHxIFkuGnK0LEPMuTOwq2qJWH8MTuOBZPnwWS/BXvLfu+
	emvwRbD0QlNZWjUGmqO217MRlBFGJU03qTOhz+e/xMyosT52aDYTw7CM5OQdH4L5ruTVJqCRP3t
	N8GhFYzeG5m4o2OXX0TNxSLZk6efa+H0DmoYNlZoxtRYt+P0rHw6wfGltWMO6IFZptSPL0KBV9/
	Dw8YFhuImXQrz4muJZSHr1jVgbfb6g9/B9pBd+G9OBFHf4bZVVlcMjSRJdct26UEORzSHdexvC2
	N0uvkrTnfLOW+slK6N7vd8fqf0lwOqGbEm3HJZ4cyxCA3Oxl6z4wBrvYgj0vowf4QtAGcyJXVsK
	q9jYNs1YSxLHm+0RcfxHiDRlzuuAywPrX2idixYr/7ynUrpMUbfhlhYluc2UsHVzQynNqXUVTfN
	O6cDycs7a0RdxLy+2VmeDvdTHSUT4RT+IrvkExr9AlMgMWSQhIgEc9j+r5zOSO1wPUVLMkv/0vX
	GGZ09VrmVHqej/9uVBRNxVHW30nzE7yadE1dybGEG5RZtIbEit/YQTU2AiVHc+Bg0G91jp2/sNz
	L/hjXxsNaxh12vXNEUZ9qaDWZO8ISxz6kDZN9TFm7pOt
X-Received: by 2002:a05:690e:4501:10b0:682:1ba2:fbfe with SMTP id 956f58d0204a3-6821ba30433mr2598910d50.28.1798317981490;
        Sat, 26 Dec 2026 12:46:21 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:21 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] aoe: two fixes for memory corruption
Date: Sat, 26 Dec 2026 17:46:07 -0300
Message-ID: <20261226204609.1336984-1-qwe.aldo@gmail.com>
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

Two independent fixes for the aoe driver, both found by testing against
a user space AoE target in QEMU on top of a79543c10b20.

Patch 1 restores the locking of the frame list teardown in
aoedev_downdev(), which races with the receive path since the function
was moved to a work item.

Patch 2 bounds the number of page fragments that a write frame can
need, which overflows the skb fragment array when the MTU is 9252
bytes or more.

The reproducers are not included; I can send them to the maintainers
on request. Test details and what was not tested are below the --- line
of each patch.

Aldo Ariel Panzardo (2):
  aoe: hold d->lock while aoedev_downdev() tears down the frame lists
  aoe: limit data frames to MAX_SKB_FRAGS sectors

 drivers/block/aoe/aoecmd.c | 3 +++
 drivers/block/aoe/aoedev.c | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

-- 
2.53.0

