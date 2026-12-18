Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596770;
	b=fgbsOrcRENC+m4qSZsxLoC/ZHAyxHQliVUiivpd03cKFG9WSXevrEfOhaa/aA7M4MOE3
	 hyaRs+WEvaNVM3LDjLLsYDShf8PIxjuBcU+xgKgZfvFu//fkOBaHDX87lwxrfneyantvp
	 XB2440ClkrxoYSphbUP2bVtSiXEABmX7LqY9nvFRMnuaQ+aSXi1yGWwLaTKG9ai7n9qnf
	 7l4RcLpuhh99CT9TnxHvj7BAF51fCrhtorvHTvSeNrqT3NIHI+zsC9IQwCFGypZ9Yt++o
	 IEJ/tovpKOfXapizKLZqrMna415/xUQkSM4WKijOskTKbVzcw4CzkCgOuU8zU/6McrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=yE0s/vmSFSVoatXP2VH79qoFNtIiEySY5JFA5k1Kioe81ajLF4sKQH4JAtSJZs3C6w4v
	 oDt96wQ0nzV/ZwXb15vXcXlLQRr1VP08dNuO2pUL89U2ng/eoeBsCOrKGlvBNSs05AoLJ
	 5crWVZ8wclP05KKgeF4RddBlabm/T8oXZLNaxYR3SE8REgNSUkLFa7YwWeEpVVOKrGFpZ
	 GgKQQCJ57ignGERmpX+pIzOM0kCl91LfacHaN1YEma8A21Hxp06UV7EWB3/0WblJj+vbR
	 GBmTpb/iW+EzGTxoXAlUZADGFPs++gLRijAytVfLJTyHD2C/hA0d2E7n3DGPnjp3OnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3FC6073378
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F3FC6073378
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14557125e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596769; x=1798201569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=UmX+Fo1VBGN7njYd0rYqy26Ey9R0WWDnF30fDmWryjAtlhz5sD5MtnYKsR84l+/GMS
         BFWvhNvTqrLuYJh8nPixkfLJUvg1Jj8a61hG+mdFg7YnMPLLxDB8FjU/xlgV1k97RHS3
         vI9cyfpEVduPwhRMqv9ODjG96695KwqQRqTiUq7yQjLwfwt/Oj8KkSzWwudTMHb4zUWq
         qpnhk2RaJMI9LQ/z/cYTDOPCEb2lwaFvgi1v2wY8ZAj/nzS835XqqwiPe/9u+e9NZW0V
         /LXGarQR06SUPWenzMZZhJj3ifl30UEQLVQHL/Kxtq7xFlujB8RQ8UF11lQrQz2sbnu4
         EqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596769; x=1798201569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=WDQXrMaxm0DBOmKZK8I/Gn6pG+zY45VM+Wk/5kagsFltK3egGyXJCsMIBHXjwvYuoe
         D7iDAgA3EJxeuKDSbQ4Hk4d8iDIMBskzm19vzHfqcwTX9G7qnrhPTIlzqIss/yDm18vG
         ZuG6sklHYklbfZ7cidLu4AVQEy5gBNDUR9LjGGTKv6srC27HKAJP2FbBLPUBCYcExjVR
         G9MNGANR7j7qIVQoPVd/9dIkR7/pIQBLkCB8cFF1mDhDnbd0VJOh342N5HK354vcjJvH
         dZ9eVKLz7E9r/oaadE5/zz3WZnaplAGFIKGonIrQXU59NBCYtzT9PzRnoJWISqHco43R
         0E1A==
X-Forwarded-Encrypted: i=1; AL+hErGOWR/z/4PF2481gbr8PRZ8CHap4Ww2t1PLreFYGlA+zQrzt2zgIEanlcV408+l5Hw5w+P03zW8qpYvAc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK+sC2oc2kTHyZAA2CmDlKLWP42Of57o4qjFyH5Zp74Jj1mw3D
	ytnLxDGwM29rkWbDRbA6PJCxPw9jSGvuEeRGSlDkzeYu/HQk32oN4q2P0A033Ms4QQM=
X-Gm-Gg: AZFdTZcx02dFq4Hx/ZDTcPIrF6ph48nQLECYiwbhxUEX66HL5zbt4Nnl6OFJ2qY/KwA
	oXclqnk8EiGVK+IbbSPyac8sCbwhbguYeVUOG69JriRYHKrafgCOj5R3GbSrBCoXEVNfllfvT+e
	KQcz+rY8N02J78CtFDwCfiDHoQdXSGa2yIyl4JVpbu9oYMydAQWzcA4O6RxNEmaAXwEG1Ep0ilg
	7YjnAMIpgi1B+OAWvjZJNpC8MdtbRYm+ux+BPO1MKKI61cx7i5ZUX6/p1Pk8ZN764zMEiw4e8BF
	5Z+BvSjkNcLZ2D5gHBXtMkKn+eBk6CZ2ZMiKDONi6XrSW3icA9w6rdyPJIV0MTUWqMST+DGtKg+
	Yg8Im0IZYXg5fuLQh0HtlwJoD30ncFOFZIZ00N01hAzytBl2BOq3r7/A16MoBD9ZN/yIcraxqLT
	AXXK20OdnQz1/7nYB4wEMjl1+jfPz/dIx4c0OTYYTsvXTGOfk9ZxP4i5eRN7T59VKplBApMm+Oz
	hGR9R6aqi/kosmsWAvrft/Rw3iyBbqec2T9gpMI2BnOcxn9aBvxydrVZLz74sapOzmv2xRjrSnt
	ewzdnigcivR1C5mSIvfWnaepuCWEwAby+bAMh7Mce1Kw0vSqyOm7BuRYHnk/67pN/U4J3JYaPyN
	lArGkCB4AL/+ZulXvS0taZIwbYQQromjIT5spsui49aXFREesUeg=
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr90862135e9.9.1797596768570;
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 50/51] ceph: put the split realm if the snap trace is bad
Date: Fri, 18 Dec 2026 13:25:24 +0100
Message-ID: <20261218122526.3429257-51-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ce9e6597a47d..0eb5cfe7f50c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1181,6 +1181,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

