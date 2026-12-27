Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361670;
	b=VlxNGXjFTu2EHrneNFqumD0m4+uZAyQgqFpyUE54PEw5HOPA3wGXScgtGhZCmU4B6xzr
	 PVT30riLXJOlJkkWZo6ny+jg/ECtMe5P6o+3fy2hnWr4YU9MS/0zuuI9rmFBFrM6Zrxij
	 zos3wg78QZ0eKxYAm+i2ZBpior3+VYtkD8RbyqdyYYcrSz2TY24tiljgv8Kz5rSScCXnc
	 Z72pv+ZTWsDiU7orKsN5X2LWWRmVZb+E5J1es7WJ/IeEsYConeGS+P5dFJ7iVvUo/Jrka
	 LDq9R7lFD8jE1iVtR99Emf42mtqDf6Onz3FaLeBJeXnF+RYUMFN/GASIJm0QsMlLgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361670;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WJSuflA6INEnvNl808evNtBu8Q6njxYiKMK7ifLuCMs=;
	b=sAPvRw+p6oR8ehnnmrlDwZOLNJOnwYp/diKKO/lcVOyEnwKdIMuxC38PRiNUfFwjrCTe
	 3uxXBmSnuaA2GCoUF4yyXqUZotGwVuVR/5C8a03yhri3qj+A4g+MKOGSlpGOG4I62PdAT
	 jaCbCjgeMZRhPER1y+SvAzP41lMImDbH83CnWGac5JwexbJ/uSGWkGjEPEpc/OWNrPcmT
	 jGakP8Vab5saFpeOw7E5r+cxZqmjV/hjoZolZI2ADMbR92CJuOx1z6kXE+4ZJTiJmO2zI
	 aW6pqPDUS78OKgCPxPTPWVrP0ThblRMPhs6uUqeuyXhONvjRaJaiSdSV6+8S4fb3CYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362E6606A68D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362E6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59df37e6bso7856255ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:54:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361665; x=1798966465;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WJSuflA6INEnvNl808evNtBu8Q6njxYiKMK7ifLuCMs=;
        b=0ttXA+6qnncDVgP8Z5330Xwiibq5xuROKpH9gy0Fc8sM8tF+cslQzvjbFRItpk8KC4
         eO5ylScS+LHS/rFvr2jWOxcsgk9w+XlTxTAWwHcsPq/JWg1Nr23PLJCHgL8TGHeaaKV0
         Cc3mblivlgR8ziLyagnrO/e/PbhH92D9O1Wy5m9CuJGOaS6lkXhaPu0vQne6ZQLgZgaH
         O+tMNAJzECmsK6DDu9P3USXCbaeqgU0H5uWbFaT6dlhhkCv7AuVxr2nl2p9m5jBEhP/8
         V8C0vP5zvoDbL7leT5Ar/333Xeg0gL5hMbqtkxpBBATtodqNtPKtV2wghIeUGHqDSapo
         /CUA==
X-Forwarded-Encrypted: i=1; AL+hErE5ch168hfP1GhX7Do6uNsJFi+V+kIt0acoVkvPJjBr2biZglrU4lTErUUi0uZpAKJMRn8xHcK/6kOAV9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4uHwJdN7H0qE7bqzP1KigdG76uQ/TCZ0WB/f/uJwvVQdR+ZLA
	s94ozbNvOLIKEFw4uTBRGEbixkazOdA7Xt7mMPTX9z+h/qt8Ew4BIikRRRn2fcTDITQ=
