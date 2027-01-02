Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880068;
	b=ve9STcbD/ZsId3axcmGxf1N/GMOSG7oRPFnUkqJpeUM5E/NQqjrzfoVtiPvY547WPMt+
	 SUhnENU0Ain2Jg1fHXZbnILvyhFmauc97FNUhvVEJ0Rn3snTh6KPchAjAf0lvHob4mgkh
	 rdBYeQg+x7WxtXQ15fuEOga+b9ZPFlYURgqFmSxVY8G98H2VwWNVX7Dpysk6heM2ulsEE
	 phZLUi9mqsUcgS9KBl3UeH1/FsXsSgNTUrK98Rh31vYDZ5MWwVntjs3AI5EThVesx71np
	 o71VsDLrZ0XfE7DxmCcj4WVR1+6lf0v3RCEot7XfaaemhgAkHgjTeqQywKml8k5+FNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
	b=pTjS+iCmlZXvH9ns91PmbFF9a6BvIE/Bq8eDB3UAI3Hroo1XsAD9kg8d0BSnwLbAppAj
	 cAJFXFxRVRFXpS+YJ396cp0gTcEseTS8eWdaRbTn0ohmzV9tY2l7z33Y793jqoqKi98Sb
	 UOnxzpp/oeDsZROyby3SJMkBkpsNVmX+Rt1trku3wR8Bjq9pTwpIxBLkkC5Hgy9NxdZs5
	 kP6ULvjuLgMFNHQ12+FgscXJGZAAKpksmhx2V3e2d1uMwVdmltva4xQXo91ca8UF61SdE
	 haT6vzkx/91cm77PkFgclGn6p1/D35ZMvNk3KpkiUMlY5ShD3g+QgeQD9bFdXdQGj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX+cquy7;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ACA606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ACA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX+cquy7
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b978so5372104c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 00:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798880067; x=1799484867; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
        b=YX+cquy7/X3Z02j9R0H9Za9uQR8jjcmsPWXb9I7ydYTbDZFysdZDg2mCwaFmeD74VR
         vThm9WMjWoSRAnnNXDz/1ZE8VAiGAgPw6v2Jz8qCfDB7Gb4o2dNTJsaedEIelhxCVT3h
         mwGUYpbamgw/FDPvO1O9d6HYETIpUWOwDsD6p8M3x2Mv0RJ68Zzft+wdhJrBnJJaiewD
         sxy9UN0SPUpOZN7wxeGSWeLA+OdRH3Xiltom+YbUc15oQdI+9Fah6oTC7Dmy3JBnF7ou
         8szxI9bqZDA7hu7CU6Zon4FoYQMHBFN2EYrY/3j27iYiWzAwdU5qo1zeS/gbJcnO+ah8
         cqQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880067; x=1799484867;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
        b=RyOKJhY3EzpD+jKZ8y/wMYahghWPgAnnRiqx6ghTSzw0Xb1vLZwyunjNh+8cPGk4zU
         DOEaSzf80jiZK4dZ3RwONMEzpCxEhlWfkwXDqQo5qscuR6D96kQaVt9IIOMyu0vMg+fr
         fnZPOH26vlbD+V4xPT7fCBPsnEq5zB4UpyZrwnrDchXKK3QrgL7eCNRIgy0pwvJZ6aNx
         YQkC7w5Dj6mg5dduTGikvrjfjA0uMEF8QmCvMSW6Cudl2cTN2evj6M7zMm6YZxCG6v6T
         Q+Zs9vUH9ffVs/uJ9h/pzm8dobS+hVHKygFFCQN8gfclvPhz6Gq5oNdU3l8FLgcM/x4L
         iykg==
X-Forwarded-Encrypted: i=1; AL+hErE1RcGnnUrVqcariZlAiNXRbODe2yHf/FeYooaCZne/AM3aW6FhQlGrZzdBnzTim8l1GrvJpmfn0i+Psfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf+SbXjJcU/vUBYo1ev6gAEPCY4jlYTjQfxTehhN8QAVSx2NG1
	pP49u9NlJyxt7M4OlA2iFhOgX0rlZokvZTk1XEfaDLyEeFuLiuc1VHZa
