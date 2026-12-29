Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581154;
	b=hBqAiOrMk5lMBc4Wf2s4fvtbt6CB38ZbFjkZxnDexiGim3x9HqiNinOiZsP+Xx+fU9bf
	 fqHLLWXz9ezKrjPCLMPuur451RUJvRo1QM1mXBv47kn/c7EABWHUfawTCIyU4HVAd7HJ+
	 sojMpYYo4Df2HnQhAXlNEUTTrf701browKBu9LbTBdtaNvemrn8vPk7g1fqH0io3SylPY
	 +nC47LEjAUuzrXEAuRSKm9EfpoYm8JvdPencLM4dyUr/f9SjYuhJ76hArPLRBL/t7RaxC
	 upelNLFcZa0SBVtxFBQj/gEuXugPoGEyba/8SDlLTDkpUmaEEtoVW/otXhrPbiDQb6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
	b=gPpykoeM/mk3gPi8YWyGVntp5xSaVb8sYZAMOu0HTPnhCA7hvl0E3x5BUiESAyzippHe
	 wyFUBo5bWWB64qyb0/qXQ9Ztsyi+DvnuqrSRfzBLSkId9VQ9dGmaW7C2Ozrhv8DkSqxhw
	 GSGTXXUHe3IVRvOYGjE6P30lNxRTk7Av+apfmM9C/A37dxQEoVenX9XOT+ygipbHjbVGp
	 faKmTROFylugG/xQ6r0lVW2vtm5e03sqj35ECUb1HeTUmLS/HcB0I7THW+Zp26N+lsuYX
	 I/9c8GSG3jlKjOmn158uHV36e6vf5oaqmgtl/WYIkJbihHBBb/VNrdyuV8Xe2CgtgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUyWIDOR;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC43606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC43606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUyWIDOR
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2634756a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581153; x=1799185953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
        b=zUyWIDORWIvS/eJKMmH0YtXHSPAfJn5zhNOJ6qv9nRZi35w0hFFPBWiWb5EyimKiGS
         MDMZD/1Y/KNcDy2WvUQuSDbIR7n3Ay6XXNJxYESWTvrK/A6B4hwLs8P9dALkFfphhCD5
         s21frP8cwizHTe5Ifzp5nJHTH8yy36If2lXQerKbMVLCfHcRU9spFL4YaC8BNJeO9pFb
         WPzobLKpMARa41PZM5sqlyM4dn6dQU9dlMABzf2hTi4sh2RY7CYdUD5qFXgGK03vlKka
         A/7TaUCMv9PYuMHCneORHsdQURQ5dOmHX1gPxxjcNhx8m8nI/Ic1qJWFJ1xlKk2hH6TE
         mytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581153; x=1799185953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpImGKulogxLmQoR9Xcka4f3AWdmGVRlcBw5pKr5l/k=;
        b=mNRaEeYIQaEIPweTaXkrb5ZRBolIECp/YwgqqO434ge9OGFL56lTsWB2bU/uaoUjFm
         IXX2HQU4PN1o6FsLfihuKlITwYTYQBJYiUp0w69h9mFdqvGA0PDneilygw8vjzgeilrx
         dD9vmClmjvgSK1Ie0+acrx+NhvISsS+JPn/+VdHK5alCOqf1akxX272In/WWa4jor7vg
         5A3ToOlviellM4pMIMIHYSRP85/O0TharWBxDDeTQRUN4jk0N0D9DLQSwDINtvVu0o8a
         zbyufvOHXgqGR6/iY40Fls3SscJJAvWpNTmzyrRpC0+Q52TL+sN3DYH0ydO6yV88q4p0
         7ItA==
X-Forwarded-Encrypted: i=1; AL+hErHsu3ok+Py/Wtzt8nRNVKqgsihgyUCSHfqB1F35Ol8OHjFChlwpZQ1f1fS5mH2njkqO6ys1hm6tyEri/go=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHQbeCJIdNUM1+pa9YDiPqfrqodaGC4W02Azrt/WxegaMzCysv
	RTXzitmMW1zkTVeFqCRoFmMjRksE5tKXm3FJoLEZb1p45kOjpDjrOcVA
X-Gm-Gg: AZFdTZe5i4Wef3o2MvNa8gSTPqDrKqxqVBBbOeW1zdodRC1PnIEotctSGnBHSlSdIA+
	LabR8u4CcuQy29XbdQch4DYpaX7MOvlEG+B2AyM+q9mfaaQF1HitUo2zsQIUNJZoKzF0w6+L46z
	Mlucb8PVnTI1VQgXZ6v2Vo36/enAzTBsZ1ID0usyHs2kBVst+7l5v6npJRMM9bvqSOOY0hxGjMJ
	m0+/YIqcu3V3xYlT0xEgDXqdJd/ETxds7uSMNhaNunZv6NjzQJGWzDw9AbxzisNEIWgAFFMAoCY
	EaLrmqSY5qv/XbEKupyTxlCKSfxFfESC0jFDHrc342k86YgVM0e+bCrsyGrfsINIVoKcbPyZH8r
	W0gRJxrVy5R3QDrVHRwoOeEvhDrAor0AdpGZrEsUZDzGfpKM/w13iV1c1yp24rnkrdd/ZjTj8W3
	E9mZhfI7SveGLDiEOXxxWrT8+Il8WpxtvhoasPSWHCZ9ackeTiJP4ESYkdwCrNmgPZfxgOCM1Cb
	136Oq9D/C2dv9zFys8KAbtZxpIvYMkU+6pAsHvljL2ptKlxQOavjo7Bs7jGNXRRkwpaIDl0J3yT
	dS6SPDuQgblkutj0ntJ05ywINH10NXhmm/LkT/5aEQAF1GJBKmjxxpaPu66+Rb2gWDcgZN0WTUM
	yqZIlEzKW8FXvNHIJtJxUpfs/sMTERALBm3BIgJNuqGJqorrbe9Ej
