Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181341;
	b=CMWuFOOAP+JZRGWAIg+7fQ7AYhANw9i5yEb7vLXzDVH95k/ti/WvLUy0v42gkcDAS80G
	 M5ABgo5SXdCkPYVfIdZqBrzCwEUGA03T0rBQkb5QMtNgpAeyfe/Y26aOr9IKzHRCaeNgj
	 LOSvld5Zu9m5taYXftvUxBV6Wnxej8KlhGhR7MDgtRal57+/Wd51d5utVAlQuY/7j6uSt
	 dZpY85khyNpgHd0vXsZOGCvzpFNIdnHjTJSd50FslvVHXrKYZhuMar+2iXlu62AXFF7b4
	 +EECo1SioukjMIxpIqhVf/1wFbRx3hwuHtVKxABVz3ee2Beyy3Xo3HnZ1kPYfRudHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
	b=PbBwUsIyK8RUGKulcwrA4tCNW3FRxDg24ZPrxPfBrZRxXlZo5RoTrloUODtWPw3evZfe
	 nZ24ZLf5SJaK7IthaCzn0Frbj5jnJRhRqqv9i+/49UuZceg3CHkmK3VS7GvtZe1nOkDI0
	 hBaADP5Z4Z+/U/A5v8qJK4T35TSw9Du3VTHrgO4s2ygDnK6QtlmNkpdW68t0R4ht0xXm3
	 v9AKi24rtzaf4AbtjxjD5/3dLS6SJja1/yxC9tAzoGvIj0Yk4x0QOwLuJeLfPlRFSkgBz
	 FFWCLIyrfOOYhPiWRH1i1o8uHTWgJ24Pj8OqaTZPPzejhjChFiWC1JCrC4loxKUvFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9o1T6wX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5008606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5008606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9o1T6wX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8382266f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181339; x=1796786139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
        b=X9o1T6wXzrmTXyAmq2N2WNWdp3pAXj6wWbfMXSX/DpjywX0k4jCHnqAKemYfqqSh3Y
         x8E1vwscIqVKxwDFSZyixvw7G+0cA0TekWjvXCvdOa0bFu1xURHqkjuU0/n2oC3XcMs5
         wO9PRqN+St55B+9QLKIsXVNfYR738LngA66necC20O4qTn70B5RxQzJUI72vGYbUluqN
         EHdg6EoQog92/z94im107xlkFDFpyto3xmg+AmdEn4m2NjnMADrqLNucjtevEpBENTol
         Up5t4LETQQNkF4zxaRrNyn84y2UGnhaOreB2lfBWrkV/i2+zs3+rg6aeKraiqtWzoXWq
         szkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181339; x=1796786139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
        b=CujVaNWrGbEtTYI5ClxPUfZ+sWeet0Zhw6IWp8Zfogb9PE4hAsNk2BJgRHz7rGTroi
         K3o7Bn8gJzNBTemgE6HVu2Hf5gD6xY3556Ffr3mLMDm1QKJUZAOfyQJX8xlo+VRSO9rL
         8/qF3NVuPwq7x+1SyPZoUfyS2yV3ZBXWp1hIyXEqwc2eYFHvgcRvlkSSmpkU0OnKmfu7
         OP6zN6MCogb7H8nrxyuNLrbVED+yqKCYSyhav+YMb7b10nGsLoOQXRlgTVjcdU2VKS1l
         uayICoTAwzIMBlFfgFwJ2SO+nP17o8Jbp3wC/CaxEvvDJlzGXip4gR/bODpDSWV5zyLi
         nU2Q==
X-Gm-Message-State: APuU4Z8kjS0+9FloXIY4E0zxsyaHoaRmrEbqA62jAgFQnMyx5P4WjglI
	/h+SF55lKJXVfb3GI/zxaBC+CnOSRa0gePQ0FmV7eNZqedCuVsje5k+N0/JMfWQrBPBansSH
