Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561503;
	b=pW39kpo2NtaNcm1y3TVoYKZsuDVc76CpDKFQFV/ibKBmdH57BhwCB+jQpuPfq+3T+SVj
	 mip4K0qsNcDqOnCMyqLTBG88Z+ETeKK7ZsdQXPA0X+Cy2W3NvxwgTW4RpRxr9d5hBkkoh
	 CuuOkEefNnzFMxZHvGQV5ZR0qjwsH5rckiwhj72NF20FZZ+u9o9F77TN2wZfUNuTp69e2
	 p9EMtOQwjwEy/NcOEh2ZZQFbnl2gM0e2ADvgsAbSmzBjDMTmi7oeW8Rv8SwcHqmS1Cc4q
	 d1HTaL0TRSi3Ab4P3ku/xHPt86Hbm7Pm5Jg8wHYPCbtycLpphLktmiN16JFqwcml6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
	b=RXiDTnt15V16jBU1YT1v3Er+3jEqG3Y1DRLkKhRCy6NxPc86fMKMMjtkz3ggRPd8WBEi
	 Q/ledQqiJZhqsMy2Z5AaXm7bjO+B4pIL5HsPkgT0//WnbR6LAVqDIyCunqC1N3lvcuj1G
	 ePvgqGVy7yN4Nhg+y4nlA3um/YRHNOho0Op2vvgTLVIaLC6vGMsjIHlRngp47YOst9QE4
	 a3WO32sTdnoREnpTSv/Kajg/c2/pHCoxInUOhXLc92TeSINIoaFX2YgKeDgUCXLimp2Y6
	 H1drSS0o7m6ld1akOWwDWt6cYvfG6UqLh171EVFVfnNXRWvE1zbH1g5xocD9SzuyqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1414606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1414606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so1871940eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561502; x=1798166302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=nreNDdDghI/D2kCuVx7zLquRH8RLiYJfa4Yqi4La7LeWIxrFF1b4shujH3V2fxSCTG
         cvMCvbosPZ5W1SaspH8k+oTHQbO6aYbQysrByvliALI6mViZGUZzOvNSFVfW5UbMBxVI
         R00HNqywvjDwYKlQzqSOjnNThLOscuGjPxJipC2QqXMnqxrzuJ7gCULIAM+MAvgTmGbg
         te168cpY9dfmA4MM02zNpi+w7b1d5VDcshY5Vz8WVocBiz5ZfitEtdaXGdFvCvgw4L/x
         P7AOht9dY0JLg1oBytDUB74tJsUvLh16ON82uvwzAQLfdsvVABCNaZijFnZzjt2vu7vG
         VHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561502; x=1798166302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=0G5dPWa4K5IXNlH1TTZgJctFRjypiGekuKbd+gFIVZcI4yBpbtaN6JMwPBRUgS2A1j
         AgEP9HZAW2GZauEZYZI+onym/7azY5x1Ru5BcM1tRSjBLCB8+tLwPxlaVB3M0INAMHyv
         zaG44Rd8FmdsBUZmo2iiy0t09h/SOi2RsUhVxAMRFew4OQCBD8t8oGocgkjwlrYLZu3s
         PfhhDKAvtyAUaBRkOX4NhRhhgEbTymqMibDGa+0OBGpp8knyzhQQ+sqSOleJjAPAHh6c
         h+gULAJgO0fcBNeKJpBLXW8BuIIsBz9rNIJRAsAd3TejkHQTDM90SvKb91nl3CmzbaQ9
         FZ2g==
X-Forwarded-Encrypted: i=1; AL+hErGGfn/xiN2w4/0G/k88M6jchy5JKmY1bIkRjwfuqRz5ond5VnxSliFr4MweyM8mmT0KOmkicLAsNc3EbyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGslVbjrxYdfo8q5xczvq+X6ad+fbus1ieEkW+ZkZd+6mZFfvOe
	CUNO96fhpsNWQB1xTY4yp1Xrraz7p2IVVXe+s8XT0q3gOt8+F8ZLNGqk59W10/3zfoYHMQ==
