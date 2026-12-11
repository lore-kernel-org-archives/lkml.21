Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999119;
	b=qglaTtibyNY6TSWLmshvMivH9uU7dE6Fs2gtgTC5lQJaZjd3FXMuuVoj/MUFit8ZI92X
	 LZxt/5XmrKPwxKr7qzMRO+Mn8tHdtlbPQ/hkfAF2umYOC5+mkgzJUOcj7V7VETWJP/NEA
	 Yhgnf8hCLrlSL6UVxuZRoILiX/p1704Yoyn+SFtj4nkxmxebAlIg+xIv6k3usyijc97Ev
	 WRZvqlZnjvwh6m177fTQT/POtmKXbY9sbv8mpEjfAr+zurmzUImJpLuI/p+06zOusaYdJ
	 oIFfHYow5nMM0dWzb24lchYzjS72EfQECqJtBO5MOTt8Qt1PMgJKNJ61Lcyp078eRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
	b=I3FwSpYeKNSgzlseOYIat4Ni47CcOr5RTRd7A91iHoi955SkxHfGLg/72ZHAa5TJd9xs
	 g2or48vJPN4tUXUSci+FwlfNIxYS6SKlCnq7CROz99UHDBkXFk+zNSkzSOmbcL/UFhj8B
	 LbOXU2x4IxnNgRpHww1HqJ7ZAIxHuNk9/E5QVZHSPUsU/5KZdAmeGjNRrRz2gB6S2R+hQ
	 +Lf8uGsEd10IdMQHD+21cYBSaFbfmjvi6ewwCoRm63C5NwIRIYZXc8w+mcP1l0YeQgaEz
	 2JClLx7OojL9iUtbOsVD9zXDD8Y3EcsaUleXzOGr3BzkqrwwIoC5+LDj6KpuSW7aXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="nGwhBA9/";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBE4606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nGwhBA9/
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94961bfe1a0so63216685a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999118; x=1797603918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=nGwhBA9/zd00D00UwbWQlmV6sIjiYntlLafNUaYJprvBLmyRvuv+UIJpSltESx5Jwn
         98b9uJ2VPKVpZvD7i8+5sDWOWC+htJeXhNtkUHh6Pe++fMLeYbROqYPI4OuMMSKOzTRz
         S8ps6m0scbASH8etWN2N9uofprb+KqCaS8nDnJDLseglesBpGRsacbPR6JDXTmyZrE/S
         WHl/vgqeEvVjxUBW0QxL4baftViHczgQq6eeJlKwSt+U1bjuLekwXLX+Gruem1+Vg6hu
         A8ybhbSM+oiQ+5ZqaR07q0PeoU3H9DY6Y8W3j2c8YZxkOTVcUmACCpQ8lq3V8fKtsKLm
         KXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999118; x=1797603918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=o07qKPOW+lkxOtdSNeoz2ymYbee4QHledlZEBFDw7YXtO3uePfEX25qH+20nbqn/La
         /HNszzj8SADpU6A4VaBKtAZ8OcKCTPiKb7m+QAvdNEEdCyC5rb2uFjRxOT8pBkKosHea
         kJgIHE/ZfOJ9K7rpOtAdVxU5i7r15Bz7f804ADGwKImcXv9qs8o2UQCUrbGUo4j0IOdu
         h+5uIkAdpPBMOVa9mqMBRaBS/ItqbP19/OZGkPIiz4i/vneGBzDBACIpWv48usVG0gyv
         pjHnuDwxkqoymLJBN58bplxob8E/knJXhgeMsLbKPZZis6Rvj/LRzut37gc6Vtnf4Dpd
         3sKw==
X-Forwarded-Encrypted: i=1; AL+hErHvOFlgYBVdd1+gGIGxFG+NZ8ayotynO7icYoHgIyvuo2YCjUyhiFpaLOksPEHQwwtX67wR4eE727R3NGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wcnJZiV2jFSJg6zcZDaDaBGhIZwOq8QtpUca+0K6TiuBS/6R2
	qrpXV2a91aG4zpvHou8RkYKukhtF/QdgDBXUb0oKLydC9psT2aCUomCZ7aIXj90TwX8=
