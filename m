Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847675;
	b=uR27QsH0B27rMTP4PnyNZpTIzXJzPJXnf7A6DxXH/dQfcHrLnizj9vFVJWg3E/zg5OWR
	 9s04rooRZZkrHEAweQLj8F+dp+GrPBr8ZFnfhv6xgWlSHi6SQuKkq5UZTtC6ZMqtVn8U/
	 YZvtDSoxnRhsppkhUZTjKgyEmRWuZLKAzUwj015iPM6ijroH5lnYpw3Cvv7aUESlETHiS
	 srM+J/mFEQlKUxg5LBg8DFQUB3RZZInuJugcY3lLIX1ppcBVepCabJ1TuQeJqB0KajLIx
	 WvRcW0OCHeAMnVdjwgDV0D91W4Ix8ospgvbThedk66qonxXSGXTBp29C9K5ZbPoHcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847675;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Ilfb3q4hcSft7Sih0Gp85WyC28Hzy3qON7LIPjNWjNE=;
	b=HVA+wVeGmETV1qLXmJbA8g+t2rBEzT7ZbDTj04S3Yk1kqNv1dN43BfyTBI0UQKxxlAvu
	 ApbEz6lmcZ8MqAv/hOG36AtZl6f4ZN7XMn0J4sxtzZvNJEkY+XSjT1C6lrHJlZtwsuzdB
	 afFWUMz8Ze+WXf8hAe3xm3pMNbzmXmHJ2l9mSximClNUMARRu9rWOEu3xwf74aFq/FHaj
	 qtyes0dLO8lom8Yt183+9CiEXHj5zbNST3S2v+XiioGCwmUfeIGkTlu6K5fLGgWTPrkgZ
	 tHmd6sf6TBzOYb/VMXpFV/t83HgzOFf70kAIiTpdqOb5C7cYjztZ0BKVE1ZrX2+sZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCEF606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DCEF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S3;
	Mon, 21 Dec 2026 18:07:46 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: [PATCH] m68k: add "memory" clobber to __cmpxchg() cas asm
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542785.438758.2241969884208495655@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Kry5JFWUtF47Ww1xGF18uFg_yoW8JF47p3
	9rCrs2grn7AFnrAr9rWwnrWF4aqasxuFy09rWavryDuF15K3yUAFWruas2gryUJ392vr10
	kFW7KFy5Zrn7WF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr
	1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7I
	U5VKZtUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Under CONFIG_RMW_INSNS, __cmpxchg() omits "memory" from its casb/casw/casl
inline assembly clobber lists, unlike __arch_xchg() directly above it in
the same file (lines 47, 55, 63). Add "memory" so the compiler cannot
reorder unrelated memory accesses across arch_cmpxchg().

Not build- or runtime-tested on m68k hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/m68k/include/asm/cmpxchg.h b/arch/m68k/include/asm/cmpxchg.h
--- a/arch/m68k/include/asm/cmpxchg.h
+++ b/arch/m68k/include/asm/cmpxchg.h
@@ -93,17 +93,20 @@
 	case 1:
 		__asm__ __volatile__ ("casb %0,%2,%1"
 				      : "=d" (old), "=m" (*(char *)p)
-				      : "d" (new), "0" (old), "m" (*(char *)p));
+				      : "d" (new), "0" (old), "m" (*(char *)p)
+				      : "memory");
 		break;
 	case 2:
 		__asm__ __volatile__ ("casw %0,%2,%1"
 				      : "=d" (old), "=m" (*(short *)p)
-				      : "d" (new), "0" (old), "m" (*(short *)p));
+				      : "d" (new), "0" (old), "m" (*(short *)p)
+				      : "memory");
 		break;
 	case 4:
 		__asm__ __volatile__ ("casl %0,%2,%1"
 				      : "=d" (old), "=m" (*(int *)p)
-				      : "d" (new), "0" (old), "m" (*(int *)p));
+				      : "d" (new), "0" (old), "m" (*(int *)p)
+				      : "memory");
 		break;
 	default:
 		old = __invalid_cmpxchg_size(p, old, new, size);

