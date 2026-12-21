Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=auSv32NdoYuZ0zgkNejxqpeNkl5r4IRnPeay2kx8qyGXO4nAEclJLc+sM1DXxKbHfBGS
	 D8yL867wYiBg5OgSkdpr3vZ7er0xM33MWecmriRNapQI/yBqIB4txDqfHpYmTHpWS4HuM
	 DNjjHqrq6y2K51oo/ZutLuG69Zw/Saqjrnf9ZA0mPPhQkSs0NGF8e2sBSEugGaTlpsuiE
	 m03s3XWIZWMnYhj2v7IPnx53W2+irjfl/YN6/aYwulK06Fm94Bn6CYepa6tOlOt9irruI
	 kBAFNkvSpFw+4Keh1Ba3FCqV/wv7yGuVuuBRylbbP56tKJz3lDpODxK4bTZNs4k4t0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
	b=DuZcEebCVRJ1AyIH2BrpnGkUDmiML0ygQum0xQBFj6Vk3H2B2spiJLL9+GHoUejTTJJE
	 33kQF90e56/avEqa+XN5KZ+EDYb1ChhO10k4HLaVZ75XP9TJsn2UYOUP1MpkwAvtcwabV
	 YZ/obKtPfoBn3FanfOKd6fAy3+QcmeCf01PrSx0inmNh81dZrJbOOX2zxgI981pg1ooBn
	 /cO0Xdwz/TAa6DX9ck8Q3qdZ/t8VF3FXOzvtVRpXgfPq/2XbnLlLUW2gAfJvJVmWwBZAT
	 DT6vHbmbIBt2db0gjUVmQQF9WYYUwV+aEz76s1Piz4V+nT9YlBFV8YO3GbTEQu+fEEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4779E60A2625
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4779E60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so664809f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=bfyJrZJKHl8lOgc9uUfGrgb2W+eRnH702Jp6bsNZ1skCOSXVHm3C4nbR8vrrQosO1H
         /4/07Y+wMcGL4crtDyHpGsrDK4PaXVzpjISuVf/zMpFlr7/t+sOlSuh42bRLcC6j9WaQ
         sOnMVrZuI5wcEvBUHNM0M5aTf0TyhntrF7LeJHQvZXLDvDeIfywCnmKzDBndYZWpNRTA
         kVucD4IPTNzN1PIOPv5E3gMNoetnUQ0BypG/gbJWkAIRZe2KRDqgKv5exjYICe8BA7y9
         PfeUbn1zFRSVXif2ivRPuaLgVXxUNJn3qLLGT5vWMjh0wWTrMU5VqRPAxOViosb0zi2N
         GPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=mEgreN1aUP7jGutxNtzvCqTX/vT8/O2RgrjqllLzADK4tDpo5jbGOqr4k9lkZFhwK4
         SQuBtE6xENG1IUy3z9fGoabwAaQnNiOvv4SRcyF/+GYOOY9RuE232CogzQec8KIRUJL8
         7OyEltYhg78vH53kSK0Eve6f5wNnaoj+IwsO/ZFoVRiBjqrSoNj8ci0wge9C01Usw3GU
         ZuZO6d9ygcM9sTfVfddP9sBt8JbFDrnIsnG/J40UW6L/RxwsGxJu6BhRs9k5KuS8CAiR
         6d4gbjhUVe1voKwuOVEiUxiAgKJgXWiHso9q2NIm7X2pMgUlJqGyddNLauP3vX7XOuQG
         5F/A==
X-Forwarded-Encrypted: i=1; AL+hErGJZWKWgxLMrJA4bN698UYlja1w4KnN08APCuiDmowJEEmEECDK/SnTsk4R4u65w4t9QwcLhAnJVpGurKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD2GpU3MoRNmeLZwmngAWI20ENGWz8B+J1vum2eHWgsdDbUFe4
	Kt947bU/87A1fgB9cP0Ytw9+z7D1d8wef9c1jowLFsqvhZ+grYlP3BO72gCQ/vPmgGmqiNR4GBR
	DIfclkSQ=
X-Gm-Gg: AZFdTZfXiODS3pgT/bFLE7WW9aVdMdg5WbuofoIMnDj5hfL0dYcTjtIf52ee2sq/G10
	Er+6laNI6UTV82rnl5qdFOlNz/SsY+FCiyGsX5o3RaO1FF/v0iirbHDQksAieuBa+0QywB4xHmu
	gBav38KPA0dTjWNgxSwpMxr05iexy0HKNH0K1lGoMjR2yzMSUPtwbfWmtLqgQYvcXpVZHu0VmIy
	lzwmzDDtcERQdqzQVGSmVcxad2UJRHLTCkyRhoyCtEKxQA7Hp5QAEYDr3P/M630Fd0uiA1rJgEW
	klqKv/uEx03WMSXXuCMDaKVrJQUPzJpovz9j4PenkFzZzjza5dlkXdzQDJksfsm11Qy8KJp7o81
	PW1kGJ+L/Zf953UIl2Uei0kqRvawOea2/eyCTkP/dscoFG2PHO+UUvli/C89cVGYW+lhEFWi2/c
	h56XuGPdf5AdbWQ1zfLBu0MAPpVV9wnBgd0smucIHkEhEGJ3EWT4vVSdTa8NylFrLj2KRtKquDi
	yNmvMjT6YX6JuODBP9njp0ylQudKIx5/oLXe0v9jCtfns2p9HO+8u1u6k2JufaBPuo4Qj7+xzej
	7IGbopxaA8cC5qagNneiSrdi0ogMdZJKHMjaopHx3gKD1sIOp2K+tHUu3mUB9hsoXKAVQqUUDCr
	Ryscd/zqhbMrUjEt6h09XTS84+s824c23eSZ9PMfPkF9Bxp7q2w==
X-Received: by 2002:a05:6000:2013:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4ee5318152emr12870863f8f.22.1797839550753;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 07/64] ceph: put the layout pool namespace if an async create gets no inode
Date: Mon, 21 Dec 2026 08:51:12 +0100
Message-ID: <20261221075220.308494-8-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If ceph_get_inode() fails in ceph_atomic_open(), e.g. because it
rejects a reserved inode number from a delegated range that wraps
around, the async create bails out without putting the pool namespace
of the layout that try_prep_async_create() took.

Put it, like the other error paths do.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..3eccf3b03ce1 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -927,6 +927,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			if (IS_ERR(new_inode)) {
 				err = PTR_ERR(new_inode);
 				new_inode = NULL;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
-- 
2.53.0

