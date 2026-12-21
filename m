Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847682;
	b=KlvcKianVv5jG46M/cJ8xviLsjTBVhMPC1jVLpPbath2RDx5EmfVWzFpc+Kv5k2twT1z
	 KXKd7iIk4g4q0ieRxVQxsWmpT3Nl4TKnQpFK3AK1ReWCKM56d6N+tQpLw05uF9tyiFJRg
	 kTXj1uTBD/l998Tm2gKKMjhvWA8OJPY4+unT5OHFlNUua4m/lw79ClgzZ1FUcyE0TlFfe
	 DPxNvnniPoqct3XvRZtzb7/UTU+2JaPH/2nEYWjBZbIn6jEazB4nRk8Shp9RojQwsTu4U
	 pGvncKdOrsKgtUa++20AWCN4Q58xQRGvwEjjTRUv9RfM/iCX2gqdSVQPwVISmebQEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847682;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=44NM4Vd6EI1A8EmjpbRfS7ISx4nV3qiWT4HJxLjh6m0=;
	b=dfhLjezuG6P9f+UJz4p7jC4zUM16+7uMD2rIK79WJNDj+LLXP7uYhMVuFg/whC7o1P5N
	 JL6WT3hX+0yee+f9sJaItITGAAVFyUKgsHOVmq0fqSoyu6DYEkBNaLNcwof6PvP1MhUNR
	 vSC4khAamZHhU88W6m8d/ZrrkMR6U6d9YeV26a5wwlA9tUlKHHLBsvDphSqo70ivFYJ7M
	 7uBctDSRlYwpwJavLT6+qMMwE7aEKrJj4AiogHxw3w+L28IxXhmkfSREmY7E+rN4Jofih
	 s5s3pWnfWDAlYNVhxjNrtu0IkvRYg0v6BZOuZPOLDjtSsMDVSBDM4VBdUew3f8s7bEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338C0606A332;
	Mon, 21 Dec 2026 10:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338C0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S8;
	Mon, 21 Dec 2026 18:07:59 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Coly Li <colyli@fygo.io>
Cc: Kent Overstreet <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] bcache: replace smp_mb__{before,after}_atomic() with smp_mb()
 in btree.c
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542788.438758.17042713057077932918@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S8
X-Coremail-Antispam: 1UD129KBjvdXoWrtr1rWFykWFW7CF4ktryxKrg_yoWkAFc_G3
	W5ZF1kKa15Kr1jga1jy3s8ZrWF9rZ29ryktrWfAF4YyFyIgFy3ZrWkWF17Cw18XryjyF12
	yr1vqa18Aws7CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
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

Replace both barriers around check_state->enough / check_state.enough
with smp_mb() to match the ordering intent stated in the comments.

Not build- or runtime-tested on hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -1994,7 +1994,7 @@
 				 */
 				atomic_set(&check_state->enough, 1);
 				/* Update check_state->enough earlier */
-				smp_mb__after_atomic();
+				smp_mb();
 				goto out;
 			}
 			skip_nr--;
@@ -2084,7 +2084,7 @@
 	 */
 	for (i = 0; i < check_state.total_threads; i++) {
 		/* fetch latest check_state.enough earlier */
-		smp_mb__before_atomic();
+		smp_mb();
 		if (atomic_read(&check_state.enough))
 			break;
 

