Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839591;
	b=zoI4Y0QAWliUrooYPbSujH/38tIw//T0H2s6cDV3KS1x+iJPQaQ8Y8r/xALt0el6HlN2
	 HW0/fyDDBOdSl5BSJojBOU8095B4fixMIjtxUzDzws+LDK6ncj/Nkl5jEDG7mQDMX/Nju
	 wiD3nPugvdyV1P5NBY08WCjmyJjztONc1BAL0qYjfArchKgWYMs7UhVXK+WPm/taREcdc
	 V5LQCJLp3pWXqbOruDaaTKLTz1AkVQ+z3kZ7uSdr9YN1KKGFhsyABKIuTrG7ZP9I8zdV2
	 0tnwjgKphXzBa0x3bBLd3JJjXPxVtQvemEgfJbRNb/COPKeLdJVdaZxBCXd4GeobgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
	b=AjfOvN2pzbZfnX82WUSZc/30AaQr7mBhY+fM9K/NddAinNUEk6s1Muw3t36jKvGT7lq4
	 j8e5PNmUiAOk65SzkH9WCZYaHzaBf/raJbnJpkqjarnotMSkSrxZkOPvCXPb5YAOXS3rs
	 qn0qcyPnbkwIz1TxQzmF1WhEKXyeCJEwNZ8wMABLXFGXgj/EV71mwxX8huuDOgpNEQbjW
	 Xn0vvhNWQ6mt8ob0Hakbd93ZH4rPtAKoqg+nlq2UY/a+BakWVVnbtZzDTSy/CTbu8Bl+J
	 4bpYESbzEKk75igC6S9rcBCj7/uWz8J51Fju4yNFrsXy0Kn8J8mTJVPXDILXQqoG6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BD26076B5D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BD26076B5D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=agqQ88j8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso608323f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=agqQ88j8q7MGbokfR61rFMN+rjWMOXRIASyVa+F+e60DctWLQbMmi/qLcCVwE4xYZl
         gwqZb+FVtexOuzbHeWR1J5JIqc3oeQWtHeRTQJPQNLHntzFrywVtjI059uVOG5nXQ8na
         esPobfqDiRbh8fK+7IqYZvde/Tq2YP7NetuLTElz+507qTqMMzv8SmORVEKeBRo68c4w
         /NAM49LkfAeMDjoS2I6f/ngmFb3qUnK/AadXQLRPFElyKSFT3AoNxv2hMGOq28Gk0RMI
         QUJDOGV1/9bnK0oOvn3TA/OUqYukzTsFpjn1eXcyyuaTpnP5xic/CNwyGd5fT9CluRsn
         lndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Khj1xrROzJaHNICHknjFqD8b4tCQ/5nWcJ3g/zOjviA=;
        b=BvqeGGFNn15SHa4UGwMKT8KjiNy2Hwx+cov+aGXdx5yFyEj5sgPGk5HYBCpU1SthAJ
         yENfxG1RNK+SMDDLZ6dXj5TRi+f6WI9ruVvolQ6NE3B2WYMSWgZScLOx//foBCvDlUEZ
         6l6bSrFf4UzNuGg45s7nVWxZOh93qZSNyjlRbhBWov/aE3GlrGS47v5qz7jFFoLssGVc
         Imm9NeUWs1EMCAJMjOka7t8cFCvmAJ2DQqwTSKxAlXMklE4kxMEMPvdB8xYIb+Ik4Uzz
         vpEaOaVFtECwISjm+qepqBlCXxu2F012duUmgwtcyNtE6A3BnZYgNwFb8xCYSrRDkYPb
         WSEQ==
X-Forwarded-Encrypted: i=1; AL+hErE405o5ZL4+6VGxbu5xiVfC0OSoxPhJZ3QESq/MUUaAlHzDYTj6WXhLHnC0H4nTqpnlpy8mDRVVoHq1IGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkQ2bNK3rTbCw+iIaTwV2SmAj0AJfHV1WnqMkZ4t/mFVDitIXE
	KBchYR+8oLcdop3BGQ1872lZ2kxf4W2mUT23GYCqpfHNX+PLjBrc4vXIffw+pwLrc80=
X-Gm-Gg: AZFdTZekCLbnleEi/P9STm5HgwZqQeqBlfJaydfhEB3ULyJbxlmOpGAY6JSAKCU5aEA
	0Xtl9rk3W8l7Zsh3vPXFnhHOsvf1krKmpwEDlAVycEtohZFtPklJMrT1Lm7RCCbLObFRTEppL4l
	SSYZYNzdsvzvQG9NeCRO4p5HiZIsUnqGHGljmAaOwbov2q21LGcDzsK4iViqRYPERp7rxS1+0py
	xS9X9l06zQI/z6uY3pL+6eokE3SrZesAHE1Hbw3QcRG3otLeCwnIs1eBH2mQ6UEpRHoCKb2hpr2
	maFzf5RsUlUzwYTRSKbQi8cQUkFgRv05zW54s5IS2q37pYxQPh/1M1ndqCpETe9MPbYGKOIHKoy
	ovyD/DojZoDG75cteQcdY6rDcdnYSAYaklGKrfnx3qr+924SPFooHR6IeH+pgW8QlYbGw9CNmUU
	/9PJMY9G19l7LmhLZq9oykWcljUb3rK9q9T3iIATpUR1rUtUGPRiWCBeu+LyZCZE20r1LZKXb3y
	Z9vx21tuJLARp/7LKtaOUdZH7cSmNA9UO11wpGCLqtG/VBsxmYrkaoRDIjZPLxjY15Ncc+KoEgQ
	gmgxaKBg1IsE66PcxDi9pH1j7RDMP0oelbeut6YpLhG6i4dZVbzKmyynMdHmnMRGpcY/wlKoNND
	sx6cg2t6MrVKUeQyMOV3gG93HREroIxwvRFTMUi6GU4hQ5G3XqQ==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr85418765e9.6.1797839589651;
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 62/64] ceph: fence the client if a split realm cannot be created
Date: Mon, 21 Dec 2026 08:52:07 +0100
Message-ID: <20261221075220.308494-63-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 2f1e5ed4a9d7..a8288f2a49c4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1113,8 +1113,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

