Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367089;
	b=eWyj07WiZcHXN2b6BW7Sv+jJSSAOgBc8gZDCpYLtLvU/Qq9EU0Kdl0egkjhWEUKPa2pB
	 GRVR4RJAruU3aW7+R+oeyqHkMmYV0C8FXV0qTzf1w4PaPb81Y8oN4wP4LnZQ8yKGHTaFV
	 6cE2SbnSoTMOXRYK6fOoP+M66ZgfYWWPuZXQvFUvvk8bcmxvInFRezJz+hXrax5tZ2nXe
	 +fFVXHy6XExQa28X21t1y0x9wJZrirxN5IXB7Yn9O3AMCXe2vHihcPi5j1lqUmPN9M3pj
	 9kvJhfaWHUZlDZvRV2QoXPaUXHwDFct3RZ0QSY/DEWVd41bh8e/kTXWtMjFFcWtEy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
	b=lwaU2g6sh9RwCmEioHsOyeYo/xoap15r49crJHA5dHdU3NKkp3hpOhIQZl9ZxfxEIpSJ
	 pa1Al3unVKVAzT3hKuAedNg/tP4Bvz/gtnBrz9xuyj0/kH9fLOQOgxh4k/PjuzjMsebTt
	 9Y7DuWtSFsbXGYTJo+7r/5FxgjyBbhHmEgMKgrkIdnR1cue418AqwcNRu3kCCBQ2bTJq4
	 EpcfaeP4UJMHT8kGO98dzYm7B3mct8GX7ZLjln0gnYVU0gS20U+dEXqm4C9inVE2PqW6b
	 lyx3q5YtdmjAck06PSA8cEUF6KP+pnbqyabMxkS0noiCzgYgPTyXD9aNfomXXNhZYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ghRlvs;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0795606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0795606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ghRlvs
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f77259413aso22824305ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367088; x=1798971888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
        b=V1ghRlvsbQZgyVvpFklp1YTe/l53DE5d+RFn9KxulUTavWKJgqn33Idj0WXJ6rluIS
         kwEjHJyjFTw4fFGRk2s+fR0GliwIWQcjsCAZIOkAosuPeR4O7eINLycp+nYtTkug/K94
         bJfhdeIj1rWCiFeLIE3L03dKHvrQ2tiWmw+3gTn7dyNKXOaxlvo2fShb8DXxlagJbT9j
         YTv3T8b5fDums92UfM2JCemFBLYBoZsseVh7AuGjuYJZPX8ewV66qT0TQ6B1RwkCkiR0
         LtGFpAqWA+TfkfX4nsSQW8W5A1j5ZSi+sAzSv+v7O1xF2StIFnbwkRnlZjFfxL+cdsEJ
         euSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367088; x=1798971888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
        b=vN26JLHhfkpiUZ67v8bT+tES/sNOQtu7UfOz4CQnGTcSYh3B3lYkEuoNhoI4SExOgZ
         1XAVmAzJfK5/56yzw0nCyAJXetz1328N4a+u9fQubA1xT6SAvI6TeGLaNJBCF+vMOxU3
         11MV4oWWn0fRaStP8wiiqJKVTYPBUw0jOj/TdfJPlZOrsvIwJy0jqVcueVrswfDrTyyG
         eISpt/HENZ7aIKwMNs1njfRHiierp5moKnDi2PZhsfYC8CalAVqKEkAtiAEB00CCvtI2
         RJDLXLtdQbR94PNS2SC1pp6sVgzvnxQHLtqsUsrXptTH/mUB+wOidNkruXLA4QY0Vtuz
         CIPg==
X-Forwarded-Encrypted: i=1; AL+hErGZxL0N9OCi3OoiTicxs9vS17zOgV3Ngj+WB8jJKbRHgVWjQO+Ba6hjSEYMMef6x/+XGhUs4j2BMS+PKtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMtV1CtUcYm48ix7LEPCqpOidwqsXJgK5pNQGMXse+YJ5FaPPW
	sQlgJ1jIrgFRCBIJH+giIf8z1NFS4orxJvo/TDPUc/QKl7bKXEeb/zkji7O7Ag==
X-Gm-Gg: AZFdTZd1Eq7MQ5ebz3qY9IIL3I/WD0e4bccDhBMkLQiy4tt9gg0dGuQ+4JkdwRhHOwh
	GyykJZ6ZiJUYqZgm1frtntQtf63QJgPg3xSlUXkLIdDe0/jjraHHktqIaC2vcsLeAJhwgi6/lX0
	WCOTcXhnM/3+HtjOk/Lup8YulH65hDmnOWz1JnbS6FEzcjHnKg2hgkwVlI5DnLAxJ8fcFC3UCWQ
	WMSuKXTobdFTQNR3EbXTLC3aMQeGB+ScLEMsglfNmwrTmmte4ifRvdxqCj1eZhfUafMZl1SI7tJ
	mWxy7bSlWTY2pVWyjLkwbn1n3Dyhcsj/MzlcAe9NpJAsbthj9gdT+htxKHnTYoTCdI+cihQl5Av
	NvLNSUhECpja5EMvi6hzm0eL5HHJKYOEVUmSXSOalrpZGtIiWxsfNZ/aNF+o9EbVqEUURNsTxik
	13DjZsgSdiHq3eLsPgJ/q90qi0uqOGE8lXJrcLct+XGo/426lI/GvfQ6mLiwjHrNjSIgoHEftd8
	ctU9OnPIW7Cnk01svT4CQTPJoOFnslWOK0Z/Xk46zhjxKEroVS5a5SOKW5x48mdCbtRDGF8wbMM
	DDTid+ugshbge5N74wc3QGRPsDOPT8nTG32YaX6ecdySwA==
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr138696455ad.22.1798367088279;
        Sun, 27 Dec 2026 02:24:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:47 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] ksmbd: unregister genl family before canceling ipc_timer_work
Date: Sun, 27 Dec 2026 17:24:37 +0700
Message-Id: <20261227102438.177048-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227102438.177048-1-congnt264@gmail.com>
References: <20261227102438.177048-1-congnt264@gmail.com>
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

ksmbd_ipc_release() cancels ipc_timer_work before calling
genl_unregister_family(). Because handle_startup_event() schedules
ipc_timer_work via ipc_server_config_on_startup(), a concurrent
KSMBD_EVENT_STARTING_UP request that has already passed
ksmbd_server_configurable() during ksmbd_server_shutdown(), or arrives
during ksmbd_server_init() error unwind while server_conf.state is still
SERVER_STATE_STARTING_UP, can re-arm ipc_timer_work after cancellation.
ipc_timer_heartbeat() can then run after module unload.

Unregister ksmbd_genl_family first so no netlink callbacks can run or
re-arm ipc_timer_work before cancel_delayed_work_sync() completes.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index f121928d7e25..a819b831ec41 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1000,8 +1000,8 @@ void ksmbd_rpc_id_free(int handle)
 
 void ksmbd_ipc_release(void)
 {
-	cancel_delayed_work_sync(&ipc_timer_work);
 	genl_unregister_family(&ksmbd_genl_family);
+	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
 void ksmbd_ipc_soft_reset(void)
-- 
2.25.1