X-Received: by 2002:a17:90b:4fd2:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3bbbb7bf3afmr17452230a91.32.1798581153395;
        Tue, 29 Dec 2026 13:52:33 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm22056895b3a.15.2026.12.29.13.52.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 13:52:32 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 13:52:16 -0800
Message-Id: <20261229215216.53298-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

The rescue options were added as a colon separated list, but a value
with more than one name has been refused since the switch to the new
mount API:

  # mount -o ro,rescue=nologreplay:ignorebadroots /dev/vda /mnt
  mount: /mnt: wrong fs type, bad option, bad superblock on /dev/vda, ...
  # dmesg | tail -1
  btrfs: Bad value for 'rescue'

fsparam_enum() matches the whole value against the table of single
option names.

btrfs_show_options() still prints the list, so a mount with several
rescue options cannot be remounted either, because mount(8) passes
every printed option back:

  # mount -o ro,rescue=nologreplay,rescue=ignorebadroots /dev/vda /mnt
  # grep -o 'rescue=[^,]*' /proc/mounts
  rescue=nologreplay:ignorebadroots
  # mount -o remount,ro /mnt
  mount: /mnt: mount point not mounted or bad option.

rescue=all prints six names, so the same happens to every mount made
with it.

Take the value as a string and look up each name of the list, as the
option did before the conversion.  Set the options only when every
name is known, so that a refused value changes nothing.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
mount, the remounts work, and a refused list leaves the options as they
were. Found and written with the help of an AI coding assistant.

 fs/btrfs/super.c | 99 ++++++++++++++++++++++++++++--------------------
 1 file changed, 57 insertions(+), 42 deletions(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..40736fb64e8f 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
 	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
 
 	/* Rescue options. */
-	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
+	fsparam_string("rescue", Opt_rescue),
 	/* For compatibility only, alias for "rescue=nologreplay". */
 	fsparam_flag("norecovery", Opt_norecovery),
 
@@ -590,49 +590,64 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		if (ctx->commit_interval == 0)
 			ctx->commit_interval = BTRFS_DEFAULT_COMMIT_INTERVAL;
 		break;
-	case Opt_rescue:
-		switch (result.uint_32) {
-		case Opt_rescue_usebackuproot:
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = 1;
-			break;
-		case Opt_rescue_usebackup_slot_0:
-		case Opt_rescue_usebackup_slot_1:
-		case Opt_rescue_usebackup_slot_2:
-		case Opt_rescue_usebackup_slot_3:
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = result.uint_32 - Opt_rescue_usebackup_slot_0;
-			break;
-		case Opt_rescue_nologreplay:
-			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
-			break;
-		case Opt_rescue_ignorebadroots:
-			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
-			break;
-		case Opt_rescue_ignoredatacsums:
-			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
-			break;
-		case Opt_rescue_ignoremetacsums:
-			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
-			break;
-		case Opt_rescue_ignoresuperflags:
-			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
-			break;
-		case Opt_rescue_parameter_all:
-			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
-			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
-			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
-			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
-			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
-			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
-			ctx->use_backup_slot = 1;
-			break;
-		default:
-			btrfs_info(NULL, "unrecognized rescue option '%s'",
-				   param->key);
-			return -EINVAL;
+	case Opt_rescue: {
+		unsigned long long rescue = 0;
+		int slot = ctx->use_backup_slot;
+		char *opts = param->string;
+		char *p;
+
+		while ((p = strsep(&opts, ":")) != NULL) {
+			int token;
+
+			if (!*p)
+				continue;
+			token = lookup_constant(btrfs_parameter_rescue, p, -1);
+			switch (token) {
+			case Opt_rescue_usebackuproot:
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = 1;
+				break;
+			case Opt_rescue_usebackup_slot_0:
+			case Opt_rescue_usebackup_slot_1:
+			case Opt_rescue_usebackup_slot_2:
+			case Opt_rescue_usebackup_slot_3:
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = token - Opt_rescue_usebackup_slot_0;
+				break;
+			case Opt_rescue_nologreplay:
+				btrfs_set_opt(rescue, NOLOGREPLAY);
+				break;
+			case Opt_rescue_ignorebadroots:
+				btrfs_set_opt(rescue, IGNOREBADROOTS);
+				break;
+			case Opt_rescue_ignoredatacsums:
+				btrfs_set_opt(rescue, IGNOREDATACSUMS);
+				break;
+			case Opt_rescue_ignoremetacsums:
+				btrfs_set_opt(rescue, IGNOREMETACSUMS);
+				break;
+			case Opt_rescue_ignoresuperflags:
+				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
+				break;
+			case Opt_rescue_parameter_all:
+				btrfs_set_opt(rescue, IGNOREDATACSUMS);
+				btrfs_set_opt(rescue, IGNOREMETACSUMS);
+				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
+				btrfs_set_opt(rescue, IGNOREBADROOTS);
+				btrfs_set_opt(rescue, NOLOGREPLAY);
+				btrfs_set_opt(rescue, USEBACKUPROOT);
+				slot = 1;
+				break;
+			default:
+				btrfs_info(NULL, "unrecognized rescue option '%s'",
+					   p);
+				return -EINVAL;
+			}
 		}
+		ctx->mount_opt |= rescue;
+		ctx->use_backup_slot = slot;
 		break;
+	}
 #ifdef CONFIG_BTRFS_DEBUG
 	case Opt_fragment:
 		switch (result.uint_32) {

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.39.3 (Apple Git-146)

