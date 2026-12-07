Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614008;
	b=aLB8OL9NB7X4Jo6uHro7ic2pPNaUTQ0tQSRIprHf9Br5SAsxwZRRGNWIvV8K3C+xpCfy
	 5CpJ0D0ixfqIn99jIqFBplwippzyPDVSj4OdkMPecnI6aWR5JSvSlwDa0AeFtWnE+E9aX
	 Zmwela2WcGCvX+gESXJryEFmmenmCEIfF9Mr15M9hgjEl+jUxAeKwYdW2vjMa3bo9B6/D
	 sPua/TW2rS6nZt+LKH1YX/SFGUZsilchkfNUIPk8sUTQ+H82oknpXzoU64vLEDKC54vrd
	 SOogSJdNMZUGNPuk3CcH8ZH30ukL0JzzT0OYX5yTXFk7x6hoebSEYMsWAsWExPEntug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
	b=peKJGKHonwCPDJCmPR/4p69rg1W7stdoyxGA8VxyRt5TKPB3XEAjsKjqqPZ4JjnYRuFy
	 pHMqg46tqwd82mgvdpXtwDfIL4N+n6LEpG44zwRQ4tZS3Ssvu2qzow0MjBbXlYeQ2nOvc
	 GNqANqNH08HP6rgr0zwtIVVBe0w4sq8RWHx+FskToLjx60qNAj2HOifbqVo10/tWsSWci
	 lmIVSxeVuM2Wjc+LDQZuEdH5Ge4VCs61Pi6GB67z9H8m4iNgvrGQXwm+4BgiZh5VXii/q
	 Ie+zGQnaGfZ3iMNx1RXJyMYsYr77ZmR5fezevpDntzvjz4XZgv7e/gCADTZ37aCmWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=MASb77xu;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFE7606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFE7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=MASb77xu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so3049140f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614006; x=1797218806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=MASb77xukcJYHAta4KIm6QgLFK6dvqYnDY6QC6avIEHxGTeBubMEoNk9PZcVJDA/Y8
         ixI5Ac16INPLX0NN9nK89hgrUsw+7iQ0CJoAjLlOf5ZauMYczicH8LZV6g5MWanHiIL4
         U/sW4EkYB7iNUrq0/0jSLLqi+vflWmkeNZzvV7cXr4gi0LXe1XJHtv10T+6x4V6cJVfQ
         Wu7JW1j4g6p6Z3xVqrjD4irnwwP4ak74qNHSyjgj+tPEOBxIMjDWr3/PIa73ROiDnp8a
         VHMbdaIPdoFLJC2axj8n1ieSmmRlmunDK9M0p+lcAz9srWuBjMTlrzWddDqJbbEqAL6h
         ytjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614006; x=1797218806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=KSUb9HQ26RtyHA85HxsTGYkjK81ybzaenfAy+vVuj9OmMYfpgZt3wUMv8ny6xBYuGm
         gLetKqB3ZkraihJ1KwSH3x1r/tk+gc7DMl7hb+t7j3gndsi09ZkD245sIr3sGM2skOBU
         yVGXfgF7YJ703tMCczwdm1YFsptDmKCO8qrILK640jQFhTI5gU4jatscMUWIEz3FluXe
         /TPkB7agx2brMzSwHv4vDBg447j0Y4umDPTXhFRL3ZFezFhIReE9uwpJQyrsx5If43o+
         Q/IoDuKBpuUXyN0vI3XyKsoarsu28UIsVg/u7aC0Nm6lrMNrcsVLR7Zbv27TdGDZLWdj
         qbyA==
X-Forwarded-Encrypted: i=1; AL+hErHxQouGiCEboKg4hMEGthNWMuwTG5sEi4dNfjDJKuMGWgCM0gfq4ZnO+pq6VaK5BROQYz30ZDDg4wtNSI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoAoq8j0GaCPS/LF8qJKbhUW43G/+WzWFGMhmWr00TAbMgMcpb
	3ojuUot3091cSCnxWxlnfxzZrTceXB6IGA+rxRGHpRZl7/OTRiOapdukzopt4/km0k0=
