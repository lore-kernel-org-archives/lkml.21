Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138427;
	b=Olv+wAkuEWAWLobmW4pe4aCVKN5pVegrDb0o15suPKCe0P7UY1lFaBQ9xgTOWV4Sw1UA
	 qBj+/ruH8+QN1ne6QdgAHChI1n4Ru91atJHNUpu7s1mkEjuc+uIn21Ub/U5p9nz7OS2Pp
	 ZIyhAJ5nAlvF+uz6oT6rTj6BI7TUOs99njrLCSRYBgJyl0E/2gajOb9ljwpT/Lra+B2wO
	 +i1+saU/Xn0G9P5MzsjNCZYm3z+3M60bzeu6sXLpbGPgHllneCEAlJAEV661VGyqJoqWX
	 FRwrtDI/3HKfUcxU1OoPYzohUWrjwqbzu4Z7XJjjlBgMLjX0DgVedu5hyFL3P2BWsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
	b=Ds2dj0wmQjuiKRlr3s6+414VHISrXaB38hbPWQeES+vHAt3D2jBompnUm8XStw/RgAle
	 w8Kim8IUrs2QXKy90vFMFvjFMdF87K2IGXgg7s7rnOmrSEg8A9Rn8NzoB0hqqO5EbMAgn
	 ZdwujRIgFK0fLiNX7WO80YIVUqg5wKfzFgsWT2E2ykDGpBBlCil/fiuqL8VqI+svyMuXV
	 61fgCTQsxyCBEf24xPfMGXwbzRQWBV4JkoG6VEmo38EO2azHWErItbG3PVPFzFwkdUJjQ
	 AqvTalzlXLiCzUSQyEoT1yTs+H+viqf3XKrIPFAbVH06kzQcy4UwNPZYsST5nW8fzdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCB2606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCB2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7660505f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138425; x=1796743225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=Gs1vSiO6Jhh4Pvi33jHwyot17uyhVIIiGpr3il479LOuT/+UGI8bVOad8qCFqk3vS3
         ieGl06BbpNVx7ctYG5FSm1hTOMPwb8geIxaMA54DMQgWhv2L8MFy3NQcwT860rjmyL3p
         sG89EJcCG4cK3BzBt5NsoiO9rY69jq4fc1z2uXdNNAKjP0y7Y3AM5V5qRyVonPIt2OcX
         DF9NY+Sq8GtYtAvu6zOUF+gJdeq9d05tBad31XsxFq5D7st/OgAcpuXa7jFRl3iLqZq0
         Z5yEtPXUv7M/751kuitzqr/Lc3bkhGxeyJvERBPMlEZIPPB70rZOCfh+1hwtq7lwCEC5
         1vUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138425; x=1796743225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=MFJb7FqIR0bWIlZ0t8qdhJu+mKXAZL4rOUHa3En2Uydptp4GiuJEhtbfKQNIESnTCo
         docU5laMVWWtIN6N8/bDMgFRCSaQLW1vMZCsfiGJjwWxrm6SBCXGKz5ovWqoAnbxfaLr
         BACrDdrHH1IOssEUW58OLib9W+kKecP6LFl5p6+HFeRf+c0WoUxlhRom9XqW94MYG0Ib
         yx86fADkeQ+1NZS0oQBppnkW2HShgsRjwLQCH0HalUixZvuazXuCiN3eBUY2EavmDzqO
         eMcLafRtOCRM3EqZu032LTqprJgomt6vlo42vfa1Jl8tpN4j+ql+4S09KXV86OFlFTh1
         THvQ==
X-Forwarded-Encrypted: i=1; AL+hErG9vWbNOiT0E4ETJFZ4bk/gOsh34o39pr+yXQrabCJ+QECQhKKoCay9Fd9zhI6FSGu1WkiH8nK5mBlBvTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HeyiB8FEgMo8SpcNCGDI4GFGptqVvJmOPdmq0hnqERTaS5RTk
	kXaHTTLikdasFIs23EFGFSl0GpaNBFS5VS72Gh9o4SZwTxftt0HNmfNd
X-Gm-Gg: AZFdTZf271nDd69PtEcvwOunWNjUngfFql1Ubnd6odplWR1zBU2H6sBORGcLPfyTqia
	Fd4RxBktVUkp42L30R0pu8uhmE6vY/2tcAkJalpLPY0fnUzOi7OKBOxI9xgW8d61TxVKHoDQ5bO
	HY6LavLYMwbc35AtoLX4vi/KIJf9NzdneniQ+KB8pu7TgdDLq+l32w2CfAkqOHD/2bCEhZBXNOP
	q3D94W3UFwrE+b5HTaWAJNnVnDgimqlpeImtzy9EYqecXbl4TL6j4He6JoPmyyxNlAcPWJM+nug
	tVVIP0D+2n+dbZ8l7LEYHB7jE3mpXbVs9YgfWUeHrSOiXRm+AQD/oGiehNmosgs7nAwiw8dnxbc
	6OrQ1VlofEeIhamxgVDSanV0jxbp40bohnJrF7RQF5BY8moJVED2AHr/TY3MdAmo5gCyGi2iZGd
	N21VxYxUtGpH4dYl/fmQ1h2Q1mSeu4hVpE6zNL1QzkDl8DY4YtjYyEZV8cfadZgLCHgG6JzkejB
	gPkBRrOP/rvK5ylkINdC/Awq2qqES0kN8mUPdh0/e0oXB8F6RtsU7kLDH3xkJh07jaKV9ZAVMpu
	/8iHMBN8xhB9395CvfkkPQfelQybdQmKbMeObx57dm7uEcy01lUYIaRIymfS
X-Received: by 2002:a05:6000:460e:b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4abb3b42a90mr68944935f8f.20.1796138425029;
        Tue, 01 Dec 2026 07:20:25 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm69361806f8f.0.2026.12.01.07.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:24 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	QCA ath9k Development <ath9k-devel@qca.qualcomm.com>,
	Kalle Valo <kvalo@codeaurora.org>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sujith Manoharan <c_manoha@qca.qualcomm.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 5.10] wifi: ath9k: delete channel-context timers on deinit
Date: Tue,  1 Dec 2026 18:20:18 +0300
Message-ID: <20261201152020.521809-1-alexevgmart@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Rosen Penev <rosenp@gmail.com>

commit 81394dfb9a7905472957628b560ae894eae3a30f upstream.

ath9k_deinit_channel_context() cancels chanctx_work but does not delete
the offchannel and sched timers set up by ath9k_init_channel_context().
If either timer fires after deinit (e.g. during driver unload or
suspend), it accesses sc->sc_ah which may already be freed by
ath9k_hw_deinit(), causing a use-after-free.

Delete both timers with timer_shutdown_sync() before cancelling the work
item.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Cc: stable@vger.kernel.org # v6.2+
Fixes: 705d0bf83dbe ("ath9k: Add a routine for initializing channel contexts")
Link: https://patch.msgid.link/20260911213144.130192-1-rosenp@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for COMMIT_81394dfb
 drivers/net/wireless/ath/ath9k/channel.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index 31b7921bf34f..d05565ac480d 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1368,6 +1368,8 @@ void ath9k_init_channel_context(struct ath_softc *sc)
 
 void ath9k_deinit_channel_context(struct ath_softc *sc)
 {
+	del_timer_sync(&sc->sched.timer);
+	del_timer_sync(&sc->offchannel.timer);
 	cancel_work_sync(&sc->chanctx_work);
 }
 
-- 
2.43.0
