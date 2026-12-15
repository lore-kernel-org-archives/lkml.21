Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=XrvNBV/d4hOvfLlnPaJ3H00VEiau5SSdEazHedEr4qgczcMLiLANwhqZ/g5HzL+6tAi8
	 t38ATRQn11js5qQTHJBQ5AlSa4xn0qtp/FMkJupLgQpW1t8e/KNsdWSKVzgGW1+V3MoIK
	 YeAiknEteR1M50q4oAq8wfoxgN0pmrCSBOUxcXJwoZ3xKTmBkEmVE2Cfh2ryjFk9RMR4l
	 ZBN5GQMKJdRkP+cHbNxAFr79D5QajTnQqhJ6EbfRtwOjn28iXUBrOISbZEZoLxRpJXRic
	 k5TXich/+xQiAYq+Jt0hkEKjcWTUrxUuW4/RYQbw4Cp567RDyJvW8x3/nNz1hD+Je9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
	b=cuJRuZnvwW4ZVNKs0OhF5+jjYZVOVKnB1n7YoRN1h5/3nMN12SoZndOd3APKNhhEG3NL
	 m3oCiJIaC1vXXomSkVRuaffSA/M5j6a1RsCXE0lpRCGp55TOq/CClCmqQ/iu0LBJzJm0+
	 7j3jCqimUr9svkIDLHxRpk6wRlqKLRqcEPpvFXyY5kpZgRQJOTUxaFHT71RGkrdnKzYKp
	 yERvWKVGbM7y/odMQwLT14DVkPJStDyyTu0dqvqMUwRJGt/9IlPO6xCsxK72l33dlhI0B
	 p9Sp0GdYu1E0XS4tirTOV0XPMuAFq3e2IbWVeY0RwAIB/ELFb/k1QR3OZPe0UHLbF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC6760A2605
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC6760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so102853eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322370; x=1797927170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=pb635R+f6DFdABWzAguiLzqmZGd/PRCoRCNNBY80hI8buDpqqGSs3YZnE6+a6cm/s1
         tLaV3yAhc0B5PqSREo92UhjNXcjRPxdzdr2tXMdTC3zUHC0QQPCt3c5JQi45kkx9fQpI
         NcoEqEsz6JwTVOjfyj3x2m59agat/TeFamcsUFzGM5eDyGQbEzCmiYbd3TXZPJtp9r+K
         bP2Vvf4yIfNPAYb26LY25lYbz1msu6fWCuxwszd4WjPnUFcM4/R+um8+iKDSV7q+LfRd
         Jmt8Tj6RjiKumkmde1axgnTzfy7i0/W7KHR+tvOCT2lwjfYNXjotYeq3/FoR4cL16Yvy
         oSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322370; x=1797927170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=psfNUPZmtYGNNLi5b2yt8p1A3xHer8KREaL1pj3/X3eyEnlMt2Nnr943yUDqg5spx0
         CjeLEd0OHy9XwHX6pAUmzJB7xRSXJS/ugVl1gjwH+TG5IMFyvJBJ7HlPG0gzfcnqHcnw
         YAdymPAfg8pLQB6np2tC2r4VK05Pxngna7Fv8s6s0uNHZjogFdUK9wFNAwksLDJJCRcv
         BqxvqWL565R4Rw1rinDVeWSnWVIgibxfeE4EzqaxbxuVih4pGFvpS/ipvq3fXYDDDWVe
         LL8SuauiZvkAu8xDpQ4RTtyvzuQXdC1w8mC6yFhtFSXcyWw9ZW+1o9V6kh3S7VaOryYG
         8vNQ==
X-Forwarded-Encrypted: i=1; AL+hErHHxLePapwmc1c3jNnVyrm3yCHZQIZT6Y4UoTic4a68k1Mng+7aI4RHnICjsfEtP7pmK4OR8LeR2giCQpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMHhGJdiqJJq49LhnqaPIByyJINVCJwRMd5by0r53a0AnqqSd
	j6y2RevW3855naXqcp+Co427jsb2MZ5SgTYx8FD33mygU1TwEYS0eYST
X-Gm-Gg: AZFdTZe/mbhiqe8cQ9kl5+/sW5OX7pU19m4PSbcAfckBPWsUZ+n4lIYSX+zCVVAZ34W
	7HhgRwupfOHJ+EgYsIRNFb+wEhWZVDhaFQCMhDlzZhpfNpFnBpcy75WFewOPw8X0b7z87mnVgwa
	h7/tn71eU6OiNprXuB7z4gqKrKgPW3OyY4MqlUtY9ElRf827no3tJ4uT16y7MiiZrXs1d1LVtYX
	FaTNZRgRXLhGgnhz0zwmt3Q5m9P2SGG04+c+pBLXQGDtE9cV/mhk6/SbUQ4lhcNI/x30BenSysU
	RuAKatEsEnN00vF6Jzksrtmcc8+G8Y7i3YaTdIoedHeNp5vmOg1vwpkwTgDcpB8VHVWM6vHe5g6
	taF6oZD42u2mqnZXmekE4j8S6jKIAs2RA3sWmyXqxQZxnP1xPF1ezDzWpxhBQ9ar6NupkOmuH4/
	EfsdHRHiXC9fMGXuy5kZ07XT8GdwUJiZBAtWfqzGn7zgxQtEYyhtjIYyLpRSb5LBuPy6d2EOqnU
	EYBK9f44zsOobUkmEO1Fk2yu5zBHFDuMSlSrJMboQs8Sp/RCUTvaUStFupIyYVAnu4dYUP1RFHp
	WuP4DjOMYfYvlw0zjl6GCaXrfTOchs6RKlF1AtiK13GOlDTo9t4LoT7A6GNIWGRhUaPjZLSa5QW
	2z1MD338qvdFIlPQwujNSNN8DkS6RAnktEC+oTiSKwXvUIno7TdOYNF9YGc4=
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr11348435eec.5.1797322370124;
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 4/9] filelock: reject changes to delegations pending unlock
Date: Tue, 15 Dec 2026 08:12:26 +0000
Message-ID: <20261215081231.96219-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records the inode before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 640117dad3ca..62d89d133ef7 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

