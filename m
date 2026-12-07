Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625426;
	b=qfEj8cb6aAxMGbLMAPyT/XQhs9Wlqx1tMvdpFI9VcbmCUDTYKbBARQRdE/q6rPmA7Sc6
	 DtY+bxOvqKcksia+amy0YDDQ9rCMlBQF78dfrdKctjcUHGr51qyWr5m9s6t6r/sFGX0Uz
	 /mSFS+dsPHtze7lO2+6mFq2HkYYRVngDlXtKS+ZYCnnEwfr0bvL7YBzKqbiMVibew7i4n
	 uaN6Jd7F67FO3DduNmzJKicrsd7MbYIZPLK/ULjluODAAq+5ELzOJiTDZgKwH7qjJ+y1f
	 LuRIkCQe61wBBTelURBVnQWde6Av+fLpseR/qhQAYU+2h78ndPyEoURDcsGV5TODTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
	b=i3aeljnFKSCZTqqwIZOBm/RT+dNvJ02uYuXulCm3ijyREBa5ZrEr/dg+vmxN70YRg13m
	 ieNHJNrN/XhpF5rh7vlIxSlti5VYKCiYXlVjAMoa1J4ceKP8aLtC+hzEb4UJLA8UFdDc5
	 xo4kABheMP+2L/Txc2wn3rEqMoyh1w6jXYJxY242gx9Usqxrxjdi518ABAl/he0xriG/j
	 uMGWk5S+ojXCb772SsuI+6YMx4OZPjL7PTJYgsMUhWAfBFonc1UOAP9ENvswI/Q4htZnE
	 Tww7cNJFRWHzQMpvLeWtaGFR9VZfdUBfj5dnFCF5ggrlSVdKq09wq0bTHnOPOGs9AVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECC1606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso3747593eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625425; x=1797230225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=0o++yBFud+T6YjHGQqbAl56QPtts3NwYJhN/orWTrY49bopf5d75XP+0drU4EMEArA
         76kIgmA6Yre4wF1LFhGoxYCtLtutx5Fe5Wse1gihM8wYKNcAIsf26ttAok/2vgYvcOSL
         rHeZ7pvGXeQFjTZB1d7BgJ4ISG5retQvkiJrt61XE6WkwqBA2mssrt5Wlci5nzVwf4Yi
         kziXTV+ygar3FUctnmAXbGOzAJdJ7lUAP6t+Hetc3FRXHr0kPNWVah+2CBf2yWDTtIL8
         qxaU/irfLqTnMtGXmNpl9tKEesNzpoQnVYHUGSMHRWL+6znXt09Yn53V63N/iao4Our4
         bVag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625425; x=1797230225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=Z7qVdimDb4BtSZZW1ovR9qdTxNJvhPA1XezOTETD1W+s6y9uxKhiX2ZaLiJLLjRZlB
         aWDBziJAPEhkY+sxAYTC/fVMc1vyz+7zAKLWjBII2Jb2nw7P71KEsyhZ18yqZa1RwF+y
         a1nzatrkrE/TGQx++ADRk2cVJHHzmE8ZDqfqitBn5qQCXq0HjiCwk/5FMr36ZrYqWk1P
         rjRYUAGFgrHIh66GHcyyCWphoG5jjCuf6OT40zMAu/Z7XfiKg76aBR4A3zc1OaVl+x5G
         yWxqaDYx07/adOpBssyM/bu4e4z0NLYdN8dUDWIfkiduFSqPXX6bypuC5ZLC0OaGSurj
         wT3g==
X-Forwarded-Encrypted: i=1; AL+hErE0ZAp8fdfFnCtILokknxk4KSsPpCygI1zvpU8ultU2G0PF2VIKKh+JDu/nGbvfRy0RQwA2oUdfgwQKMQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/k6CfadAT+paH3BAW8fGkYMgoNIpu6sXxAQWnBVfQntVT5nEd
	J1TTkF9VwmLejS3aYlyBlFqjUm41UjnZNYGj/5YFWW0y/NA1Az5lh5Yb
X-Gm-Gg: AZFdTZcJiEGnBnhhP5mbVyRQjJIWdNjMK3rFZN1+N9TEftnVOwBHEiSnwob/BzoxFnf
	wm4ENJ8hEwGEnZsLT8AqCZQC0gD+TzBR6XASFMmtsfVtEWP5Vxu+FGJuuKz2pbFuDWARUS4pCWQ
	gscbtSOGOyOG9aikiA2YFyNDHsTQd1awuEj6KvxDj7xSyI1lRSD7CbpSbYPlMhRVsMe1mI9n9nr
	Qtn8Tze+270oSPt3xnXLXWJ7bBxotqgBNBGlvmh6Squ/z3gTI6/+7kgETSvpm/58zWRQKF9Pt2/
	RQ2CMJeovehuQSwb8qmhoibkU2ru6dXHO7paQACu2PhZxCbtbufo8TalxmjCOY8gBkHA8Ajd8Hk
	tUp9JINxOZzmSrP/wyermXmbDiF56ghV7Uir0JJqnGiiKtmAhlVoIDNAreMJli35CO4ZlSoEPTl
	jxmkp8F09D8C3OadYajpsr+9MfK1pY7YgwlVdzKyNb1CbvDRRNxZThoVYsVbuV39LA4FS+KOj6u
	r7wGjQvgHW4UTWqZni5CY8GkbLOo+hpG0Z50ttDB6Ht3a5Xr2nKizMihV+Tetfbscg4wNc+IA8S
	lDe8pDPxgoh4jNopvwyu5RmN/BQZXzt3u/jFnUWDsazP+1Cgq9dc2sbTKAtVM0LKeg==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr10131003eec.41.1796625424779;
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm40823102eec.28.2026.12.06.22.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Mon,  7 Dec 2026 06:36:59 +0000
Message-ID: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
The liburing test is sent separately as "[PATCH liburing]
test/recv-mshot-fair: run with buffers smaller and larger than the
cap".

 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index a062593e9ba3..e7791a87b0b1 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1236,6 +1236,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1250,6 +1251,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1322,6 +1326,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;

base-commit: b5d802b5bcca3350851e18b3c1a1442affee24e3
-- 
2.53.0

