Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464866;
	b=Ee+GmxgT149+sdJeWqQNcpwcrhwQHQ6gmLRZPhgdQsiYuVerrKBCz7L33IIOVYHHX2ev
	 vmOMH25VZWOrssbsfomFiM4MV/C2QbetXRBItdLs/ZNphMVLQLx6TgqcgFsAUCqkFC9wg
	 53VFzoEiiE0/E3XcSr2eouQbCLr9ZQzY5mTy2Ug8xxGmpD7pgymrLogpZzUgTu2VHzlIm
	 jdkgo2YS9SdjMHelFy5z0Tb1Go5PSh3oMaqCOBS/PXicOnEvC2zszPSi6uF2dPjqo4syE
	 mNEcLtDNDBe7lp6DEPd2SZwjBE7/E2BN9Jfi46ok1wolr5eblyVNMFWrXfOk+zSEgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
	b=jqZOyEuqBGiB3et/BiRl/7EgApVm7/Aa/fdct2tNZ7eb4T+fUuA+76upSu3NYq1GhLFT
	 36yW7NZMAOnsK54saNjYSAil0h4HHc9AmqjdAYRXztP9Fc+GEMyAq9C6NddHLHBrYU3ly
	 iqtIPrKdQLPILxqXb4GwBAXJRjADjAD3JGnsEEdX+WPhOrPSCm9GiD1V2FMbz7iQm5I6r
	 D0tK0DbopLUNSykItATyg26eO7VKUL36/o/NB5safgrdk56EJU9KDP4V4fbSb2TbOMAG2
	 BkpCoZjTAWdKssy6KZ0Rdi9hJpm7+c0YVyyZJMPWrbyGv38i8Of1TkYIPw7vNAqL7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd3rbOs7;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DF0606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd3rbOs7
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdece95eca4so810520a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464865; x=1797069665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
        b=dd3rbOs7PzbaMkEucM0/K8fYQpr4m9kP7nvAEso44D1ehYr8fKCFGf0gdYuWZWfYRx
         nCBR/mp1/lKfgyFZgu/rZ/wZwllm0B9e8884MulV8vNh8Ae8NrFO0XctzCUwL59tPzp6
         3HJjXJJACd8gErI/XA1P6PnglCWYdMLr7VVh7uvxaSC8Bg0lexcO/fDio+qAxl6D8SgF
         RPFw8N3NYVQ3es8rEVQ080mK4Mmk529L6ay4nXKzvraxysDnILCk6TqNqhMiaLyiJKyo
         JFIToMFwwchZ1kay9g7i7ULhax8CHy40t1qtSAPxa+NoBacqCoaTUsFlOQf/SWkbgSKn
         ZJxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464865; x=1797069665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
        b=lAa8a+qMBtSSeVGQuq/GXgEMtX7RD9KQ6JPWH1xLzFGAq1vSMo6UPutQe/SVFLb6EJ
         LzbOEu5ZdP4dyP3Vh/lxoiQ1WiX+5IeQXaPsQ067PhNaWNRkrXkWUZHBkohFPoVhVLiu
         bto3NmE6Eb6n/bNa6ed4Bd3kWAVEpNdrN/xwRKLoSSYJU3os23Jl9qgtpq/DdEj6gLCW
         uwEJOmmejgiRKPBXLCFhPiI9+YVEKEPmj2wfXdnOYA5inEu/3oOlr0B8J79Id4na6uLZ
         9e44K2ZBb5iRNQ/gNydlNWuRe5a5MQfm+b3XcshItrvSmPvL5Tc4qiIEcpNnfZc2FTre
         Vaew==
X-Forwarded-Encrypted: i=1; AL+hErFiA1uO8aqTYzTal3fUcbJxHDAfDDHwyEL50dZR9X8WH7EZjHgdKCeLDHS24kpC+iquc2iibWz4h4CRLVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vfkS1Dde3OUwit7DtoBeldAZro/3R+wCXy9dLpo7yitkgLfY+
	wSbFRy9sUFny09anuWQFk5G/jqsXBJnA4yGGVmx+8KVdRwAJqkVjO71u