X-Gm-Gg: AZFdTZendcz/Gl5vSKobtCLopyLwYDbf4UvkMAtfxlj1CANJkIfjCIH2BGapN0Tj/hQ
	RRujWA5YXQCozJoeKocaKDVFDKIX9Q6czgpTgyNol1noWs87Ivp2H8tTCN0B5waP2JYuJgSJisf
	7w8K0ehdNbqqhacBmt3tc1YJL+T2grLqe42FrEDPyuBdvynXHMWWcnmrmpP6kbOnhc/NcxAnkFV
	lSKfbMVeMui4wViFhtvZe4vMGmvngOlWlmJIv9xdTj3udwITD4n19Q+u95otxyr1GOEAuQ9AKOd
	qa3ePm4Lgr9PKDlRacGHH715aaDqv3tGeb03kkA16306odNb3X9IfqZZ7WDVfoSALFc+uioDiEO
	1S96AqLZTfsUgHndromgZLc1HwuToaZnx5E55H+szCbSkk7fFSACEpHssO7VGyMxbmWJEcLDEEN
	RDz2XRA8wziaf6tQlLSbFMNtfe3LXmJ996vY+YMAgdZq3YrQ2IGILyGFbHS/0j25q7oSH3b8Vun
	7lfW0ic3ONIiwko0D1zgQK06YweouhezQpJwzZHxGxS25v9dqk8qu9IUK2YKKEcLr0KYGbulr6z
	6dx/0FtDHQhYu1rVWT184642rQ4dpBTCdhvg+Bqxn9nWINTGQd9Gla8CpVrLxU+cmHcRu5/bvNZ
	FxdOkIG+RXvpGTLibUA==
X-Received: by 2002:a05:620a:390a:b0:949:3066:5563 with SMTP id af79cd13be357-94ae6f6ce7cmr450571485a.74.1796999117904;
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm246017585a.23.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Fri, 11 Dec 2026 09:25:16 -0500
Message-ID: <20261211142516.94046-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has
VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry
limit to each table separately. A guest can chain up to vq->num
indirect tables in one request and make the worker walk all of them.

Count the indirect descriptors walked for the whole chain and fail the
request with -E2BIG above 65536. A chain that walks more than 65536
indirect descriptors in total is now rejected; VIRTIO 1.3 2.7.5.3.1
forbids setting INDIRECT and NEXT together, so a conforming chain has
one table.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 in arm64 QEMU/HVF with KASAN and
preempt=none: before the patch, a request chaining 256 tables on a
256-entry ring took 0.376 s and one chaining 1024 tables on a
1024-entry ring took 1.484 s; with the patch the request was rejected.

A reproducer is available on request.

 drivers/vhost/vhost.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..c71f20e6c607 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2829,7 +2829,7 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			struct iovec iov[], unsigned int iov_size,
 			unsigned int *out_num, unsigned int *in_num,
 			struct vhost_log *log, unsigned int *log_num,
-			struct vring_desc *indirect)
+			struct vring_desc *indirect, unsigned int *indirect_total)
 {
 	struct vring_desc desc;
 	unsigned int i = 0, count, found = 0;
@@ -2871,6 +2871,10 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			       i, count);
 			return -EINVAL;
 		}
+		if (unlikely(++*indirect_total > USHRT_MAX + 1)) {
+			vq_err(vq, "Too many indirect descriptors in one chain\n");
+			return -E2BIG;
+		}
 		if (unlikely(!copy_from_iter_full(&desc, sizeof(desc), &from))) {
 			vq_err(vq, "Failed indirect descriptor: idx %d, %zx\n",
 			       i, (size_t)vhost64_to_cpu(vq, indirect->addr) + i * sizeof desc);
@@ -2949,7 +2953,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 {
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	struct vring_desc desc;
-	unsigned int i, head, found = 0;
+	unsigned int i, head, found = 0, indirect_total = 0;
 	u16 last_avail_idx = vq->last_avail_idx;
 	__virtio16 ring_head;
 	int ret, access, c = 0;
@@ -3013,7 +3017,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
-					   log, log_num, &desc);
+					   log, log_num, &desc, &indirect_total);
 			if (unlikely(ret < 0)) {
 				if (ret != -EAGAIN)
 					vq_err(vq, "Failure detected "
-- 
2.53.0

