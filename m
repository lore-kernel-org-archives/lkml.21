Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771422;
	b=SqvZ6GSOFoW3oLQGp28p2dKuYiJA49XyZSUjEOqiWt3yGs1GE26arTwQOCKvz8VReE2I
	 vmlqM/6ztqbUsqX6O1JDvICTvCs2tW/VDqqON/LZ35UU5tWDxj5jfLah40bUeXPxleokE
	 ycLTZhd3/Mohh6+c3Kbw6Xh5Z6T9WDeHOEFfZpvuKBfNhLiFuzh9Nyo5hE/4aktz5913l
	 g/Way7DZC/xwUTsHJrUAUPS8y0nI2wS9/uwunZ8x0ZSZkHWoCYDRdjQlxAT+sMqQC27wR
	 shPKR05rGiOisc7iBIt/nhvFHrM/QmCUOYgvaul3iHDzvaS5k1yNX706x34Z7G4UHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=;
	b=rRJ1qb2bZPxmUgv8Fb0mnnV0Ahu6IQWsHzI+TwVfoEruJpaInXOd7fEShKouoSKDj6Ng
	 Y8oPehTxTQzUY2OtZwIk1mwS7MU6a8sWk2G04Ksn7e12ldjVgdpxnpFzBfza8Lc/SwBEE
	 B7CW+5/V2kNChwung80evR5c7zMYHxFL7vc13niqvZHDjLx2zEtIdt7M9ubgxyGyWAxUV
	 JWODZeWa1uPiLHL9l/p1YA7ttnbpSRyIxIYEAovyuGNCM/AzO8fIgNpvW6c/JQT1WtlCB
	 pLmwMs6/iRAiRwMPOWvmoU2k3BKE91sF6WKn5f/FCOqMmUZw40awByLwE4e+jZM6qDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHO847OL;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CFE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHO847OL
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f04b691931so1143453e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771421; x=1798376221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=;
        b=hHO847OLc327qNoqUts2cpq4r0YknHeNZJvzwJU7BRuLrcQ1NufliknQJ9S0i6+K8y
         g8fdnmU7nqSNRMZUpvP7jlbsTYkwKm0Oj8U3hQlAzI0ZwNsNV6VLJ4tF6iP09VfcnuOd
         AabVoMaBQzHXibg0hY//xgZl37MMpln4NSEYIStm303XjJdEiVGfaqeDc9k4sbo1Vb2v
         2DGgU3caS9Xn9EATjASFu6TSaDRMNpFc7CoMhKzDbiKTleaCbb/4+2MaCslBug0fT7sn
         PzKhvbuGB/ahPifeDr5OqZx17Mhi4ABo5Zzmp+lR8N/VL5PdC6fYhDSIUerklNdP592G
         byrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771421; x=1798376221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=;
        b=BODoUr9I2IJImgGUV9HpDY0yVbsZpKm8PUmSsuPsfmE7yUAEGG4f8Xf6AtC4kMwYUb
         cnMDmCvKudPp4E5GqYm1un11eQ2ayRqnO3d3bbot+zHDnIxpqLA2x5BIh3f0s5p8LH6D
         8/zx85uGF6jXogLsPooDiObGlY9+bmqhDgkvmjSCqD8XCMc7kACcz3/gglVmFRClf3Zc
         x+D3l5UZjy8d/wCVAJuk0M61mxPollIDPN9arxOLiD/j5X0CGe6H+3VGCeL+q1BoEQvM
         rc5F71fFY7EWe3cGHqiZG0PkDPHuhMV3C5fLAg9TuM14JdQsA+Utu0yQNKC36Q293SZB
         Zh4w==
X-Forwarded-Encrypted: i=1; AL+hErERNg4tRfKbXMvCif4TFfwXcooqfNZPZxoPzdqRQGPUysXw/rS+wjJUeaACRCpZL68ftUsTx4Zi5Al7J54=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyRXbpQv72ppdBmala+6A+KIML4szhqthRu3SP91CtM8HWv3pM
	v3BRjtjwy7/R7dS/Bup2mQiJHVtf5X4yPOQo0F2U8i91tUIvmP85ikAInzE6taBMARaO2w==
