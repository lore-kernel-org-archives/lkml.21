Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565152;
	b=nQlIDzm1eLAUbQWMaiQG9Em4RjDCzO4Lrph/v3WWeFvNOW/U9oAMNkplaLkGUwgZqPCl
	 CTCJjGVEQ6vQ9Qkxlm6fnm8zwHgGyRGR/2Gz2KElEuhcuajGKJCrXyAzwKijwyLhAgOYt
	 qvF0v8jeDOBPkUJGDoY4VJ0tv9KqAaN6gV/LV/O6rTOBtWzu6o4VHGdF/N9sknYTFcnYc
	 oa6/OSZlLigmax1LOy3zCIgVMGXTfccWqy2cmBvvTQ/bXtkTPrsWzdQVfaE77EnPd1uTr
	 8+uBb6ky/umYikTZVoXvzNqan8PRiMJiWmh5tyFY9VP7akSIVbN8CyLxXagH7j4JrIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
	b=sczOJOo2wynNI/stovPWgc2Gqm4jA246ucstURF8e8mH9K+oaIBRM5I2ubI3ZewBCeFh
	 UxgesiBQiiwtsDC3kA8dk4l3bm8FJjiZO7KX7mOB2bfnwpacp6uDtIWlhG9JNfuZYhXv5
	 92WiVFrnwKQ9aAoDWCxuvao82I0BPGP3TvPaHrH/7UCJFwS+0Xu7UiPlGV5UyCCY9YlEs
	 ld1lD7pLeauB0iamAPqlN5JAIVJg/wLKuMKiiZ2KFueAiMB+HoWyjEc+NEv3ucZdVwlNt
	 Rv5Dhxz2xetqLMQL2rLbsgN61OnkJpB1rMraJc63ZTQWNV9/ejOHvDJYHDHO8W6d0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVia3VyG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D752F606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D752F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVia3VyG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2147529f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565150; x=1797169950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=gVia3VyGWMJrN0bSj6HxXm0EkyBLzXGeCiD7BngovA4EDL67od959flKjCH6i4gPx2
         /7Pz12RhH8/ccv0HF21Uc4OhUnIfsyl9bLa5NaKl8u6p3aEQ5kaoUBOYfsSzCP5DZ4R7
         k3bnt+KK+B6RQc2/OqXgGcO1dXUh2q3s4C2Kx96nWIz4DH7na5+SCwtr5evayULls0o/
         R04bw9ZE5lbLqrvbzzP5oZ/1WohG72coXD2qExvc/RYjgAk/Wye+T8kVJhoGYnt6kfDS
         dhHjtaHfbmKGpWzTF+hVnkwzX+iwJWVAaj+0pNHwasdoGghP5Jf+EO+3Qwj5LKt1DejU
         SIWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565150; x=1797169950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=aQBh1Jx1umD74iaRVq2I1D9tUmYiPAIv29tqffhu09zF5lj0bLiF/Te3kispfjerh7
         P8nMkOGTzkrOuVHZwH5gLI0vY5UF4qBLnerfX+9XrusIWWF9xey630RfRQiiwjk+MZI1
         EoNrNqwR+ULlZeK+PN+vjKAq7sP1w/9zD+oXcZetIAeJNTKVERkAqcStMii1fnIWhYeL
         vXIGgOhA1IB8fRvq1oWj2kE+k4XFM045fl7ZuDU2WJJg82/YgsJrYpTTwWr9lzRAEkGB
         KTf3Z+xuzW4hIQcQXqy/VehUdNZKNhQjThyEGpCaiMKfXzbuHZCpceZ70WvXcmMQknQv
         tiLQ==
X-Forwarded-Encrypted: i=1; AL+hErF3zz5aCuy4Vj6DRqrmNrVQgsoddeBxLmHMPoEQV9PmzBtnzSlMSpC2aiAugb5VL7uDYfT5cPx4W2uk9to=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzCcovvT806y4RKvHo40XfdkK7rQ/W0e1m5U6yI+/LbbFzo2MQ
	BmW2kRhQE/OZ8kR8Bh/ImCS03OV3ff7BZ6tV+z9ErbeosFeFsvuQuA0z
X-Gm-Gg: AZFdTZeYKE6lnCuK30+S28xlUXWo6QnCgPwcE5YfyI7J2Gw1zOGFVLSBSKuvWsMv+C0
	LJ8MXwQe4B/DjhZs+hEtr5kx67FzGdUi10TqFEEEHxAGMFO4lLFrmc3ueqnzWUjAeQZ7WsEiNQa
	bQm1c45nY72M6OHEEbFuXWrVPmnCWxm46MQvRjQkqSvZh7ORZqi7XjGRNhNk+/GLT7XNkjrRggB
	7W/i+ini7lsM05l83fgB04Wv2vcDeQ2BnzpvreyyDafGMqAJCNReLwBpa85/1VRVL3LbHTrd22f
	l1rAr2wClW773DKcJyDARAtHumGHhyPrbJ7HVam0dA3NwqnFag8lVz3FwjxJieXawl6hcmcso3k
	dAOlX9+kr2tvsLP5kQRJMqJ2A2LgcQarjPl5UHcMhcDK0BTdZOoLmlhKaVoPAORA4fCcHMxUjGP
	6LFGXR5Rj5YecBUOy33N9M5J65PWZ9LYUH7Pqf/zmkndZaMoQVCdCm68MPxWl7jlVz6xy8BFMNs
	s2CURw9iQ5ond2e+z0cHRSuY+UbtWIogcQwT1JX/7daXLOtQXpLgXHUpWaPE2vAjbQtvR395/jd
	VaeTYcuWiy8v50QKYRn7DRvI3JaZx5i5uo+j8jj0YZq75bh2
X-Received: by 2002:a5d:5e8b:0:b0:491:92e5:b5c2 with SMTP id ffacd0b85a97d-4d1e89e595emr14518244f8f.15.1796565150251;
        Sun, 06 Dec 2026 05:52:30 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm17132693f8f.20.2026.12.06.05.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:29 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Yury Norov <yury.norov@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH 2/2] virtio-mem: use bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 14:52:20 +0100
Message-ID: <20261206135220.153130-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206135220.153130-1-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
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

Replace the open-coded find_next_zero_bit() and find_next_bit() checks
in virtio_mem_sbm_test_sb_plugged() and
virtio_mem_sbm_test_sb_unplugged() with the new bitmap_all_set() and
bitmap_all_clear() helpers, resolving the TODO comments.

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..19362d3107a7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_all_set(vm->sbm.sb_states, bit, count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_all_clear(vm->sbm.sb_states, bit, count);
 }
 
 /*
-- 
2.56.1

