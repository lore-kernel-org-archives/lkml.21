Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676103;
	b=XDd6/fq77qbGtiXVq2FS2q57j7rAvQVZ9tF04Js8SW1BFSdnPasedDFf+U7DdocPtSbM
	 nIunj+ytsXSnyF4RRQbIZd8g0GLHNX661PG9W4wKoTv/j+N2xo4EMABl1pZGPxqCxj+CL
	 5EQTJICUZuT3XdHmKrRJCKAt22CJH6A0xaKA0lZZhboQvtv1mUQv/kA1YceH5uyZHfbfw
	 fJ83nxOSikgxR9tmMMASxAFFNjKLvAluJdB2S+5XOmwX2pc93HFEM97xNVbmt732B5mWf
	 3qK4gvJn4X0SEavOXrgyck1WkbnpomTu07IEeixby8L/gfgY8aaxdfQv0GQmazoPC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
	b=NWbf0EilwOT5vk/bGt6Amu4yiFlZ/TldZ4mVHNB/pkAc3KK/+8Hus39fW2Y5uxhPqtr2
	 or6d6ENTcNF2HJhI70BTsdDa9+xeJVJIZsfQWV2GzRan5BSGjwEvBCDjG1C+P48W3Qr8v
	 wINtlEetbABgbASK3P5ddBweQpOY3mnhXFdMxYLA7WuLmtWz/Kh2Q5Wfgzb/0kDXDSYYx
	 8jBi4WJdTMip4N1q3khRkjCfIDRBFkEVlp7is594vIbwAoMPl67bQc+xFjYR7P304RTNE
	 XOvVm9C3orogA5dt3bhOk4uMkKerqD7rBZTRTEWxNXjYNsLUVTEcZPucXeMdrza3DGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5784B606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5784B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so10601165ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676103; x=1798280903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=gONCRVTt3kpYxuqHhfLEDbPyVM/l8wgTeLnhbkuhy4pUaYF6DcDZnp5pCame+oJqDn
         wFotLhIAqvhghsMQfc1yfXBk+xFr8NwutYMZ7eGqRjrexdQYi3Ojzxb/ReO1eVfn/GWv
         514D3JS1rZ+LrAfRMcnoycYbya8oBlwfI2i3xxy6Jx1srbnNCB1IoKvhAY29lZse8Iu1
         Pi0+RQKTmHUmBsMuzP9x/nBgFH1dTze4EggIJBnfAZQao0hQLnz4ltsT8NyPQbmYs6WL
         sO1lvPHck08ptfIKDWy0oG+TCFam0J+0UJh1D6hyWNvyYx14c8jq49AIIh8bsDHG547m
         QX0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676103; x=1798280903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=1wjUfEEfrlHw0HU/cS7wwtGZz+jE9AlneYzj4935QXUEXycEuMu4ak2DRVW/e/QmQE
         RInQtHA2LJib8qIRAN5D9kI6GnbITw6gIfCWzLBpJID2o8f2g5sjR41fAvMslKqAjY25
         5yKa3r5y0beMohkqhOG33DTVnCzYVbQojf93CZZcLVny7GqzgBb3zJce3BlG85NvZnZJ
         Hg/unxl5gqBvlBiDg2Ra60V2b30LFSfrlSIC4aoM3OBucYv2kDogrEyME+oAzewrP2wV
         asmFFa65yYcdPr4bGco4z0f1RBBm3XBSkNddqpve9VQJZNfJL/2YplX5khRGR+gSt00+
         x+oQ==
X-Forwarded-Encrypted: i=1; AL+hErH4o4ZwjXmddRIqc/3H7uRY/Ft5Dk6YnjQRHgzzMSEGczFd5zW0WNXRIynWaHVexSBDyK9j6DL+vbunfn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxQmekvETuy1npkN8KDUpIkvhqJLxbEwEtYMy+XSJrWyUlcMUo
	RYyMXjN+BGowiVJlVq+ffIxRUmj75w8SmaPLnQxm96AIrq6QEm+DXwCD
X-Gm-Gg: AZFdTZeJxht80wHTt7jQs+gWQiejsMEo4aIDnSdRVa+o5PzOBitI6f6bk7XT/484wT7
	A1NFBHx4Lglbfy63fFvEtzqkzFYrMVpNr166jb7dcJesbg6LdtFxisY3/7YQWJCB/jSRutDmdst
	cG0fb9H4ebttg0E30LMh4Q2HLJH4ZpyHs1gb5rqIkgPMovpydkc2He6IczY1jpnjd0a/QsCtZTr
	d8n7GNCvm+rI9Nrzo36xZEs6SFhwtRdZsPzWGyqb1NnxtMLBY7i/TbeXHvgyDiFaEgENspL6ApB
	T4vU4kkGsKt7OupenhRumyVfTDiuSrYRn23HUDzpGYe8fJNHfisCG7/WIuVFkgKGXiEP2+PEcjc
	Y8L5ghNhdVBqHFbTAbZ3Y95ej95JFhXfp5d1r1AbT0vn7OWd5GaTFl/8etBt/sEua8xxQFeZ8Vq
	4CaMJCdEuQrfUrCTFtvux5fFIr2spLiaZMW4RFKZT9Qixu5nAgEOr7CNsmfuewm3ayc2uUBXSwk
	p5FddkL3zpr1SRRuf+qdT5icT59MVH6WEr5XxyQIYdz0z2yYi1nAqeZujqO08BePxaTQhc0fNby
	dA4oILyjl8C4kFf4m6ctKPi6S0G1Dgi0rDiGqG6bczhyNe9jMkuxm+jaIsc=
X-Received: by 2002:a17:903:90b:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f59103e507mr9204655ad.52.1797676102766;
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm8969815ad.32.2026.12.19.02.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org,
	jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v2] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 18:28:09 +0800
Message-Id: <20261219102809.1340911-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261219061005.GC989762@ZenIV>
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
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

A filesystem alloc_inode callback can publish its inode on an RCU
protected list before inode_init_always() succeeds. For example, tracefs
adds the inode to tracefs_inodes, which remount traverses under RCU.

If inode_init_always() fails, alloc_inode() calls the filesystem's
destroy_inode callback to unlink the inode, but then invokes i_callback()
synchronously. The free_inode callback can therefore free the object
while an RCU reader still holds it.

Use call_rcu() unconditionally at the tail of this failure path, just as
destroy_inode() does. This also defers generic inode freeing, avoiding a
special case on an already slow error path. Filesystems that handle
freeing in destroy_inode without a free_inode callback still return early.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v2:
- Use call_rcu() without testing ops->free_inode, as suggested by Al Viro.
  Keep the failure cleanup consistent with the tail of destroy_inode().

 fs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,7 @@
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		call_rcu(&inode->i_rcu, i_callback);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