X-Gm-Gg: AZFdTZfEv1mZFc/bj3sfOXaobdQ6QbFJ1KdDxqo45GGPp3P+G/Z/aFVgxnBbeiMHx6d
	Okq/6GgkVjNW/iL7O5H350OqKJdKosZeKmHpzraOkt9Mmvmxg806T6wvXRRYJuogRIPotYh5ii5
	9fLi1C/O/XnW1RvbWFqAFzhRS4HYg8jWZU2feIbDGABmKciMxHVdjtV+33FL9vqzUZgpMRBC2bs
	3O7W/inkBj3mWSa6m4EMcmqwFdFmWIPXi5eMDSa1p5RNDerOBY2LBIcG59hJZqU8CiDkoYUFo06
	4etBpuml4xU5lHV5IzJNL09enI8d7KRxzVuhdI8tIMXAmGVOcBUjB0c5KtjEAIbdSAHr1a0RqWK
	X8Xg6tOqz9Had0deRDkHk1RNvCbWNUWd6MgJQLKx+jw00BZav6mX3nq9zGRRGXmBNzgb9GYCLWX
	xN33ZJlnSeDQpPkmV7ekpGtD3PcyZU3XL+H/RntPBUV3t/LEtCGVtTeZsH+fhYNwfhTWUixuMLb
	JyGsl3FtKJbmXNTnolSvm37vvOOeVDoWJz91mBgl4UIH/MH6gtzBRym12hVAjpuOrDChquy0h2V
	1UDhRCzPiSij9fXsbHhN0TAd96KsEYwCDwr8nk1u2PIidakcIAsnN12a1kAgiAYBSP5TVUaAnrd
	uk0rU8lEPthgZUecfC+CqLfK1xkF337RH0n14H2Za8a3v5gGkkc4bKpzvCpbr0og3oVlh0a2J6p
	J/oFX4Gy7ecmxrnvMwq+juQg==
X-Received: by 2002:a05:6122:4d1c:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5f1d9ee6605mr922981e0c.12.1797771421071;
        Sun, 20 Dec 2026 04:57:01 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1085512e0c.14.2026.12.20.04.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:57:00 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coiby.xu@gmail.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on error
Date: Sun, 20 Dec 2026 12:56:32 +0000
Message-ID: <20261220125633.6117-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
(which points to the global keys_header) is freed, but keys_header is
not reset to NULL. This leaves a dangling pointer that can trigger a
double-free on a subsequent build_keys_header() call.

If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
keys_header to NULL without also clearing is_dm_key_reused would cause
the next kexec_file_load() to skip build_keys_header() and pass a NULL
kbuf.buffer to kexec_add_buffer().

Additionally, in build_keys_header(), returning early when a key lacks a
description or when read_key_from_user_keyring() fails leaks the newly
allocated, partially populated keys_header.

Use kfree_sensitive() to wipe plaintext dm-crypt key material before
freeing keys_header, clear keys_header to NULL on both error paths, and
reset is_dm_key_reused to false when kexec_add_buffer() fails.

Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Reset is_dm_key_reused to false when clearing keys_header on
  kexec_add_buffer() failure to avoid passing a NULL buffer on the next
  kexec_file_load() (Sashiko AI review).
- Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
  key material on the error paths (Sashiko AI review).
- Clarify commit message regarding kexec_crash_image and the reuse path
  (Sashiko AI review).

Found by static analysis; compile-tested only.

 kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -388,7 +388,8 @@ static int build_keys_header(void)
 
 		if (!key->description) {
 			pr_warn("No key description for key %s\n", item->ci_name);
-			return -EINVAL;
+			r = -EINVAL;
+			goto err_free;
 		}
 
 		strscpy(keys_header->keys[i].key_desc, key->description,
@@ -397,13 +398,18 @@ static int build_keys_header(void)
 		if (r != 0) {
 			kexec_dprintk("Failed to read key %s\n",
 				      keys_header->keys[i].key_desc);
-			return r;
+			goto err_free;
 		}
 		i++;
 		kexec_dprintk("Found key: %s\n", item->ci_name);
 	}
 
 	return 0;
+
+err_free:
+	kfree_sensitive(keys_header);
+	keys_header = NULL;
+	return r;
 }
 
 int crash_load_dm_crypt_keys(struct kimage *image)
@@ -442,6 +448,8 @@ int crash_load_dm_crypt_keys(struct kimage *image)
 	if (r) {
 		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
-		kvfree((void *)kbuf.buffer);
+		kfree_sensitive(keys_header);
+		keys_header = NULL;
+		is_dm_key_reused = false;
 		return r;
 	}
 	image->dm_crypt_keys_addr = kbuf.mem;
-- 
2.43.0