X-Gm-Gg: AZFdTZfALFJmBNtXDpwXcUayAVHXiJWo4ItB23r8Nu7WY/tQDwZ2oLDoym9InEj6FXR
	wrG6WDniKMfDV4SZCWOsLC0gwwgCKoU9DqizhGKn4oW8KDe0KDCk0T0sGI0moD5HJD1TTlFf6bc
	LUE8EFSAIG4nLyk2hE6MDHv8KsX9m3/bzJHjWe7EJbOpMMS7IZT8x5rw4IC+tr2fVOpQuIz3OPd
	0jbnuwFCO8XwJAx5CAotOKnf4z5e8gZzo/82VKw7oGp0OsO8pQ4Mg5eA0tLoZw6fmZcq1/85nzp
	hBrIzCR4DhnKA0nXOx5CHKuIn89tuyguzRssUIM6OBoZXvAYtwJ/sRv4PvpOvskNHJJVCUKyI73
	99rz4tS37wF1Z8PXVjuknPp+9h976GqDQ5EumhNGfWfDZar/rmY2kCsXAF5sVWeeaSevSzAdKc2
	uW9+ZiKRxkGD+fsmqLidqIJj2EykofZuKEs1z12+svPGzUoA9YO8B89FCLSZyIkoQBI8aUxdiLs
	131lAWGsP0EmT56YsIb/gD48Bp9U/PLTk+HGU+uq4Za5lto+TEpYs8QrujtB5L333TEJym8KVJA
	UqRkbRG/+S761whZwOatiTaLhT1pJujarrqprNdmv9Xo3Y0Csxw=
X-Received: by 2002:a17:902:e811:b0:2f5:33bf:1f0e with SMTP id d9443c01a7336-2f77213c462mr103771595ad.13.1798361665376;
        Sun, 27 Dec 2026 00:54:25 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm34885625ad.66.2026.12.27.00.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:54:24 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, amir73il@gmail.com
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: validate truncate before permission notification
Date: Sun, 27 Dec 2026 16:54:20 +0800
Message-ID: <20261227085420.3001686-1-yifeichu24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vfs_truncate() currently calls fsnotify_truncate_perm() before checking
whether the mount is writable, the inode is append-only, or write access
can be acquired.  It also breaks leases before calling
security_path_truncate().  As a result, rejected truncates can notify a
fanotify pre-content listener or revoke a lease/delegation, including when
an LSM denies the operation.

Run the path truncate security hook before any of these externally visible
side effects.  Also preflight the mount, append-only, and write-access
checks before sending the pre-content event, so requests that already fail
those checks do not wake an HSM listener.  Drop the preflight references
before the event: a fanotify listener may need to write to the same
filesystem, and the truncate must not hold freeze protection or inode write
access while waiting.  Repeat the checks after the event to cover state
changes while waiting and retain the existing synchronization around the
actual truncate and lease break.  No inode write reference is held while
waiting for fanotify, so the event cannot block lease acquisition.

The event remains before break_lease(), allowing a listener to provide
pre-content data before truncation, while lease recalls only occur after
the LSM and fanotify permission checks have allowed the operation.

Fixes: 4acf3bc76e52 ("fsnotify: generate pre-content permission event on truncate")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/open.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/fs/open.c b/fs/open.c
--- a/fs/open.c
+++ b/fs/open.c
@@ -89,8 +89,29 @@
 	if (error)
 		return error;
 
+	error = security_path_truncate(path);
+	if (error)
+		return error;
+
+	/* Preflight without holding write access across the fsnotify wait. */
+	error = mnt_get_write_access(path->mnt);
+	if (error)
+		return error;
+
+	if (IS_APPEND(inode)) {
+		mnt_put_write_access(path->mnt);
+		return -EPERM;
+	}
+
+	error = get_write_access(inode);
+	if (!error)
+		put_write_access(inode);
+	mnt_put_write_access(path->mnt);
+	if (error)
+		return error;
+
 	error = fsnotify_truncate_perm(path, length);
 	if (error)
 		return error;
 
 	error = mnt_want_write(path->mnt);
@@ -112,7 +133,5 @@
 	if (error)
 		goto put_write_and_out;
 
-	error = security_path_truncate(path);
-	if (!error)
-		error = do_truncate(idmap, path->dentry, length, 0, NULL);
+	error = do_truncate(idmap, path->dentry, length, 0, NULL);
 
 put_write_and_out:
 	put_write_access(inode);
-- 
2.47.3
