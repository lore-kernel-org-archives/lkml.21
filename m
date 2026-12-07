Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687563;
	b=De5j9DHZUi4NIaKEORDdPxqv/f2ECd858b84cB4kZktBrcgjt4cDEBALJqToEMFBpbzy
	 3SbKjuZCMyXzDsfdKGHi4xjuutg6KqLYxV840QGWbPf2TCIGoo9RzHTLuKjJJ17ZzE3oZ
	 AHRDeVSl06CbGJ81ZwmnullqVn8Q/ADdvZl9Z7Vm/IMTbKdaT0+jjcTIicOEBv5qzrMk0
	 yFaVoXH9iv56QvISJERtNRUmCxgtYmfHc4W8qZQ1Qbbt5sWk58OXL3TuKXkbNgEKAZkFI
	 cSGLYZUWMqG7N+C+INJwDlprv4g59FBvKwmauzadqdML4VYSiLLNgb7/ibEdU6CN0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=;
	b=K5O1eKA4uzvExnFgTPKXNp5m1ftAnUsVlXnJgCZtYPFuLFquc2Tsk/tIcLADlmFkjQRy
	 pt4HTPPE0y/Yc3XADce4VtP3vXXICXMr3RGao6p7C1SFrfA1NW+j9jM1voAwRAreBA6E/
	 c7fh7Le6N64WgJm7op53hvUkSmbH3dpN/Y2uVTXQ6A4BsQa5RHCAVkvxVgA6dQbiRHua8
	 UZRKMm+cYaue4ycESf5PjVYNhgzf3Kf0hYK1Ufr/llvul4brLAQXdXBNQzFQJ8EZV3HJ4
	 JGMW9ZXijCTYHL1wnSLrDAHEB0NQWPB/q9BuXf+aRHpcifYulb4qYjepfpDlDA7IefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3CbRD5B;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F4B60A2637
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F4B60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3CbRD5B
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-14345ae29c5so1878157c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687562; x=1797292362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=;
        b=l3CbRD5BBc8tJEyFk393Ko4uZ4DJkwt117dtQzOZn6NNiJD/NAeYvUze+EMylQBTLF
         dBii01mUBwa34IkoXLtq4rp5VX2JrWeMWy5Ry0wdQG0aMKuBHzGbOTXqgOvr9ANr+vpn
         8UampGF/IVwWh/slMQHG8xIQVU7Co9pAvBZgiMfhp7xOTpT2dYQdzJqGgIxoYEgylkc1
         OiwM90TMDboGwqLQP0AiSXh9JrZ1IIsS1k9WMMOo+uYclx+ybda5m0yS0vGKa/MJkLer
         gAl+jv2smW8yKMCNotq+JuIMR9DIwVPFtdo3o/Gu30qdxp8RpdlIA8XHXU9eYwxmzoxm
         QyEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687562; x=1797292362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=;
        b=FW4fHhUyHQ0nUsaMg7uUx+TD+heM789dG4f9M1DkZh3YUiSNszUkRo2yp0pbVz7dHT
         okrR8SXRMetW6Fet17M0b/BaufzSI/KBKmtir4mF9b0jI2zirDdlgiYwoq0JqqXHOCbP
         VZVS1Cg2VeRqbjecy/B7Dihkrz9cmIN/1g2LejBwzNPq/HMOiwixZ6GogmyyXTgLjrxA
         5BbATgwMtUwscz7WqIRuoZcYy5nfZRn2T54dUzx63dtQ/1esRJYsCb6JQztUzUJftSh8
         qHmg7xE2/aKpylgZjXtWVlJzJRpOVkD2J0DUqpoRYZOz0FJwq2+G3AbYVC7+hvnv8oov
         x8tQ==
X-Forwarded-Encrypted: i=1; AL+hErH+yuvUitJQn5Xi8F+juTFZS1hxWUcHtvkmmlbgKOM4fknxNpx6TTp+vRgsObRCDF833Vqsf7UYyA0Voyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OoHNdLJVv69Kb7HOo+YgY3Mxr+hiFyc3teoPdNDC231xr7wQT
	ujPImrmDh6673lyXIof6wQ4HEuZvqKCCwLM/O03k8lFbJ7EyWeBE8aV0
X-Gm-Gg: AZFdTZfQpn+KujGrO5Qg9qMXkcBxFFoLvMztV/11OERzHxRihemCwW4IvzBFBQSRNfU
	CqJobqqK1GA2je6n0XyErdt4lRxJBhp1V/3DiiCc/s6KAZII1dsDWThDh/IWraekhkFZUAzWuWT
	thkNfZjGj21S6JMeCgn30vgnjLAjJyD1YposEkvSfvsJ9mvqS4i9n83kydLne5Oee7w1WWiRadu
	JuOegnuQx++XzkfikaKFTU1dZd/B67SIUzaDiH352NFz4lUjfyBGMo1LejRCOoETxv4zv3xh0E1
	ZdxCrR1a7AtYo68CnPczqZET6x9oayWK6p95ecPXMRmkXh5ZebyeX/j0lqwRi8Dwpa1VaIfY8s9
	BquLcUerSdZdiZxHMrrby5Tv3AmBI2xaazrn/IfxM1IxQddIFV/dTIdW160/BFbGWc7q5AJqlZT
	4PZmrrgt0XF61jg9P9h+21KC3Yjrc5KWeUBVUWLdT1EXcD7X1eWAREuyOyOwZTQ7K6aTmF02ZbL
	z5YqZYJ3JS39ks904hOxfymzl72DmXg2t1wzd5CVqaKRSeiCQ6Hwf/x1JxkLcDC7OqFPVAaORlQ
	JYmkpdTB0xU2FBxQrsPV2F112jP7jnDJFz6Y7rlpzlWYY4WHubCRQ1tCvpDHudrhMGLHLlMjqpd
	wlp67Nh46GPJe97rZt4v98ZUfELw5MvLVs8XCl+3d
X-Received: by 2002:a05:7022:b1cd:20b0:18c:e014:6f1d with SMTP id a92af1059eb24-1b5d706b56cmr10992608c88.1.1796687562496;
        Mon, 07 Dec 2026 15:52:42 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:42 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: daehojeong@google.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 0/3] f2fs: require write permission for ioctls that change per-file state
Date: Mon,  7 Dec 2026 23:52:30 +0000
Message-ID: <20261207235233.26615-1-dennylin0707@gmail.com>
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

F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS and
F2FS_IOC_RESERVE_COMPRESS_BLOCKS change the state of the inode behind
the file descriptor without checking who the caller is, so any user who
can open a file read-only can change that state. Each patch requires
write permission on the inode in one of these ioctls.

inode_permission() does not depend on how the file was opened, so
f2fs_io can keep using read-only file descriptors and does not need to
change. It does refuse write access to immutable files, so these ioctls
now fail on immutable files as well.

Changes since v2:
- Drop the F2FS_IOC_IO_PRIO patch; the hint does not need write
  permission, as Jaegeuk pointed out.

Changes since v1:
- Check write permission with inode_permission() instead of
  inode_owner_or_capable(), as suggested by Chao Yu.
- Split into one patch per ioctl.

v2: https://lore.kernel.org/all/20261112214303.16198-1-dennylin0707@gmail.com/
v1: https://lore.kernel.org/all/20261108045722.12091-1-dennylin0707@gmail.com/

Hungyu Lin (3):
  f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
  f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
  f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS

 fs/f2fs/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

