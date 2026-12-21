Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839572;
	b=CQjx4SUBW8q33e4yQveVCGUD3X+3as1NNK/iz0K6F1daaqlhRYEsze/SW3rFZbcVXe8V
	 nZLYGIUHeSmwilbxhPmD02NeRqWzVl9hsY3OTBmQVxuKcmb4RHUnGUm5nKH4QXVBG7MmJ
	 MoPjzlRqP1Pnwfof9AEujRKYjqr7d3CCQ2+InUz4vREXpqX8mH+6X1ZYyv+uSirjaexbJ
	 zhKxDJkxy2mjO+MSCSFjQqZATvpKX2IgGnBqB79EOfyFYli/yOwQ9vJoS7nwooldShBai
	 BPMfk6KN3r4zr6nR347CSVRkGJcr3yLhmwRYReOo8urG28nqFOFMQjox+M+1Dd3mb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
	b=uj38shLfEQjR6QLJWU9AdybkiZ7nO2z5issvYWf50n6TEkj/DoHKkTnMu2RFNCt1JclD
	 vRsEaW/8vfLOrL80msHe3aBsYgdjsFkm8ec29B4ibTwO+jjeWuaqEH9Ps0PntnPJYG/c/
	 OqFiE/+NhgxoDINrAEzjaDZ7ooMqObmLzBjezvibHXN5SXT9KOt6R22WyONvW9tN83bAt
	 nXIW1OYbgKr9IKw+la6FAZ3b96HFdmVWqwzmdcTLHWEZaIFjAJldIkKUn8uvS5eeXKq7f
	 0RX0M9JNdSwsH1VbpkviL/Y1MV/lwjB4Abw9+dME15I/He6izmpFCRjsuWK7bYX+kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F81C606F892
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F81C606F892
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693341f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=Y7L6fen18/yIiiGHceyGQmNZwY9xMcOMc3Lrmb5MRHW43L5OPVzNg2nCYOf3dTi7gk
         nZ7KC7JJLjnrCSj2/xBzh+s5F9UoeV4P/7CFDrTOlfmY2wV5QvTiCH347oij36PF3gDp
         WT3RkAL7tUJLq+0NHiD2dmkmGsp71euOuW0FduB5IC4yCDQc1lCj35o6Gq1kJvyx1ASh
         IKJY5IrnN4eCRspqjdEbHHDeQ8OeuztM85Bd9TNjMZWjNya3m4IREiyXOj2cKvpT9bLP
         b0tv0FCp0YAaj1sPXbvLS/cni63iFYUeDlNsOZ3XeMs6f4bz/4MWgPUJQi6NXADdhcfW
         OIzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=WPNUgSmwwS1u1zQnbe9qIHRRLjFDjPeszDmMEJU4/PtSir0pvX8gxxOdrUTEJusQyt
         pyU1M2vHuEMpeURA3j+DHZ6QMQYUI8ee9B+vulD8/xqujUgktXBBWuy5ELarL9n47OlF
         7wrb15pCT2rGSYZS24yu6ecfB9S2wtO7JUH8NG4twmsND9PQgvGutlb/DrEN74CZzdhE
         cbKipze4uiret3fCw04aP9udZL935vWH9AecO043CoJgvJt1szz9jBlZm4pqwJqqHmAV
         xaN1l54ZnWtulfD21gmgJIgtDfwWxAL19tmlyIWetyULRIVOI6/Mb8U7xpRiByW0eko/
         XrPA==
X-Forwarded-Encrypted: i=1; AL+hErHtWtelhcc7S6Hkf6hcKFinlzBzpudi8+qNvOLUdg3DvitvXtQkVN+AtUFCfLxZjq8XL9Mkl/beXXbkcZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkbb5pA3z2pCGg2/O0DN2aJ1tui0PQnOEzSbpf6gz2P/lc6lVQ
	W+Qf9g9Xgzu/FVOA1W72RI8WJAxMOii/D7rP+4iQStp12hw9dkuykjeagqrfCo+oLM0=
X-Gm-Gg: AZFdTZdoqC+jyAgyJJO1/A8peQaf6S43fKWXjkW10s1d2AZABuWQQxM4OJyyVMM1FfV
	PLjBEU+sOv92oTDnMPGRDucEglxwgWTUx5bO5SN8fvHwCKFsO6jDtuPQLNzm4yCnqA2CgDSJtA6
	ZO35DC4FOtVghI2O4qe9oHQverxFKYSNrqGtegI6zWYvFaMmaPtZT7hMbSEKpA8btmIpDSYsFtA
	nX0IqpFgJMJTRQDEoqg3KxzeMsvMQft0ZT7DBLHZ9uKTfWTIihiCwcj+t0GNEF+muxbSncGtVc6
	yVXrn7LiDKaZk9CjhC6iGKkeFXmvhNkualApAunw7fAAqohLJ5ntGTntrcD9eTHidHJhYRNCBQ0
	YTxE7uq+qDJsjESrXf0WDx16/G5kh3uGWPTAZgGbvBQUmmqqj3ApFZ/b2flvO1NSEzJ+FDHqikN
	zXcaR78S9Xsk6dQwYdC8cP6ISoJV8RZF9GH1Rm7oxdZeAdLh+d8n0adA0BD0154uhH7x4vykpLq
	i9AToXgvRIeHk4uDzr7+Fe/DAdJnzxhSuVSQe01t4wCn5dK5e21TEwSiQk2OgVaehR5ec5S7hNN
	B8rQozPK5pCPJXeWfjVIA4TwAzNIBnS/Iae0FhOOm2TluHbe6rpeSbcrlzWyteZ7VEytxraOc6c
	Csns56jxU48X06jXHe6bFDzNSeL2ZEHfjwpypKCVsVuPKKcdBjkg=
X-Received: by 2002:a05:6000:22c4:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4eee37bf6c0mr9028457f8f.43.1797839569874;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 34/64] ceph: mark a session opening only after allocating its OPEN message
Date: Mon, 21 Dec 2026 08:51:39 +0100
Message-ID: <20261221075220.308494-35-max.kellermann@ionos.com>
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

__open_session() sets the session to OPENING before it allocates the
OPEN message.  If the allocation fails, the session stays OPENING
although no OPEN was sent: the next __open_export_target_session() or
__do_request() for it waits for an OPEN reply that never comes instead
of trying again.

Change the state only once the message is allocated, right before it
is sent.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c1faeb532d14..dedfe575486d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1858,14 +1858,14 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	mstate = ceph_mdsmap_get_state(mdsc->mdsmap, mds);
 	doutc(mdsc->fsc->client, "open_session to mds%d (%s)\n", mds,
 	      ceph_mds_state_name(mstate));
-	session->s_state = CEPH_MDS_SESSION_OPENING;
-	session->s_renew_requested = jiffies;
 
 	/* send connect message */
 	msg = create_session_full_msg(mdsc, CEPH_SESSION_REQUEST_OPEN,
 				      session->s_seq);
 	if (IS_ERR(msg))
 		return PTR_ERR(msg);
+	session->s_state = CEPH_MDS_SESSION_OPENING;
+	session->s_renew_requested = jiffies;
 	ceph_con_send(&session->s_con, msg);
 	return 0;
 }
-- 
2.53.0

