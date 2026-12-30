Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604190;
	b=D20pg1klfzaBDbIWK4ANjSPtUjNuHsfdycE4W5DJ8Iwj7jgI5MNkMbHCpdCE8+2DFYEz
	 Mq1zpc8trl12gsT06uBc0N+DD5MybYBK08Wiob4DCtJGFVsI65ExhUZ14oHKt8UbBdNAy
	 RCNpDa2SsnmPm6UeZIE70EcVDPNWinyC18qOT8+NWchokkMa+EYjyIx6eekph26FHoqOs
	 dgZSpFpg8cKfXUOO9YFpFAX1T1SCX3FCRNe8QHbCscI6sMARl8nNqD1WA+ejbBxjDvdve
	 IifbqNBqTQQZqHrAQYGe2xuw00ee+MIq1F91/2RL1tiL+5SEtmLefkzK3JilrXUhr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
	b=dfd3Jr9CjVeCEib6uq0Ma8KnihEil7Sk8knLE6X8e1TXYidJxEpHepD6lY4sRv+z/FHm
	 uPxSUfQ1Wk2fP4QtkAU5r8h9IWrjAjmpmda9ASZktp5hwvYQ2MoxOgniL81nZC4ZVuOAs
	 jMssfvmcF1Dhf9rjTAGP6RfZmDGj2TnvYSwXRvA/w6IWxgHautVeUaZRFtjrokFMERT+G
	 kgTiEAJ8l/cjihl8aafGAY9JjozJaXBO4W89gNP32l2hGz0YFqPtXWdLYYXgtl8kkAZx0
	 sji6y1RcMBVuFq2MGVzimu33J9SO0EUfRazEhF9eP6Ok4E8VKamAvYagrbXsNRQf7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQGZvWc3;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3CB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQGZvWc3
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2921629a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604189; x=1799208989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
        b=pQGZvWc3ZmUB4zAzP32llvwHfGQoP1Gi1bCF9mzpGzDKSITuhbuBo4R6dzvSvTUWiC
         QjpUR2Oms2KhFlQLFrSfLRySWQ2l8M7Wft/pya+C6y/6+GfE4yTrPWHtssdk2c6p9b+z
         eYNh/S474wEiUX7cwa9U3yEQnGTXqEYGAzEFasBSko5sgelneJ18UAeitKys49j3X5Oq
         exvAtCvV4yUeQr2vlIr9tGAqUSM0y0H9fcH+GTgMhqwkmIJyoxyiiQzeQac/Qmg5yjgL
         C/bP2jSjn0kKJ8kPJ0xxR3ScGxc+9LERCqLDB7mXNDeh7RPmsiLb7GL3RDqQMIb+/K16
         gJSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604189; x=1799208989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pz7N9W6ykOE47vrR2KpWfFAmp1nTT60O9jJL+rL7zT0=;
        b=AWho//RxJ1ABWIg5MK134BbREjlZ9tFf8FS8WYC2Z3/kN7Vq9RQFUSBcX5iVkihSuq
         ZjQiEzWEthuiknGJQzzrT27mK0JPhiyZrGJ78KTN+F6IK4BxByYvgZxt3YSRf+PwArzP
         IwXAJQ3F70YNHFSgmuIPXoFws6fm/02lsLrAScBQpISaexa0GkJvLaBUQmVSKxLR5+7z
         vYIb9x60wMRtqieeqZ2w02EWfMyDemY+8f7DfpezbPbwNw8LLi5qkagLwWboWhMKtb4r
         zagxO91XZEIM26M/rt/WVNXeL5IlzVYiIuB+hUazfLzkB0+ci/RY4kH5W+0Pxv5cWSN8
         tMww==
X-Forwarded-Encrypted: i=1; AL+hErFiJGkv7ez2k3PI9/iaP50pwS2j5RpygvHUMvcZu3GJurjmhHPzi6kVuvsIeFcOw8KDfuJ34w96A0WF2mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe0l0p9R2hpSqmpf154jFBc45n7Rb+RXc+JN+3a9L8LlPSR9hs
	JfpkOOEeXmhc6+I/YtvfBLY16RWzM6y2JqaTV6MvIH1Dl8kfc206q/5M
