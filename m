Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018149;
	b=Y2lW5Wd67lNXjbyzv0PNMqfF6JPjBv3QLZslSgh6KBZIscyeGbHinyyKrd06OCr4mi1o
	 p/3jjkkAeXLGOCEPZvM8ww0KxtQ0IRq0wML6mL9G2NxSbdxmEFRPHY+c+xNKLgJd/BLdi
	 DDT7b92XSjPi+905QLKrLTAgN6SqS0AKzqUisz9itXMy1ZzcuuK8zuljarEUTUF3Y3WIP
	 dWSqlrFIlkonR+ENfKifdj5ieatNzTGramTpxHGhdQ18si0d+L78xrp6SQ3FptmDAXuX3
	 itKfEiaBymtEL+5ebl4VqMb3ye2TFU/xXhaINuzMPluRRM0hJU5/uPKrxp3ta/8D4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=cBawdolqi6GpB8y+37bxy3XDvekDR//AjUfYYWbjUackg4H1BzGFmT6B/MzwWJOWLEIX
	 v8IL5aYG3/kYCROPu+llA27zZ4/ryDBE86FXVYe738PWdaGJSnhA0vn7xZk4I4ReumQ0x
	 m18P1s589tdVxdOVdBIEUTT9wzFz84Cd0+rCCevIgoaQcDv1vujjkCsoegdDotPcPjEnk
	 cIaULRr4AYKi2J2KVDO+oAfiLDcOw0MZ/rQ9WSqvVxqC0ts7//jJaXzw9Yk9COoYaNrVs
	 YTKWvbuhQCZ8+VhjABR5SW442Wy8TG/hzhQIj6RAkgiotNNXPY0jUYxAwPbETgi2O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED706606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED706606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10063335e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=qAgAtOhrY8XkvtGIKUADJm2VXKwQbcdhiR4DZofVTC9uwRk5xNnLeuyReLnxGxJyBw
         jlRNc4dHqtKjfQTvAWisEIOXhAvABidIU9RAA7dFTz4lS2LJkQqquBLX1ed3Q0ksWUGf
         I90CKsKKBV4CTrts3CIQrCIi7/zpERrMf5zzcO+bVVUCLVjrIGw1SOH8oXWNZeDf5M0j
         Vd2Od3+0awKBRhrzmPp/DQdgSc5qXUh5JZ/f1v63rFB1u3YXLsA+A9YW+Lwy7P+YiKmP
         H7T3cMG2MKAjVmdWor8XGwPZOqISGHMv6tCzx4aqOV9eJaJvUuRQKIBrZygnA86uMRZM
         H72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=Ak2qxNfQD0zqpIt5RTvop+gKgNrUlcwHVnxlQLyPSDS5DRJ5V0GfD6hVohyAlcJLnt
         M8hGd1BpW+Ni/8odhyfjRqlELPQ1OZFOj5bNd6WdFHSMVodbUoAvYxO4mhPZbzAT3Bs2
         XWzpoJJXSXOXwpqJU7N1sy0g2h0LD+UMucDVRiQtWr+G5uk8sbwam6gyg89eZAAa7SrE
         FLi1A+W78N08Qz1EmVo5SASjHN7BIz2fDF3NwHrAEsu4HzzjEPKwpXSZQMUaXyUvXG0K
         GC3ZfjYXZMSyWf691jNIXZd1E6rEpMo/93KATfUQIrj1r3474dHsaSLPoqsvfMycMcT4
         J2JQ==
X-Forwarded-Encrypted: i=1; AL+hErHHSQ+OPm7GULkTRZsBoGtk+WhZI7yqr46TvKTPcg4kvw9ah0f820K9uwZLBVQEeK3yUBDAVvXO05komBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z86sL6yfj/Dkpn/GHKVXMwtAHcVxYbO9HiMbgP6wSkj/f31Ak6W
	dA/+qLn0YrDLxILVgi7VN+W5iMMyJFw2tpHAoEdR9wI/L/8jJ9/09566
X-Gm-Gg: AZFdTZdLUDNgGMu/RX0Bz0TMs8xur/Teyz+xhpD6aXv3SftION+MAkEr/o/2HuPwtHC
	f7vvcD4NuIOk98ghMmbbjWUAj5E4JMdcpFLs52CipX48n4NIwCyCWEP6krgmIG3erT1kcTcjIyP
	3m5SDIUpc169ZNbXA5mNugX1gRYYmDM3lw5leyM73vDLPBwvF46HyoB1elEbWHcFlDkku6/z5Yk
	jt6+/3q4mvqVJUt9rdytY3fS+BxnbywjGOg8haZ+Tq2VVJvz4DWdd9DFC6qyrwqqqFYF6+ICUYf
	0Ekr102GvutnjlkomF/WGbBV/vR95lT1tEkk9zeAbx6qm56PIHrFldQyYDTeKjoVawmAz7XlQlS
	BXHLGfxwWXc97As8OgpTuV1IqSmFAsXRJcvVhCNkVlDhyVswBlAkbLVbNQ+AG9m+8eLjs+sA0jz
	1e3SEv9HuaYAm1Pvcnh2mIiY6GRagh8FM2wb+npg7SaekN2FoTcZrk5FzTlZKo7NNNphOETW/Yh
	6s9TLy3nV/FUxL1vp75SUcZ2/fYICjnEN32rd/teeJKy5YS/OWaZFGsKRM0jXQmKsEelB3jw2MB
	1VEaOMHyVdx7Pi8sKvc39jNWEG+sOP7n0pD3Q6I2WhdD06bdjWneuh4UqZ9IHbJaXam/nuww9th
	6n43rwAk1LLHJAj4JSq26bvIb2vAPVgUhI8+Z4VUTnmTsTLkbTODUjjSUtlxakz7R/iViIa03K5
	esGE8WfcC1R31p1mHF0DRdQ1n7CuCX8A1f9txa9yUb9iM49ZCQR2e2TBwC4bBEI3JdDw==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

