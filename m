Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.60.96.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082335;
	b=4gpR6gE0yua38AKgApKmbhsHMRGa6At8uCETTChjAZue36/pue5aGKtDAnm4uZOlY7Ay
	 1lMGOxgmiChs6/2Jt20A3GntDiHqwsYlZ77/inxo26m9xzqro7teW8dKFJYNh7PjvmfWl
	 U4/8VHjp3OFM0oCkmHxJlsW6hiLuZXM1Kzr31ifRhdy9ZfbnxCCx+EuWSq6IZpK62rs00
	 ldhv3bv2aKx4pkqO52MlU46EjRiF9hP99LAw18tJcJgpapcRWfWsWqlL6JkX1JGkerKWE
	 +ZJImvSqeaVZpJVaqa9CLuxfEV6Dc5zUDC0/fkXrJ3+fm5VGThiBm7CXGzOY1cezKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082335;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fPRqS0cU0sm9fdpeIREIpqqv2j8CdQqqqHBqIoNL2dE=;
	b=EHFN0OIqDrcYer11JEimzVk/6HYYynBy0/I9WnTcvvQgxa2nSu8YKPN3nbdONKmY62LU
	 tp+LD/dh+H6TJ81djkPwoA0oxxT5f11r/A0CZE1XoTry8wunIOj2OXLGkG0trhoxs4X3C
	 /4zXoKFGti+AU5KSqriQl8RwwPFTY/h76GiZ8aW6woW9MCRvgXb57YC96Ro9/NbW6uk7p
	 IFly0+ZkQpcbE0RrKF4nKQ0S6bcb/l9J0pC4C8gQAAygNL+YTFjgHpULqXTlkfMXtHZlO
	 zvlfCSUXU2PpF4y8psJXxKWQanzj4fHlJJb6Pt1u7z5D3Qhwfw14J2M3HQIgoppJJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thundermail.com;
	spf=pass smtp.mailfrom=thundermail.com;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=ed25519-sha256 header.s=2025nov03e header.b=3kgrmWtz;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=rsa-sha256 header.s=2025nov03r header.b=vdzbfXPZ;
	arc=none smtp.remote-ip=5.60.96.9
Received: from mail.thundermail.com (smtp001.thundermail.com [5.60.96.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052A4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=thundermail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thundermail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=thundermail.com header.i=@thundermail.com header.a=ed25519-sha256 header.s=2025nov03e header.b=3kgrmWtz;
	dkim=pass (2048-bit key, unprotected) header.d=thundermail.com header.i=@thundermail.com header.a=rsa-sha256 header.s=2025nov03r header.b=vdzbfXPZ
DKIM-Signature: v=1; a=ed25519-sha256; s=2025nov03e; d=thundermail.com; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796082327; bh=fPRqS0cU0sm9fdpeIREIpqq
	v2j8CdQqqqHBqIoNL2dE=; b=3kgrmWtzIvpMVpL9gFMADIGCl7hCO91IEZY+OTG4pIji5Fmqw+
	nQ2FeO7B6b2XCLEGGFkFztgL0ove6k3l0zBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=2025nov03r; d=thundermail.com; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1796082327; bh=fPRqS0cU0sm9fdpeIREIpqq
	v2j8CdQqqqHBqIoNL2dE=; b=vdzbfXPZ//08UEcRzzkrnxQ2VQgkjSpIRMXml7KWJc9Txk7O03
	8wh5J8SRM81622dFXcY3WqVOuHKLr6qUSlePdTW3GytowPhwqQCJni7qxkTFwMvdbLl9XnCDlen
	MyabPh1FA/DDQM5VQo5tm/wHhI2Rxn0StMnvZG4czAVMv5RwtwPQ5LTS93yDpBD1t1fxDyuRrPk
	yqWTe5UsomyQg19YeKQfEVKnuE5zdMVS408mpew2A+Y6Vr3/4bw7sLSzp0ZorM2rIFcYSiR5Y0S
	UQxfiN2TL7pVgydoUKNY+wJ3L+KuhKZW+2SKw9+nom4yUbsMevvxt/s4soOgN8+cZ9w==;
From: William Wojciechowski <w.woj@thundermail.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	William Wojciechowski <w.woj@thundermail.com>
Subject: [PATCH] mailmap: add entry for William Wojciechowski
Date: Tue,  1 Dec 2026 00:45:10 +0100
Message-ID: <20261130234510.3634531-1-w.woj@thundermail.com>
X-Mailer: git-send-email 2.55.0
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

Map my address to the spelling of my name I use from now on. My first
commit, "drm/amdgpu: enable fence interrupts before KFD init", was
applied with my surname in capitals.

Signed-off-by: William Wojciechowski <w.woj@thundermail.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index b8d0dc185..1643f5030 100644
--- a/.mailmap
+++ b/.mailmap
@@ -985,6 +985,7 @@ WeiXiong Liao <gmpy.liaowx@gmail.com> <liaoweixiong@allwinnertech.com>
 Wen Gong <quic_wgong@quicinc.com> <wgong@codeaurora.org>
 Wesley Cheng <quic_wcheng@quicinc.com> <wcheng@codeaurora.org>
 Will Deacon <will@kernel.org> <will.deacon@arm.com>
+William Wojciechowski <w.woj@thundermail.com>
 Wolfram Sang <wsa@kernel.org> <w.sang@pengutronix.de>
 Wolfram Sang <wsa@kernel.org> <wsa@the-dreams.de>
 Xu Xin <xu.xin@linux.dev> <xu.xin16@zte.com.cn>
-- 
2.55.0

