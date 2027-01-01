Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780744;
	b=0Ci6Z+4grLBg8Yihu7NtYmA6HR/9MHNoxepERXPuTjoKQl5g/9hY73lS6vqgSDH4dJq1
	 rEEye1Y82wQKrrI/J8czOZllUsBEPNDuE/vx5SAr8DDICgvREoFxynw4ReQMOD6WMuJl9
	 ybyGc/cJxWskpcwyojT1ZIUWgeHJhjEgNWDkV5mdRL88KdslZgsrgHgacgbeOiM3fwYIc
	 vPrPOKvHYftQ9c9yyqBKNCJU2j8OCqK8UzcxTUZwVaReaK34fhYW0NwVJ5tg5lYtzbiTu
	 +lcpQP48s/lc9pHHEM9bRv1xRb32lNv4P902G/qPqGJ7Ey92XX0OmunLxI1J5wVsj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
	b=cbjzGtBoeFWi9tJ8K+2W/VoOj1c5RieoV4Z0wzlugumUhcR4AYuawlyNLd9WbPMKvody
	 ieAs8e1UJ8gFLUGNVE+NfkervOlGOSxfDAvwnGGDu7EC3qIOKRYPQhYgnUmPE5oBl7HdQ
	 2qlWM9BOTw0Bjd4jsin+1kDJBndlD5dTY5U5ujqhaR1cPZN/tptnwEFbJxZHgbYDyKp0j
	 YTeUDq+Ohvu089JgsjH5mPMss9ayoj6JDo9DlP8/WaF/Gok9pJhSTAocOmDYSiLvJwe8q
	 9DwyQsF1zPX1WVV2cZC4mvFdr+YBhA6pYSBNpBpI8UZW963hIHzVVL7tR3a3yiFLCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuD+6GHV;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C6606A688
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuD+6GHV
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso10042695eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780743; x=1799385543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
        b=RuD+6GHVeZ7vJnCclRx2vzOyR/Y2iXo6eN6cS+KXHB4oqm1EtHN75XFgenv2nIoM6P
         OezsvDJMtEDCKPXnoJBLMkCvnLBZFP2WyDghU0b3lh8w2qSGxFv1lzasKNn/+pl9rSKC
         gp+GmEPx/NS1T04C7D8/fHcyWaygWoTUh4//W6bsCe0tZ79GXYTeJm5YRxoJXqfW9h1K
         /GQ8P3g2pXdpHMj/rN0jtILyQ8dc767KwEcx9V4kh2bUDXiz6I3/PyUcLo+mctvva3oL
         guy4L8bjU2piECJu8gvzNf9Fu7g2ULOhV6zWU/8C304XzpaO/kfPxdb2MWXjvfqf68yM
         nQTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780743; x=1799385543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
        b=eM5hHvvZQNY3enZ80j+SbxCL8fBtJm8mwEbCYrMxAAzo5cJaTt/tprav9rsB+ei6j7
         3hBHB2LEU5BwmxbL0tAj45NPZOqvPGoCatSY3kljOBoX8h++XpbXQzez1izHIRS4hGl/
         UVB+/3mfMFzwQgzmHKG6FsvWTqsCK6eSjSTQPNEeXWhSukL8c/51XnzKvB+F9fQDeJKH
         DF6i7Nyn7/mGBrCxZUSeYiF6tSMB+0zvCmCWfOfFFETj9DLAZV6bHKQGnAGISo5PrAPz
         FNNXs7IK0Si5awtllF6hGG0FBihCzBd7a7a6WQyIuvrgZD6fB0nsHIVhdjgRVMzuIkR3
         5dbg==
X-Forwarded-Encrypted: i=1; AL+hErHDoU9n04igLSQkQ3dzGwPgZ3SrsNZhJlKaqkosIKD1jS+aXpYbw23kKFCb3qqS0bLATqU7sVUi+m5314U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOob/GO0Hun/zXvuTtMA7gl1HkV1Le5ARUQrTOS2GxkIxsoIwm
	5I9T0e3I430+mcRpQKWpx2TmvLGBSIaYmEoxYNPE1uCprAi50/lAK08G
X-Gm-Gg: AZFdTZez42vVrGG95QZREaO1D9urczsHLxgKWW6ujZP4eeSmIMBcXZXS4Tzds/2t9EQ
	u/0suhJ2ahuJY880/oul3VfOe1XXlpx3nnc5RVFTpp8RCgr4aQe7hhBPETLMySGj0TkECCvqk1m
	cs1RGnXB1g7SFYPVVIiaN5Ij/EOQFFCnCuFjg7WJu0JdWJj1OTgw1Y+w/vxrbNQnHjCB+AGPSCR
	gqFQ2CTlWzSwgCnXjIbxmz9BlSZBHfIfXk5nuwMvCddv+pNwljYi67VsAea6ofKZhLNBF1+rH+v
	fGJFpFwTqCaNud79twMwjB3HS53bRjJlGG52ZHYceV6J9XSmtXWHT/YGw6wJnmc0W137pUrw5ou
	ffqqCOQXy4D4/ORCTEmKTgLC78cVIW5zonC0F+lWkeuTjXRj33sF6+wIFydLE1CnFASgFyop/L8
	2qQBLkB0ZzLzgX/Yu91bFL6SkY+6uzQuzZKtR+WR16qbDrSb/8JqUDBU5su6tIB3Q02JueIboAk
	0qPG+akjvRDFByShE/QxfG7sjayVzVzV8slDfN1uOyDlPqb10pXYvAiMPU5lBRYqbDG+efU8JIk
	OkuhPFKND4w9F1vDWqgYpNGrs6qiDwiE0DcDBgkTLbVEiW5D3uvDp2iSlg==
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr30048311eec.12.1798780742847;
        Thu, 31 Dec 2026 21:19:02 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:19:02 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: [PATCH v2 2/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 10:48:37 +0530
Message-ID: <20270101051837.150966-3-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
References: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> locks dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by using async_schedule_domain_nocall(), which fails to
invoke the argument function synchronously, when it cannot be
scheduled for asynchronous execution.

Fixes: 37276a51f803 ("firmware: introduce device_cache/uncache_fw_images")
Reported-by: syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=c9af8e2acaca3ba57cd9dacb08ad55cc0a317f5e
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/base/firmware_loader/main.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
index 24213a0ea831..28fa75cab930 100644
--- a/drivers/base/firmware_loader/main.c
+++ b/drivers/base/firmware_loader/main.c
@@ -1512,10 +1512,14 @@ static void dev_cache_fw_image(struct device *dev, void *data)
 		}
 		spin_unlock(&fwc->name_lock);

-		if (fce)
-			async_schedule_domain(__async_dev_cache_fw_image,
-					      (void *)fce,
-					      &fw_cache_domain);
+		if (fce && !async_schedule_domain_nocall(
+				   __async_dev_cache_fw_image, (void *)fce,
+				   &fw_cache_domain)) {
+			spin_lock(&fwc->name_lock);
+			list_del(&fce->list);
+			spin_unlock(&fwc->name_lock);
+			free_fw_cache_entry(fce);
+		}
 	}
 }

--
2.56.1

