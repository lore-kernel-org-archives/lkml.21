Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596752;
	b=c3wQtEAcBlClUR56UksaBf0CviXMUFXNznwe77g/t4ogGL+V8vnHAg9xQoQIspX06jRU
	 BKordp2OYft/28e4EiwMiIiIvXaCZDABwaKG0eEQr9gMIukcIcxO/3nI/YyQdImssmPiE
	 B3ym3K/ETXGYnTamvdD0FAOOlQvjXgzIOlSGor3mZZToixoAj8x7VRE7QYSZhhGeuqo5T
	 9o8xZ2yT2OP+gagPqmcJiWPN5vY+6BdoqkZ2kgKLVNC1Y2NWRNC+egTOhaLSkrCYyNmiT
	 3ZRUNyRFc3REZQlzEMov2k0Us/zgVgJeNy3bbD1VHlC1GNQNzql2+tfaHpUj8T2Gz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
	b=yzZN4cvlBTTXExawUShQASRe/s62I1R1O8gE3spOpwSOc3hqHBXxPwXqyHZv0sw46eNP
	 2Rv3h6P9ss6djt0TJsxf0UgtrDWAw5heevxzJo+Akp6J92tkUNu9PmHpEshoSce4IhRqU
	 YNsriTJxMmm6udaeabWx3DDUgzFgMy6CzAdTHZ1iLDxG7B/7h4vDOMwnWWBXggHDn8tu7
	 olT5OR4vHlnKWtFgPno2jSMhWOqoQqivoIMutxa9ag4XqfzudsQ014G7ReQQ/ZdDOPxDB
	 /hFYb6NkLU7+AEnofiZp6qI3ZzpP4CviYuDJ9NixgmvGyuhTJYQArbFNv2dplLzVOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B109606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B109606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11167085e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596750; x=1798201550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=EIqQ0bDrh4/w0PWW63gHM8WVnjSBIrF0G+ITvE90xWLfPAEV8weonRlDlO5PGvW+zA
         YWeEkjhGNB61x5+Y81c4Bzyk/nIKpAqoZTPb08h5L3L+rOEkVQoetw8FfO8wwW6Xzgp6
         LWCcHzj+ds98TVOXq45OKRou6y8wt0k49FawAjUn1aG2W1ePxWJtLazpDRuTv8k3KFbW
         JljF06k16NnfAnc+ok6pkwFL0lr8sQTIWXeRPCYCJTz+05dk49f0f1D/sdx52sML6iAf
         g0Y3G1H0zrZaTUL6YCwdSxZuBBO/gXhh0MlvwzIzwPbqhM3rCm8E2G5cFeKblADOXHYs
         T5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596750; x=1798201550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=JWHPcVVxlCMZReN9UrFxfZ5bR1n9eiCH3BI95qVtUZHWaS7knpyziCvmWHU/kTABOv
         jxNOotXFAejYlDWwR3iSWOM84BMXFiDEjsywDU2DgDjk8dp0UTZZ6lr2QfQ33mzVoaRr
         0qco1MdEJ/Z4DlKUiuJanQPBv1t2wZug0jgCOdj6VY01L7hl8FNAqo6K7lvgMSzOb/OF
         XO7waf0EbiPLtyXbALDPoTCEZuGbVB5j+f/phAKPtLMBFsqPYOO2uzpp2sAxNrsRIRF0
         53ffFIgG5uS0A6grobuKNLR8YkRgUc+aV11IUDcDa9x3vAqhqr2y5R8kkL/NV1qjgujg
         vijQ==
X-Forwarded-Encrypted: i=1; AL+hErHIjh9la9Jd9qe5Qhxqeo+dWBvlkuc/ATAn+z6r1VvD+PxvU3Tv6APaHOaPxqnrfmgM8KFxhzcm4WOPdzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF73ugPZENFnKVDXb8ibvB99HYIhPzfZh8lNv8/9wjrvpSBW6jO
	j1IMZZV1KSelWFNO6fc2H3uenOdeKdPW2CtnGVrKzG+KBXzXl+bxbEGb7CTWiVGdsgo=
X-Gm-Gg: AZFdTZd7ZfJ0zv0kJtdRIjaNZQWUXQOXWrdmbqIcax/r9JEv53jmyX+ljxpWdtQWGLg
	mJBgel5VI9vW8VzG2Baz5NrxDHQVAkZ21tAtCnEulQCZeWvNUHumL4lWf2H35PMdYgiGVgnvYGx
	uvIzDAK31BWUn3yNlgYxrEFBSBc76rVCzwe7gf0THoV3zgPGi5fm9eit2W5TrJzXGGmybAkJgWv
	Dm2caYMdgHT84Sff6iJieZSZyXw0JbffMNO6GuZa9j3tPn1rMgQ7HykFdZLH/rSnrSq6XPAuIr1
	KOjgptxaTZM+QHo3r45FFW8PWu4rcWazaAgVsjeqvDEuQa7iWAwdGHEMDb208Y98CUJXknJst4R
	RdrdwiGYOqn4/yNxSvAKgvP9dph/QN5VCXY7/bwqdqOfKWy8kcpp6+bD7eDjjSJ08JTbRt77OtM
	Ar3/oiW6xCDItKkMKqNn2xte4VP9vZngvLxni9GqlkPG/KUltk7d/eibucGVqCIle9ZZ79JdRLx
	xtXWgvk3L9YIiVIDITwtGzwh1p3dCZAhzu4gArGHVmxp3Z6B5YCubwBszpO9YhummSn+q78ykNL
	OY++suUd57hNSE7jvGFsAGcW0FJCejj59xieXOv1XoeDpaG+16m6vboPDaZvIQde8SBwvL1iOaO
	87g0lNBd6Y1pCvaMcvo/jhXN8WW8cSWACfDgUUgW5biRm/SDBlWg=
X-Received: by 2002:a05:600c:a086:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bda5ee1f80mr34086165e9.2.1797596750114;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 23/51] ceph: don't wait for I_NEW inodes when removing session caps
Date: Fri, 18 Dec 2026 13:24:57 +0100
Message-ID: <20261218122526.3429257-24-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index eda5b6c53ee6..b0716db87ad0 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2106,6 +2106,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2122,7 +2123,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0

