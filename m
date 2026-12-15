Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322372;
	b=UDwilgieWjjv2NVcr4sx2sOkP3+rGqAJwIr3F+ct9Ih4X1NnuP6Q4l60F9KlfEcLtMf2
	 kop1JHJSiJ1MZbJ+eoPjH/YjapBmxCT7RYD9KsjUwa7F6zOow1jeP/86ylJV5GeJiISQR
	 mu+L7TJ6tevj7Hjw5Pu35VO9CGU0T37xCHhneILSFbF9AlMO8U0H4xffaojxcBwBeSuBb
	 HURUQcZhMjz8Os1BFw4dmPMnFHJKfmxEgxfFI8e6f91cmI4r5tUAEy5fLSQu5IiWCGGpi
	 cQhRh/ZaXnH03obaGkakQJ+gAW/EepyRyKjOyJs1kNGnaK2EK3Oncq1IS2TbLoVZwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
	b=AJqhmQpVb3GRrUXMnWS/Oe9TRNFuTfYEfmEgJMIdcZmBi7vLGE9YLY403tCxeTJ935ga
	 2bt2Or20bvcN3CmnP0kFGiZHUgfdsLp/QqJJZqLPSx6Sku6M+bWA7jVAJMfQ7AK2zDFwm
	 tkn/jDYsUs6/wk+oJlnRM/bEnpM7sGs7gbWbpeqgHZ7RaSzZ5iEg1p+fdfEcYdt9hY/GT
	 7biycquQhgw+i6sRtXei5gpAZLcp8rPLlgc9T30snXnZgatXJqi1r2xHGuMWz3ofpKjpx
	 X9VlpdO6UABg9zRKQjinMGtU7rzRRxWD9k9bYV0hoDuRBikMyhY0wAN9r0qIawpBNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW2ruRl/";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172BB606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172BB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW2ruRl/
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso503465eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322371; x=1797927171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=xW2ruRl/lQ/fbP0HHdMfAOWWrm3WsgpwFqQs5mzPBaUqnCmAZLR4/mXuQTkH0RiDM7
         6EZ3UEJc8IUsYcVIaA5vzrvIA1eiCc3FAGIjJmR2SdIJdo+AVVivnFbh+q4+Bd0sKp27
         W2E1pnXLahP1iRF5PzLNof18CjqwNpqloRMI+aNQa0CrE6YtiVaZc1J6+40l1JrHD79q
         gXekHREMYrzgJT7wk8n/fGms5YBNUAGpmkfJ7XE5cx2JJx2lkAyPuhOWk4YKKZB0rTqz
         5sjlwlzl/fkSBwonKXqwXeOV+IX6yb7XVWoJvTnh/leWrar3rkplUc03atZ6oekwF+T7
         eaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322371; x=1797927171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=wAPhipbewL6+7gb0CR+XnVrFuW22SDG+VPdim5uODysdUjuE04GpZHpgESI5EcUVrk
         AfRlHHGnQ5aSDjL1y/Qq/HXwXDIkY/oT57samUfYBxPbahHHDZ4bb8/Slcgwwe+TP4Kl
         +hkC/V/qswGpBP+ap81vCZ6q/U4DwAxaNKEENWbsEircH1m1y4W39G9uONQKZ+PxoUpf
         Y1P1i6+H8sasFNoRC/hDPqGaG161cjwfccZ6BYc/cxuQjUVRLPADYd/kAm/rclS2h4C7
         WAw5X2Nz0qp0bFjcqwsP9HQa4Gu2jAZGhuE+0Vn2kl3+TjkkYkbQE1BlOxlvHVEyMlYj
         U27Q==
X-Forwarded-Encrypted: i=1; AL+hErG5zf/IBV/J5lH7SwFFhWbbUQBuPsGH5xm+1y5niKg9xYEGmvqy9okiVEwzkbz3ztYurGESw/0iRrBh/fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkd+CRpNzEsPt8EvPcMMuouqSKQNqK4j3FbhsokUQ6PPI7IoL/
	jvwedvVZYA9mBxQciTc2pvDPqfkQP7GrjPBgX7ItahsRWEVuzUmSu7xt
X-Gm-Gg: AZFdTZekHxLK7cG44466N30dvHKlXqKVRir9l4l9HE1beZJI08QA89QYFDEhwGfsT9c
	54oLLa59tRm7IcUmo80PKEE8vrslOq060WRfDi98Rr++NJYCdJ92YigoWl73XfSTRVQ4OMx5qJU
	MgVn4jozenu98E8EoxL1fG0TCfdVrthUhiRbKIfHxARujd6VRTzpgFVqTAMzVgoHrIqzTUTbBBj
	2yeSstE+/QOoZuUfNxXP0YJbtzFarNZOwqWA8Ki+jCuXoAKIad+nuqrkaLOFDwTPmIBI+G6XF2t
	wjHw/ZXMdcXb8epVE2fipco73yntRdCOzJnooKmbd1GjtDryS1jUCGbq6qFbZrmCm0pCSDuuOUv
	DJKbmEaYxE/KIL+LO5uNZ8sZiQUA49TRGX2+UL8MEybDOfknDq4reRukODeXQSVbEEH++5EKSkn
	Y6zc4BxAHwrItPAhsHQiKNdIsOYy4PSocT/uoFSlVqzc24bxaeNQKMBk54tggpr4a8cVBFnpeDQ
	2PvlVNjkQt0Yq3AE8QFySBfWjHfDmgycLQz6wOK9UU58MtMcAGsPs0oZQ/SDZqkfPIDJhHu1Oe1
	kG06z8dtIeJIrnKN47GpYLnuauocEcV/pBoBJ2PQkEmJF0VthLDD4L7l4h14QbscLHjbnI9UEfy
	fvuoCgNO7OeXcoSiwvRq/nlh9ni3IQoRjdWJXOJqctEE/LbPXkOG+Jh5iTLSQ
X-Received: by 2002:a05:7300:2153:b0:386:e392:5031 with SMTP id 5a478bee46e88-389fc93bf25mr12471201eec.14.1797322371259;
        Tue, 15 Dec 2026 00:12:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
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
Subject: [PATCH v5 5/9] filelock: trace delegation grants blocked by the bloom filter
Date: Tue, 15 Dec 2026 08:12:27 +0000
Message-ID: <20261215081231.96219-6-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  5 ++++-
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index 62d89d133ef7..8faeeb3f0695 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1585,7 +1585,10 @@ static bool delegation_hash_blocked(u32 hash)
  */
 bool delegation_blocked(struct inode *inode)
 {
-	return delegation_hash_blocked(delegation_hash(inode));
+	if (!delegation_hash_blocked(delegation_hash(inode)))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
 }
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

