Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467744;
	b=BEirr9q/1wRaA7kIxTQavB4aldYYF96XrhxQOWwJvbCW/wuJDONeOPmjZ4ANQV4J+8Ja
	 /xtXB6qFup/7jZPRihb0gMYjgbrnVgb8FLnE7tC9faUDJoeYM6uwwim+ZldJ/5EeykbGN
	 CEx+UXpPzsrIk5+sCsYn0R1jAwL5DryYO2YZTiXSJD/YSxmeO82tq4C3tFYe3YXTmsrA8
	 J87Xm6VjnQvYozzdbkCFL4j5sfLGvtBsLv/rEUbxhULnlCydtxFhJbISnFclVMZ+4QtgZ
	 RP7ic7I8zEuwS73wxkpAiUqABP0oELd4Xq7a0COsNn83pPQiOPnX+/ZBnnEizbMw78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
	b=c9QKHkpQzexhfbcK+xM/dI3U3NQcXds0+vuxF42NVw4IuEwPT9QVK3V6qZAsvkmGIJR9
	 2nEfrlsUQdJPelS+oaD7xs3YcexlmoJgp8x5xWu4KYSZ1SggPBxsfFSXaL5+WC1NqjF8J
	 yfevOrXbApk3fptiNJPwHOGhE1OnjbP5lyP6CFsZ9cx8n7rxbCYvDrPSuVerWTMO8JhZl
	 KQYK5Fp+swVptTq3ULxeen6d1i6Z9/HQ+dtaUBtOdsCmhVqak3O1/obCSERILRZTM90Q5
	 d5DQmwRkSJGZiWtO9QUzVGUEtF6U5/Jh6CQ1/C5t9dpBSilx+QKLgWw5UPMUdR8pfhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56268606A683
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56268606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so2916214eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467743; x=1797072543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=yfhwwjtBHn+qVBQfr+coYFXj5UgMYSPvneFOJP32SwDg7o6c9MoF+JI+gdqclUkfqT
         l7mvbFbDzAwfKBsj1I+NlGpqvk6FtEhM1z50m7di6MD1pEHnG//SiIoWRSlD+s5jlX7V
         kfHpgoKfyf1GLGyjqNr0cqYdWvCy3OELBFwzG+Vekr6dayT8w9Kt9DfNvjvzQbz0J4YQ
         qYBnSKVGjtU0wfy8kZGvcZE2bKy5UfprfygMo2hReIy+Tp+n/1sT5n8TvdOYbVTOdLbx
         DDPKjBkws+X8r4OyqqQN8krKaUo/OJmUNvCQc+42kjPtbHbYW1nOEliqMgupoIyhNn4n
         ayvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467743; x=1797072543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=tUaZyGj4lIHJuSHpqr7OAgON2Lwo8x0Rs8jmVPoeNMHZdUmKll6BNEgw178UmQovnJ
         4lIHRvFPcKr/3RYBkBK7vSTPKRBuwmSTIgndPG4liXfC86TIObsAH8tCfNIeCKrDiJgg
         +teE/NTNmArXvWv3VlZp3I430mSldwurgrVa+gj4FaXMpRIYgBX9KrDoOOvhcsVmyz+4
         Om5Deex0dgYUCvVLZLgImKvhEf6V1RtuJJom7m5NVP6FugJTACrDG6uaZTfqEeKlXxWU
         4tCYn6YZosQYztNDn87qlJs+zEpPRnd9kB64B/tUpsXQNkxB7ZWdfESJRT6X0g3S7NXE
         5GdA==
X-Forwarded-Encrypted: i=1; AL+hErGQDfOn9HrXNIzZTMtau1egIQ3+jHL3zH46DDk+/rtdJ/9iI+bY9/u7PGqlbiDQSuVZPmCqXXjKbVwgFls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lKs/SHvlxoTdm1r1EyY/DvPv1NLA7FTyYqsbxanyKwW9CRzcY
	fUvBk0jPmPJrTGOZ175LUqWuB7lV3nAI2Dh+2EkyUJK5Wtxlu4O5hWvH
X-Gm-Gg: AZFdTZc4xdSV/iFELFC4ryItrIILXLrxEHP51wuGE7dAoJcMr7vw5MAlw4ku2Y9aXdZ
	JeWQfahMUjosCFW4FYFHrgIecdOXBCsCMvCCaKmrI3FZU8yuC+0vEOQClm8zxMFW46EjU1yb1k3
	uIsPbJaFKjBBtaHreTMM1OInIe7v9egat66DW77gDx60x8xnHDHV77OEos/3jQSgGHIQ2q6XTmo
	JMwp+hYsd4UJs4Heof8WFZ/IrygGRr1D9l7rTCKiKurm3m2pYKjXeiAqgdoMKggU6XGD0wReJ9m
	sXzd7LiOfop+NAFDs5Bp7p68vCNGQe4NLcP/GLFvR4qhMH8M9ZjkpfJiwQTcdwsEkHyllIQpy50
	JxVo5Vu77PXpTDmdp5rTnBVLT9rHRM373lRM6FZPoKvgq7j1zRhIzrtAWym/bsDk2W/09r877I/
	eEXSxM9tTJCqI92ZImiiWsM73i5f3Q9kg2CMbIXddYlCXJ6Foi2mEn6GVJl9ZTIkPIrnDlcGJud
	UxK7JTBhze8E4c22VmE+lVxc9BWn/CIL+wC7qg5W7VNMKh/5Lc1sufHqkhFDUUkxPzPjTe9y26p
	7QS70fEzzCyiLkq2TTCi4lTLTVlEsvf4Lt7wPnfT5PUfHQj1PFIGvIX4ic1NLYm+SA==
X-Received: by 2002:a05:7301:d80e:10b0:386:c666:ec45 with SMTP id 5a478bee46e88-387520b0361mr4515274eec.12.1796467743225;
        Sat, 05 Dec 2026 02:49:03 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:02 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat,  5 Dec 2026 10:48:53 +0000
Message-ID: <20261205104854.1207958-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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

On a compat ring, a retried IORING_OP_SENDMSG or IORING_OP_SENDMSG_ZC
with a control message can fail with -EINVAL.

The compat cmsg conversion in ____sys_sendmsg() replaces msg_controllen
with the native length, 24 instead of 16 for one SCM_RIGHTS fd. On a
retry, io_uring restores msg_control but not msg_controllen, so the
conversion runs past the end of the user's control buffer.

Save msg_controllen before each attempt and restore it after.

Fixes: cac9e4418f4c ("io_uring/net: save msghdr->msg_control for retries")
Fixes: 4fe82aedeb8a ("io_uring/net: restore msg_control on sendzc retry")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b772ce..0976e25b9d80 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -549,6 +549,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -567,8 +568,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1602,8 +1606,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		kmsg->msg.msg_flags = msg_flags;
 		ret = sock_sendmsg(sock, &kmsg->msg);
 	} else {
+		size_t controllen = kmsg->msg.msg_controllen;
+
 		kmsg->msg.msg_control_user = sr->msg_control;
 		ret = __sys_sendmsg_sock(sock, &kmsg->msg, msg_flags);
+		/* compat cmsg conversion changes it, restore it for a retry */
+		kmsg->msg.msg_controllen = controllen;
 	}
 
 	if (unlikely(ret < min_ret)) {
-- 
2.53.0