X-Gm-Gg: AZFdTZefnfhz/RFtVBNt8t9HwLBapdAHsjFG9EEZs2Uzl0eB44DZ4j1Uk5uVBPtQhMN
	A+AcqdHjumgOMcANCzfEt39iujM35ktjdRxWIRYmZb3B+y1aUNPkjcr95V8UKNgUfopyBhOpIYK
	9ezsLAQ+diRrbDbDPxrj+SdcXlUJCT8N1vDARccO8rNDohkKQaCfNZmJhUajOc+fZ7yu4Gk3gZo
	/nQDzUQt5lXeiz62In3CNZ8lhbNEJwaLm34evS/dJO7hv3kCj93ALDHAkG/cNvz35s7h3m7Dd51
	NXiEqw/eAhrX6FaN/oAE/12ArQL66TzR4CWdX8/tRj3TuCt4NQBKsxl36H3gezvFqDtKlzsU8sL
	1lcrd3Sl0Rd8GUmXeWvX31NSnbW+yvXOo1LUCZ3UNKuOptVRq0w5pN+mPqlBYAmYVFK1w/PVSix
	HBp2zhC5uw/hgwPCiEf53GtCBSCNvy8pKT1GWaIXeB/ZPNfO9y8bc/8mfE6OxJd73VD4Bn34CiZ
	fRvDTgZrsIGBwr2ilJ219cPQITVyXPLcaPCa+bvDHi4SYatkBNnLOu9wjazhqLlF8TKUyhonjws
	j11arPhP12EOiO8k0LZG4SmT17gz9qMZY+bASdNj6WIn
X-Received: by 2002:a05:6a21:e01b:b0:414:1abc:6ead with SMTP id adf61e73a8af0-4156291eb14mr3866674637.74.1796464864902;
        Sat, 05 Dec 2026 02:01:04 -0800 (PST)
Received: from dell (80.107.232.153.ap.dti.ne.jp. [153.232.107.80])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm2823548a12.7.2026.12.05.02.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:01:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] accel/habanalabs: fix double-free in vm_ctx_init_with_ranges()
Date: Sat,  5 Dec 2026 18:00:58 +0800
Message-ID: <20261205100058.1569600-1-0xbeac@gmail.com>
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

vm_ctx_init_with_ranges() allocates all HL_VA_RANGE_TYPE_MAX entries of
ctx->va_range[]. When !hdev->pmmu_huge_range (Goya and Gaudi), it frees
ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] and aliases it to
ctx->va_range[HL_VA_RANGE_TYPE_HOST].

If va_range_init() subsequently fails for HL_VA_RANGE_TYPE_DRAM (for
example due to -ENOMEM in add_va_block_locked() during hl_device_open()
context creation, or -EFAULT), cleanup jumps to clear_host_huge_va_range
and falls through to free_va_range:, where the loop calls kfree() on
every slot in ctx->va_range[], freeing the HL_VA_RANGE_TYPE_HOST object
twice:

  BUG: KASAN: double-free in hl_vm_ctx_init
  Call Trace:
   kfree
   hl_vm_ctx_init

If ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] aliases
ctx->va_range[HL_VA_RANGE_TYPE_HOST], clear it to NULL before the
free_va_range loop. Checking pointer equality rather than
!hdev->pmmu_huge_range avoids leaking the separately allocated
HL_VA_RANGE_TYPE_HOST_HUGE entry on earlier hl_mmu_ctx_init() or
HL_VA_RANGE_TYPE_HOST failures before aliasing occurs.

Fixes: 64a7e2955d9a ("habanalabs: split the host MMU properties")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/accel/habanalabs/common/memory.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest via hl_vm_ctx_init() with !hdev->pmmu_huge_range and a
failing DRAM va_range_init(): before this fix, KASAN reports a
double-free in hl_vm_ctx_init(); after this fix, 10/10 iterations
unwind cleanly with 0 KASAN, BUG, or WARNING diagnostics.

 drivers/accel/habanalabs/common/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 2f76776b4..d90c8bbfb 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -2686,6 +2686,9 @@ mmu_ctx_fini:
 	mutex_destroy(&ctx->mem_hash_lock);
 	hl_mmu_ctx_fini(ctx);
 free_va_range:
+	if (ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] ==
+	    ctx->va_range[HL_VA_RANGE_TYPE_HOST])
+		ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] = NULL;
 	for (i = 0 ; i < HL_VA_RANGE_TYPE_MAX ; i++)
 		kfree(ctx->va_range[i]);
 
-- 
2.53.0
