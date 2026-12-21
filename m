Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839583;
	b=UhoA1z9gk16yyE3sYweRV0xRp4oArgrtTlwenZ/hOjk+H+u6ieGB4PfZN0mFFAivx3Xt
	 uZrSDKJX3QEajoCW9Mojh++yuyxWwByLhikSX9WsVeBADCKMQyPgiaNo0X/lYGUsxGcx0
	 mDP5OcEvN3xhYjfPjdTonsLNjZeXvuzLHBUwxWbvSD12X7Bf7NPO2qvtoIzECX9gWMGxn
	 1STJs89WX7uB4O8YVbyUXewWewQVaCWDtRKHlId4JKbt8YFNe/9PLUG1pmL/GF8OEDraT
	 MBHpvHANAIOqQe8tBcPWXIqTmvsxMJoya6Ni2NzQ/sJUATz2mVRFa+cbL680GVeFBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
	b=2fgn13n/ctaBeyDtqUfbG/ia1TgeQTn9/96mezw0Jf62szVdD6mXwFKnryMNV5yXxAYo
	 3iho8w64BzR3MMKE71vzTadZEZqS1fI306vPNBbB0JEJjFI0GjMKooiU89KqL9KODzFa8
	 SYpUpZozlBsf2/1ZLLHq5Am3zeKv+BJX+cvjqJyN40lvURA7hWUoy6Id5ftWolO32eHwQ
	 hn6fPvjo+5YIoMNaeCZxP9P41nosqcANiX3gPmpwiGTfPvX1aNh1wPszqMuhfqk4+m8nh
	 3FKcXaVkn7NbqzPBzmqSwa3YRSo7szwP+9oXZMhOD9gjz/vzkYh/Tc5dWOveJRnCkjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544F06073DC2
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544F06073DC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LbIAU4Iy
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso11510045e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839582; x=1798444382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=LbIAU4IyzsJ/uxJFppPYcVwPhEmcJBaNaVyX9C8WRx1khJTIdWQ5hXMm+tJ3GVfzl3
         7NQs0vwYskj+KLQQGvsN4aMU+hyZrH2nzJP18OrB82a/RWoWnbABMQiy2ksn17l4LNyj
         wq31UAcssV95G8LTJ07wxc8YPhhEltDhJv7+5KsRvmir951jFljK0S+b2TPHAPWHbUw9
         zTO0J9IOH68JiIbb9EbzJfsNBu/RjlX77ek3hLhGdTrd566AZ0MfHKBg7ufi/aAXAlVM
         3FlzdO3Uyj7SBLBXDCgBFw3oN3TRj6wsX35GWTLZ82ZMEuo2MFUHTw4kd72h3Vaq/U7V
         N0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839582; x=1798444382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BrDSXNUttE2q4+/ViCjQecLLzs3654FmhoS3k12TKLE=;
        b=mbUorgw0wAFw3WOBW9H6mT0bTlAWeCgxqJjln5tKX4vsChxZ23OQJKplBOEiL3Mm+n
         hjY1bBvDY/vBRu0tLFFBM3eUFU+plaxMObuyEunJmcd3v9zRA3o5RpOsB3KsGOcwlC8Q
         CHWVtFkRUChXIueM1BkJcj4qHZnbvRnjvZMC14uL3hEDBWYA/SdZsyHx5dEhcQoepiLJ
         y5TaS6fYv2WEdzqUapz6r9HP5Wvw2q2ugCcKr61k7Y9KsyWsijx2/HRQdT5Sp2yDWVrN
         bXRbYBgwTBZXlqWMHUlZ+sxgsdgEee3yo844uWQU0jxhB4xlELDHf3ocP+Wq+OTh4uZa
         VqQw==
X-Forwarded-Encrypted: i=1; AL+hErHlSWfwe5IYg8Zc12sb04GAAizTSaHko8uq9sn6dQ4YLo16HA7qicKSd3VFFJSXZq9p22XurxvkWG3w1j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsCMa4NAUKKBjqEVqwDENtsBLz5+ySUfu6RMwe4/2jHbDSHBhT
	JK0NXtbebp+5XitylKRLmrJTYXb6FGUYdKJR0nxAFPElepkpjw1+nY00benvrPps2VM=
X-Gm-Gg: AZFdTZezSYUW1ljl7MKVpQSmzZFqdtSMbjU5D71YEyeKT6ECmUBBGxkP+P10+l6v1jh
	MghUcZdliLYBuqpbvKrmufnrJtHtKIFl468SqL1ObFcrCcfH08g4Q6TxQmiKmoCvKHk25gt+N7F
	F9LscMx6rULmnlrUmEWj+3MZINNGL/FVn+HIF+Geebts7tNf4U2yDGMzWQ2eXZMbdPdJ2Q2jsUf
	pPTBjzX/r1uCEs9PtdooEpAnRB3OGr+hkqw5LPF1bAb5R8NQBNV9sdR6BJcxTdkyQhWr6/CmArn
	BbASOr07bktwltRg/mWPK4mR+tdc0CVoB3smHzq8/kwQ1ugidCZQ4ff6Rg4WsJ+xx3VriNXGrNO
	91BYfZHuWYBNF8o9z1n917vHo4QgDUZm1rY3wU/paOQbilIp2VeEmxesW3t0oJ5RP2nl+/HWfTw
	c6feMQxiye1LwDzhRRMQQOPotj6gZmPwtxLG7KaJK26/48n6v+3nAFw30rturB+AsqnSpePgtW5
	krnlxnVvEtGrVBCo2G7wTDazO9j4Gb2b3l+0uS8xT3K6/z+ot+XO9ypJ+H9WjUGnlCA0OyB2JoI
	CnPHpf2ijXKOB1y71cRFqygDY2E8BBy+BISUBtH81C1mXTdMv1MaQK/Ic2VRespHxbnkLavrX6K
	1UYnSR4rB8HiyHXT/h4wyu8Far/isBuUqMmIfrfDN4yiLkYC6Tw==
X-Received: by 2002:a05:600c:6610:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdb28c2582mr109022125e9.19.1797839581886;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 51/64] ceph: drop replies of requests that wait for a resend
Date: Mon, 21 Dec 2026 08:51:56 +0100
Message-ID: <20261221075220.308494-52-max.kellermann@ionos.com>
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

ceph_mdsc_force_umount() cleans up the requests of a session that
stays registered, then kicks them.  An unsafe reply handled in between
links its request on the unsafe list that cleanup_session_requests()
has already been through, and kick_requests() skips it because it got
an unsafe reply: unless a safe reply arrives, the request stays
registered and delays the unmount.

Drop replies of requests whose r_attempts was reset for
kick_requests() (handle_forward() resets it too, but resends or queues
the request under the same lock).  This includes safe replies: after
an unsafe reply, the MDS omits the trace from the safe one, so it must
not be taken for the whole reply.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bc29fb8e62c7..021b5b39d2e1 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4335,6 +4335,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out;
 	}
 
+	/* cleaned up for kick_requests()?  It resends or fails it. */
+	if (!req->r_attempts &&
+	    !test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* dup? */
 	if ((test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags) && !head->safe) ||
 	    (test_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags) && head->safe)) {
-- 
2.53.0

