Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181367;
	b=xzsW2gMHqM1Fy0oIsyYGSIzBoU+VmnWoj5OhwHp9qZfDvUISrKAyeqiyligOIG+axApJ
	 KWlKl50IpBpKFDK0+58TqTQcakgudGeiBSCSSXORmLNVoII6O37iEruFPj+WeXRiKTroi
	 xOvMYMrYdqqcP2enlj3g8/X2As1FCyzeWEZ5dZds0t4OzN/6I00V4drraFIwFIRIOnz7y
	 AbTx7LmZp3eCLJOFZ4DtcUYlC+G+aMT5Ufq0bFBLAnR8rCdoBpbo4MrGPkQMBVHrXz47n
	 WmFwClFatqm/ymXEAPWJXS4oi8+4A6m0dgrY8kkEpGTUx3psv3cpOe4WruO/mB9z31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
	b=SeswTyvT/t4Pw+h0lSGSIJa05Zd35FE/Opdo6RtAzzj8Fxi0FG3d3lEN4leOU+gyIU9D
	 xiUNpQABO4mA6NBQoARBD5MIAOLbvI2ecoVF9drIS7jjHjQmHzjF6pztK2EKcEDWRQXdF
	 6hd/yLh4BczPenWmDWdTIXAIoFYjL0YTJOkJ+z0hpiCQQPvnaKIlYon/ggaWs6TkVG4fZ
	 4rTOf0ZXSE3o9VOPkEDc6gkSccuxYeW7fckEpwNtwSS40Q6p+1WaQjTgX0lKWG3V/UvQc
	 wg1A4CjfAtRfpRJJgtZnln4tz6WURMCxnIzFQSvnbOHNyMYLt6TH6qoGTqehKBFQWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBpOGdT5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE71606A691
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE71606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBpOGdT5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11963902f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181365; x=1796786165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
        b=rBpOGdT5VzYK039YZ4xhzx5h26GDjw1Si1zyFvvEl3jXTkoaLbU/rt5wxEMkojz43P
         U58CmioYNFVwLiMCYh9QI56d9BtgrplYGfwCVrxbuvnIZRDy7EuY/8rx2CqWlwsfSNZ+
         ZWNMSuYr5xTBbQhFRNrrJ1vZ5L7soXu+HxvHKqqtVkRC6yzBQzfByTRy89X1T5V29WvX
         +H8NBDt0XhE7T2Ei57eFWVlr2vCNlXsQuSX8kTzEJOOPdIMeI2/iO/DnwQfcoS/vyXjz
         49jsym7LoCc2CMrLXRlyJDKUvp7eo1IE932h2f1zDPu8aQWbusE0yNJRpXfYpCPQX0Uu
         2Sdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181365; x=1796786165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
        b=0cP/fJXs2mzGIfPmzzIT6kBTDMctkzwE5jio1jXEJO+4w53exxrROpTAkalUV2VeGS
         EHez5bySnvBxTCXQVLBh7MTEKYtK5bWPHDcrGw+0gdgWOqspybCZwhZrK/MgXwoFhgnZ
         T0uqIsTGNDPZMug5lx/zIeQSh3NFmwEZUQQWZKDx1n1ZxWRv6ku6HKtZAn0Q007UIHEb
         8+R7Sw5QKp1u/q2BmSf7hPn00nWHfCn/vGA1+wZpkSX96bXxxiPbhXmaLLFxpvdEesA7
         66RbEssKfrD3xrGXiLSZQHcxmPg+TD462D6Gfqc6+9IDeTzCqhymmqz9F/3wKhbDpVm0
         x66Q==
X-Gm-Message-State: APuU4Z8T1HOu442F3JibdS9iBkAur0iuNqSNWquQL/DO/doufFaFfKDi
	YnEgzmlz2QiMSYj0+yA6Ucc+TF6u8z+0yFevS3ivA6Hp80tlNpDCXqN7EqAGi1E6ToCAm5q9
X-Gm-Gg: AZFdTZfLbhPnQZB+pjZ+M3BqGCB+GE8PY93hag9gRsrbAhgBtrKBUnIZot9P+EJpgyw
	4zz53KSEq9DKoH4ailjNmKxFVFEjzhyaTJQxLAO79JiPVOOxJJvoTmtqKj+y0zaPkiVLF+P19BV
	aYl9toXq1nkYT1/q/d5NOUVqXY8nqE+t3p4LeB+xZXmDBYPf3EkgsqoGJZ2kl8W9HVz8mkEQL7B
	XiJJr4BkIaSsOnUiboV8QTG0E0gy6iLY37NUyuhxu52u6Kn16v5GUtdlr2dxjLmbSR4UIUgk0MO
	bvzR86E+uOL7qZEJ5VRPF1JYEQZRna7qLICYJT7oBROTiNooJmRrCn/XbEckkUGvxYvddW1pILF
	iSrBnSwSZbEakJG3rXpuqXLcScZbEqNyhzex/4LaSJFFjbMAP/m6YQ/HWfFajPPeLsjf+4AVaLI
	mm6oKBPEVu2SwfOmwInUs7P2L5Brs87f3Z76+M6YmnDF70qYQz2PDhr6tbltB008lnE1oPQRGUD
	woKGaXD3uJlgxlI/YiZbfe9jAdIVOl2QE7q4kBe9i/s4/JQZGPRp96NDorcJffiPgzpS++ex6W8
	KsGpC6JrTZKeJ+OEQkceE+xc5ySVoRmHOJ9ErA==
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr85211432f8f.18.1796181365183;
        Tue, 01 Dec 2026 19:16:05 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH v2 10/22] ext2: Test PAGE_SIZE at run time in the rec_len conversions
Date: Wed,  2 Dec 2026 03:15:13 +0000
Message-ID: <20261202031533.1665444-11-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if.

Replace the #if (PAGE_SIZE >= 65536) blocks in ext2_rec_len_from_disk()
and ext2_rec_len_to_disk() with ordinary C conditions. The compiler
still removes the dead code when PAGE_SIZE is constant.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ext2/dir.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..267f071188b4 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -40,21 +40,19 @@ static inline unsigned ext2_rec_len_from_disk(__le16 dlen)
 {
 	unsigned len = le16_to_cpu(dlen);
 
-#if (PAGE_SIZE >= 65536)
-	if (len == EXT2_MAX_REC_LEN)
+	if (PAGE_SIZE >= 65536 && len == EXT2_MAX_REC_LEN)
 		return 1 << 16;
-#endif
 	return len;
 }
 
 static inline __le16 ext2_rec_len_to_disk(unsigned len)
 {
-#if (PAGE_SIZE >= 65536)
-	if (len == (1 << 16))
-		return cpu_to_le16(EXT2_MAX_REC_LEN);
-	else
-		BUG_ON(len > (1 << 16));
-#endif
+	if (PAGE_SIZE >= 65536) {
+		if (len == (1 << 16))
+			return cpu_to_le16(EXT2_MAX_REC_LEN);
+		else
+			BUG_ON(len > (1 << 16));
+	}
 	return cpu_to_le16(len);
 }
 
