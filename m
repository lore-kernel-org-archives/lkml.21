Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573150;
	b=mwPnkgZXN/LU+iDJ2dA8WSTcIi7qsMF1IDzy6Gxos8AcMjKmOUpLH3X3m/T9IUbQIT25
	 1ZCaJxDQDrDMf8EljSC49S1RySMs9nhdhEn8L+5CzORhYOdIX4enjigUT12tEGoZPMNl7
	 kJhpJadiZ1+C+ybj6+I57mFRCE+iU0fipWxAPpHVQwp07RgJHbwH8GeTHCymyn8yk9LzB
	 Jy4SbaYe2sjqkOCJsZ02Q1wjNQMdtTjrRqEPihwKT00VmgvuKOnwCMNjDnjBRRBTfOewe
	 WX9Ctw38+q4cpXjPz7he37PvfLrsH0u1OpHK5pW40Rq2nHo1wLHEb6GpMGo2AFMNhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
	b=hb9NJZpLv83pAIkoG/tzfMchhmYYkbBnPmXM3sFzXEGBCiAhGBoRpWpCZZfbP01IEVXE
	 fbrL1+qFHZs9L0QrGwzC4u7PRGFHjhka+rxKLcp6LOrfHmZ3t10b4UnZIJAqgC6/EKfV9
	 QwErLaq0S8r3mgGngepvIiCUtV1FWkIoJQHGts8jSdgHh52s8dvq80447U5uFg5PmVxoQ
	 sQ4e0qWRQKlGaE58718kXniuAy0swb8MX4gqKqAtR/LWGGV1xRyzKz4/V7g3zyw40uxf4
	 lzxpnAILheM/kCGDDPSfyE8mPXbtnoWVw8Uhsr86+CmyY9F/A1VCgD0uBPSj4zgmnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b="n/z5wl/a";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718F6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=n/z5wl/a
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5607be82928so106075571cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573148; x=1799177948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
        b=n/z5wl/at5/1MGk7bI1/udVltdhgiGqBYhaZQUfm8IBVc4z5/4yykNo+rqMThNJvHi
         K4MJQ23DuXguExP48qs/fbiyJ4m9gjJsz4DzxhVQkvEyjydzAsx2xOjP8fI34gmWGeXp
         Wxy+EIt7dN+cr1/pzmO0wyC/55KsXJuVymrPLPEJGqOuZo2fygpN6D/cVe7AMK/D1JLu
         NS4zz3EQBWVb7C9Bn7ZlQhFbmhch52A2VopkrkMZP7Q6tgbKmLGQXRJ60Nz4doac3r/1
         Z9zvF6QTK1bI3k5i8WAExs5NhDqM3X4cCq4ttgJEjXwbmF39HEPrMeZpdDrHYjr9Oods
         vV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573148; x=1799177948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
        b=Frp7l+7YHb9W6wEyc9PdmOfAUJLqxIp+naT0im7jKhgL4h3YkZA1khNZ4CrpJnV1+N
         jbMOanG8AdoE5ABfnAkr5K4s/srkLGgOzgePJUb7qfe8g9eC9uibp2nuvyur6K6Tv+aV
         wnnYUDIu7xOwRn5X8fqQQmYn2WmIeYEk8/Fbwe9ZljswKrcmEptZlUIeYZyWRmmSIJ30
         pxdw14QeK/mX7rKDlKXEIw1OxYC/kj82bInzF3Bk85tXuNF85jl8Raj0JoyiA0NrsNsJ
         ZMo93q81i8VK1l/4Kndfi3AKgEizMMyj/ciTcb59bJm32WD8EaMAEJgFf/iXYRCHQ04q
         NvGA==
X-Forwarded-Encrypted: i=1; AL+hErGuTTcT830jylgkm7GRryy6zNBedFl1wwoWsYB4r5GzdG01TmcMn1jH8gQQyuk2csDXQXa26WeeJIqG2T0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu42aU3gPvbJj1D+Lm/DWtEgstUKaelO7PSxP4Rr4Z5FKP788V
	BjaU7dmdyyN03HLzOkTgGvm8Yk4uZKF2T6u2jrQrnDRPJzwCVpN9rij5DoZouIswjZ0=