X-Gm-Gg: AZFdTZcygaINtd5/L6VBwsUcQFzbl65ofiij8RnwOZ5+idhbK39yHpgqx0huFZUeAnT
	ZVQaOSQbBbrZvcPb4KOfwrDKpf6imR77MYyktep2XNzSytArsVMiiNMdY0Z/6l1iYiEkf8p8ngz
	2nZaLfOk523b64HfBSZNxmCavTMmaF+TsvH+fOQpdiGEK9XoAh4BTjjIHDLR2s5HWcNLb6Gy7+6
	JN65aE1LFTtV8dky/dDidYDT3P61T2zMEqojI4Cqs1SahjRHB7bRwegf7TOuk0OzLhZJMqZFNs6
	5O7Pg1spvobPGuEbNsab5Ltk2N14qAbkRihgpdlgYKHrunq9Da8ADpy8hQ/ueChCFAFTt1wkBKy
	Q4+T4hq5TwRv6e3Q1Ppx995GTcJWzlhRYqlDczQFmq9f+7MHEeQ9NNh74i4z7pG46S+39eggzFp
	pAW/77vYnSSWqceb2YKhoHSioMvixBtxqE2iZyEsNCE2ckvMEO96ehtKWXAnQdbK2iC8wv8liEO
	HZp0MHDCTiM4aTBDbiiNnGQN1kiGy5vuCe8u3FmvRfcyh9dZCyrfkz/5LICGcvHa+dO4jWnY8Ef
	DQqw5cVjBDwmQVYYstrElWV/qqU3Xj6+P4hYikcr7V/AX4AQHv5BO4q0a6vHzsEc+JkI/+tS12+
	JUDswe6U6ufZpeeIXM5SjjYWtPzU=
X-Received: by 2002:a05:693c:2d94:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38a725857d9mr4161457eec.7.1797561501897;
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] fs/namespace: use the requested root for statmount() propagation
Date: Fri, 18 Dec 2026 10:38:06 +0800
Message-Id: <20261218023807.81673-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261218023807.81673-1-fanjingbo1@gmail.com>
References: <20261218023807.81673-1-fanjingbo1@gmail.com>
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

get_dominating_id() looks for a representative of a dominating peer
group in the queried mount's namespace. Checking its reachability
against current->fs->root can incorrectly return zero when querying a
mount in a different namespace, even when a dominating peer is reachable
in the target namespace.

The direct access to current->fs->root also races with set_fs_root()
when another task sharing the fs_struct changes its root (e.g. via
chroot()), without current->fs->seq synchronization. KCSAN reported
concurrent accesses in is_path_reachable() and set_fs_root():

  BUG: KCSAN: data-race in is_path_reachable / set_fs_root
  write to 0xffff888005566c20 of 16 bytes by task 54 on cpu 1:
   set_fs_root+0xb3/0x120
   __x64_sys_chroot+0x187/0x270
  read to 0xffff888005566c20 of 8 bytes by task 1 on cpu 0:
   is_path_reachable+0x25/0xa0
   get_dominating_id+0x8d/0x130
   __x64_sys_statmount+0xe02/0x1b70

Use the referenced root already selected by grab_requested_root() for
this statmount() request, matching statmount_mnt_point().

Fixes: 46eae99ef733 ("add statmount(2) syscall")
Fixes: 71aacb4c8c3d ("fs: Allow statmount() in foreign mount namespace")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/namespace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d..9af816c67 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5568,7 +5568,7 @@ static void statmount_propagate_from(struct kstatmount *s)
 
 	s->sm.mask |= STATMOUNT_PROPAGATE_FROM;
 	if (IS_MNT_SLAVE(m))
-		s->sm.propagate_from = get_dominating_id(m, &current->fs->root);
+		s->sm.propagate_from = get_dominating_id(m, &s->root);
 }
 
 static int statmount_mnt_root(struct kstatmount *s, struct seq_file *seq)
-- 
2.53.0