X-Gm-Gg: AZFdTZebICquYETZVQAy30O1NQLOuwIxYoLlDRCwoBMUNYqYOTDrKd/Y4yfHKaYCtYB
	Kumc6LKXI7bw5BYMV0LKTqH1cQ3OEgzMJWykiaXFnCODJ4gF7BL/ZiDP2tqK9Jl9BElPL+PmKkG
	8f4sV83lpk4ByMS+m+8oo+rSbucHZL+90lZwxcyWdrUwFdFWEK1ePAfcLNVE4LlMZxxbnyJMmWt
	980p+7Wvb/9+WObTt99nvBn5DdOuaJAAToXYvm6eTHnshE6E8Sai/20zM1SrvaaFxzzGiYWANNW
	6pARREE6a4PdlC7QOf9h8khJWHJhMc28cI0/q3vkROXHqm/59CumnBYuZHA+2d8PQ04YlOVyJms
	wh2L3HZq4BKhEdwl+5pEZxnv2JMDuNkqI3NDOvEKbSr5lYqKBoJh9kUEHVvjxlp9YYM63U+CZvs
	2YFLLEsdAtrtXsgeN/zSiSkoN+eHC4TrT2raIdvdCKpbqUpaSHhJtyjvg9fVz09wQ2MWiRd3UI5
	rX/PsLrLLV52pmJWsWfqcCPj+hoW1dD/MUi7aYIOubnAZMQ6aHwzJbIWt38gu1ycnBKnK5k50Pr
	eEO67FlUF9DLSauTZCmwCMVJG/Bfmsd2dLQO+EvXIJszSEshgHhY1LtEp4h/4exVVs5Fyj4pcYr
	Ihbj0oh9geykMVFDGb8K4XG8OIwm0ld/gHY1sdl07Njw3nwwn9eHp8o3Cjw==
X-Received: by 2002:a17:90b:39a4:b0:3bc:8d0a:ff57 with SMTP id 98e67ed59e1d1-3bc8d0b020fmr6822205a91.50.1798604189001;
        Tue, 29 Dec 2026 20:16:29 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm13754675a91.12.2026.12.29.20.16.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 20:16:27 -0800 (PST)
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
Subject: [PATCH v2] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 20:16:23 -0800
Message-Id: <20261230041623.8100-1-evanfengff@gmail.com>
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
option did before the conversion.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
---
v2: set the options directly in ctx; the two local variables of v1 are
    gone (Qu Wenruo). A caller of fsconfig() that ignores the error of a
    refused list keeps the names in front of the unknown one, as
    discussed under v1.
v1: https://lore.kernel.org/r/20261229215216.53298-1-evanfengff@gmail.com

Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
mount and the remounts work. Found and written with the help of an AI
coding assistant.

 fs/btrfs/super.c | 95 +++++++++++++++++++++++++++---------------------
 1 file changed, 53 insertions(+), 42 deletions(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..3bbb42ee76b3 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
 	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
 
 	/* Rescue options. */
-	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
+	fsparam_string("rescue", Opt_rescue),
 	/* For compatibility only, alias for "rescue=nologreplay". */
 	fsparam_flag("norecovery", Opt_norecovery),
 
@@ -590,49 +590,60 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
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
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = 1;
+				break;
+			case Opt_rescue_usebackup_slot_0:
+			case Opt_rescue_usebackup_slot_1:
+			case Opt_rescue_usebackup_slot_2:
+			case Opt_rescue_usebackup_slot_3:
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = token - Opt_rescue_usebackup_slot_0;
+				break;
+			case Opt_rescue_nologreplay:
+				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
+				break;
+			case Opt_rescue_ignorebadroots:
+				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
+				break;
+			case Opt_rescue_ignoredatacsums:
+				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
+				break;
+			case Opt_rescue_ignoremetacsums:
+				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
+				break;
+			case Opt_rescue_ignoresuperflags:
+				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
+				break;
+			case Opt_rescue_parameter_all:
+				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
+				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
+				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
+				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
+				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
+				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
+				ctx->use_backup_slot = 1;
+				break;
+			default:
+				btrfs_info(NULL, "unrecognized rescue option '%s'",
+					   p);
+				return -EINVAL;
+			}
 		}
 		break;
+	}
 #ifdef CONFIG_BTRFS_DEBUG
 	case Opt_fragment:
 		switch (result.uint_32) {

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.39.3 (Apple Git-146)

