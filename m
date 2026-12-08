Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749064;
	b=dUaLhRKNXfkMxRazggib4lbq0vDcYrXC2amsoxcGnOjqbNUXa3kQ8LUjNHyHyOWQNmyp
	 Si5E8MZa76AwO0pZS1tJyauTF7uewvHGvWR9FUB/i+ksvDtsYFdECr6pfJlSe8Q9rjhFB
	 Ro8RY0Wd9ejpNlG8PflvsqnNzQ2MUTbjOe65dNWRi/UGROBcJqcij10Kz4Mz2aPJveOjp
	 kua1FXVPKafhz+peeIqt6zixLbjxadlzwH9qYQc5Hafn1JYKigMe5ATzoV7tW0K36dUXu
	 31KygFar7/6zr6ts7Q9BxpuGeARKVUEvpKvnTw0Qf08hNo5uVVaNwosEMt+xVKO2mXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
	b=PBbDIPgG5HRt+hc3peO1uF1yxxzLsWBC1TuCFP9N0JySEhFZRvZrsFfhdSv+XSu5IQEI
	 TqJZfrUu2Z2V3BRU0zltVcA9k7dIbWoPcmzgP/FvAjKMVmySbQ0E0jBxWc/Y4FOsXV6oU
	 Y0FeMbIxtgmUgPMb/605aO078YmCANgijje60kBUY1p5ohrj406C6UqlMtok8A0IVwfdf
	 K0FhjnDZ4jQKf4O84i2tmtfzUUitqQ5j6pOU9xOT0vGvdnUH0/B9VLkXugWWqUTKY0d8h
	 m5Tts+lV70Kjji/p3XYGXIJ5mTCBCzoDS9yEmIpQ4G4bFsYnoGI9uiLRwjn5G8C/8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cojy/YRy";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEA3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cojy/YRy
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso5423b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749063; x=1797353863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
        b=cojy/YRy12MVtXdRD+k6w3gsEY0Leys5n6+Nit1HX0txgYc/X9Epqlw3eXswzF5aO8
         iNUBzmUeRSd3aEeQ9+IEwT9nrozw/m8OUGIv8rBFRPYSDtdhzkL/TxzwDfdMovojWxE3
         u0GvUAftlmadmILdcOmFvXBBb/UMiMVRK8k/sF5xbCuHmsV1VotBc1gOTh6EnVQAgxxa
         v9dVNcUt1DhxuXxJmta3tRSpnR8ggztA2H6td6Ude4idfrXeYLpbtu+9bOpGdt+A5mBo
         CoGNHMniRVnqEqOW8Yn1RjdThYYOgNIQHdDpZndXPPYJiuqczs+oZySbXGep2LeOZca2
         R8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749063; x=1797353863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
        b=mmY9XawE3Zi9KwfOua8s80pygwAoyd+I6zaLqG8Oanl+ow0WRogi5Jp/DqP7asnhzq
         nM401gIUEK1Sy+ZXr0uidMQYtP6psyMgrN8mxHJcLTaPR5PitYYLAK0E3EqAHRs7jpq7
         XMcD3SM9zX/nFvEw1y7DEs9FUY+I40NwFdgPvzyRN9zLFFwo8L3fzqr3+Hf5cDPvgN+a
         3s7Rm830Nneku9FbFMxJY50xp4nETTuxY0EQ6shhyF4RztXuBsjF7AexPyjM5RRAZQFD
         UbqDm6ra+xxdtEJUqJxuHX8HwHptYFoI6SkHAgbpe3U8aQCqzsBO1yKHnMwKeJ85mPMM
         b+ag==
X-Forwarded-Encrypted: i=1; AL+hErExmlvT24Tpflv6vBy5M+Bf5PhoOSNsS2YNc8VSy2l35bI3gP2V5bsa/lFEwwHXDHPMdWkJ/C7QCko+f1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYVioCRSaywFFoRwddAOzry9J06Z/OwegSPELQ8NT5BTsS6imV
	hDdZe+Mv156QVJM2cS/OScDzjWq4ijNM4/JiD1jcC+B+mVkSN1SI54hG
