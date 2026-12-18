Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590650;
	b=kMcX+rGqj3/6zPrl6mXoQyquAhoDNgcC1FOlXT8OPB7R1YipeNSbVA8MTxXOjd7iNIkd
	 89GqVMNoesmKqEkMHBKaYag2HZfPinxZuCcyUjZ0U0j2v5RljD8eNL0D0M/2FYfdyg8gM
	 zNVnxdoyQDHbxzPqeHE/k0UCDc3bsO96V5S7MqekNCWC+srvTW0smLp965bXVycguDVrn
	 dEwolHIU9ETu/h4XiAaGB5jrbC/uuvo2nFQNxVnLCn6wU1kZhJ676kENd2Qo6gX6nDKyM
	 zKdTLcQBl3AbV0Y13KM2+7seJCauSbSzBLpOvfhV4LR+lO9YSB//YtzgN4uK7v4DHyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
	b=IwbAjxxNxvalS8alO30ZEfxadr7cDwpl451ZNl4OrZmyMUY83F3kJa4cjg8drUx4Jsuq
	 y3pXhRf+2pBCZWpw3JdMDjBkucK+5meuplmuqpZwbJM96dNFirnkT6F/PVCuL4uh6uMZc
	 ySDhi4lrIGm+1EhuaZh+p8ontFrY/r2DVe9Fz9JVxEmGWGoiT5ZHkHoTdMwFhPw4YLggC
	 GebxxzIcKHsIMMMgbi8NpLmirw29HYFKCv59XiyYexgkpo4WAxJKprAJZPBZI+sWt89wh
	 dtBbtEACd4mtSe1++9EIthfmeVSRoxsqwxjdlA0g7mRLix9+sbx7uyV4FZSZkhhxY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/bfEJ8S";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE5F606A6B8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE5F606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/bfEJ8S
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so184536eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=e/bfEJ8SMBfmgYNDGlKbRqyTTyer2gl76CRvUarabd2pqHLIMohntEcSLaGg2MsPss
         ZSCWC28/OAn6lAiD9uocoi02aI5AepxI4MwBcYy/O2FSpT5GI1T0pxSyOpKsiG4x9fyX
         XZQvTZxq9iwC/M4LMh6tHDJghl3H5ScHzk3YOziLag2ykc9guTiVNZjT7pP5QxI48eeT
         CefYsAMaJWduqYMQfJrn7aAaSayXA8yczEKCMXAo4yBc8OvsUDbFlaNgIpNlPg504PKm
         /LHJLj4BPhMnWMtNi8IFV/W4th7UMJhD3wS698mxNpkPQ6dkfLl7cPp6xgSIJCssegdC
         BqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=aYjLn4eEXKB/ard0YD9+TjfFXRihHQeycgJolV29C7qavH1X9exBgvtJfc94gU1bDA
         NMZ7yiYHgZgARgkYPr2FXGxCpH+KusFkXn+H4t2vnk++f0Dw5TlD1DRvKRYApNz46XB1
         d5l8TZz7hN2V/o0VltbUwdUoAQgLuSM+40tXvasW1LHjdK6SRcCR/gy4S5w1AgRhSlhc
         0Wk0WTtomJMaAS1nKRDJ+PQsJMTWiZduKU9LJHlPkRQ6+XaDQAjGwOEfvp/yvWr+NEIr
         zaAEbTDn/n9xg11Z/JXM8kLlvOYsaoZAMhS44OTb4LrUgX7vX938V0l+vUYndtOZh6TI
         IeaA==
X-Forwarded-Encrypted: i=1; AL+hErFk8z0xfZ9KbtzpS6xjHOSGLVb7Bdj2ZPqt9tPXXHd7KygNTuhUpLx1FmxfjbjlHAbeYE9KcN1E0LJuoow=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xbBjXbG4ymn/tBfJ0swoXqlwp/G61iCyOBFdsBdFZp2aUHZI
	PSOHfWTzsEWiWCD6ZEKK0RqrGxwY/VsIbGQGd1Rxh0+IS/I/MZySutFi
X-Gm-Gg: AZFdTZf91wenQ/T/HH9y7pWPmpTArBKXtzyf+Kb2qF8RKcnQ7Htj2ay2jG/bMDrqSMS
	DDZ9PHzLsnktwOS3FRFvDmRIuFuE3BmH39rDUd9DOTRquGvixstg6s7Keu62NdQmZb4ftfiJ6DS
	aAK2NtVM7PG3bVB3MHZsHH9lFQ+w7QfAR5WTY2upAB+O2vdBEL0k74L51Ir8sp+Y60zzsSRQN7k
	F8Bhpc2q61GYoKTgGplfE3Ej7osJqaOFiPGCsS56zFhb+mQWFhlhP7E2JOHPKkdyay1amatPlDR
	QPKB2q2MhomTpwAJd47UaXyGDefm30bo8q7VNjiSZG0uVv8Mkp7xge4goSofaxRlH/n2vho/Kuh
	tTmrS4th19Jzuh1KuFIwlHB46gT9Z1Mx6CcxXOIAtI4RbmKEWpcNw/uG4af+9YFAQhbCprfjsu+
	2mRmoV1pggvsBnntrqoiw3ngk6wTXTUPfsyS7xsTD+Dv381TrX0OVZYxZeBKkwsBx7CfTreEIOh
	OUboNhQFBe3WkECJy80xENDngEfZmgfhsfp4e/ZZnqbYVPZYI3QbuoX7Qyoww3pCod25p2NNVLV
	b+bTm8UoaLcm0JdbluRvpSNWsPJ4SSjL+95LPsvz65FKCEhvryMeeC0293keMFy6ndrs/vekYIc
	8ut4dK4ZrUUc2FK80w9Db8/rs81Sk9kFUN7RGeT+ZWRns8fD25W4brtGcVwU=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr2199650eec.14.1797590648457;
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 04/10] filelock: reject changes to delegations pending unlock
Date: Fri, 18 Dec 2026 10:43:49 +0000
Message-ID: <20261218104355.47010-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index c812316fe207..18242eea32e4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

