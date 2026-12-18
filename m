Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=uZaeZhqbkSfN7WJREdTEQC9UrM24VGnbNSvHw1a8u6DDOOseTm7xvy/R7PSz3q1xHRwH
	 F2BVBsKROtbDN4u6TCjVLY6ZjDZwg4GHttcm+w17rn4VoF6uTGvN221WJhb4a9LRCa8zD
	 ieforvmge6LzgybyH+pwsTuKkR5phtU+ebeH8Oq4FFWtoMdH7eDLvX//LUo2uYtS78Sft
	 BA7HjapbkyXYRmXGjhTLonjgpswZ68RRps+7HUhtsqd91sNWZwXSzqBIH8iQyKg/CBpUa
	 MFj+OSnw/McGyJpEEbc3NIp3VKSL4C6211czcf9KiP9AjWEaHIrD0zw3LDmcbNhBdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
	b=J8AFk5n2Ym0BXSY+f24UvY+ooK1AJnOzv47bBjsSyTnpWbe1pJgBssKV2voyniFAT4pd
	 +vTftuqd8evTLNGvml6hd3PAGXKsaUwBpGSwBe1Hh2gjIDbfuyfLueTFtPOGkOC8f9AlP
	 W7RsN0WV/P8ln9HzZagJ69o2ng1A1wQuiNWzXgi7d6ZIgdhEx6BecAuCfEwh7ZkA1iWxL
	 nmzBsFTDoAuOhprUabwAMelLc/xUe7RnGuNCGIKGDGmQgPUWfAXRRdDvfcMkJXPVoNAZC
	 53rPq0EYrkkRNJt0TCIgv9STnurbgV+/NiispHTdXfrmFyQEnRWL2ono3yy5mteoxlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7049760A3826
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7049760A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UcrnomH5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so380298f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596757; x=1798201557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=UcrnomH55SAlhBp/QKfJQ8HNHW6vj05d5OadzEh610fho96akoDclnTrUtvg14G2Dg
         sH0os1DM3DfYNny6GHogC1QDSFmZsrHGgYhw2/46QV54mzeEn5/yFhjSqJd88+IlyFS3
         j0RBQAYd13zq5Z6X8af7ku0IpZxX0k9Wv5+TPRtWbhYBPqFT874o6kWD0XsO5+5yeqFm
         4ujqXWjNQD64iu/vv94Dq7L7y0EcAsXHOqGXqKsz8UYcl9xJZxFpTOapxWZ3so2y1jSs
         0TxM/YqVeNuw4806O0gHNJ17XWsX9VFF0kthk3NRfkhhHzbvPR7eJEnziYgXA1u5bUcW
         GiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596757; x=1798201557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfvBShmNgko4kQDWCAte6PerOc2cgP2teANJH9yUTKE=;
        b=dyl0HKz3rJa07aqsu9qnZIUsjDWzesAjrfg31cfvQRY+kNHH8DSs3paruq9XJDLt6I
         9788wUdm93ZU/q/G+Eu3bWFXhG7dl047hyDZQ14tAQ3+pHJq9YppMJPl0m2mB3FdsmCX
         hWG7EKSCsuyqmkO/RLX7Tq0nd0rL0cCbwmeXi2yJT8cYNYg8fZzVj/r/a9xHn/gooGTF
         LkO8n3fv0zyN+py2/Cv6q9YoWAT8PhL42rFBLDNBPF0ad9+O13evJ+ob6O/zQcprUG7+
         oyH2NL+OOk/WCpmgatD5tj85LlsE473TAYRWMuWUUoaQ7498c7IbHfYByDLnk05i+SYs
         T5EQ==
X-Forwarded-Encrypted: i=1; AL+hErGDnqh0ToBuI41Puv/+vfczORP1TvDyX4mAoJtmFO3fG8cmvKQ/klS9tdlZ44TIJxqJP9MPWxXkGzFuTR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uECEuWFX+74+vxpJ/c6f5dk3Prp7Isag9uISEpG29IPc3sg8dic
	LMfMbehVf1hzCzTD/DMML+v8xKonNyD/cTGZ0ov7PDI7g6ovq4r9YVrWhZfLZ5pulJU=
X-Gm-Gg: AZFdTZd2qgtILGS28GULsdf0sdZKH5rr4F9ZrdGYtIlDFUGvwTuMuq+PVCJXY8Mvu9v
	s055mGKSGRVPSXwujIvnz0GyLrcnpmYAtIWdPjpdrS9VNT4N9WH8eWQvzM/BFksISXCqUwh2LKe
	o9rR0IF31lS1r1PBwDLJ6jzVv4yjJ/vMuWWJFQ/FJPN3ngRFepXdzc/yVc62q2hBZozU7OEurM0
	FxN820gNlFyMKJ/BcAS0knl0Q91mLI6n19y9WrOKPlZ19HKd47TtLTqOgXwtUpMo22YOfikwM77
	uwEn31zYJ//4ldmmuG4sTjYnYG0BkaWHi7vzx0gLeG3sL6l5bP0z10wV9Oz9B9cXunl+7tgkYeY
	LrJ4tBXyJ7lR+CAQHcEsctKjmyDgZgb1B+aKInxfcDpS7tGuA2MJPg6/RXWi3BmiGhXtY0T570E
	V4W0clnAhu7bTvkyjAkeLAqD4uGPGvEz3coR2lRJzFEb4O8BPIK6GDSNFNYA7Jt8bLYyz4/FXGA
	b3VbyYEzI86HwFvkZL5kxzW4oOW4Bp3kBh1QzODXczINgM9UAj8MsNfSREMWzui6oX92ADSNuaT
	x7jO7gCjZCeRRXUsQnLmZ9gEKov9VAai6d8NwSQhc2AOX1V3lgl+3lr4u4W3rKM9pJ66RVRKhzA
	0fLTS3G7wSUSAZyrh9j20F47fM5pWixN462SZIgsuAn8xxVzxE4cf+rmoTDzyq+iXF0vAVaVN
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr84106145e9.15.1797596757014;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 33/51] ceph: fail async creates whose session was torn down
Date: Fri, 18 Dec 2026 13:25:07 +0100
Message-ID: <20261218122526.3429257-34-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a02f97f8f66c..6de8c5db1fe3 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

