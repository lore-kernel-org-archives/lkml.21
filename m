Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839549;
	b=r+SJOQY4gaPysPgLSxyFN6mUMg5xNizYmH1iErBpluVYg7ZgjoXcyAuwa65fYmL8xSjg
	 PrhGx91ixjxV5JyyYuBRPCexUkr/ul/jDLnMKj8f+eYCeiIDY7MFcOSNUacPfpQTXj17x
	 MPqSi0rWcR3q2X44C9ShdYMf/y1vUybJRhwYjFlIP4Oo2Viw5UoyoQXWSqqmgho9Lf98B
	 BsMB1EnEH4SHAJDz8cEe+Znm71RZX2q5BB7DHQPjuyk9DgTtrbJNAhMdJQ0At0m3CVOPg
	 T1ukerrYvXH9CWPEDU4VKlT1DShTUzyifN2h0+n3nybXOZOBkANZtBcPs54I1drag4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
	b=p+Vk2NOYYXbLJvmC96HC4lADmDRS27AAT0dknVNzNOfrO9pA2FVmbn7KQJW8QLMri5Cj
	 fFwXcm9g9p5ZMItG09p/DVEKnce6TImm2uxAGG4orYVAZP46Y9BiI7gxw0JkuB/JXtp99
	 ykW2cTVuOpN720zeIOS/Mw4wEDX+bFkzNbq/1S6Tva5+5o5F7HVkf69nISfp9WbRiwsfJ
	 oyi6LJ/nHwA4bRK6LcTSYNzhfzMx8cTIsnzDeY+1KJg6pbXkizNMXxGDqrnBxc8zeOCun
	 pMctntDjf9Isg5Uryj/i0DdZtzvEpI/Dgx9pLs4mbh9jIQT5UzvnSn5Yncvzkw7Sq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A91606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A91606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F5Rkj77X
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2292874f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839547; x=1798444347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=F5Rkj77XJBWcYzbdifd/5co9mM1DCRDYr1bkL5XnIjVoBMe6rs9H7yW6+Go4lDQyi0
         s6DbFSZ3uoORDf/pnwOWrn1lhd/wEb67nU0arSpOJuBsjg7HEFnL7QRkM8np86icUKdu
         GONREBjDlpuSmk/PbT4UgiAUJOKk4DvPDYS6rc7Y89lohqDS/qxfKsk1uiLECcaKp9j9
         s8yUcDhw5Tm6xC2KaeOzJkanNzsYZBPWe73JUWZFmZNIZZaSS056+lweZaFeSa+YnuDA
         JuiOUL2MAfn3KsO8U7wMHQreb1JJF0Dab7Bw+S5e+0X3JCB7qx6zhBbP1XZ/w3RKswJX
         diLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839547; x=1798444347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLBfJSPWEdrkqWtwLZPG3vbALkG/GmVzX0F5q/2PhJs=;
        b=MIvWsuaTiw1Ex7uFRflz9Xn6YXl+ivyZe3fB727AaSzNsy3KCoDHifZeH2DbmUoSZK
         Fo2ft60TeH+M+inUTcGTSxv4FgODbTTcli67p+2xWANDyBcVXsqI5C/VT8HF5ZX0deX+
         I9PKEb4JWoT+Mdr7d5bonWSGAcaETUKnAKWxo+aBsVp7twjv5NQOtvGrrR1oQ3UeVLAw
         ezONhZmpcr30F6d+Aoj0Qy+MGNfPXsneIlCiSz6Aks3JsYaONVOFWTg4NVC8+BjClTBO
         AJrWT5+djeN/qjaNrvNVM4flmtvFOgulSYPpnTq13fRYyLH7NbLz4DvAvDpXV6BtrFgi
         QFQg==
X-Forwarded-Encrypted: i=1; AL+hErFstlpcLjiqQUudWecShg7JH+WVLOZqlg/XohpqGk8Jq6P5ijSQ06S9v77Wew1RROtbdcgfkkQb4F2l8tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD4sI5LYs2ygX4K0/DEwSnHmpgY5c9kEbZ7EcJCicG4dJgv2pZ
	xsrfyNwk3y2r34bRqtx5gwTS2QRAoFHqO3em56oGcvMjFjnJGBcLwVeagd1RPnYpa1Y=
X-Gm-Gg: AZFdTZfwAKvOEzWI2EZtsg+ph8AIkFT+vVrbOUUp1Mh83pCFimeb7gI28Mvafz0l5vO
	VohdTrxgz59johq6ekbov7JxqizaBzQ67b9MyCqpbpMe4hzPGo7cQQXYEDD8SuvGxidfABlb/N2
	62yMXBzq8vAL3XUMjIE6gMEDt1jHT83kOMLHsdYNgeBWBrwUBXngsGjgwPe+M6b9dxuiGMyw2LH
	dryZGlB0LsWBqiruiLxS6WalSMq4wm/h/Q3IaPGaQYSX4lw2Ufhjg70Ntq4NqX8Z/phTHbLuTCN
	F2OCexv44s0eksqbUqModYfprIZ2FA8cNuq4NnDiYa1wqiCx/Wuv0CJFmXYB/Kvc2SRP3RXvQ25
	/6jkvc0Z42tP8idH2DfakgbG7pBFOJ6R70RTNb2rH/s6Qdb+w9BvK5Rm2CQsChphUsN1hy7UvlE
	OtDQl6Wbpizgv9CDNKREdhRuvEGyR8e8X/oaoZtavSJ9I0W7gqif6754xVNu2ViHUK8WEVMGZcV
	aCFaTvxQIcLj576v20GYPqS2SRV+vQ9RU2iSvEKo4W/8ccImoofxnqaqkBorWUd2LKKT9gawFpn
	Yi4eDzhFPM0Ol7RnPqsySG1K97XvA4PrTlmdUMPWTVhET28WdBP6TdZA7MVXcFj5ZuHVzdykJe0
	cJ3YqHx783UNFLLjIVYp+dEALZ+UmHHOUIkGIQI91feCmQUbOhA==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8090876f8f.54.1797839547290;
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 02/64] ceph: don't unregister a closed session twice
Date: Mon, 21 Dec 2026 08:51:07 +0100
Message-ID: <20261221075220.308494-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
handle_session(), but drops mdsc->mutex in between.  If the session is
unregistered meanwhile, e.g. by ceph_mdsc_close_sessions(),
check_new_map() or a client reset, a CLOSE reply unregisters it a
second time and triggers the BUG_ON() in __unregister_session().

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
index 1e704151c675..6f9c555ef229 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* may have been unregistered since mds_dispatch() checked */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

