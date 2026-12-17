Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526806;
	b=mLZcsDUUiK5t+tm6uzoLDlibRckK3jDevn2zegBQb4DIjCf5EoFGvOH8AGr2zxdbz2Ff
	 FzLDnqpFirvLP9WdWzcQ0v/Z7HP77iMn/TD3jUmqCG+vaG8T1LAk9YLvP5VZnwzHgSRnz
	 hpqqe11hDJE+YsAmIHVFPASZClKFAsOdR4eFUtmiIaF7YlEvU8JDOUekpsksFyxLHT9Mx
	 kM8ZBKyrtZhgWZK79mycfxgcvQQ1cZmz3EEJcV6rIpITfgFMlrlD1ZJtfKjsYULpBqRSH
	 pqWo11W/POioNGeKT1SsQgPiLtgsPviAL8JauCA5mRqUUMO4bOHHfhjEDnbg/Y9Puxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=scn/6xPge5yKNH8rTvrdz0RXtEEqyNmr1haL0/qOTR9+O0VH39Vyks+UKV700X+6PGHz
	 izdmeR4nOZ7HhjZzMLQMkP199rlhIuctMTj6+tpyomJh4WJtAeppWFTQCX+JkBOEE6BqH
	 F7WTDDafsnIDKkuOh6njGwu3C3M5XC4yTp9CSOT5g8ANfqU/ecJpsYcf1gyiBlXFPDPWV
	 E2vRTBwj0MWenefYxMTs83jNlRW2yVtZd0uSUZL3m1InJXUfpFk4eomv8FL7tBs0ggoOM
	 pEqCAbzCKqoJ08y6EFB9aO/TY/AIeLBdlwyP6xyW5tjPI69neVghMkrxbB5lehuehMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF2606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BF2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R+7pposs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so8063805e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526805; x=1798131605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=R+7ppossfgcToJcbPXdhY8NoDJRYbh2aDC+uTABoDPiIFyvrQBIb9bqiH5BAXyTzJx
         1Vge51+EW9+tHQ348gOKNcB3UwXvVroFHz1DVUM63tdruO+TU6jdHojhXb3lfn9hGwsx
         QedxgKMlFIFTHbJJRDnBK/FSO+q7bwJ93I00d98I2swoHCXzn+hHXyEOlOU0YMc4oH50
         3wIbe0i11fpvtfxG5BV+XjvmjRnHvPlEI4XJYva+/hz0ymUX53xUOOyhpTwcbRuiUtX9
         uwC2SJxTWApnL3oX30AEbaimqi5gvEU6n613q0smU52pMbUP69jWb9yyOKx6eFjIdkhY
         jQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526805; x=1798131605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=ChDr9GFiqbbe+ic/LcYLnU0381ThOOtrwUbSg7fDrTNdl+/yR6ajHzPQtjcNyVx7Ed
         TVkkvapXRcrN5GgTatigFpjxH1eMo4D/TjtnjfdZFjdnLpAAHdmdIh8AlUrAfv/IdUcc
         Sq1QPOm2XWaB67T7AsAy5zCjLeeTrokDOb9mkRr51j3gE/OrmpR3sDhEQvMqKg/G+nvu
         yKR3rADXEb8ys9L1wx8ESZ0FeDaFibNLzLEXMctM8RazNHN8da+uG4ozAt1HTD5nWYaz
         WwUWfme6SeSvOwWG1p4usdHo5jG6HxdLhlvrViJPg8uXWgL5l6YRiEx3/g5okeXe1vov
         IS9w==
X-Forwarded-Encrypted: i=1; AL+hErGLgSsvtRr1yU6uiNeg5YLmKUxVokqtTdc+IkZD5WSQ/6C8yui4jIZmG0Bol97bXPBhvNUSGKEUSBdYonY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsta2+icK+19hWTiWeYUtuC5p+bf4yYxvuKVb9z0vo6UHzQbpR
	KbFqUtTZI/6DPHxRC3wFD7olzvV7CWbwgpnh/iDMJqQCPf9UQ2dBG3dbG3V7+haColI=
X-Gm-Gg: AZFdTZfc03KgylqgDmHvA396HkKWgz75Zvum43fS/ZX2bYKdElS7aY+7e4hD1J4hKp4
	sxB0ZImVCJfA8TLDz2UbMrr2i/dZMevmYtwsB2RCJhaK8Vc7RfaUIJxMoTBto5jygyga9ljLXPk
	5A/xGwDKOERwfTGGz86pKSEhqyAqfVq8WPJGZV0YrO6LdzsiwjTXc23UaNLBydQT+OUTT0e1Nli
	iodNh1CQU9xqM0Kohr+ESmrQMl4fN0c2wq6A2CIFpfoCSWVd4CP+LUBbqncOTUwY9aw88gGM0b2
	6VzUj7h9qxSR8orqd3C3lopxdkbrZ7YSv39wdbWvD/wR32Mzsl2foai6srAHefN8IFDvd80sUwS
	APvde+nAj3st3kmR7e+4gVoH2xAxfLbvaA7trEB5cECGi/jIGqdQ/wIE9lzYkEqbj1jreBEPhjd
	tGrcGCiXeTYgNdvT7IGEuhMmkhpycj5o//JgzF5K2wAD8CyfHb+e9HbOyuQf1vWlPbMUB9afKnY
	y6w3i94lHbTkER0p9YtUdzAWWGCACr+yXH502m+hQ8uklgMqKrblKuMWpH7t47HI7QtoxvlTJ8a
	qO0iot1NzlwrHwzH+fAdINsqLAxqdDNFGgkJ7orojb3Yq3xTF95NksEIq3J/ILSljka6fHKQXTY
	usw1vmoYtXnntKBjrrlQqueSdfwNgHHlBHwvWbmACtUZUwVz/cas=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr40290685e9.15.1797526804517;
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 02/43] ceph: don't unregister a closed session twice
Date: Thu, 17 Dec 2026 17:59:14 +0100
Message-ID: <20261217165956.2732454-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

