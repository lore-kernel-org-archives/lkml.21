Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908258;
	b=WUCfPWakTR7G3gaV8JkVxPEmWqnO1rEOCWrH+HX+0SKsYgzAbv1NsrFNcY/MkAL+A5Pj
	 aoSRuVbiHrXIgaWK2sjbqKh2Ej1Qv3vwHwl+yf0hkjAVKZ4JrTaaE7IOEJf/bL9s7PdJp
	 aI3DmmWDmWAKvmW89aythtsJ2KCXmCZlbSsgFcYDJh0mSlkVhc93UgEzd66Ues+aI5F+I
	 3TtfwTPxNUzNM7I3B1dDBu1Pq0HF4icx3yj1A3OjndSjs1hLB1d/bOBIIw4anDBaXiDce
	 B/AtSuAngRIg3SCq53G0MeVFccK91dhQuLo629hSVrJNwuObwXub4CsGji24x2xKqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908258;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6DBjvOgBdfVGfNPdyVquMJU1s8nLu1ZpT4fwKazjSA8=;
	b=L36ohMtMK9GqhG4cOgNOM2AaLTb51vb9SRc7IXr3LA23ohQg7odubb8HkLIkHwDRxc+E
	 jtQ/b22n354gX/uDCA4xiv8k1lSY9N3xcWQ4852QyNDP9PX4hiT4iETxoZUQ+b0LtUEL3
	 xHYRgH4jprX4gpFQCnDOM5/sYndhuIMvz99Zohu5HiHH6TPP58OFkQYdIhd8ANTPMd9rZ
	 CAvSKYuL1lcn3MlYb17adAGx4njAqmuiryGI+UdkzO2Je4rCy0oLEBibQxVr9vV4sOBbq
	 UpKpLzl5KuHGbT8JUQpE5+CUVcSvYeF64xr+EMQOZ14/Bqq0gF01J9YIAKhuK46cAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788D1606A31A;
	Tue, 22 Dec 2026 02:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S5;
	Tue, 22 Dec 2026 10:57:32 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in ice_is_arfs_using_perfect_flow()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
In-Reply-To: <sashiko-outbox-281782@kernel.org>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn> <sashiko-outbox-281782@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S5
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4fJF18Zr45Aw4xJF15CFg_yoW8XFy3pF
	WDGF10yF4kJr1YgaykXa15ZrW5Gayqka45u345Was3Zw4UKrWxAa10kr1UKry8JryrXF1I
	yrWUu3yxuF98AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUImiiUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

The earlier patch proposed replacing smp_mb__before_atomic() with
smp_rmb() in ice_is_arfs_using_perfect_flow(). On closer inspection,
ice_arfs_update_active_fltr_cntrs() updates those counters with plain
atomic_inc() and atomic_dec() without any paired write barrier, and
ice_is_arfs_using_perfect_flow() only reads a single counter through the
address-dependent vsi->arfs_fltr_cntrs pointer.

Because atomic_read() is not an atomic RMW operation, the existing
smp_mb__before_atomic() is a no-op on weakly ordered architectures, and
replacing it with smp_rmb() would add an unpaired hardware barrier.
Remove the barrier and its misleading comment instead.

Found by static analysis and manual code review. This is a cleanup only
and was not tested on real hardware.

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Remove smp_mb__before_atomic() instead of replacing with smp_rmb().
- Fix function name in subject and target net-next as cleanup.

diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
--- a/drivers/net/ethernet/intel/ice/ice_arfs.c
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
@@ -34,8 +34,6 @@
 
 	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
 
-	/* active counters can be updated by multiple CPUs */
-	smp_mb__before_atomic();
 	switch (flow_type) {
 	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
 		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

