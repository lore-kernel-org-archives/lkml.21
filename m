Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028833;
	b=kP5cbB0soFzqRpOwFlbKm5lDIAIXuV3983P57EEAQ4qqMn0ULEnOEVRTuWw6zfXoEaDK
	 NZ6WhCeHdzBECYZip7AayLP+uPBGonODsUdgFXRYw72TwxqOum2okdICu2MPVrRQSz3Y3
	 XhzZy0zuPpzT/MVnC8DzMpV684woclXZ2kel/bMHh/IIlijbWspJRB1YyGLjTJURg/m6r
	 zsihrzFL4YILeKdQM5ma99z+ZsGAXHuz4qpo5A8hd5O6dQpjwDwebBj7uMatdw0cpJee9
	 sfENksxvVEgpNSvMCEWkCGSR6bWOvTjctUJOFyk1ee16QUdQH+qJCCscIwLCk60+4Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
	b=IPgZbiuO3mGpjumJHsKi9c3LUm/1dYfaHJlIsn7kkOIMKoT/J6dihmGppYw9hCtMjotE
	 GzuqvHhwOwte4OQGZ6y/SVyVmttbWPDayQbLAyJNb5ooZfz8j4HlhuUCBfM3p2dSpwC+G
	 sEzllAxBKdTtCFsPt0IlpvG6NFlPPgkWOXID5Kmp904luRs41ndDBVQfhifpyGN09C4S/
	 EOR9f6+oaUBjYJ4P3s7/WyxAKY9LeWPAXOkHEEPk0PVUmwuIKs/nrnaCDeq+gMcSepcFU
	 WqAfphI+6ig2ngCSduD4nuu9WsdR/VrbJ72oDBuPyaxo8ptiuKmK6Wu7/JLuMm6OPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSfIRKrJ;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60496606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSfIRKrJ
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9214032a2fdso12192336d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028832; x=1797633632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
        b=MSfIRKrJjCkqw1UhTEKHKCKy/YR+PpepOorFYrpwOFBwZh8eOHkD7aZB4Uq5j19hny
         s1tWUNFMgyPAXWD03A8zX8A8ZrC8GedvtmkeR3t5ZRu7+NQEvzKI1tFWfE8rgdcx79KF
         3IBOUygCZlDhBBOLisoGayqSy/RuZSbqXbuB5EREJWeUAwa8BO/JtKS2KNvU7ap6mHY3
         hmDkpw2bwNau1acPw/ihZ+DmXeXcQpdlj5K7LSSxPEd71bZifnam2QDM5WKWyIDIlBNM
         C+FGQrVCZS95VPO7IZB9xU61Yg9FcznC8yP9x6pc5lKL3Jqt+4kFZ8/FqLZ9gHqFQ3hh
         Pz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028832; x=1797633632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
        b=jMvW5nXgM3gJuodFH81ok0gPtCqtP1bBqSVLae/KBrDMJ1hfIO8cKKe8Pa36hoKE0K
         R7t3dgkniUJ52Y3Q+fDRERF2aWjk7W2QoIES6X2PbQ01Y3/YE3q1ivrTYQObozZgVME3
         2Aswx32lPyz/QeKwRkjREIM+vgS4cshCefKAxhTboaNY9fzKTyXtEm6ossA8dEdJsSDe
         4loKbCAtPGNKy2mknT3P4cFZDf35vDo8cY/AL9sSvKPVSGonrsPW4FvKJ8OmEg2zyFer
         8nNawe5uZMSTlEsTMVBNV0qKvc1aTg/vXgrbHBP8NbnJzwthGjDSzfzVCweLotLnPKT/
         pBIw==
X-Forwarded-Encrypted: i=1; AL+hErHFBkP2yeL8sfToWA2xYUqgjecHolSNcvsugL96fW+Ot4G9SeveMpL/WlOPYB4JRFYrQ9VVViM7xq1AXhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnxiPMNkxzGcmwaDYnHnLYHpYPz9m6uNVQgEun+25YEQkgR1jQ
	PVkI1lswC/RH1TI7vqhsf4CWncI6jrXAdKumjSUtsw0F4/Oh9ma/tGA1
