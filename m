Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808433;
	b=A1e6Z/YWlHx9TJ0n8NGbdyAkICVxKu/mMCWmb3822b3VUW5g1zQKZBGoi6BjtTS6F5n+
	 g52kyvPlIraCx4LzGdp33VttYQV5fV9xXRRj6Z4Mw+l0Ro1/469lQXnHPV8gmAP8znsZE
	 D6R6lZ26UoBvnBlC4/1yue+6MAe9kQOVa2pdAilzlCxYLuM1EXgZs4TMjPk09bi1d8AL1
	 MoYzopiZPROzkJQ+CMIm0xBVPZpfL2nmOPe1oIvzy+8A03CkFkCLyHThYvyJ65LymiLsu
	 xdEPMIqATH1VnyVv8ok+FKie9qFSBcB44CKNpPM/KKjJbSx3xkqO1Stjd/PY99D3Kvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
	b=Z02k4bELsjoOdbdIGl/DzJ/cFF697u8/eVODDoNMqwMOe8EQciWB2lbT1f/DIXkx/w5d
	 W9ilvxgEAVz7Wa8uuE2i/H0+Na4JOa6SbPxm/vhed9zyZlm1BWJIzhaZTODPreoGwEc37
	 G0NkG6lXiQv3VkLYA/5YjNYMeT3MpBD/A1QU7NDwvdiI5JTQcHCSoJBgXukr8K/DlRTTw
	 +0rA0BziqDA8FNzzjV57i6+u7X/WAXtkx5x4e/PoxmZ05BR6JJzNIe5xm8eRbpXQ17UN0
	 lGtShXjSI95FYmN5VE+vQC5HFMqlCaPyOpN7QJJWTI+X5y9lcTpw2/lYXTRMGI2aGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcQKUNMb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF8F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcQKUNMb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36403725e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808431; x=1798413231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=wcQKUNMbeORPGgwjmfBsAoli/aTJaYxGIU63UDnyMTDeLdYKUn7maFej5U0EVlFOgi
         RFpi55CLVutR5OdzuXfrc1n6Ff1Pnc5sG4jwNuz85Z9Cy0vVGGc/AjmekNrA8iUt/b9W
         K/NawwTqODE/2opCWDLjwanlMkOq/EIcSd5OfP2+nB7GjWv7oPP1SJvW/EunEehC1F3c
         oGbVtBUE7ZerYUFqyhs0NEnbKhFRqJiNNsNxmWJBnRsSNwGBeqCal+o7NoNY1uo2sFQS
         EQ+NQh/VGIR35mYnfcREWpE4MA0o9Z8B43oYY9hvTyDmcLN1bSGi3QjBImv5VHvA6ara
         fEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808431; x=1798413231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
        b=KVZOCDoSvu0QToTKQSLgzLQMHXsRpXEm6FdQoD3wMOCiMjZYDJTmFIMq70ZN8q4I6q
         CIYw8z8erodqePugK/BcLFbf1+MzyR3Zk56zn2Kv1sXjgopkzYs2mFydDCGTr+N1ynIO
         FL0WGhs1HHD54UpNNfZMT1i7RJ8bFSdbPhO6+SNS+KUJAWscsk3EhXds44eP3h93EZNz
         zxlippZreB+MfqYsQE1gUzIdd7DnPVVbjLxNAeqGnlCZUAEAcVgMsnLacFuq9uaYF6My
         QndVYCMPgcCeJy40BV371OFwcyeMgtJzPP23VH8AYrPcJ4jCNrkVpRmpyZlxfRxk/Z2v
         YjxQ==
X-Gm-Message-State: AB4q+uEAT2Hv4w37FJnzePpqz8YbquTdX0Hymb3sa5qva/7ZaN87Lyf/
	byjTAh/9eW5vmlnD8hgSKGgDCYBTNRVbHiB8CZU9Knh8lPqYcxoRqUDG
X-Gm-Gg: AZFdTZd3DEk5cLiU4gFfPohsrOXcuQICSlG658vZgizB9+otmqcV2ZvlcFyCWJdu0qP
	zTglU2gYdFE78J0eCcIMEK5NQGYCdIdWsQbybysBY1AZVT+iHRX6FGgUrq0+JJeSmdgG03BxjvX
	N7CAP/uYFnOHCk0pQbLE8ibq7Q7NYud3lUhRoIrNlJg5uAEjos82nBxOKFv2e8QCUPDYMvSMBAg
	V4iKDKmkcjBBgxN5L6OJMml86cMcdKChXcT6NE53iQL6Bxtkkp5x4AHp19W9OeDe7dNwC3nAfdu
	KruGXEGxgBptnaSSYO6zFlnWfpN/iADSsk1cq9HcM4/P/jj0DnSpDzlP3B+IWupooH4i22UIATg
	SWQsZr6+XwlGplmwQ9svgGjbYheoh0M5v9T+n+U81wvbsDjOBUqEK5F/nFuzaNwRQxPae4NXgCl
	O4xYDqW50I3OiFdV4GjMHzbGm4hA5Hd+shgRBGST/GTrGGpgz0uN3oYK32QwJyfNekNZPodPoKW
	aOOao1SfatYxirjbqW0l0n4lVgBvOVRVysBWaUG4Biry/pHTW2qTOmthjy3zOQf7t7MbDD4m28J
	k9ztXm7MB6C/7XZFgPoS+5GkrvU4tRJsziYQPU4uP++WFuyPK0CTnFsXntAcK8Q431f2hstTU6T
	qHjh6davaatuC+fQ4z43kbK78
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr71712665e9.4.1797808431507;
        Sun, 20 Dec 2026 15:13:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm12779919f8f.36.2026.12.20.15.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:50 +0100
Message-Id: <20261220231350.41244-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217.reply-v8-12-sob-2@gahingwoo.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jiaxing,

sorry for the noise on the earlier revisions (the unthreaded v7 and the early v8 send)
— v9 is properly threaded and versioned.

Thanks for the review — v9 (just sent) reverts 12/13 to your original patch:
authorship is back on you, your Signed-off-by is kept, and the commit message
now correctly notes that drm_gem_lock_reservations() can return -ERESTARTSYS
and that the syscall layer would then replay the already-queued jobs of a
partial batch. Fully avoiding that needs the two-phase submit (prepare and
lock the whole batch before pushing any job, panthor-style), which I left
as a follow-up.

(The v8 -EAGAIN remap was dead code anyway — drm_gem_lock_reservations()
returns -EINTR via ww_mutex_lock_interruptible() — so nothing is lost.)

13/13: noted, thanks.

Kind regards,
Midgy