X-Gm-Gg: AZFdTZc81XKpiC/aGEfh5XfdWuy9hLtlWAPgpC5yA+hFghXGpW7U+UiKwaZU7wJD1Wf
	xjiEf4TFnB7GVVsw4uRi327LiWNls+2Qg4iF0Bsevebgelu3gaWdJCV05OIDcM4dQhhBJrpnLLE
	o2U2rk6iCqutgG1IXmhkL8YyHpN+zwKFK3t1/3rnwOv7w8zwqfpl4/SCli/Q5C88752hza2Riwf
	PBd3gpsoQwo55WpAorAF13Z/T+mNqszXWVjkr1FAUr0HmLwGfhKCRx2X+Ze9/ItnsntP1P4PCf0
	UaTHunuNFKTxWhTDEbXYACIJUbvNePz8PTP23uW1ov0epCRZ1XegiSsrS2NUG5AmGyUqNXUVIn+
	OMlvMjw60J4nEvJztxQfB2TbDlNPv9CJABXg2P9Ye4RgI6ZVQPDOOugUU/bGy0Fd199uSkHcPo8
	LSBvzU9Dns9qDqVVWX9BErlxz0CZzGj3f2orgWZf3YEq9vM0Hv1OG61m82L+ypFFvgs29yael4S
	sOYV9wJ+YSa+YUiawkvR2nJ7yiNKQojBb30eaimSf9mZhRaqXjqCZUr9uNMDs/Y8vnHNKXf0is9
	KJL4jR0T1xTv8WCIhbeThCYTKdPo2dzotQlVowAo0/8N7glPMnhuo+m1Cxw=
X-Received: by 2002:a05:7023:e4b:20b0:1c4:8bae:3c88 with SMTP id a92af1059eb24-1c8b5463ab3mr35862363c88.4.1798880066461;
        Sat, 02 Jan 2027 00:54:26 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm138877253c88.11.2027.01.02.00.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:54:26 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Date: Sat, 02 Jan 2027 08:54:16 -0000
Message-ID: <179888005643.26716.17721733321251015775@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When initializing a CRC-enabled btree block header,
__xfs_btree_init_block() zeroes adjacent fields such as bb_pad and
bb_lsn but leaves bb_u.l.bb_crc and bb_u.s.bb_crc uninitialized.

For xfs_buf-backed blocks the write verifier fills bb_crc later, but
in-core inode fork btree roots allocated by xfs_broot_alloc() and
xfs_broot_realloc() are not zeroed and never pass through a buffer
verifier.  During xfs_bmap_extents_to_btree(), the uninitialized
4-byte bb_crc field is logged via xfs_inode_item_format_attr_fork(),
triggering KMSAN uninit-value reports in xlog_cksum() and a
kernel-infoleak when reading back the log through filemap_read().

Zero bb_u.l.bb_crc and bb_u.s.bb_crc in __xfs_btree_init_block() for
CRC-enabled filesystems.

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b32904b.cb0b2b3a.6cf20.0076.GAE@google.com/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN infoleak in QEMU x86_64 with the syzbot C
reproducer, writing the fix and changelog, and verifying the patch
before and after the change.

 fs/xfs/libxfs/xfs_btree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index 5d1d73f99..476f51bf0 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -1256,6 +1256,7 @@ __xfs_btree_init_block(
 			uuid_copy(&buf->bb_u.l.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.l.bb_pad = 0;
 			buf->bb_u.l.bb_lsn = 0;
+			buf->bb_u.l.bb_crc = 0;
 		}
 	} else {
 		buf->bb_u.s.bb_leftsib = cpu_to_be32(NULLAGBLOCK);
@@ -1266,6 +1267,7 @@ __xfs_btree_init_block(
 			buf->bb_u.s.bb_owner = cpu_to_be32((__u32)owner);
 			uuid_copy(&buf->bb_u.s.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.s.bb_lsn = 0;
+			buf->bb_u.s.bb_crc = 0;
 		}
 	}
 }

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

