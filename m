Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253531;
	b=qWtTvIInYg8xMnCRwWW9KFM4TULmwJuRPu1VDxPkp+D9joPYv2P5WRSCpwE1gMr2Vk0P
	 MhMbU2QLgGiC87AgJWHlHOZpS/uqEGxd+xN0NbnayrPtC3+q4PUFAKhVAUfg/v2GOx3l1
	 vrQl4bYqILbBq+SHTClGbgzWTRji3DkkdkAtzIkrP/mbq8nrOe4V9vltReNg7UblTdeFg
	 m4kCPfYikQph/y9jLGYyED74gVJA5K/dC2T7Lgiq6d56ugDWJTb7pDY7HlspLW0D33LUu
	 N96mXNZbaY1zWmb/PDGWSERgekddet8Zy0O1O6AQMJuvu0X/a/ZjaDQhIOi0lL+S29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
	b=G8Fv+ofzSm6RUvBiMW8UVbBAErhquhXm1JZc0UxXyQebSU5xvbtAfQiZjDlnxxaCCAVg
	 bjeveAc4SOCqVnVJzaPdcbsfbuawpywmYGHWogXGjsULRqI7KPe4qgmzGTTKiGPH94KrB
	 GPZmmQtg4SJSXxJR8uvN2braVqon0DDLQSBqU6sB1jXRCN0SFUr4ltiX9MQ9REXdacBRR
	 nz+UvPlX1DbOw+n38ZFtppu18XzsyJI7anLhfeUhguQ7vdhegDFm6MVVHiHWnnKFmA4MR
	 uYJuOUaKPm8C9a5oZm0xFR/J1hv5EdUcxU3mYRSZPMYsvKzgQVPaQC6U7Ze+3XDtIPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3x7RC22;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F139606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3x7RC22
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6470202eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253530; x=1798858330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
        b=L3x7RC22iifm7QTwGoB2H1kUrfimt4NPJj9ljJYkXAY71EiD6U2Nt8mknc18oFT3m0
         8kHaZChr6/STiPZ5M5uyW10Q0WtcLPdcXbzmbUTEnP5y44Te1kzc4GX4JQRVD6dHz88x
         sV5OiswZSxUCetMh34p8v6gWiopQoBoqm/n/5AHU9eyp8Za+pzjXyfzwS+qjR1Ly6qkB
         qTKy9Ip7SquRX4K6j/GHFDYCIohDq+tneU0jLA7RtnUxT6yO6ETPF2M+R7cAuwyoTdon
         OaHG1WJn9BHAYKs9VXMnHOJjH8/Fwn7mJLc2biVK/1EjIrwM7JdTlADl+2yps6g+M8AY
         DiDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253530; x=1798858330;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D4stMd8/+nqFmkyQOs4Wywl+zJs9TLnuN6L1bRc3pGQ=;
        b=acUxF23gGNSz67xmrOIRsLUrl1Xde2q3ibXUPeZdfcG1cWT4v/OoTVClwIR8Vd9Rl9
         jv6NBOW8LqmpT4qP8wgrf3cC65lY0r7Ai/9KSPr9ErmQ34mpJ0RICpE+lyKCFTmqJ8GC
         PH8lzJcI7IFoZRXsnq+tdLLTrJbfi+//Z+vAPY08+TUIHZyXUjvzfmzPGVlRGOn9uy0f
         4uvVyhjnP7Vr4IYQw7DBjRRHBO0SQG/ZUN4PkonNhPzVYQ/+Qj5gCDniHoQI73KRsCcD
         d+xC3sZvSSaZyK5S5URWOSkQ59lO9KJ335rkxPMzc7EWoqil1nNXYg0xYI95VN+bT36j
         qK+Q==