X-Gm-Gg: AZFdTZciWHwrHs6b1oluuzx4+WqawoHmgbrG0ZtT522uY8Wn8oVDsevh4c+2Hohd1pz
	n33OxK0zjrZ+ymlXUgaONn3HBLabFbLtMtLDO+y0ew+HPVyJyK8XuUua54Q/C9BaGoLtyDgjWBc
	q95tfDA6h8oacdqtFfED08Y+WtV6ffrfyzEDReP1H7hXzSRfnw4RScrhyXL3puwROR8+2FvVRyh
	K5yB5x9KccMw4pJrQDToi/Pmb3VTO7MeLiFKUi/P4swab3+bGBUUiHgOWBYTT1l5b5JAsssYXfx
	LCF6VQYHsDK781mrwYhnEoVLaI0CH1OBvBt3w21TsCz4xOoPzV3w3M20z30jdbiNPwh3kibNIBp
	jh9PTh04IUlcWfZPNLdfBNrHp9XGNUC5vqU3j6Dp+iVk/QwMYVTkWPPozPDUw/jzeDO6bOlv8Gy
	cvgvrXsmhZeRb5PfUFODKLT4pyWvrCDuZmjnC73BseomUB/Zgp4k25RB2+E6PChrXakEXjB9Laa
	qFSoinaQn5+zfdEUC+mCcfukAb4+z7RV6E3OhBFS7gyEaQtPsRQaVo+3EfcR7080PbPD0lt+j3F
	t27fvt/tUScHlGuUD7onFVrI5Z4bXYNjeHGNiO5rOe4k11p3IluBuFhNL5J0/lNsZz3sK40hvVH
	lOHHRNTcKytwFyzr2Cbnq6Evml0O2w9cRld6/fq0O/ZnX
X-Received: by 2002:ad4:5ce7:0:b0:924:9012:d238 with SMTP id 6a1803df08f44-9249fd940a1mr490369166d6.45.1798573148350;
        Tue, 29 Dec 2026 11:39:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm255246186d6.39.2026.12.29.11.39.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] smb: client: Use local fid when parsing OPEN_QUERY contexts
Date: Tue, 29 Dec 2026 14:39:06 -0500
Message-ID: <20261229193906.71459-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

smb2_query_path_info() retries a denied query with SMB2_OP_OPEN_QUERY
and leaves oparms->fid NULL. smb2_compound_op() passes its epoch and
lease_key to smb2_parse_contexts(), so an unrequested lease context in
the server's CREATE response makes stat() oops.
Pass the local fid's fields instead.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: b07687edee99 ("cifs: Improve SMB2+ stat() to work also without FILE_READ_ATTRIBUTES")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline a79543c10b20 (arm64 QEMU, KASAN, SMB2.0, modified
server): stat() oopsed without the fix and completed with it.

A reproducer is available on request.

 fs/smb/client/smb2inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index cc29ff042c56..16b92735e91d 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -593,8 +593,8 @@ static int smb2_compound_op(const unsigned int xid, struct cifs_tcon *tcon,
 		idata->fi.Directory = !!(le32_to_cpu(create_rsp->FileAttributes) & ATTR_DIRECTORY);
 
 		/* smb2_parse_contexts() fills idata->fi.IndexNumber */
-		rc = smb2_parse_contexts(server, &rsp_iov[0], &oparms->fid->epoch,
-					 oparms->fid->lease_key, &oplock, &idata->fi, NULL);
+		rc = smb2_parse_contexts(server, &rsp_iov[0], &fid.epoch,
+					 fid.lease_key, &oplock, &idata->fi, NULL);
 		if (rc) {
 			cifs_dbg(VFS, "rc: %d parsing context of compound op\n", rc);
 			tmp_rc = rc;

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.53.0

