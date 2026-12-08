Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711012;
	b=s2IdGiFfAUcBLYTbAtUL3LpQudYEvqPsmSdLFYZ8iUvo2Ubpb9bra4sMHtunOV2tzNXq
	 ioLC19qQLaSJqLYWi8AgV/LXeKfS+cwDCxOaDcGkFeJwcylc5iWId6HCddvPDgvsZBBp8
	 uSlcitmHZUXX3HB1lSNRXh2P98WGdNhDuIU2EgysizTQ2TrFzrpfyO0d8P8HTUgWgB9cs
	 2NR27Enom8HmdriyRj7MCK88BVziFGmMQT4eHQtoGGISPkUwJCmjB3gD0MReWm2LymMos
	 rK4S+GTq/ZIkxiZLYytlHh3oWK+2pvi/JSAsfpOHWceuxIqrKTgA7HeRoHd+0Mk+d6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
	b=iC/FrCrNjdMMJH93B4DklZrWWbL8+H8zKExullfw/JQMPaY9BCaYz011KY36ZKWw0Le0
	 9u1uUEQiH8tyPeeGtPM5QExuo6sdpa+fpczKpCMUXiYlK1La0w6grNgv6SN5GB1g2s38R
	 2zITNQXIj1nECX0O2LI0GagWmQni1HVkFG+CKGeurhrIEhV8GDMR/BT74C7+KBOYd++kG
	 RdJi4hiu67FzCkE9ZqtgHimTCyAbQDlORWmGBX+w6cg13ZEMyk5Ey+miVX6H/vzmVnKe9
	 6cIInGIQenxVkLE2PnCoD5IZsazYB9o/8bTKU8HFl7KNkT/9/eJrqs10K14+gBzFgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Rm71K4F/";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A90606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A90606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Rm71K4F/
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0dba37a7fso31267247b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711011; x=1797315811; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=Rm71K4F/CGyhdfGwiLQxif0dakzYCyEmoIFX5IE/xRPnNVq7pX3fekAclWBGC21ErT
         6VsaiKVby1KUkh40se7/Nx9Qvcqed/U0mU1IR6QQ/KJa2G9thmhdq0fknMHU4FpxUpsG
         54KPLlu4iUM3/ugfY8Gkm2fqwqNj7mllr+KO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711011; x=1797315811;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=bJbFfQQgsKMawfJ1Gqfp/DIRDXyalhQ8JjgVjkIejPEh4of8DZSSPzySso+5KrPDVO
         r2oKfrOLMfEuowZoll0rQOtYlDTFYIn+nnYTsl9AjXG8aCdtjqXQdle8ZDGZEQQ07Gsx
         K1/Sto2sZ6+7ShvX3kxhgjupHT89/lIQojOaH7uFjd1aa+xjDtPyRjQGbsyJIc3lj68v
         RE1DxE0hBdcXiteQQ2nmhdZlAN0JStxZ/NHVg41CDRKHJ9HZrM94M9Cnizh+cJVbgKXM
         t7Ic8yrrH6l1rwvA1GBwFFm2e19eNoopGzXepRaLH5CcNbhpt340HkqhZxHEhFQYEVQB
         pPOg==
X-Forwarded-Encrypted: i=1; AL+hErFlsTwUKoYlybtpDvbHJ3UyKJ9GbkH+gEVAGCmSRxCnEaWt+3lYMhEV93VlLEwQRDvML99ZP7efRkmb1gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs5KkyyTV4eAFBjAZEzIb5YEQdIHgcPbmxqgJ1za+R32BtSPli
	heYpIEqdvyjzKqgH/lig8tzEzr5ICjT7AwKWNpfoIX4gnr1fMlIWy91GiHG1YTfm8pM=
X-Gm-Gg: AZFdTZc0j2wyUZTX4AAzQondttTqFtSDDzyYnQ1yNK+sJYUpPiXETmHMHjCdpmb8rQd
	VSa+28Z4zZXgsE2HTSZVBU/leCfRyBtAcKepC35iAd7mzEymySpdwL9LHIo0LNXllT9Goh4CzM2
	8VOk4LFYyknWMJkSBL8Os98LE7ap6YBHLamkjyGs0qv834+TvXgjqeVGOE2bAMp/qm/RYti7lBY
	k86VYPqgqvR3VHA+Pb9d4UapYyb6AMzteCHrdOOP222dOA7Zcv04UyPpMRm4rCZR83ce9ltOgnh
	fUX4xXox3dnbaPf6twQzQMy9rLG+bKudz2L+ZprZdXwsETT1ws/74JKHzYKwrMSU/FotYq5Q8Dx
	YgZ8vkqfwnisvjW2pGElv69YiuRugptzHj/Fz+dDqAEGumVMV6WL3WX4/ixH0eYIHQC9HR9KkX3
	raabh5dL45jvWVvHq70tFZVWX/kgbhl6gKUz0UwFwTTyt1i8gz0NuKF0UVgRtTEs7RKVIv2x0o7
	zb0tocUvD00dpqKxj/F+pp1FSzSw5mZeGmku7AYQhUVl/ITwVpHEdTzfVhOTo+OIWIGQVdFq6Bu
	bxYuAf2NfWiOzXjxpTFVTaC1b+LP7ipScem6ruYdQdUTrOjKB08J/wyrdpwEyH5eO9MFb6S6JIg
	fnyIgmxO/8dheyOrakAudejZD70pD3pPy8LvqxfovMOQm5ECPQUwXDEjKKCsRUbc460IrRPAfxl
	cxTmCFOxBggadBS0bF4C/9byk8sjzMHiuZ73bYiTpRd1nFZ2yKZKOJ1JYZovdbPinY3VB4lG/Sz
	8NfrVtjX93BjyJE1wgoDyw=
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id 956f58d0204a3-67f724cb681mr4753405d50.119.1796711011511;
        Mon, 07 Dec 2026 22:23:31 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bbc4sm5789124d50.17.2026.12.07.22.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:30 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:27 -0800
Message-ID: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
the argument before they check that the command matches the op in its
table slot. So a command from another driver whose _IOC_NR() happens to
fall inside the table gets EFAULT when its argument is NULL or otherwise
unreadable, but according to liveupdate.h, this should be ENOTTY. For
example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
0x40) on a session fd both fail with EFAULT.

To fix this, let's look up the op and compare its ioctl_num before
calling get_user(), as fwctl_fops_ioctl() already does.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 7 ++++---
 kernel/liveupdate/luo_session.c | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..0dc6c1c81c10 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (err)
 		return err;
 
-	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (ucmd.user_size < op->min_size)
 		return -EINVAL;
 
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..42b70953ff92 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (ret)
 		return ret;
 
-	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (!luo_ioctl_type_valid(session, op))
 		return -EINVAL;
 	if (ucmd.user_size < op->min_size)
-- 
2.56.1