X-Forwarded-Encrypted: i=1; AL+hErF1WD+M+zr46ZNyaWtrUpGW6fJrefXJue7qw//Me4smYqJWX46mm44SVrVwbnSr30Z1g0oYAxc4AFcBpc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzHQuFoCsuZ72+dCLStke/ObnkHmFJLy1ZZYocEsCwMATuEROk
	GH92eTgu2OOeQBmDWhGV8kEeiTKG5Qv96hKJvlUy8TBzyk6zyA+OapXv
X-Gm-Gg: AZFdTZcjw0r9prgYDDHOpuxf+vlqZ7CIG31FMIY8QOuVyhgAaDJ3HQC+c6YLDwP1dt3
	HdbQbhC3UG5zakQmRjik7w1eyD6bDtMPvQW55x+njJs/VMM8Y2FrQ4AIwar+9Vu6bm3JawCv/CM
	b0QkhgSReuLtLmqBHO+YGSrEzQtY7HNFdNgc+sfclirWLTqHpo8JDVX2zLQtQrPi2xI1yu24Nvq
	GuCXxBZ00uBa2V6AoVz1aq7Uv6CLQLiNX6Vf3HlQNpmPxBsF6/hyiYyZFtqQLaoptfmtw4o6AP1
	AMYKI44xOEWdWCwrxPIhl9B0QEF7rOVLlDsucrsp752P9ai8rzByX9jzOYLXfKoWMy3D2VsgyD7
	IlCvyBU2A4HwAfCUpNVTCN+rECOtjbpPYLoSuEtjUaKZvxHgbBGJX6IF0wWGp0icCWu5+qFzbKw
	Se381G4ijzPEUD6RGNgZ9YRG/3eMiRiDWfYJ+AK0Khaip1kJgZvlWDibjlJRDy/aiKtAem1KBaI
	SyZ+u+3iJT8jQuohLeKmjtP2c/LnF6qcOEspSWz8HvaLnYRl3JzW5it7cIi/QT3EzboO1Kdjpk3
	ya0jrLVMgXEgMlVF5sxKXEO6evEXkHuk1QeIlda2O41VRvmWHtUxChk=
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr6313387eec.16.1798253530366;
        Fri, 25 Dec 2026 18:52:10 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm20724955eec.20.2026.12.25.18.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:52:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com
Subject: [PATCH] ntfs3: return -EINVAL when attr_data_get_block_locked() finds
 no run on read
Date: Sat, 26 Dec 2026 10:51:51 +0800
Message-ID: <179825351123.18820.6482899519644124437@gmail.com>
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

When vcn < asize and run_lookup_entry_da() still fails to find a run
entry after attr_load_runs(), the non-resident attribute metadata is
inconsistent.  On read paths (new == NULL), attr_data_get_block_locked()
used to jump to ok and return 0 with *len == 0 while leaving *lcn
uninitialized.

Since commit 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for
resident attributes") moved the !clen check in ntfs_iomap_begin() below
the EOF_LCN and RESIDENT_LCN checks, ntfs_iomap_begin() now inspects
the uninitialized lcn before checking !clen, triggering a KMSAN
uninit-value report (and risking misinterpreting stack garbage as a
sentinel LCN).  ntfs_extend_initialized_size() can also inspect lcn
without checking !clen.

Return -EINVAL directly from attr_data_get_block_locked() on this
corrupted-attribute path so callers handle the error without reading an
uninitialized lcn.

Fixes: 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for resident attributes")
Reported-by: syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c13c3.ae0c2b3a.1ce7c2.000f.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
auditing attr_data_get_block() callers, reproducing the KMSAN
uninit-value report in QEMU x86_64 with the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 fs/ntfs3/attrib.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 805acc3ed..3b617a597 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1146,9 +1146,9 @@ int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
 			if (clen > *len)
 				clen = *len;
 		} else if (!new) {
-			/* Here we may return -ENOENT.
-			 * In any case caller gets zero length. */
-			goto ok;
+			/* Corrupted attribute: vcn < asize has no run entry. */
+			err = -EINVAL;
+			goto out;
 		}
 	}
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

