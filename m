Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=snhkTD0SB0U1DQxrPTvPm9vWfwCyUT03v/J7p44cEGQmLgGMkflZjsHFZok3999bGjtT
	 iO3jQDEvVS9K1gn8vmaFcVHGDACxHBvI0cbnMMULYJ2Z9+oIrXyVValLfStyZordgIL/Q
	 ZqOQspRT8lMsim89Sh680fLTs4VFvYEMfi9KfS+Xq4W//b1G/GlssJm6o2FgyRNVOCJUI
	 OBh8BwenR4QnQxJbReJHQPqZRfmjMsa1G0K+gOHjBAGUeloo+SjWQLlQLmRLqwX56feU5
	 PCUIGAGwSi2JKVEeb+2VEiHnMW/cJNs7u7PusLwuQ+jV7YRXjvcbOLne413NEe9siCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=pP6pv+W/UwrvoNYRDwwG9KPZtlNz+zalvWLso55iTKtUgwmDTxui6VA0I6PZnPMRa73+
	 e6wkHYUJrDnFRlpKMSdaV8lvrHQPbMs5fBy7AYSJM5lOfX/cmzsa5m0RP/QkkjEKFH/Oh
	 GkKmSFP7oKGfaOPuJjALn9DbZzSoLo3cKE2CNd3ibXLu99RmcR8CoSM3jr4GgQns5LTtW
	 fGt2EoUJYzL47aspm71bk7efD+luUZ99QUK7G8S5vwH7mYJdgwQ/zrDEsGPLHYdqld2kE
	 awMlHsOvpbyNe7VjP+MMq+DglikPak7X4E4v+e9oNHGAHSv+Z+cTvjNAAIS+Cp6V9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E56606A6A7
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E56606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so16284575e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441157; x=1798045957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=LWi6YRzUoEedMVPZJVJ971TwkTG1myfxAurCc0oox2ytSt3/GyPmkJjlkdK7sR6aFl
         5/Vy9jqs1dM1OiqYqtib2YGRPUx27N6ngJ60I/DatdFxLMKwoHV+ZO/hl7hadDezpVWm
         o2bMt3yji6oq6qm1b0VMO+bmsHE7ORYD1Y6BJ7OTMo7AkKD97eqEDwDRcCmUonPUgg59
         lhVMBXRAHuKE6rFGM/fOdMsNAi09FHTbD7RYMgFaKIzDHFVkgGe77SatbNNTcvhg1BMD
         dp5kxz6wtPfXz4BjhbVG9R2sSuhnxYJYmqGfaHihV5TU3znS32XA7K3s9KYgXiB05bGS
         j7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441157; x=1798045957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=GxkivLX3l6hE3uDDHlbU/FhYNRxvpVsHyT/h+LAy4c6yA3lfzh6iQI6FdRO1J01kn1
         CXeaoH5BFFI3hLPvq7C4985V/q4WMGPPxhGCjVFTHc6TpQp8LphI93XAUk5Ug+rhTO09
         ufD2P6Q5Jj9BMY09nr3xvPOrptubHybAi+oiA+StQ+4EGsUuxBcUJiMgOG8aq0/qQYfE
         w+wVH0xUaCGVVeKsavtjK2a6QEWbOjbUcfpXI10S8zcytFPiXwmS689oooVgkv90KYQ6
         iBftmxLkUg1MqmgDTr2Ke39nMYFlgg7XgGepTYI++skm0EyZvc4RW5HxJjjCJVV9k7mE
         KieA==
X-Forwarded-Encrypted: i=1; AL+hErGmYzqgOf22Ps+QWOpXFlQysNYDvYfNIE4kgWO984CJCnQD6AShvEiTnAjs4MOoUL+OXskzwg3J0BwwlVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0JTrSrYB6F6J/HK81LFSrW1dw64oruACFbe6PoY7NoJWKjVJi
	u4xj2mA7rQ7CyQquBUob0y6qdDVQhp27nDc5+YDB8kN/OoDmy8UhKWGK3OK1s/Ps8y4=
X-Gm-Gg: AZFdTZdQ6VonRyd6kFBAjNp23ES54aFQc8fKt2CrPm8DmbQvrtSb69EVws3eg3tiPvg
	0dPqtaCvEnTqgL9AOHn1EVleSmrnlm7VkVETYVVYidm+nBHHs6dvMUT46z+WmQnTaiRC8ccXk5V
	/lIw/TnjiRtx7/fqpOdsSdUhdedNDcHV5EhxPtZyZIfnfaqdZlNASRkGICUm0YFqHKf107XyXYt
	Gqi3oPLMs03FadMlpfFIRS2GS2yxHDvamgmrZjeWL0DxdHFt9pMcnLcRHeWpYN8vQgYPvZ1Scnt
	SVQ9LXlFgQ2JVr0iZMrqtn5c6c442c2u1O2RbOGd2Ju344ke39bHeOXzqAgFPOZ90z52VXoaPoB
	m/S+QHvXl5yLEUQy4dg38AV193jcuKSGwg2DOySBr1/xjgLSWuME5uFLEF3G1lpcMmDRyyjOpL/
	F8CQ52fN7pATP9Vk5ibPWiIjwkhEkCy2COd+3ikTEbazHgqvJMLqvYMlnshuBmVScpuxqin1TmP
	kdRRXEavaDfiQSFUoQN5bq0BSN67X9M0Yiubr552wqTp5u8z0/GlPQXVmrNs8JZE1YAJLd+5VIH
	jKVIFpgQX+HE9fU9QA4binhrNXIZbuop0N+1OH0YFnziIp2rMYimfKZoZ42GfSKUyxDLX4obzpA
	YJktO/rAJ7yQziomQM5QK4hvAIOvaL4ZorYA8IZAOTE9lpKv/za4SYOZRIo7/fxgHUIl8TPY=
X-Received: by 2002:a05:600c:310b:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bd92e699b2mr63976355e9.29.1797441157165;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 04/16] ceph: fail new inodes with iget_failed() if filling them fails
Date: Wed, 16 Dec 2026 18:12:12 +0100
Message-ID: <20261216171224.1546604-5-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

