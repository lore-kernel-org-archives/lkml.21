Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181363;
	b=cpCoQrdoSR08prbQTXlUHK+NYzE18h7GQDJ2xrBxOUeisB/B8I2ga8QAxGyozUrvtfWP
	 qIzmjJtazDNF022rkt8vOuckBx+G98F5Ste15iNFVHZ4IRxFs4ARSmCY6uhAqIZo0L0PE
	 sKco81X7sDQuXNSkBzDKHUtay/NhHg+cVhW2DGV2NneT9ccohszEsTDuhVM3UJP7FKF8p
	 v1aSmqSv8Yig9WviUrVMa3Ag6SOQ9wEu4WHEIzmjP7LBXdnOQ+0VqXqmnW09kpXjupNgv
	 8S3ryXILAMSnYze8bI5jd2JRGFzXRdV0xg42eq7re2U3dSZWDaf4fvUQXYNR4iwXdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
	b=JE1ueFKtAhy9rMML9e94cehzz3uQSkI0pgSv8rJqu0avEbZiN875z0otdQURlPThrSbH
	 TJULatcBfTBb4SFOCiIU6nkyqq0bTDQOTdH+wT2DB1PagfYPs4n4Ab2zPV+dTW4MPGHPH
	 9lDkuPA6H6LVIOK5vhqiPPFJ5ZGYAzTLmkvYPX6ANSRbl46WQ9vmR8V2hIq+foYaHVMps
	 UKa0CoiYh43PmvJOdU1qp+ZdgVmGZIOb8dM3y3Zw7gSdgzE+BJ6+xsoVP+0oRpLZ6cBgH
	 O4aFMb5HZZ+2+hQdqNXdL/m0zg/QAzHvZCgL6/1IqdK28wXqVOLbjt1B+iGlnvHserQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qtI/9paw";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67751606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67751606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtI/9paw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7059894f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181362; x=1796786162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
        b=qtI/9pawXDyEO8BMSypei55JEHFXCINkw5HZfHqoQRZR0BYH+P7iUKu8PS1bB/cKPu
         OPqbDTtOVoQQfQBUXtLKeyuVzaPHBbwjZVfCkN3TjOIF/1GFe79rAuvEtdHfrlDEMQzM
         C2yMkZ83thogsMoudD/ZNo6y+GwRQ4oVngMo4in/udVFH0EmH+YONYn/JuL+JYaPgRV7
         c7o4JperDUrfDZ3SnnlnDeFaYGm3YlGsp8Lmr1qQYmGuUjWtYojEoXedzsIxVgVq1NmV
         OnTfqPii/9pP0UAWLXodYrHsvrYnO+BBRc6ZtjGBXNzEDY9FPKA/+mprlby7kpPFJnQm
         q+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181362; x=1796786162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
        b=VSKmNfcw/LnH7gH83hWGOsUSGs1JoYcYK1FrlJu7jkxvZ0tnH/hWTuyAWPaI/fkKb+
         sj72All3R0OMCZ+EvG6hTvX3cTnAHs/L1/lXWhdhH+izoB4sQjPfTwXEGqQrfNeqaTM4
         xE8ye0uvq0GmiSeTsgwbqZFL6A+V5vED2uBPcOIY/Ync8mUwoQnbwfDUvX709xRtjNcL
         bBpdU9MQ/FDdMnG+HDCo/eaTNKOCtJLn+z+2leD2bWRqD1d+6GfQ8jqeCvVFOB6qZ+7u
         MLI2+dty49kWMYt/MP+6LNg5aiO4uGGwv7cSBvexnJwItbR+f5OnW9mbYdhlO31PaznZ
         aWQg==
X-Gm-Message-State: APuU4Z9p/tJeIBLlUaTj7Fm+Mdcp/INC9N9qgsQY4MxX7yRVmpJQuQYA
	vW+xq2PUWVh4dkuNV0HvIXLnRB7bpstzbTZkqvOnZuJ4nPzalD1aWZw53/nGj2EatQ7SnBmX
X-Gm-Gg: AZFdTZdnoU4Q+6q0cQ7fq/ptS7IyBg3EG8+5bmzJosC4W/R59vfYgzc26ONtvQeL9RD
	aViU7sQkcZ47O7HoLCrN61wlhp9HQ09eVCN54TiHnHvw5PkRmgHWf6e6TiF/QyYbQuFMfwZKvmO
	QmNfM9aaFo5YQ4mbzQ1jRwWOYf6v5os8RE/ml3b8871FOWB/PZ+ZpzsnlG4KHz8bYZ44mCsuTy6
	PJQQvp4xN0TjfVb6PrkN1QrBo9rYShl2Ic+Pg+QrtXN6RE1sk56sgO9y8Db6sU1BlWUOfvQ1Q4o
	LAXzAZPK1oT5NnpKK16ReiaRaFou4nu2leiwPXrdlS6Q71mFGCdnR6HcdxRZqeo5SHMZAcJXUFO
	GFQysL4YlRF6IgLAQjIhmqXv57g15cLP3BltALmpFeU1PGMN4RLwsRkrrKty0VfsU6U0/Or1zut
	F7Kd3unhZ8FxT8idWzJYIWFuaqoZyl4Jbf5XKghErRnA9LHrbNFPXreevroKig4m8u5SEKQJQRb
	McaSI4LKCv4+lADl/LCLH3z1WmYPiVsUhpLtwYIb1jSswpdH8V1IiGZtZp/SBbH92gNOAWWimDt
	0WS7b45PI0ZKkRypeFRQsVfdz7jBdZZeqo//cg==
X-Received: by 2002:a5d:5f93:0:b0:48d:fd4b:cdd6 with SMTP id ffacd0b85a97d-4abb0a70fabmr73215385f8f.25.1796181361811;
        Tue, 01 Dec 2026 19:16:01 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:00 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	"Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH v2 09/22] ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
Date: Wed,  2 Dec 2026 03:15:12 +0000
Message-ID: <20261202031533.1665444-10-ericcurtin17@gmail.com>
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
constant, so it cannot size the data_block_buf[] member of struct
inline_test_ctx.

Size data_block_buf[] with PAGE_SIZE_MAX so that the buffer is large
enough for every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ext4/inline-test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216..5d9302e2a572 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -52,7 +52,7 @@ struct inline_test_ctx {
 	struct buffer_head iloc_bh;
 	u8 raw_inode_buf[TEST_BLOCK_SIZE];
 	struct buffer_head data_bh;
-	u8 data_block_buf[PAGE_SIZE];
+	u8 data_block_buf[PAGE_SIZE_MAX];
 	int get_inode_loc_err;
 	int map_blocks_ret;
 	ext4_fsblk_t map_pblk;
