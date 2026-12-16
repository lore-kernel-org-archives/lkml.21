Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441165;
	b=HZ8Ybnk0v5jlgtixLuOd9KhENTWZjN8UlHhVtSsMkeFm0p4s1KfjCEco0fU1Y1xVEMtv
	 3bp8aDkrFaWvaoVzr2CX26dK37RW4PVHPfnMT8uYRMX7RY4VjLYfbvPID1/ERU7vXrCfA
	 aOfLypO9SToroE79KvQdobgicRx9ZJRTBEQwh8F2Hr3goI9ell3zueWlnWP/woD8DjXxu
	 cDepUBxLw7Ov7XTx4o8foNfB3n4l/6Xn5+v/IrnqiiW+ye7Y8r11xd93EyJirl0bUWdnA
	 o803HCKpRQoUe2ULCyVaiTO+9L83CZL0hZb0jw6esy5D08+sXS4glDcuBYK4pPAeHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
	b=GAzN7lIaz0Fuv7z9jKFKU6sCewM7AtHqoqc/ELShI/SgVi1iia+fX9mbloeL0O9AEO/c
	 Oai4POaqfULELUffKeEYPBNZ8wbiKFDviX8BnuXlvF0Eu0d9QTMv8Yx9NfmA0GtFnP+4r
	 C1XGqA1WYbo2MCkSsy10IckcoWQXcZtpR0qyyfhytbX1NyFBnX8YZeWW0bfNg2nxCXE4l
	 MCKEH2vPVy0KTRs8i2Pq/ubU5EIbhowTOW6DJkHrX0TNnjy9kCFcWetRckDe3xdtyQbv4
	 9a0W1rg5FO66yNQpt/5LAm2JYEc7OjiudpAZLyNCXxfkSWLPEK4P7jhBsDIuysTXvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3709360A5BE9
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3709360A5BE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=eKLQlFti
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so19488805e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=eKLQlFtiAPqP0sH34j0Yrq3T+U7Mgzcuvdk6sE6wHDfwW7Ho6mhvTln6Gqw3S4Um1u
         ljWTFlj0B+cyk/oZOxdK26XqaTHbfGtX/j0s5NqS6OyA7dWkqKf4UddxxrNYFKG0yYjH
         vI/cU/F0DGT66nE7Yx578MlW14WggeR47Hs3P9exEVAsKOWHi64pqjXXtrLImhabLtXe
         j5wT0X3j61GWm5b9UpDHhnaQ/n9c2VQFdBfrsF9WQsNIPWcF4b5siAeFoyaEbGjZA0lV
         qNm8cnEnux9tTFKCf1ZL0D7ScfhbBUvc9qFjH12SXTnIeBGPhW7zt1R+C5xXJL+SpD5l
         92Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jr9zU5T9S9Gu7aMRTysXxlx73NWeoShuAXxZMrtFh88=;
        b=2IEd620QAjqiUUhjbo5SOaf8+APZgSDv56sWLDAWIieCBeFLxFc79ExwxdFQ0yUM4/
         34AK8V2ODD1v1B8VtxNgYhNpfHepdUEzNmF7sirML2xAtBQTinJcrd2/KYl4JC+HXgGn
         mW7Bk83h0PfaUS2fvNRYnFBNH3GiMU4nLLxuYWryekQGo5qGiZ9iGiKoVq1hItfifEoC
         xlXr/Q0Bol6/UNwzC5T/xpDi8q7kxffL4BJ7hJGgHwG3lpfEZ2V32nSJrs4wx4OX3QFQ
         XwpKyzVFIelEzQKItXM94QQ98h3Md2FRk6jj43awv6TtMcZoRo/MAhNAin/j+fp6+fLu
         wQOQ==
X-Forwarded-Encrypted: i=1; AL+hErGma0ABvrdIdXO1P88M+2VKG/ejIkSsbYRCAPd5VCxSE7oacBZIV+xRvA9oEPcY+D88IAKyNED+rN+63ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGri0B6DqhP5J9AeZieZYTKtOVmtjghOTSNsiMJBbQM+8Rn18oK
	o7ci/A8gz+fh6R2kPwBhdglbZoJc7jEFAelwNxCsWoH3wv1yWpwDgFT573doykjHq7M=
X-Gm-Gg: AZFdTZfQBFju9KtlppnxPvHdJeLBzGUSHN1DYvwAnTeoUOAge5m/2bHcuWUAC7/XU+L
	TtEqTmMblO9U0k1lSh7Ur11Up8SYLLo+WvfYBVOpU9wEaxKcbFYDrBoNOhwzTxqLyY/It6IYuNJ
	dUtMXAXHYCXwRt63Fh5xNbDPjqLeHf+rZwGIBx9hAdlicJG/rC9wI9NW1oaAQNN7Im0rX5XvLdu
	iZW9aO7kjjp1wuBPWft/dJ3L57WRcShPLTDIosmolnPo9NJaaToLKnGKc8Os6XS14WAD4yQy6im
	t/iFvO4BP27aa6U8NN+iBUNufdbFN4vUmzE+0m2KSnZqxPLCMmN2P83chS9zyvyChTJw8lhv+vB
	jBTPZb6KRlrK/pz72tSYfxTg6OdCDARkC9ITbN+2PxgOVVYD2Tj/T2ij3Fkg5M9ZclrpRBhqbh6
	gAMsVikD34Q6pIpbGyba5G3+SDZRQpK6U7/kBOjIAHaVDmE0prvm2134zbbFuBQkW5lNkGDA/Np
	tBmnKWk2IW7FaXpQfpFK34HhsZXYRa4/xSKjhYAFyf/bij1oZoyLhGN20Z4ODtnXsIc4BzzE/S/
	JLf4RqH22LrfJ7UWkJwBvC4I1dkOpaAyHT/yAWGIFXx4TlM7NWH4YjVUP4O6pHQvXT5fmdvUWJw
	my/J6elMm0wMWx/D3bfjfcO8kPbLmRTNxG3wvubj6hVhQQ4EUb1fKADVD4N4KD9PT05yy2mM=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr38423305e9.9.1797441163692;
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 12/16] ceph: fence the client if a snap message is cut short
Date: Wed, 16 Dec 2026 18:12:20 +0100
Message-ID: <20261216171224.1546604-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 2352e83f1389..7374ae8d70f4 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1054,7 +1054,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1092,7 +1092,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