X-Gm-Gg: AZFdTZdWcHdvjJH4wTn7ygpn/I2+xmlWoM/q+9vfpnMvaYElmXZDXSUYGsx5aaq0qcb
	lyqmDazzQELqJBIvzZoA8Twj8w9uFuTPJUx76HDP2KjrpuJ/YQKBxyKFaJwQbVXII4hDdJAnlUS
	eEikSXf5vQwI3VqUIDdgwhwt48pxVBrLVclh91GgR/GVlPhuFmJIGvuoPTJKqde9TX3iSU0fRBu
	CzMlOIYF0V1UokWxui0aoC3pi1Ju7sfoIL8MFww6/Q+KigwWxTKOBwtGiOmMqYLDiivsr8HKe4C
	DDDJOK2CAeTg334Bt6ShHwnyefgwqkxt67di8otCYjHnwHiEI+56qmsm1bkRj5eNSxgeBSFc/0R
	kK4jR1iKybRQQwY5YYJgsom3Wm1rMhTLAzzFWU3RFAEPriTBaa3KDspktLh4isNd8Wc7zynKa9V
	v2JVPm3S5Xf7A2kCCMcv6BhtIB/ox6xMdPo7CuDEntMQW9UFAALbk72XxJwEO71h1lXUMAtAIcA
	28o5IPwoRBy0NuRzIvYQ9DJ8VvkN5zsZ3M0km1BqO3X/r69Jvqy6LanqPu+baR2yBdQaedtdE55
	/fX9OjqoxW7IwpmOJ+Y=
X-Received: by 2002:a17:90b:2d4d:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b86f36727fmr156936a91.52.1796749063284;
        Tue, 08 Dec 2026 08:57:43 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:57:42 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 2/2] USB: sisusbvga: fail probe on early init error and drop open retry
Date: Tue,  8 Dec 2026 22:25:50 +0530
Message-ID: <20261208165550.446651-3-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. Avoid retrying graphics-device initialization from
sisusb_open() and fail sisusb_probe() when early initialization fails.

Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 29 ++++++++++++--------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 9e9443b52c27..e0b1111c1f53 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2271,20 +2271,10 @@ static int sisusb_open(struct inode *inode, struct file *file)
 	}
 
 	if (!sisusb->devinit) {
-		if (sisusb->sisusb_dev->speed == USB_SPEED_HIGH ||
-				sisusb->sisusb_dev->speed >= USB_SPEED_SUPER) {
-			if (sisusb_init_gfxdevice(sisusb, 0)) {
-				mutex_unlock(&sisusb->lock);
-				dev_err(&sisusb->sisusb_dev->dev,
-						"Failed to initialize device\n");
-				return -EIO;
-			}
-		} else {
-			mutex_unlock(&sisusb->lock);
-			dev_err(&sisusb->sisusb_dev->dev,
-					"Device not attached to USB 2.0 hub\n");
-			return -EIO;
-		}
+		mutex_unlock(&sisusb->lock);
+		dev_err(&sisusb->sisusb_dev->dev,
+			"Device not initialized\n");
+		return -EIO;
 	}
 
 	/* Increment usage count for our sisusb */
@@ -2928,9 +2918,16 @@ static int sisusb_probe(struct usb_interface *intf,
 
 	if (dev->speed == USB_SPEED_HIGH || dev->speed >= USB_SPEED_SUPER) {
 		int initscreen = 1;
-		if (sisusb_init_gfxdevice(sisusb, initscreen))
+
+		if (sisusb_init_gfxdevice(sisusb, initscreen)) {
 			dev_err(&sisusb->sisusb_dev->dev,
-					"Failed to early initialize device\n");
+				"Failed to early initialize device\n");
+			sisusb->present = 0;
+			usb_set_intfdata(intf, NULL);
+			usb_put_dev(sisusb->sisusb_dev);
+			retval = -EIO;
+			goto error_4;
+		}
 
 	} else
 		dev_info(&sisusb->sisusb_dev->dev,
-- 
2.53.0