X-Gm-Gg: AZFdTZfBonQMBb7ZdBpTgFpkT9Yx9arFbe2qUJ44XoMlVNALlnJ4prOFlrjb9THceCv
	qsANFvYk3T1H0TzbzC2vlB065+PsJm8jIDPx8YCNnLs6Qd3W65Q9OBvW+Jfs1YnKcO+F2k1a6qg
	JrWj9fACkmWPg1CcOOb7soGJqzZXiwzqCwKXqWrS9DP58G6Mmwvq60Gp6ZH8SCAiVS5GSK+jYC7
	pNFCmMueXqBW/H+8FwsN5pyQa/q+jy8pM6Q3QPuXKRW4DsMOyXk37jOByoxrX6x/B+7M2Fbhu3q
	m0BRzaVYvewv7ayRE+1+x7Jy2pewarL36bE4qfn9A5C181C1y1na5nWCg1ujCayGuVhw26e/mfu
	9f6xg8WawJL8jd1jSwN1rXF2Ww4wwfbywOEJaybDPGQ5XuyrYo9ZawfjjfpUufCq8XE2XwkY21D
	kO48UkyhxukVwSxrs15KL76r0ZYcwV/UlGTvZN8E1ueLYst0wA8ah15TYmSiJsF6BGNJTFRpKhK
	NFlYfRkC5E+ft99vIDZVxHTX25OE+h72HVoAkWt4ZvBYyZU1gmJB5GMuXUBgH/FOD7FXi2La/e1
	pudx0deOdytZKLMfpQexwqa0ZVJETKLuWsLvLkxzFdkBWKml0gC1fzLYhDh6MaUpS2DUb8+7d8B
	qqaNP4k3YEJCeuTkENqD1grJXz6paxuCxLw==
X-Received: by 2002:a05:6214:62cc:20b0:923:f343:a21a with SMTP id 6a1803df08f44-923f343a34fmr15005726d6.4.1797028832284;
        Fri, 11 Dec 2026 14:40:32 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm31741656d6.32.2026.12.11.14.40.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 14:40:31 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] smb: client: fix the inverted setuids mount option
Date: Fri, 11 Dec 2026 14:40:26 -0800
Message-Id: <20261211224026.66995-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

For an option declared with fsparam_flag_no, result.negated is true for
the "no" form.  smb3_fs_context_parse_param() stores it in ctx->setuids
as it is, so "setuids" clears CIFS_MOUNT_SET_UID and "nosetuids" sets
it:

  # mount -t cifs -o guest,setuids //10.0.2.2/share /mnt
  # grep -c setuids /proc/mounts
  0
  # umount /mnt
  # mount -t cifs -o guest,nosetuids //10.0.2.2/share /mnt
  # grep -c setuids /proc/mounts
  1

Before the conversion to the mount API "setuids" set ctx->setuids to 1
and "nosetuids" set it to 0.

Store the opposite of result.negated, as the options next to it do.

Fixes: 24e0a1eff9e2 ("cifs: switch to new mount api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On v7.4-rc5. Tested in QEMU (arm64) against Samba 4.19 with vers=3.1.1 and vers=1.0: the text in /proc/mounts for both forms of the option, and with vers=3.1.1 the owner of a directory made by another user and the result of chown.
Found and written with the help of an AI coding assistant.

 fs/smb/client/fs_context.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
index abc29500a664..15f4e417b116 100644
--- a/fs/smb/client/fs_context.c
+++ b/fs/smb/client/fs_context.c
@@ -1808,7 +1808,7 @@ static int smb3_fs_context_parse_param(struct fs_context *fc,
 		ctx->mand_lock = 1;
 		break;
 	case Opt_setuids:
-		ctx->setuids = result.negated;
+		ctx->setuids = !result.negated;
 		break;
 	case Opt_intr:
 		ctx->intr = !result.negated;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

