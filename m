Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502081;
	b=In9BqwQ8ZCjyju0WYPJpR01OLaj9HOsyQMIN2xgrufCQDVcZEjFaDR2/f58gLTiykabE
	 4rZ9miIAPOSThTry/ERGcFUNmtrq4xPs3s/TAyxTchqfz/+bQRZ7gAWixjLInXt4lar5Q
	 2et8C2ZWH0PhRBC85rnODoOM/bPGfzrV9Bnml7mQKL8iCMaOQHPk3X/vr0XWJz3poSAZi
	 eAWWhkkzYwYqIl4oNaYLEAAEQj8RTq7OZCOaxd/R3UbfNlGLT5NUDmrBAGHdSFtmGviQU
	 XDUINTZFodKFF4Ko7UI2nwzGlsKJQtZlLcjJ6iSOaUzN/kBWuHjjvuXX3coYFrSimfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KZODj2ITIpF8db9XPogWFcOxcBgjz+un5zBpiZ/hGP4=;
	b=ahdKT7UwX/wo0PhSpULK9H66kv/6JMvS0Ifqx0P2v2x+nkcybrPM9VhsrxKEgET5Ek6N
	 Gcl8u07rGy2m6/x25le0FA0n/t1YG+RlmOQinF1N9tyKnvtBfvogEKUsDQGeiHKqo6/Zo
	 22PPiIHTmqzS53HkLXestwJ1kq1pW4+KR2cEELQUPwiElJsUTV/5/ymrgDecpQa1pd+H2
	 GfPuU51vdc2ss+xovX7o/jmbKvT0RFiX4XDiAzU5zaoA+j2cT6ZGzFucy+UXMCeKQZfjK
	 /GltodctLVtEeN1wvQHMv1GNXbQ7PsTdx1X+67Do9AB9z34gy/CHbsdXol1TNH8UWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dUda9P/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471E9606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUda9P/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946D11F000D9;
	Mon, 28 Dec 2026 23:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502080;
	bh=KZODj2ITIpF8db9XPogWFcOxcBgjz+un5zBpiZ/hGP4=;
	h=From:To:Cc:Subject:Date;
	b=dUda9P/KRtTQl6FRtvWQZr1JLInhTtrbfBJMacWev1rWUWWdbsxqvkrbV7bqtdAqN
	 XxInzfaGNeZv+b9Dy+EIIIN2783raMGlgtx3vKJz+P6TRka+AjIrS3BEGSV8F9RbX2
	 GWIIImcf3/K6nkz6TDGlfl6RXroRHZZfR9z2lGAhepQrXo5G800sn7TYgBpUE+MV88
	 oP+D6GdOItVXUfyDXNdduy1q3RsrfktY3zqyEYXewrQ3NYMYAUGfH4deFprtVAUUqM
	 QFzmemB+ta91Qdb8OE7V1mw662mL1BRcloMFuuEKKDmfmROHjZVEp3Wi2vsyh8fuA9
	 CPFg9sJRZ+I4g==
From: Borislav Petkov <bp@kernel.org>
To: X86 <x86@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH] x86/xstate: Integrate check_xtile_data_against_struct() better into callsite
Date: Mon, 28 Dec 2026 15:54:35 -0800
Message-ID: <20261228235435.1490444-1-bp@kernel.org>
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

From: "Borislav Petkov (AMD)" <bp@alien8.de>

Have it return bool so that the callsite in check_xstate_against_struct()
can be simplified and made more readable.

No functional changes.

Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
---
 arch/x86/kernel/fpu/xstate.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index 21e1328bc142..a14d01b98bd2 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -497,9 +497,9 @@ static void __init __xstate_dump_leaves(void)
  *
  * @size:	The tile data state size
  *
- * Returns:	0 on success, -EINVAL on mismatch.
+ * Returns:	True, on success, False on mismatch.
  */
-static int __init check_xtile_data_against_struct(int size)
+static bool  __init check_xtile_data_against_struct(int size)
 {
 	u32 max_palid, palid, state_size;
 	u32 eax, ebx, ecx, edx;
@@ -532,7 +532,7 @@ static int __init check_xtile_data_against_struct(int size)
 			       __stringify(XFEATURE_XTILE_DATA),
 			       sizeof(struct xtile_data), tile_size);
 			__xstate_dump_leaves();
-			return -EINVAL;
+			return false;
 		}
 
 		if (max > max_tile)
@@ -544,9 +544,10 @@ static int __init check_xtile_data_against_struct(int size)
 		pr_err("%s: calculated size is %u bytes, cpu state %d bytes\n",
 		       __stringify(XFEATURE_XTILE_DATA), state_size, size);
 		__xstate_dump_leaves();
-		return -EINVAL;
+		return false;
 	}
-	return 0;
+
+	return true;
 }
 
 /*
@@ -577,7 +578,7 @@ static bool __init check_xstate_against_struct(int nr)
 	case XFEATURE_CET_USER:	  return XCHECK_SZ(sz, nr, struct cet_user_state);
 	case XFEATURE_CET_KERNEL: return XCHECK_SZ(sz, nr, struct cet_supervisor_state);
 	case XFEATURE_XTILE_CFG:  return XCHECK_SZ(sz, nr, struct xtile_cfg);
-	case XFEATURE_XTILE_DATA: check_xtile_data_against_struct(sz); return true;
+	case XFEATURE_XTILE_DATA: return check_xtile_data_against_struct(sz);
 	case XFEATURE_APX:        return XCHECK_SZ(sz, nr, struct apx_state);
 	default:
 		XSTATE_WARN_ON(1, "No structure for xstate: %d\n", nr);
-- 
2.53.0

