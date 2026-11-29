Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916465;
	b=rI3rYlwMCty33+QEIDZvpidNhN8MfZX1v4O1INXml/REa7OcfbcxEdpUBit+3dH4eGHh
	 4Gx4TiylzX7lYQdhfq580Qwc5uw7EKMLRtLaa0SFb6cnNUDgd75bt9oWSJhnoTckx1s11
	 OkNEpVGJ6ihS2QWmox/ap/BKIDIaYVBp7Tw8tx2OK2xe6oGemK+bfDTb/K+WkuxehtC01
	 PEwtiLdMP9EMQVGl4kxUPgf/H0a23hMMKUSRrsfr4jCYnX/LpJ/i0b0fM5E7kRItZ+a4/
	 Q1qP19DnUCXDGYlVhPXG8qRVmCs/JAgU4sfxb+fcpyIu2FtD1Hdyev/6OALl1M3rHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
	b=sqzB0PlaSkisq8Ezeiohl9vZ2aHgqqmoLy6PkDPKEg5PnT4GRscjKczbm0jujbU0or25
	 BTsRs1Rrk9cxFpmJxAbncwqn9bMyyliLOSyTpqJPYvizTU6sVNoxjlQEOUzcWy5VXji1d
	 M0MZZKdPhui2XpSrMU0e33Hjkpo3nR3ApXnxwjjjf4521aK4+RNdlYXGfgl1LF/t/pbRc
	 V4UdrEzfYMa4ExFIqwPh5bwUn7MaxLY0faWqpAlyX9dyRU5AtgfiREpTU2l72zMEjobSz
	 B3GnDTuaVvwHcsUBbbDAnzIW4Rkkta0zGyI/jVcd0dr/s9JpRZAAr77X+Ns+MuZ5enQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA38C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA38C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ade1de0b4so105569911cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916464; x=1796521264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=cysdU2IJKQTgbuyyh22Hx9/bWnU7qiZhbx+ZmPrKlWqbuZC2lhPgI/7RT7G0W1Juw9
         WaHMgClec8lyd315JlgroOCo1sKzrgldR30IJ+Amj+R4vgFmW5vIPtoUMAK/mXYssFth
         Nq6kQ+YWxZCb1k/FC3XiPaTcA7mEKtekfOfiDTg3gy9ZjwG0w0L0WxGisna1crqK4Ii/
         wXlCyZrP1it4ghHslcZZCZNX1hCYE7WsWEpxX7jtMWKmRrAyscDCAewxCv+GWfjCafDF
         8Op9zgSmIMjHP8vyVEHLA+ZaDLZ5MtRngJvGPTmhxLX6Nbc0E5wdbvz0paK5LseEtKIc
         ed1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916464; x=1796521264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=XViE+m5k+YWinI9p9Y0sUZFxAwOj1zkp3zqm1kdvp2UGRGbbGuegq5vQvaToTnn+ID
         7mwf4frRycKempMFjGitX8sHQpnjuyrB/DgSQEFSlbrKoWxolx2TAVKevEn73/mNSMPh
         9G8fEdIzpisNpfvcnc1KHADSXcj7GmkCb/TDV6WGndGPqp6AcNQK7R4Z7NpjajWQb4Ta
         HsVNSqs3GUZ6xS/1xc47GwaUtCH0KECEym0QganDBhDydDbDAngfcu0VEDO0d4HUK5oZ
         ISEEoc0m2JN0gn1c2i5CIHVw1fqSFGpS4TZClqZyjMDAmdSCOBglo2lBWKdxaB4QDr2c
         3Dcw==
X-Forwarded-Encrypted: i=1; AL+hErEojkqUOoS7a8KVz6fAV66+HieBgTHzUbiAZn3p2Nsc3yAE9e7rxZaoBTNVs+HG6JqlXUbaVv2e4cKCxLU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hwu+/OgGMGczgsMU8F2NJolfZBF843yYybI3QjOexRaQqwpod
	RV7rc+HJyKGsUQR16wGaxAoi1N3N9mokgaPO8wKKVHi+VfxUDr0qvQyC
X-Gm-Gg: AZFdTZd3it6OyoLCiMRTF0YvStkiw375hAE6X01joqdLpVCXw1Omq95H4m/mj/pR7Ks
	M/RlQfacOpuvHljonOzCIN9AfphjfqMRLtK3sNRi9aNRLzRrJz9DDLYzoF4YHuM8yaK8onV2F19
	adIEKgy7fYkDzCfDTKMk5Q6vTH5ieXVGhV3qxi7nGp/BxN9xNmqhExOu975SKt4cVP2lEM5YxoQ
	zjTZDo9ZEIwbcxkZLbom2blSWkAubA3WbJWfYa3Vu+1+r8lv54CnUlwl5IoJgRIkemdFq/9hkrN
	RwJSgp9+2tCGBl8u1hrNuliLlZ+Sxytm3GwOZ5Ybzlzfn/PfZqvVvx/Az76BnJLrBdCvQEAVuZm
	V5hqWdOnl4qbbRZvWRk9ypcYuHBjnVrA7mj7AXzhcUEo9sIxf8xJYF4DCRSpEgfAPPH8OlWpIEj
	PR/kq4KCzzhcf6ctX3fNlbC/xxqd87N7Q4vpDukcHsE47r4zAHbePa1pYxJ1hjxWEL8XdSisVbK
	/V8EzwR9sNB0cWhIVWRxUv/gE5+gtA/1QDKk4UHbHP+XFIgloiaZTqqRnYQVJr303+r6dSMdGo5
	V6XDep0lE6QZ5XHMLNUHvMqAex6cXvd6Npld04GfatWi61oYxmdAPKHLLFTl+DEEqC/dNyzYBES
	RwZL3
X-Received: by 2002:a05:622a:64f:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55d76ae7fbcmr557907181cf.46.1795916463766;
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm243533161cf.3.2026.11.28.17.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Alexander Aring <alex.aring@gmail.com>,
	linux-api@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] uapi/fcntl: fix the syscall name in the AT_EXECVE_CHECK comment
Date: Sun, 29 Nov 2026 04:41:01 +0300
Message-ID: <20261129014101.57272-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The comment calls AT_EXECVE_CHECK a flag for execveat2(2), but no
execveat2(2) system call exists.  The flag belongs to execveat(2): the
commit that added it is titled "exec: Add a new AT_EXECVE_CHECK flag to
execveat(2)" (a5874fde3c08), and fs/exec.c, security/ and samples/ all
name execveat(2).

The header is installed for userspace, so a wrong name sends readers
looking for a system call that is not there.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/fcntl.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index e43e3de3e9ee..faa63d0b60d2 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -187,7 +187,7 @@ struct delegation {
 #define AT_HANDLE_MNT_ID_UNIQUE	0x001	/* Return the u64 unique mount ID. */
 #define AT_HANDLE_CONNECTABLE	0x002	/* Request a connectable file handle */
 
-/* Flags for execveat2(2). */
+/* Flags for execveat(2). */
 #define AT_EXECVE_CHECK		0x10000	/* Only perform a check if execution
 					   would be allowed. */
 
-- 
2.43.0

