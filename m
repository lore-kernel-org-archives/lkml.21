Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498315;
	b=cy7c4itmrexedwqGnHGvicLd4RhBBWVxqZ4Hmci1WlQVL5QxEEHaAq4WzOvxhOYUzBfv
	 mlbmMgux53F7goOnz2x1ALBSWUySQ6CiN5EF/qjuFDRsiMDqUN5Wx3cihuLiBx+rW0QfQ
	 VbLOye6DEOCu0EB86ZO7OQG+68xFdglAKR2VASPiODFDNLXYmeU8D2pqnbrVbl3JaCi4L
	 XZjUkwFcuDAR7VBlZxaEDVxWJHArMHMlhHpjFlXxJTvsbLLXbhpYJwfPwrYyPFjwSkCMK
	 40lqwwN7awHCoFQIE5e3UNo6E7n2p5EDbwdc16v7zfR6vsM/tVA4B2erJy3n80GmvIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDT+8pSLs8LCsQaujgBs96t1ZUmq+g3Z3Ab+PE/jFUw=;
	b=L1ngApwTXQjYRff8JjS3J8+WdJN+3t1k5XLWEifB1Y3vgoSNZpiy5cLb8wPm71f/z+MM
	 iaeShppPG+NyRTQgWm4RQdAqZOm+fM6CAbkW4LqwzBkiDhKesgcaphJZrDL61xhszV3pE
	 Q/dxvu41jKukj7nfVjFcKJ/m+qSstUvCK9uKxY47Wdrm/HtJSoI6QYCnBsRvDB3sHrKWC
	 t0VqXNPRsQrAmSOB/Z3hNM2WSWpuLqPNghuWD+jksCxcgmJ2F3aEPCpIm8u8ljuiROW6s
	 7OQNYoDbGdOuoW+TOSP0GN3jFLTZ/t93vzdMRzfTP9YOmlyWWDO8QBJBlHenTfvZUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hD4sYJog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4F1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hD4sYJog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5DA1F000D9;
	Mon, 28 Dec 2026 22:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498315;
	bh=iDT+8pSLs8LCsQaujgBs96t1ZUmq+g3Z3Ab+PE/jFUw=;
	h=From:To:Cc:Subject:Date;
	b=hD4sYJoggj2tp8FEbYfkZ6hJtA6w8Q+XIVzthJoh9HCn5G6q5QnPmQOTcfCZgfFQX
	 bxvB8KfyPFLzZBqGJ9nND7dVt2OFDsvf85/sdWK4nwT43Gh4BcW6bCO08XQhyX+GVh
	 kCEeVL48fXTpe2ssS8AQyZZJOV8mWHbxS4Xqjz6uuvSc6ba/soa4/L31cjBL2hcXvy
	 JJ3k3e3RYt9WfPjhE+J68At5ke0NT34L7B7iQuxG0TZZfqNK90hLIr861s6JrdPUAO
	 ZA6VrPSGqsz83qLxzsvhIvrla4XlyIAf23DsECOU5RgtpK38Afylgfrf6gwnA1SFAC
	 7cFUFsjQ4xBsw==
From: Borislav Petkov <bp@kernel.org>
To: X86 <x86@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH] x86/xstate: Sort XSTATE components in check_xstate_against_struct()
Date: Mon, 28 Dec 2026 14:51:53 -0800
Message-ID: <20261228225153.1477061-1-bp@kernel.org>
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

Sort them in component order. Which is the only valid ordering anyway.

No functional changes.

Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
---
 arch/x86/kernel/fpu/xstate.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index da303714379c..21e1328bc142 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -574,11 +574,11 @@ static bool __init check_xstate_against_struct(int nr)
 	case XFEATURE_Hi16_ZMM:	  return XCHECK_SZ(sz, nr, struct avx_512_hi16_state);
 	case XFEATURE_PKRU:	  return XCHECK_SZ(sz, nr, struct pkru_state);
 	case XFEATURE_PASID:	  return XCHECK_SZ(sz, nr, struct ia32_pasid_state);
-	case XFEATURE_XTILE_CFG:  return XCHECK_SZ(sz, nr, struct xtile_cfg);
 	case XFEATURE_CET_USER:	  return XCHECK_SZ(sz, nr, struct cet_user_state);
 	case XFEATURE_CET_KERNEL: return XCHECK_SZ(sz, nr, struct cet_supervisor_state);
-	case XFEATURE_APX:        return XCHECK_SZ(sz, nr, struct apx_state);
+	case XFEATURE_XTILE_CFG:  return XCHECK_SZ(sz, nr, struct xtile_cfg);
 	case XFEATURE_XTILE_DATA: check_xtile_data_against_struct(sz); return true;
+	case XFEATURE_APX:        return XCHECK_SZ(sz, nr, struct apx_state);
 	default:
 		XSTATE_WARN_ON(1, "No structure for xstate: %d\n", nr);
 		return false;
-- 
2.53.0

