Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847686;
	b=qI9w8+t1xZPboRLn6eE1luzqUqaGmi7eiT5E32s4e8aOu/Z1RWdSP0EGD31QKamPkxjL
	 jQQDeNiWySBFlTmMhnR8yQIFmxHFZVATo5uN83l8CDPledFd0K33X7NhG2Rm1iOdLon8L
	 nRdyuVuo/T+KnxvsxCCMyh8sKOhS4ZVOzHHY/vyDd+stcHtzafiPKgSyYhbMfuLsBdoxP
	 Q4jlDWdvo6mPopN4DLSZ7hGpjbRgnpf/nr/uCVOfgCTTUpUh1imlGnnXr3OKh10vXPjSk
	 HjwQwrkrnnnYWceBT3VjQf0ODjkUjmG/A/AzYpnMgjmh1twKMa8IaqXox0VRsBGjXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847686;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7LIlINA6Y5MBcclxS8XFEyCrzUHs738Ghvep8LXBbRw=;
	b=fVAlbh3TooXB0VqYpUyOBq6YF2vtozlvCf+FKWLZBWhdjTz94CA6e1E9VUe5JAs2fmgB
	 fVIqUOvFH8SKRvpM4bQxcxpthGJ0Q9EatHTIDwwg1D0qXPC4QfdSe+yzX4KdKdCsEcxeL
	 K7YWOwZq0A5pQtSRHLPr6wBf9G1WEFFgpamTj5Y2rhXEarHUhxT2Qzql1gDIB8cGl05MX
	 48rOShOP/uzXYIHIan68mdMrF3RGnQx9Ij59WVyPiP+lEmwQ9zO6W6sLQk+fXkxCoonGV
	 m7m6sWXnSkqXq9P3hoghC4MpG87soiqj2ZODrtja+ig0OXg+IngHgww7JJgAEcG+SrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D64606A6AB;
	Mon, 21 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D64606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S9;
	Mon, 21 Dec 2026 18:08:01 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Coly Li <colyli@fygo.io>
Cc: Kent Overstreet <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] bcache: replace smp_mb__{before,after}_atomic() with smp_mb()
 in writeback.c
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542789.438758.12536398992162006844@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S9
X-Coremail-Antispam: 1UD129KBjvdXoWrtr1rWFykWFW7CF4ktryxKrg_yoWkGwb_uw
	1DZa1kKw45Gr1jga1jyryYqrW09ws2vFy8JFySya1SvFyv9wnxZFs5WF1jkw4vqF1UZFsF
	krnYqw48A3y7ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
	Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r
	1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	W8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUqkhpUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

smp_mb__before_atomic() and smp_mb__after_atomic() only order
read-modify-write atomic operations; they provide no hardware ordering
for non-RMW atomic_set() or atomic_read() on weakly ordered
architectures such as arm64, riscv, and powerpc (see
Documentation/atomic_t.txt).

Replace both barriers around state->enough / state.enough with smp_mb()
to match the ordering intent stated in the comments.

Not build- or runtime-tested on hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -937,7 +937,7 @@
 			else {
 				atomic_set(&state->enough, 1);
 				/* Update state->enough earlier */
-				smp_mb__after_atomic();
+				smp_mb();
 				goto out;
 			}
 			skip_nr--;
@@ -1020,7 +1020,7 @@
 
 	for (i = 0; i < state.total_threads; i++) {
 		/* Fetch latest state.enough earlier */
-		smp_mb__before_atomic();
+		smp_mb();
 		if (atomic_read(&state.enough))
 			break;
 