X-Gm-Gg: AZFdTZcFlRRaT6H+/f7LKBA63SScPj0BHpG9FgFE1iTNbHmLd8R4p+Hlh7wWQ2fQJXQ
	AdqHx23W6kB6uCc0O8aEHIrkComzjDg+/T9ZM5111/q9yNuaWEQhVU0rluAXIYjBmzia8U0DmEb
	gLF5isOEEjJGkK2fJ0zEA/Hf2IBkEDJvyA9bPB57mtlQu0PnSIiYgLum+cxpklpx13G3pj5+0VU
	xhc6ymfdPcH9PVVuET/cAcZ34188TnfnZZYtwbBh3/NBtVcPhE4h/VMAbEv3u6vqgUA20qs/d8e
	mc00glA7H8ll5IVrz6k39YcDIpJgofSJAhlCRJvqNkWGz+rArIZ1QkmgfHwPJNd08g74hR3dy26
	Qna2gB3AC0hGDxpGzCbn1apqixHznyodObBGSA9ZYN/b0ncKDrUCG15JndPWFYEifahLB0uGDJp
	LG+dBYE5eLrDGadwIisE74wvsjTesip80f7lPLkg5lL7jVWnjFpL7mHy91os3vGytiKRG7aKKkz
	2MD6H81sThEr/we4NXOzq732vHGGSTRASILphefDoD8/dPDSu1Fvz7moF7jbm4xDP+I1zVsAEvM
	8DVKEGG4cbdzjyfQUbw5h5XY
X-Received: by 2002:a5d:5f46:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4d1ec0764bbmr18286672f8f.42.1796614005793;
        Sun, 06 Dec 2026 19:26:45 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:44 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the next index entry header before reading it
Date: Mon,  7 Dec 2026 04:26:23 +0100
Message-ID: <20261207032624.2697939-2-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

index_hdr_check() walks the index entries and reads e->size and
e->key_size of each one. It checks that the current entry ends inside
hdr->used, but after moving to the next entry it reads that header
without checking that it fits. If a non-last entry ends exactly at
hdr->used and hdr->used equals the buffer length passed in, the next
iteration reads past the allocation.

A 4 KiB leaf index buffer with used = total = 0xfe8, de_off = 0x40 and
one non-last entry of size 0xfa8 hits it on readdir:

  BUG: KFENCE: out-of-bounds read in index_hdr_check+0x9c/0xf0 [ntfs3]
  Out-of-bounds read at 0x00000000a411196b (4104B right of kfence-#114):
   index_hdr_check+0x9c/0xf0 [ntfs3]
   indx_read_ra+0x35c/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
   iterate_dir+0xb9/0x2c0
   __x64_sys_getdents64+0x76/0x110
   do_syscall_64+0x105/0x580
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  kfence-#114: 0x00000000d0a8493c-0x00000000e98b60a2, size=4096, cache=kmalloc-rnd-14-4k
  allocated by task 20030 on cpu 1 at 76.568440s (0.000516s ago):
   indx_read_ra+0x1b3/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
  CPU: 1 UID: 1000 PID: 20030 Comm: ls Not tainted 7.0.0-48-generic #48-Ubuntu

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: 98d6e5d9dc1d ("fs/ntfs3: validate index entry key bounds")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found during a review of the CVE-2026-97438 backport.

Reproduced on Ubuntu 7.0.0-48-generic with KFENCE (sample_interval=1):
a crafted image with the index layout above, then readdir on the
directory -> the report above. The same image on ntfs3.ko rebuilt with
this patch: a kprobe on the next-header load shows 120 of 120 reads at
off=4072 (end=4072) before the patch and none after. A clean image with
multi-block indexes still lists all 2000 entries.

 fs/ntfs3/index.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index c06b367..0b0c1b1 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -656,6 +656,9 @@ static bool index_hdr_check(const struct INDEX_HDR *hdr, u32 bytes)
 			return false;
 
 		off += e_size;
+		if (size_add(off, min_size) > end)
+			return false;
+
 		e = (const struct NTFS_DE *)((const u8 *)hdr + off);
 	}
 
-- 
2.43.7

