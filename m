Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097086;
	b=T12anbbB18o+us/qUTuqsmCASH3kjtaw1D024W6dt8k+wlWyn5FcIQciltXP222FqoGU
	 hEBx41aqPit3ERxp020BPmrmn1guoEqB/jfdR/cW2uFIf96xsVqpr4bsa8lGAVlSkNkO7
	 7amT0+hiZwiFsN+ZfBGlApfk5IoVVHfJiYS6LFgd5XMgJrHY5MeCJAsidKJUS9et+fB69
	 BeoyLQEyHSeLfqCuAhiNAUu/p2xoN1yihhCrvHJ0Nx6jjJV2Z8refYHaCxT+O0SGLrklJ
	 te3LdIFEzQRkDp/u/kGWUIAFXUU756NdTRTbAw6jqHRaCOd7zwyMDOPvAtV8BIWqmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
	b=D8J181qR+KScEAME5/wUeyYHmcSPkBIGqWcbMxarhlu0clIa4eANhqlQdCKkSQ5MiLvF
	 c5aoyZ7YeCQzZN6bliZrCXmltZ0qJndwPxIE9y8uc3QnOXaHaHK18VreKTyEjKMexyYGw
	 gzANJeF+mSh1gtNN73lTawgZnb56MtcVQ4JOaZ7BAUzFOCDiqOZmIJaAzeEzCQ77Uc7tz
	 F5JvnfB7dLzpDLoqts+9aotBJufAMGTrOz2v9V3IJJrRwLCIf2PRZBF6iJ0qWt6il45Zq
	 BTdrgllLwNyZrKAWOitxir/Itxb2HrPS4eJl9vmF3DLGre8uKhqMJlCA9D+NLeF6WuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zc299UYR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF24C606A685
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF24C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zc299UYR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso18381785e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097084; x=1798701884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
        b=Zc299UYRqoBzYarF4rXjs2BHHmxQcoe89fm2AaWe5JH0kaHsqn5Ed8HkELlIN7Itiq
         +K42KiuDfDy3Jm+1UzinyhfJCfJWboXqAAxGL6F1s1IN4Ul5+x4uo3a9oOJBrb8c0gKw
         gTLNuGQ8c4j1AlJ2jbgx5s91AyVuzFx19ijrmXc/uCH+7097kwdEzdkY0BJgBxxd/bti
         nb5kqtPQfjonEk0/4uQtae4rMJsvEte2G+uccpFQHc2F+DTJ0aE15aWzb56X9MbuL2e4
         IL1rAr/Lxzi1Cg9MHaTbaaGkGuF9Dk5nn8AdKQnoJTUETiwqP+Pj3zQ2HxiM6aE05CFS
         7Klg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097084; x=1798701884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
        b=Zannl906TfdF2Vsb5hlOzw8Zl2jbG3YmZl2/BotKwoC7NMSfEQ3nf2IgqM30gRgnQ0
         RXGlsN4uap8+spktHZ4qnmnfxHv6NKpbXI3/IATOWD23Ho9GHNFWPAEDQSjo0ttvow4g
         viVqTuhuUkFqTGzyDpFuAs88SCrkym8Xji0BN7S9TLhP8MbCDs40tm2uJy8uwjc1fr31
         hi7/URxMe10g13qkrZIePprqF35rszayjsNduLXEXBUX9zKxY+Rk4NWEtjRTFCJ8uVmz
         cRegHz+TY3OQnWCPv48TzZH6XTzkrxf7qj0eRRDESnXdtXYCNanBpArGB+PYBs1e14eW
         pTbw==
X-Forwarded-Encrypted: i=1; AL+hErHcwKgkxc0i/IzmqGs9huErQlS4/8FBCvTZ12CX6QKVLVXqDFzziB7LoBVK4+ritb6SorVs6NapHnLsVSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8ELQqoFXIvBBAbC6dz7cdNMzfVW51560VkqwV/PM3IbngvxL8
	2H5W8LRsIjchwErW56Gi0pVZVTSS3y1GGLueJHmL11aBTS0/oX7kIhm5
X-Gm-Gg: AZFdTZermxI5EENXzO1/AJSnGcMn4zIYJAkQ4NsQkOlTai10f1NOa+xTfVLPDqEa4vJ
	ffdAd59PkMgn24QfbKyON0U5FACBuGJi7xvKJH3rvqI9yFARur6T+Y24g0A17K2M3NGp65EBL0H
	if3wjssqT091iTladIdjXWui22QO7CQ23xYNBcpVnlIQWfySGc88QS7wDkfcN+/+YQHmmplzvui
	k8sExHqf7Z5W5YHK9FD+rnd0MVPOdQq0TUs5TEs5Eku7Z8tqsoKnk0n7CWoAxYbZLF4uvmCHEK0
	d/7MIyMndUT5k/ZQNsU3gjle1F1hpqwiv5O4T7V8HhvQfyCBX0u01NIcDuN1ac4qV5p5tkyJs2p
	TRCvfDnf6TPn/7dycP8IEIpwv/Vwz0Pmm44EyLUaCoj2RMzIK6+PEtEoLLirPNx9NQ7zY/AK2zC
	FGqFVdwqIz9INcOUBjcOU+Tld0pY8+JyWr/3oxYRHKLrsoSZAmTOb2NUlQFV/ai63n1I60e/DnK
	obexpkBD7b35DbGKuKdBeUDolWvJu8ztscFuAg1UjzsKSOhvuEgRUZrtpo66W9HKnf4pmnERGre
	k0KIdThKu0MhtTVAZ2GLqwXEIHt/HBWg2jIxmAuTtM7wsCcaKymbULVZ
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr140368915e9.5.1798097083937;
        Wed, 23 Dec 2026 23:24:43 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:42 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 2/3] fs/nls: annotate endianness conversions in the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:34 +0100
Message-Id: <20261224072435.2834522-3-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224072435.2834522-1-moharaka@gmail.com>
References: <20261224072435.2834522-1-moharaka@gmail.com>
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

put_utf16() and get_utf16() convert between CPU-endian values and
wchar_t units holding little- or big-endian UTF-16 data. wchar_t and
the unsigned argument are plain integer types, so sparse reports:

  fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:183:24: warning: cast to restricted __le16
  fs/nls/nls_base.c:185:24: warning: cast to restricted __be16

Add __force casts to document that the wire-endian value is
intentionally stored in, or read from, a wchar_t. No functional
change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index 2fb3f37a8a89..e1b013df6ab6 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = cpu_to_le16(c);
+		*s = (__force wchar_t)cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = cpu_to_be16(c);
+		*s = (__force wchar_t)cpu_to_be16(c);
 		break;
 	}
 }
@@ -180,9 +180,9 @@ static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
 	default:
 		return c;
 	case UTF16_LITTLE_ENDIAN:
-		return le16_to_cpu(c);
+		return le16_to_cpu((__force __le16)c);
 	case UTF16_BIG_ENDIAN:
-		return be16_to_cpu(c);
+		return be16_to_cpu((__force __be16)c);
 	}
 }
 
-- 
2.34.1