X-Gm-Gg: AZFdTZeo/tdmkCz42iRREnMYmjhOJj96m1zdH/o8mEcbfsNy9K4daxaqSY8dDuN87b/
	KMKtJZMRct9VCQwC982fkmNhIT0XS/kVnK7MNCQRbTbo+xA0mhRwXlg+c+RryHxUAuk8MEszUUk
	eMSjhXr2VGSoueny/0U0sVGQdXg5gj3rRAFuRBHYRRiwi4d8R+WQEqNcPTEuGH1bvLOVxDM+Znw
	rdqFuvNAIZXcRjNSQskc5jZBia10A/LQg9sO47HMWl3ifRG7pgqcKQJ0BeIqduu4Zfo1IP1KkXN
	q6BTMx8pVM8R1sJzCNpvpTGIcyE9+LZNS1Citm+n6916H/HFfAwLxE8YS8Z8wGPt7z4Nj2F1ehp
	mqZFCPLjsuvbS5+0tGWRcSFg5H9vI/HNTGyKy2XiI5Pi7tuVl+hNauMsYPakupy4BDQTOriwl4N
	Nsb4kO4yGHD3FJnXDP1sGDYe7t9uxsDk5U0VsMl6BtNQycjKDaqZcvwzJ8VgrFoZJUmqv+4tsGS
	IEQMv4NsnlQ6mQjTSkSGzVueIdb0hj9EfG839OBEAXSS5ihqX0p2+LSB9DBuyuBxfqNOPRr6GAx
	X9XsvOFgoc88Fh2rMeZqEYkZkoYPOUCGo4yjpg==
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr71423755f8f.46.1796181339315;
        Tue, 01 Dec 2026 19:15:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:38 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [RFC PATCH v2 01/22] smb: client: Use PAGE_SIZE_MIN in the lock element build checks
Date: Wed,  2 Dec 2026 03:15:04 +0000
Message-ID: <20261202031533.1665444-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

Compare the size of the LOCKING_ANDX_RANGE and smb2_lock_element lock
buffers against PAGE_SIZE_MIN in cifs_push_mandatory_locks(),
cifs_unlock_range(), smb2_unlock_range() and
smb2_push_mandatory_locks(), so that the checks hold for every supported
page size. The run-time clamps that use PAGE_SIZE are unchanged.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/smb/client/file.c     | 4 ++--
 fs/smb/client/smb2file.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d272320436b3..dd572b3c2a65 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2417,7 +2417,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 	}
 
 	BUILD_BUG_ON(sizeof(struct smb_hdr) + sizeof(LOCKING_ANDX_RANGE) >
-		     PAGE_SIZE);
+		     PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf - sizeof(struct smb_hdr),
 			PAGE_SIZE);
 	max_num = (max_buf - sizeof(struct smb_hdr)) /
@@ -2793,7 +2793,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 		return -EINVAL;
 
 	BUILD_BUG_ON(sizeof(struct smb_hdr) + sizeof(LOCKING_ANDX_RANGE) >
-		     PAGE_SIZE);
+		     PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf - sizeof(struct smb_hdr),
 			PAGE_SIZE);
 	max_num = (max_buf - sizeof(struct smb_hdr)) /
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 764cfd894ad0..7640e35d44d1 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -314,7 +314,7 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 	if (max_buf < sizeof(struct smb2_lock_element))
 		return -EINVAL;
 
-	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf, PAGE_SIZE);
 	max_num = max_buf / sizeof(struct smb2_lock_element);
 	buf = kzalloc_objs(struct smb2_lock_element, max_num);
@@ -457,7 +457,7 @@ smb2_push_mandatory_locks(struct cifsFileInfo *cfile)
 		return -EINVAL;
 	}
 
-	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf, PAGE_SIZE);
 	max_num = max_buf / sizeof(struct smb2_lock_element);
 	buf = kzalloc_objs(struct smb2_lock_element, max_num);
