Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048742;
	b=y+kcNK1Jfz2KbYiFnbWLDUv8th3whp0FxDJ1UdeIMAYbTMwrnuahIdbhxY2L7RE7jVId
	 G2CjMcrlnQrwE7jK7rEO/zA/vkm6lnWRfdj9BO0QaiRgHB7Uz0zsVTwF9lrMBnjwItQ82
	 YBSn3GmlnNkaG8M3NBRFZeQqxCDzKbsrpg0V9A0yJUxTgAskMt7kHJ1QlFS+DfhVOiryF
	 UeOsa2B9Ze82Uk947/5yppd2QZ+WYikON5HIATJpHSmIMek04bpL2g6jXrY+H2PyRLxHV
	 SNY8p3z4iI1fqcfaQhXAdytSsIwsPKo2c0HYxhQt/NdefxxWDV0rzgFffmMm2zQU9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
	b=jw/JnsGK9OVztdAhWFK3m+zlrnEQoJ7E2roYYWLKsBt53BeiSoT2tpkVkACW9C8QY3fl
	 I9V07wY5UPlyvRKfTmfeyZStk9H1eDtoGEj+NSsdfPKoi3iOM+j/rZ2nabN4Ddg+MqJWY
	 K1JJ+1i7UiWSdmnPhClUMZcBW6k2BpkwIov6o7r7L/kw3XIttFubVB2PxvCUNBhON7l/E
	 +tO0NXEj4qzxrSaiVWuQa2kXOV/Fzl+5nfr7U6e+e6yZNGML0GxTqNWwwTpIqVd7ySuZj
	 7vCKLu0Cjp+f9guxC5XVC2E2/nxf9vAP3jL4F14XqNcDQEi2oaAEwYQM9zO5bQttGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDB47ZFm;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DB6606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DB6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDB47ZFm
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so2421179c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048742; x=1798653542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=rDB47ZFm/Hd35xSe5kbtePZU098g0jKzTkjt8G1FiNl1TA45Fhla779X3cNv3rhSSc
         EXbDaIbxvXeE4FAi0xc3ZkIBbWasQ9M9sgfBbwAaSZU7CsOqAVvXuBtV1VwhQa3hnHGu
         i+c2HcZymIkd8F2cHOIoKNDQkJETIec12gTbXGsHJ91zTjyitLkaIIbjFT+adwfzKrgr
         bymxh60ilhzQdeO++9ChPobbJdnNFeQSAzgxZ1I2qXe4pFCZDfDbd0KnMSDCLdwb8HGJ
         iU2M0yT/iiwcOsQmEWeNJnE60e3T0S112wjZcKez3VEcesaH2CFbLdnqC5OvgegvJ7bM
         dkIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048742; x=1798653542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=b5US8Cgd8VC3sGF0KZZBStCrbszpMjNbvSOnSVdVd+j3s4vmlbiwImYpAgSnastxhd
         3PjEfr/JhVEtaYn41n3ObKWYnGjbECTIndglBQUsd4FefALVY3kRzTqJgT5YuYGnIGx/
         XbKnDx4GlWE/NJWn61EYJ0j7csk01Xs4fhqHjXnVOMBw2bhephucb3ZANi9TL2J64Uww
         N+rXzqGmqe0XYj/Blc5fukZL3G3OhAG0RyF01QYSUmFfl39li9ax4HT/qPIZaVdFD6v8
         4+PJdgL9tW1N3We2P0zO5LSiCn5i7I2zcp9o8wsTYcM6IOqcoCCWn9fjPvr4oT+OrnnT
         n0Sg==
X-Forwarded-Encrypted: i=1; AL+hErEtZQ8uJMOde96JBsim53463mhlskyhL8PJlJDHUJj0TE/wZYIL5XuR3Jsoswzl9kPueg9evJAbT4H6H3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5oV3HqCO3Pdj+8Ouza/cCYtcwnaxQZUWxWyrhmrhTdaeWCuQ7
	92YSijjswCcCRYEsulgpBdJPpKs2UWil8CYEZspNao5F3iWOYCcZyHp0qyrigHv2C7WQ6O8L
X-Gm-Gg: AZFdTZfVxPwjucMG9gpH2dwuk3hXpZk6jauJSTkER3iBBQIcJCK84/aMVSVa4VB2r+F
	fNyzm+whqtEl4e+X1PCCqagmsWhVYUQaDUf/u1Shj7yFpJh4+6tVi6zpmOE5fvtp1uJCs4jh07B
	xJTw5e+YR/NT6FbAo541sBBGUrfdU0rCai/Mydw97wIl0/4RLjjsZFM8lQGNBtVltFji5b0Svvj
	nFhxlJyBW6X0LtgBfRCj3WWgIoMKH/4He6ikiv+UTMXQg+/qMaF42dZH8K1bHPUWTQtPEr4EFF2
	rRsUBpLyb+BBgyU81ZFLG+3KaN2FKHMn2Nh3Y1lpb5p7q525KH9QhXoWjfqZygWQ38rr9jU9t0a
	6kfL5Bysd6dD1m8i5Pv3k8NwnW8bxm6SJNtKw9vl+EOmpztZoRUmWDw0iVGlQn6ul432TDgdUzm
	P5HHrwZZLwIGFsp+WCErekrgyt5wh/GYO13E6BPz0I0AoC61epVigpdtyv4GE6z6ncA4DLulv/0
	JhkFQGtIHSSxbtmAxGY9RkLwbKKPSB2J9iAKyAH3lNyVuQRkXwz2A1ptcmrpngHjUp4igpsBpyN
	7HYE4717Tmzn91DCkW+ZvVATZaSR51VWhP/uTc+r2ftpeK8FxgrSwdOocnYVKNsQ5OL5PfF8oTa
	2NdLwzZiyCItMkJlOA95JfRfleJKvq5Johagm
X-Received: by 2002:a05:7023:c9cc:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1c9b2109cc6mr5631418c88.4.1798048741601;
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm42125543c88.13.2026.12.23.09.59.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:58:56 +0800
Message-ID: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The do_next_attr_loop label in ntfs_external_attr_find() only verifies
that four bytes remain before reading a->type, then unconditionally
reads a->length at offset 4.  A malformed attribute record with only
four bytes left before bytes_in_use reaches past the end of the
resident MFT record and triggers a slab-out-of-bounds read in
ntfs_external_attr_find().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc..97840cc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1469,6 +1469,9 @@ do_next_attr_loop:
 		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
 			continue;
 
+		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
+			break;
+
 		attr_len = le32_to_cpu(a->length);
 		if (!attr_len ||
 		    attr_len < offsetof(struct attr_record, data.resident.reserved) +
-- 
2.50.1 (Apple Git-155)

