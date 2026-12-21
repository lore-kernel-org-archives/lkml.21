Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839555;
	b=ZNzaxA7pfQ8o9HRaLwMKTkWTzXymeInbrNzte/v64S1ICB0oCoH3F1khemsHh5Y/BLFJ
	 tbyb6MdSKg7RfS7TYAo8w4rM5WqM4pVUPGsDAFuEnMjW1Lq8L79+RtjLqWM8WOcd6mLHq
	 Du9XcJBhnIEQfn6w/oqvbyuPFqZeRl8+G0ZYAMbVvjrH8EkmRPEiRMEhMmi/RUDiXOBdo
	 v6O094mvBZJQ3Yn8xeKBHxXSg2RXjPj3mwljDpMOk+7Z1uF/Ltzz3awmh2PVD62rt6zQo
	 WJ55V6tbkx166iZZ74mISuytOSUM8B1GosUOiG1bE/vK1591Z2GNJDjflyIwEWBOIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
	b=gJkHToQJ1rfjnUJeZ8p3y0EybpECr3Vr19iEPYgvOYw/tnJiG67vU0Y8GT6LcHLcVeEg
	 w/RzPSkIOly1Wb2D0ZkIKYfElI6DPprsbtzjdjPkdAmF+fj6xMIaljrFY0ko0w0Vs5udD
	 oUhhWr6J5QRTo1FCkynkbKrnU9hgglqgpUfBuIN6hWrv42fFBEYy+DEIFpKKo7mZ9uTzO
	 67T+l3QivK411ca7JWbMVl1fTLeRgK+gm2SdZE8oZxvDWLV3iKocfjOXjFTcL0pmbN2NK
	 07XN2oLaxEmtk9ffjZIPbJlwCdKHav5FN9AsnyMbjIJhH/++PswS+YFsj8R7PszbyMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cYQxqGtC;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F66C60A381D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F66C60A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cYQxqGtC
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bd7so410893f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839553; x=1798444353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
        b=cYQxqGtCYYYQYGg+XMEVbo5FoLBOp7IPcDKIkg6c4EUMYOJ2LcTaJTkvXgW9IRp/tx
         /dvywqFvIkz7WKuxJazZf08cqmv/oUralbseG20U815NydOkf6bedDPg4/Zxdb3YT04u
         JQKEX2Mhc3FPXmg1D2I6LmBO5lk1cY2BrWNiI+o70vDD+If29bQclXE+e30jYxSv62P1
         rgvXUfdjKoQt9QBlKGMQiL0orIqr7Vp276YRq68zojTESCjjF5VAhvXXcRFwFwN8s3iD
         TWQVcoxyeL3/lrmCAzUHYM+zUlCVBZO5eOhUXLZCSthOe94+o/V6z9muiu1x+FJv+mKg
         7qlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839553; x=1798444353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bq0MCexL3CbUvqpGtW/zocgqfc1KaiGt/zd9S6BJSPA=;
        b=sP3gisDIkZZfc90AsUoxg847shRBEeb5y2q1BtcXiFXvkrOPM7YyMtoLTeRFps3AlO
         E/2jI1jmuBzPwzMNTfsIVhTwcDUmnI0Rl758GC863Nrc4U4XN717reRqgGN4lgoXxHKt
         FU8+sgUJXiPD24QqkyQk9+vyl5gKYN0FjaiBUS34j6HCNKduSiqgCMdnjOu1TZtNw+t9
         wssP2Cc6/zrfgPtfEw3o2noct4dmnsCMzMgvhSql2RiX9BF5810pRcTM4SUJm48ZVKqp
         cHvXmCBQ9AHSv+1sXoKZwmqMb9aeJ7+HM7xo75B2SznpiY4zn0fnlfpJYUQ5xGBNugTU
         oVDg==
X-Forwarded-Encrypted: i=1; AL+hErGIwhwv7/bRAEl+VvDxXAdRMizV9zFEgOUIfko3Ca947SZManlq2itZh+Lqrj+2RFLfq3Yjk6Au2BbCheI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqLzemVWE7WNWjcf28KO3dNqPYB42No4NWrpEuZ8nqi4f9WyCY
	mkysu4dHIT4hl6pymVaEzwm+awM2P4SnN24D3KjKUMf3rG5tuSPLLCIAVmOaACg0OXM=
X-Gm-Gg: AZFdTZdDE3B+gaC5/w5BLaevh8NY6ETydbSKZvVyM+bHn2BlK23SVi6CNImIRwBeuHY
	ZnHLCt9KBhwA4So1eH/igJGqf9EoQNWnEyAzapYSaYHDCTMqPo2SoiINxdXhV4SSQ97NzI5nEni
	tLv/hyC4yunI1/thDnzkDo87m75KYuzHR4oUueOeGv2fl42t5FihqUH08T/oNXGwU3e44wOJFY2
	4Ocy6WsZFQVPc++UTQoVMYIq0G3E1o0KAgy9BSbXSQ+gJVA1IZEjthELdolx3gjMauWgxgJDeyv
	gfau504abH1OUNfvfHDmNmVc6jiL/YIAQtrsfB0y0BqJi6Pk1bbDfOddMFPiZ47lb7Lzqw9LV4M
	H9tapEz5LFXsGvaynal21Air9MCLdRx1AAl9vhVKGZZruhMKtLOWwhQAwjwA0D7jzKY3gL7Rp7B
	I/F0oDmRRzlZZldCHGXiA99qHc2vqPzn0XtisVPzjYJDfQ5G6+3fC7ne/9GJi6C3c8iGtGbOHdm
	E1ACsqdQtxgesF+iJjNkQWb3pVDH80zDJJ+PIVzd7tHAwYcy5mOMTLFSYxtCdpOAgzwvsw6tmgt
	8ROFAAjCfgoMmYBDmSP/fb+HvtdkGtR08ev0nf7mX+wMjK2dlzIJpga1RO5j+IWWNLuOPV/E+sj
	Zx0q3wNo414nT7PudEXT/Gw+COVzuRBm6uJYMSGyzn07fJMBg9A==
X-Received: by 2002:a5d:5c81:0:b0:4ed:d109:55b7 with SMTP id ffacd0b85a97d-4eede7b7688mr9891669f8f.7.1797839552959;
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 10/64] ceph: fail the new inode if an async create cannot be submitted
Date: Mon, 21 Dec 2026 08:51:15 +0100
Message-ID: <20261221075220.308494-11-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
that found it wait for it forever, otherwise the final iput() warns
about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4fc9dd88b288..40ca306bcfa2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -957,15 +957,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0

